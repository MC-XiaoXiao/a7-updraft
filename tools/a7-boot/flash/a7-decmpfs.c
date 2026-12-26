/*
 * a7-decmpfs <dest-root> [--no-readback] | --sha256 <file>
 *
 * Adapted from CelestialSayuki/n56-patcher tools/n56-decmpfs.c (GPL-3.0).
 *
 * Writes Apple transparent APFS compression (decmpfs) entries on the iOS 12
 * ramdisk from an N56DECMP1 stream on stdin, preserving the original IPSW
 * com.apple.decmpfs header and com.apple.ResourceFork payload.
 *
 * Stream format (little-endian):
 *   "N56DECMP1\n"
 *   repeated: u32 path_len (0 terminates) | rel_path | u32 mode | u32 uid | u32 gid
 *             | i64 mtime_sec | i64 mtime_nsec | u32 hdr_len | hdr
 *             | u64 rsrc_len | rsrc | 32-byte logical sha256
 *   hard link: hdr_len == 0 | u32 link_len | link_rel_path (no fork or hash)
 */
#include <CommonCrypto/CommonDigest.h>
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <sys/xattr.h>
#include <unistd.h>

#define MAGIC "N56DECMP1\n"

static void fail(const char *path, const char *what) {
    fprintf(stderr, "a7-decmpfs: %s: %s: %s\n", path ? path : "-", what, strerror(errno));
    exit(1);
}

static void read_exact(void *buf, size_t len) {
    uint8_t *p = buf;
    while (len) {
        size_t n = fread(p, 1, len, stdin);
        if (n == 0) {
            errno = EIO;
            fail(NULL, "unexpected EOF");
        }
        p += n;
        len -= n;
    }
}

static uint32_t u32(void) { uint32_t v; read_exact(&v, 4); return v; }
static uint64_t u64(void) { uint64_t v; read_exact(&v, 8); return v; }

static void *blob(size_t len) {
    void *p = malloc(len ? len : 1);
    if (!p) fail(NULL, "out of memory");
    read_exact(p, len);
    return p;
}

static void make_parents(char *path) {
    for (char *s = strchr(path + 1, '/'); s; s = strchr(s + 1, '/')) {
        *s = 0;
        if (mkdir(path, 0755) && errno != EEXIST) fail(path, "mkdir");
        *s = '/';
    }
}

static int sha256_file(const char *path) {
    static uint8_t buf[1 << 20];
    int fd = open(path, O_RDONLY | O_NOFOLLOW);
    if (fd < 0) fail(path, "open");
    CC_SHA256_CTX sha;
    CC_SHA256_Init(&sha);
    for (;;) {
        ssize_t n = read(fd, buf, sizeof buf);
        if (n < 0) fail(path, "read");
        if (n == 0) break;
        CC_SHA256_Update(&sha, buf, (CC_LONG)n);
    }
    close(fd);
    uint8_t digest[32];
    CC_SHA256_Final(digest, &sha);
    for (int i = 0; i < 32; i++) printf("%02x", digest[i]);
    printf("\n");
    return 0;
}

int main(int argc, char **argv) {
    if (argc == 3 && !strcmp(argv[1], "--sha256")) return sha256_file(argv[2]);
    int verify = !(argc == 3 && !strcmp(argv[2], "--no-readback"));
    if (argc != 2 && verify) {
        fprintf(stderr, "usage: a7-decmpfs <dest-root> [--no-readback] | --sha256 <file>\n");
        return 2;
    }
    umask(022);
    char magic[sizeof(MAGIC) - 1];
    read_exact(magic, sizeof magic);
    if (memcmp(magic, MAGIC, sizeof magic)) {
        errno = EINVAL;
        fail(NULL, "invalid stream magic");
    }
    unsigned long long files = 0, logical = 0, stored = 0;
    static uint8_t chunk[1 << 20];
    for (;;) {
        uint32_t path_len = u32();
        if (!path_len) break;
        char *rel = malloc(path_len + 1);
        if (!rel) fail(NULL, "out of memory");
        read_exact(rel, path_len);
        rel[path_len] = 0;
        size_t full_len = strlen(argv[1]) + path_len + 2;
        char *path = malloc(full_len);
        snprintf(path, full_len, "%s/%s", argv[1], rel);
        uint32_t mode = u32(), uid = u32(), gid = u32();
        int64_t sec = (int64_t)u64(), nsec = (int64_t)u64();
        uint32_t hdr_len = u32();
        if (!hdr_len) {
            uint32_t link_len = u32();
            size_t prefix = strlen(argv[1]) + 1;
            char *target = malloc(prefix + link_len + 1);
            snprintf(target, prefix + 1, "%s/", argv[1]);
            read_exact(target + prefix, link_len);
            target[prefix + link_len] = 0;
            make_parents(path);
            if (unlink(path) && errno != ENOENT) fail(path, "unlink");
            if (link(target, path)) fail(path, "link");
            files++;
            free(target);
            free(rel);
            free(path);
            continue;
        }
        uint8_t *hdr = blob(hdr_len);
        uint64_t rsrc_len = u64();
        uint8_t *rsrc = blob(rsrc_len);
        uint8_t want[32];
        read_exact(want, sizeof want);
        if (hdr_len < 16) {
            errno = EINVAL;
            fail(path, "short decmpfs header");
        }
        uint64_t size;
        memcpy(&size, hdr + 8, 8);

        make_parents(path);
        if (unlink(path) && errno != ENOENT) fail(path, "unlink");
        int fd = open(path, O_CREAT | O_EXCL | O_WRONLY | O_NOFOLLOW, 0600);
        if (fd < 0) fail(path, "open");
        if (rsrc_len && fsetxattr(fd, XATTR_RESOURCEFORK_NAME, rsrc, rsrc_len, 0, XATTR_SHOWCOMPRESSION))
            fail(path, "set ResourceFork");
        if (fsetxattr(fd, "com.apple.decmpfs", hdr, hdr_len, 0, XATTR_SHOWCOMPRESSION))
            fail(path, "set decmpfs");
        struct stat st;
        if (fstat(fd, &st) || fchflags(fd, st.st_flags | UF_COMPRESSED)) fail(path, "chflags UF_COMPRESSED");
        if (fchown(fd, uid, gid)) fail(path, "chown");
        if (fchmod(fd, mode & 07777)) fail(path, "chmod");
        close(fd);
        struct timeval times[2] = {{sec, (int)(nsec / 1000)}, {sec, (int)(nsec / 1000)}};
        if (lutimes(path, times)) fail(path, "utimes");

        if (verify) {
            fd = open(path, O_RDONLY | O_NOFOLLOW);
            if (fd < 0) fail(path, "readback open");
            CC_SHA256_CTX sha;
            CC_SHA256_Init(&sha);
            uint64_t got = 0;
            for (;;) {
                ssize_t n = read(fd, chunk, sizeof chunk);
                if (n < 0) fail(path, "readback read");
                if (n == 0) break;
                CC_SHA256_Update(&sha, chunk, (CC_LONG)n);
                got += (uint64_t)n;
            }
            close(fd);
            uint8_t have[32];
            CC_SHA256_Final(have, &sha);
            if (got != size || memcmp(have, want, 32)) {
                errno = EIO;
                fail(path, "readback mismatch");
            }
        }
        files++;
        logical += size;
        stored += hdr_len + rsrc_len;
        free(rel);
        free(path);
        free(hdr);
        free(rsrc);
    }
    printf("a7-decmpfs: %llu files, logical %llu bytes, stored %llu bytes\n", files, logical, stored);
    return 0;
}
