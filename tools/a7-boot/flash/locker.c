// Manage per-slot effaceable keybag lockers (RS01..RS99) on the iOS 12 SSHRD.
//   locker iv TAG              print 16-byte IV hex (never prints key material)
//   locker copy FROM TO [new]  copy FROM to TO and verify readback; skip if [new] and TO exists
//   locker free TAG            obliterate TAG (succeeds if already absent)
// Writes and frees are restricted to RS-prefixed tags; BAG1/Dkey/EMF! are never modified.
// Record layout (0x34 bytes): [0,4) BE tag, [4,0x14) IV, [0x14,0x34) AES-256 key.
// AppleEffaceableStorage user-client selectors: 5 get, 6 set, 7 obliterate.
#include <dlfcn.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

#define LOCKER_SIZE 0x34
typedef unsigned int port_t;

static int (*call_method)(port_t, uint32_t, const uint64_t *, uint32_t, const void *, size_t,
                          uint64_t *, uint32_t *, void *, size_t *);
static port_t storage_conn;

static int parse_tag(const char *s, uint32_t *tag) {
    if (strlen(s) != 4)
        return 0;
    *tag = ((uint32_t)(unsigned char)s[0] << 24) | ((uint32_t)(unsigned char)s[1] << 16) |
           ((uint32_t)(unsigned char)s[2] << 8) | (unsigned char)s[3];
    return 1;
}

static int is_slot_tag(uint32_t tag) {
    return (tag >> 16) == (('R' << 8) | 'S');
}

static int get_locker(uint32_t tag, unsigned char *out) {
    uint64_t in = tag, scalar = 0;
    uint32_t count = 1;
    size_t size = LOCKER_SIZE;
    uint32_t stored = 0;
    memset(out, 0, LOCKER_SIZE);
    int kr = call_method(storage_conn, 5, &in, 1, 0, 0, &scalar, &count, out, &size);
    if (kr)
        return kr;
    memcpy(&stored, out, 4);
    return (size == LOCKER_SIZE && stored == tag) ? 0 : -1;
}

static int open_storage(void) {
    void *kit = dlopen("/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit", RTLD_NOW);
    if (!kit) {
        printf("%s\n", dlerror());
        return -1;
    }
    void *(*matching)(const char *) = (void *(*)(const char *))dlsym(kit, "IOServiceMatching");
    port_t (*find)(port_t, void *) = (port_t (*)(port_t, void *))dlsym(kit, "IOServiceGetMatchingService");
    int (*service_open)(port_t, port_t, uint32_t, port_t *) =
        (int (*)(port_t, port_t, uint32_t, port_t *))dlsym(kit, "IOServiceOpen");
    *(void **)&call_method = dlsym(kit, "IOConnectCallMethod");
    port_t *self = (port_t *)dlsym(kit, "mach_task_self_");
    if (!matching || !find || !service_open || !call_method || !self)
        return -2;
    port_t service = find(0, matching("AppleEffaceableStorage"));
    return service ? service_open(service, *self, 0, &storage_conn) : -3;
}

int main(int argc, char **argv) {
    unsigned char from[LOCKER_SIZE], to[LOCKER_SIZE];
    uint32_t src = 0, dst = 0;
    int rc = open_storage();
    if (rc) {
        printf("open failed 0x%x\n", rc);
        return 3;
    }
    if (argc == 3 && strcmp(argv[1], "iv") == 0 && parse_tag(argv[2], &src)) {
        rc = get_locker(src, from);
        if (rc) {
            printf("absent 0x%x\n", rc);
            return 4;
        }
        printf("iv ");
        for (int i = 4; i < 0x14; i++)
            printf("%02x", from[i]);
        printf("\n");
        memset(from, 0, LOCKER_SIZE);
        return 0;
    }
    if (argc == 3 && strcmp(argv[1], "free") == 0 && parse_tag(argv[2], &src) && is_slot_tag(src)) {
        if (get_locker(src, from)) {
            printf("ok absent\n");
            return 0;
        }
        uint64_t in = src;
        uint32_t none = 0;
        rc = call_method(storage_conn, 7, &in, 1, 0, 0, 0, &none, 0, 0);
        if (rc || !get_locker(src, from)) {
            printf("free failed 0x%x\n", rc);
            return 5;
        }
        printf("ok freed\n");
        return 0;
    }
    if (argc >= 4 && strcmp(argv[1], "copy") == 0 &&
        parse_tag(argv[2], &src) && parse_tag(argv[3], &dst) && is_slot_tag(dst) && src != dst) {
        if (argc == 5 && strcmp(argv[4], "new") == 0 && !get_locker(dst, to)) {
            printf("ok exists\n");
            return 0;
        }
        rc = get_locker(src, from);
        if (rc) {
            printf("source absent 0x%x\n", rc);
            return 4;
        }
        memcpy(from, &dst, 4);
        uint64_t in = dst;
        uint32_t none = 0;
        rc = call_method(storage_conn, 6, &in, 1, from, LOCKER_SIZE, 0, &none, 0, 0);
        if (!rc)
            rc = (get_locker(dst, to) || memcmp(from, to, LOCKER_SIZE) != 0) ? -1 : 0;
        memset(from, 0, LOCKER_SIZE);
        memset(to, 0, LOCKER_SIZE);
        if (rc) {
            printf("store failed 0x%x\n", rc);
            return 6;
        }
        printf("ok stored\n");
        return 0;
    }
    printf("usage: locker iv TAG | copy FROM TO [new] | free TAG\n");
    return 2;
}
