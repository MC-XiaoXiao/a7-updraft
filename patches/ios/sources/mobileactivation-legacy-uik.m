/*
 * Generic legacy-SEP UIK adapter for iOS 15+ mobileactivationd.
 *
 * Bridges iOS 15+ system UIK queries (SecKeyCopySystemKey) and AppleKeyStore
 * system-key bump/commit RPCs (IOConnectCallMethod selector 43, DER o="osko",
 * skt=2, sko=1|2) to iOS 14-style Secure Enclave Attestation (SEA) reference
 * keys when the platform SEP does not support native system UIK keys.
 *
 * Adapted from CelestialSayuki/refract (GPL-3.0), commit
 * d3ae2dd035d5cc6b2279a14756fda306b6fe8ec2
 * (patches/n56/ios15/impl/rootfs/activation_uik.m).
 * Original author: CelestialSayuki.
 */
#import <Foundation/Foundation.h>
#import <Security/Security.h>
#include <errno.h>
#include <mach/mach.h>
#include <pthread.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern const CFStringRef kSecAttrTokenIDAppleKeyStore;
extern const CFStringRef kSecAttrTokenOID;
extern const CFStringRef kSecAttrKeyTypeSecureEnclaveAttestation;
extern const CFStringRef kSecAttrAccessibleAlwaysThisDeviceOnlyPrivate;
extern SecKeyRef SecKeyCopySystemKey(uint32_t keyType, CFErrorRef *error);
extern char *container_system_group_path_for_identifier(void *persona, const char *identifier, int *error);
extern kern_return_t IOConnectCallMethod(
    mach_port_t connection,
    uint32_t selector,
    const uint64_t *input,
    uint32_t inputCnt,
    const void *inputStruct,
    size_t inputStructCnt,
    uint64_t *output,
    uint32_t *outputCnt,
    void *outputStruct,
    size_t *outputStructCnt);

static const uint32_t kCopyUIKFlag = 0x40000000u;
static const uint32_t kAKSSystemKeySelector = 43u;
static const int64_t kAKSSystemKeyTypeUIK = 2;
static const int64_t kAKSSystemKeyOpBump = 1;
static const int64_t kAKSSystemKeyOpCommit = 2;
static pthread_mutex_t gKeyLock = PTHREAD_MUTEX_INITIALIZER;

__attribute__((constructor))
static void legacy_uik_loaded(void) {
    NSLog(@"LegacyUIK: adapter loaded");
}

static NSError *wrap_cf_error(CFErrorRef error) {
    return error ? CFBridgingRelease(error) :
        [NSError errorWithDomain:NSOSStatusErrorDomain code:errSecInternalComponent userInfo:nil];
}

static NSURL *uik_directory(NSError **error) {
    int code = 0;
    char *path = container_system_group_path_for_identifier(
        NULL, "systemgroup.com.apple.mobileactivationd", &code);
    if (!path) {
        if (error) *error = [NSError errorWithDomain:NSPOSIXErrorDomain code:code userInfo:nil];
        return nil;
    }
    NSURL *directory = [[NSURL fileURLWithPath:@(path) isDirectory:YES]
        URLByAppendingPathComponent:@"Library/uik" isDirectory:YES];
    free(path);
    if (![[NSFileManager defaultManager] createDirectoryAtURL:directory
            withIntermediateDirectories:YES
            attributes:@{NSFileProtectionKey: NSFileProtectionNone}
            error:error]) {
        return nil;
    }
    return directory;
}

static NSMutableDictionary *sea_key_parameters(CFErrorRef *error) {
    SecAccessControlRef access = SecAccessControlCreateWithFlags(
        NULL,
        kSecAttrAccessibleAlwaysThisDeviceOnlyPrivate,
        kSecAccessControlPrivateKeyUsage,
        error);
    if (!access) return nil;
    return [@{
        (__bridge id)kSecAttrIsPermanent: @NO,
        (__bridge id)kSecAttrTokenID: (__bridge id)kSecAttrTokenIDAppleKeyStore,
        (__bridge id)kSecAttrAccessControl: CFBridgingRelease(access)
    } mutableCopy];
}

static SecKeyRef read_sea_key(NSURL *file, NSError **error) {
    NSData *reference = [NSData dataWithContentsOfURL:file options:0 error:error];
    if (!reference) return NULL;
    CFErrorRef failure = NULL;
    NSMutableDictionary *parameters = sea_key_parameters(&failure);
    if (!parameters) {
        if (error) *error = wrap_cf_error(failure);
        else if (failure) CFRelease(failure);
        return NULL;
    }
    parameters[(__bridge id)kSecAttrTokenOID] = reference;
    SecKeyRef key = SecKeyCreateWithData(
        (__bridge CFDataRef)[NSData data],
        (__bridge CFDictionaryRef)parameters,
        &failure);
    if (!key) {
        if (error) *error = wrap_cf_error(failure);
        else if (failure) CFRelease(failure);
    }
    return key;
}

static SecKeyRef generate_sea_key(NSURL *file, NSError **error) {
    CFErrorRef failure = NULL;
    NSMutableDictionary *parameters = sea_key_parameters(&failure);
    if (!parameters) {
        if (error) *error = wrap_cf_error(failure);
        else if (failure) CFRelease(failure);
        return NULL;
    }
    parameters[(__bridge id)kSecAttrKeyType] = (__bridge id)kSecAttrKeyTypeSecureEnclaveAttestation;
    SecKeyRef key = SecKeyCreateRandomKey((__bridge CFDictionaryRef)parameters, &failure);
    if (!key) {
        if (error) *error = wrap_cf_error(failure);
        else if (failure) CFRelease(failure);
        return NULL;
    }
    NSDictionary *attributes = CFBridgingRelease(SecKeyCopyAttributes(key));
    NSData *reference = attributes[(__bridge id)kSecAttrTokenOID];
    if (![reference isKindOfClass:[NSData class]] ||
        ![reference writeToURL:file
                       options:NSDataWritingAtomic | NSDataWritingFileProtectionNone
                         error:error]) {
        if (!reference && error) *error = wrap_cf_error(NULL);
        CFRelease(key);
        return NULL;
    }
    NSLog(@"LegacyUIK: generated SEA reference key");
    return key;
}

static BOOL has_any_legacy_key(NSURL *directory) {
    NSFileManager *files = [NSFileManager defaultManager];
    NSArray<NSString *> *names = @[@"legacy-committed.key", @"legacy-pending.key", @"uik.pem"];
    for (NSString *name in names) {
        if ([files fileExistsAtPath:[directory URLByAppendingPathComponent:name].path]) {
            return YES;
        }
    }
    return NO;
}

static SecKeyRef copy_sea_key(BOOL committed, NSError **error) {
    NSURL *directory = uik_directory(error);
    if (!directory) return NULL;
    NSURL *pending = [directory URLByAppendingPathComponent:@"legacy-pending.key"];
    NSURL *current = [directory URLByAppendingPathComponent:@"legacy-committed.key"];
    NSURL *migrated = [directory URLByAppendingPathComponent:@"uik.pem"];
    NSFileManager *files = [NSFileManager defaultManager];
    NSURL *wanted = committed ? current : pending;
    if ([files fileExistsAtPath:wanted.path]) return read_sea_key(wanted, error);
    NSURL *other = committed ? pending : current;
    if ([files fileExistsAtPath:other.path]) return read_sea_key(other, error);
    if ([files fileExistsAtPath:migrated.path]) return read_sea_key(migrated, error);
    return generate_sea_key(wanted, error);
}

static kern_return_t perform_uik_action(int64_t operation) {
    NSError *error = nil;
    NSURL *directory = uik_directory(&error);
    BOOL success = NO;
    if (directory) {
        NSURL *pending = [directory URLByAppendingPathComponent:@"legacy-pending.key"];
        NSURL *current = [directory URLByAppendingPathComponent:@"legacy-committed.key"];
        if (operation == kAKSSystemKeyOpBump) {
            SecKeyRef key = generate_sea_key(pending, &error);
            success = key != NULL;
            if (key) CFRelease(key);
        } else if (operation == kAKSSystemKeyOpCommit) {
            NSFileManager *files = [NSFileManager defaultManager];
            if ([files fileExistsAtPath:pending.path]) {
                success = rename(pending.fileSystemRepresentation, current.fileSystemRepresentation) == 0;
                if (!success) {
                    error = [NSError errorWithDomain:NSPOSIXErrorDomain code:errno userInfo:nil];
                }
            } else {
                success = [files fileExistsAtPath:current.path] ||
                          [files fileExistsAtPath:[directory URLByAppendingPathComponent:@"uik.pem"].path];
            }
            if (success) NSLog(@"LegacyUIK: committed SEA reference key");
        }
    }
    if (!success) {
        NSLog(@"LegacyUIK: action %lld failed %@ (%ld)",
              (long long)operation, error.domain, (long)error.code);
    }
    return success ? KERN_SUCCESS : (kern_return_t)0xe00002c2u;
}

static bool der_read_tlv(const uint8_t **cursor, const uint8_t *end,
                         uint8_t *tag_out, const uint8_t **val_out, size_t *len_out) {
    const uint8_t *p = *cursor;
    if (p + 2 > end) return false;
    uint8_t tag = *p++;
    uint8_t first = *p++;
    size_t len = 0;
    if ((first & 0x80u) == 0) {
        len = first;
    } else {
        size_t n = first & 0x7fu;
        if (n == 0 || n > sizeof(size_t) || p + n > end) return false;
        for (size_t i = 0; i < n; i++) {
            len = (len << 8) | p[i];
        }
        p += n;
    }
    if ((size_t)(end - p) < len) return false;
    *tag_out = tag;
    *val_out = p;
    *len_out = len;
    *cursor = p + len;
    return true;
}

static bool der_decode_int64(const uint8_t *val, size_t len, int64_t *out) {
    if (len == 0 || len > 8) return false;
    int64_t result = (val[0] & 0x80u) ? -1 : 0;
    for (size_t i = 0; i < len; i++) {
        result = (int64_t)(((uint64_t)result << 8) | val[i]);
    }
    *out = result;
    return true;
}

static bool parse_aks_uik_operate(const void *buf, size_t size, int64_t *operation_out) {
    if (!buf || size < 4) return false;
    const uint8_t *p = (const uint8_t *)buf;
    const uint8_t *end = p + size;
    uint8_t set_tag = 0;
    const uint8_t *set_val = NULL;
    size_t set_len = 0;
    if (!der_read_tlv(&p, end, &set_tag, &set_val, &set_len) || set_tag != 0x31u || p != end) {
        return false;
    }

    bool is_osko = false;
    bool has_skt = false;
    bool has_sko = false;
    int64_t skt = 0;
    int64_t sko = 0;

    const uint8_t *cur = set_val;
    const uint8_t *set_end = set_val + set_len;
    while (cur < set_end) {
        uint8_t seq_tag = 0;
        const uint8_t *seq_val = NULL;
        size_t seq_len = 0;
        if (!der_read_tlv(&cur, set_end, &seq_tag, &seq_val, &seq_len) || seq_tag != 0x30u) {
            return false;
        }
        const uint8_t *kv = seq_val;
        const uint8_t *kv_end = seq_val + seq_len;
        uint8_t ktag = 0, vtag = 0;
        const uint8_t *kval = NULL, *vval = NULL;
        size_t klen = 0, vlen = 0;
        if (!der_read_tlv(&kv, kv_end, &ktag, &kval, &klen) ||
            !der_read_tlv(&kv, kv_end, &vtag, &vval, &vlen) ||
            kv != kv_end || ktag != 0x0cu) {
            return false;
        }
        if (klen == 1 && kval[0] == 'o') {
            is_osko = (vtag == 0x0cu && vlen == 4 && memcmp(vval, "osko", 4) == 0);
        } else if (klen == 3 && memcmp(kval, "skt", 3) == 0) {
            if (vtag != 0x02u || !der_decode_int64(vval, vlen, &skt)) return false;
            has_skt = true;
        } else if (klen == 3 && memcmp(kval, "sko", 3) == 0) {
            if (vtag != 0x02u || !der_decode_int64(vval, vlen, &sko)) return false;
            has_sko = true;
        }
    }

    if (!is_osko || !has_skt || !has_sko || skt != kAKSSystemKeyTypeUIK) return false;
    if (sko != kAKSSystemKeyOpBump && sko != kAKSSystemKeyOpCommit) return false;
    *operation_out = sko;
    return true;
}

static kern_return_t legacy_connect_call_method(
    mach_port_t connection,
    uint32_t selector,
    const uint64_t *input,
    uint32_t inputCnt,
    const void *inputStruct,
    size_t inputStructCnt,
    uint64_t *output,
    uint32_t *outputCnt,
    void *outputStruct,
    size_t *outputStructCnt) {
    int64_t operation = 0;
    if (selector == kAKSSystemKeySelector &&
        parse_aks_uik_operate(inputStruct, inputStructCnt, &operation)) {
        kern_return_t native_kr = IOConnectCallMethod(
            connection, selector, input, inputCnt,
            inputStruct, inputStructCnt, output, outputCnt,
            outputStruct, outputStructCnt);
        if (native_kr == KERN_SUCCESS) return KERN_SUCCESS;
        kern_return_t kr;
        @autoreleasepool {
            pthread_mutex_lock(&gKeyLock);
            kr = perform_uik_action(operation);
            pthread_mutex_unlock(&gKeyLock);
        }
        return kr;
    }
    return IOConnectCallMethod(
        connection, selector, input, inputCnt,
        inputStruct, inputStructCnt, output, outputCnt,
        outputStruct, outputStructCnt);
}

static SecKeyRef legacy_copy_system_key(uint32_t type, CFErrorRef *error, NSError **legacy_error) {
    BOOL adapted_copy = (type & kCopyUIKFlag) != 0;
    if (!adapted_copy && type != 2u && type != 3u) {
        return SecKeyCopySystemKey(type, error);
    }

    SecKeyRef result = NULL;
    NSError *saved_error = nil;
    BOOL committed = adapted_copy ? ((type & 1u) != 0) : (type == 2u);
    uint32_t native_type = committed ? 2u : 3u;

    @autoreleasepool {
        pthread_mutex_lock(&gKeyLock);
        NSError *dir_error = nil;
        NSURL *directory = uik_directory(&dir_error);
        if (!directory || !has_any_legacy_key(directory)) {
            CFErrorRef native_error = NULL;
            SecKeyRef native_key = SecKeyCopySystemKey(native_type, &native_error);
            if (native_key) {
                if (adapted_copy && error) *(BOOL *)error = NO;
                pthread_mutex_unlock(&gKeyLock);
                return native_key;
            }
            if (native_error) CFRelease(native_error);
        }

        NSError *failure = nil;
        result = copy_sea_key(committed, &failure);
        if (adapted_copy) {
            if (error) *(BOOL *)error = YES;
            if (!result) saved_error = failure;
        } else if (!result && error) {
            *error = (__bridge_retained CFErrorRef)failure;
        }
        if (!result) {
            NSLog(@"LegacyUIK: read failed %@ (%ld)", failure.domain, (long)failure.code);
        }
        pthread_mutex_unlock(&gKeyLock);
    }

    if (adapted_copy && !result && legacy_error) *legacy_error = saved_error;
    return result;
}

__attribute__((used, section("__DATA,__interpose")))
static const struct {
    const void *replacement;
    const void *original;
} gInterpose[] = {
    {(const void *)legacy_copy_system_key, (const void *)SecKeyCopySystemKey},
    {(const void *)legacy_connect_call_method, (const void *)IOConnectCallMethod},
};
