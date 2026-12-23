#include <sys/types.h>
#include <sys/sysctl.h>
#include <sys/stat.h>
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include "../../kernel/xnu-6153.141.1/osfmk/kern/a7_trustcache.h"

static int status(void)
{
    struct a7_tc_status s = {0};
    size_t length = sizeof(s);
    if (sysctlbyname("kern.a7_runtime_trust_status", &s, &length, NULL, 0)) {
        perror("runtime trust status"); return 1;
    }
    if (length != sizeof(s) || s.version != 1) {
        fprintf(stderr, "Unsupported runtime trust status format\n"); return 1;
    }
    printf("{\"version\":%u,\"enabled\":%u,\"modules\":%u,\"entries\":%u,"
           "\"bytes\":%u,\"generation\":%u}\n", s.version, s.enabled,
           s.modules, s.entries, s.bytes, s.generation);
    return 0;
}

static int load(const char *path)
{
    int fd = open(path, O_RDONLY | O_NOFOLLOW);
    if (fd < 0) { perror(path); return 1; }
    struct stat st;
    if (fstat(fd, &st)) { perror("fstat"); close(fd); return 1; }
    if (!S_ISREG(st.st_mode) || st.st_size < A7_TC_HEADER_SIZE ||
        st.st_size > A7_TC_MAX_MODULE_BYTES) {
        fprintf(stderr, "Invalid raw v1 file size/type\n"); close(fd); return 1;
    }
    size_t length = (size_t)st.st_size, done = 0;
    unsigned char *p = malloc(length);
    if (!p) { perror("malloc"); close(fd); return 1; }
    while (done < length) {
        ssize_t n = read(fd, p + done, length - done);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) {
            if (!n) errno = EIO;
            perror("read"); free(p); close(fd); return 1;
        }
        done += (size_t)n;
    }
    close(fd);
    if (!a7_tc_validate(p, length)) {
        fprintf(stderr, "Malformed or unsupported raw v1 module\n"); free(p); return 1;
    }
    int rc = sysctlbyname("kern.a7_runtime_trust_load_raw_v1", NULL, NULL, p, length);
    int saved = errno;
    free(p);
    if (rc && saved != EALREADY) { errno = saved; perror("runtime trust load"); return 1; }
    printf("{\"load\":\"%s\"}\n", rc ? "already-loaded" : "loaded");
    return status();
}

static int lookup(const char *hex)
{
    unsigned char hash[A7_TC_HASH_SIZE];
    if (strlen(hex) != 2 * sizeof(hash)) return 2;
    for (size_t i = 0; i < sizeof(hash); ++i) {
        unsigned value = 0;
        for (unsigned j = 0; j < 2; ++j) {
            unsigned char c = (unsigned char)hex[2 * i + j];
            unsigned digit;
            if (c >= '0' && c <= '9') digit = c - '0';
            else if (c >= 'a' && c <= 'f') digit = c - 'a' + 10;
            else if (c >= 'A' && c <= 'F') digit = c - 'A' + 10;
            else return 2;
            value = value * 16 + digit;
        }
        hash[i] = (unsigned char)value;
    }
    uint32_t result = 0;
    size_t length = sizeof(result);
    if (sysctlbyname("kern.a7_runtime_trust_lookup", &result, &length, hash, sizeof(hash))) {
        perror("runtime trust lookup"); return 1;
    }
    if (length != sizeof(result)) return 1;
    printf("{\"found\":%u,\"hash_type\":%u,\"flags\":%u,\"packed\":%u}\n",
           result & 1U, (result >> 16) & 255U, (result >> 8) & 255U, result);
    return 0;
}

int main(int argc, char **argv)
{
    if (argc == 2 && !strcmp(argv[1], "status")) return status();
    if (argc == 3 && geteuid() != 0) {
        fprintf(stderr, "Root is required\n"); return 1;
    }
    if (argc == 3 && !strcmp(argv[1], "load")) return load(argv[2]);
    if (argc == 3 && !strcmp(argv[1], "lookup")) {
        int rc = lookup(argv[2]);
        if (rc != 2) return rc;
    }
    fprintf(stderr, "Usage: %s status | load RAW-V1-FILE | lookup CDHASH-40-HEX\n", argv[0]);
    return 2;
}
