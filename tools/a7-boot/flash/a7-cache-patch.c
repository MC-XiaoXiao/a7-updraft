/*
 * a7-cache-patch <target-file>
 *
 * Applies an A7CP1 binary delta stream from stdin to an APFS file using
 * copy-on-write clonefile() + pwrite() + atomic renamex_np(RENAME_SWAP).
 *
 * Stream format (little-endian):
 *   "A7CP1\0\0\0" | u64 expected_size | u32 count | u32 reserved
 *   repeated count times:
 *     u64 offset | u32 len | before[len] | after[len]
 */
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/clonefile.h>
#include <sys/stat.h>
#include <unistd.h>

#define MAGIC_LEN 8
static const uint8_t MAGIC[MAGIC_LEN] = {'A', '7', 'C', 'P', '1', 0, 0, 0};

struct edit {
    uint64_t offset;
    uint32_t len;
    uint8_t *before;
    uint8_t *after;
};

static void fail(const char *path, const char *what) {
    fprintf(stderr, "a7-cache-patch: %s: %s: %s\n", path ? path : "-", what, strerror(errno));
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

static uint32_t read_u32(void) { uint32_t v; read_exact(&v, 4); return v; }
static uint64_t read_u64(void) { uint64_t v; read_exact(&v, 8); return v; }

static void pread_exact(int fd, const char *path, void *buf, size_t len, uint64_t off) {
    uint8_t *p = buf;
    while (len) {
        ssize_t n = pread(fd, p, len, (off_t)off);
        if (n <= 0) {
            if (n == 0) errno = EIO;
            fail(path, "pread");
        }
        p += n;
        len -= (size_t)n;
        off += (uint64_t)n;
    }
}

static void pwrite_exact(int fd, const char *path, const void *buf, size_t len, uint64_t off) {
    const uint8_t *p = buf;
    while (len) {
        ssize_t n = pwrite(fd, p, len, (off_t)off);
        if (n <= 0) {
            if (n == 0) errno = EIO;
            fail(path, "pwrite");
        }
        p += n;
        len -= (size_t)n;
        off += (uint64_t)n;
    }
}

static void fsync_parent(const char *path) {
    const char *slash = strrchr(path, '/');
    char dir[4096];
    if (!slash) {
        strcpy(dir, ".");
    } else if (slash == path) {
        strcpy(dir, "/");
    } else {
        size_t n = (size_t)(slash - path);
        if (n >= sizeof(dir)) return;
        memcpy(dir, path, n);
        dir[n] = 0;
    }
    int dfd = open(dir, O_RDONLY | O_DIRECTORY);
    if (dfd >= 0) {
        fsync(dfd);
        close(dfd);
    }
}

int main(int argc, char **argv) {
    if (argc != 2) {
        fprintf(stderr, "usage: a7-cache-patch <target-file>\n");
        return 2;
    }
    const char *target = argv[1];

    uint8_t magic[MAGIC_LEN];
    read_exact(magic, MAGIC_LEN);
    if (memcmp(magic, MAGIC, MAGIC_LEN) != 0) {
        errno = EINVAL;
        fail(target, "invalid delta magic");
    }
    uint64_t expected_size = read_u64();
    uint32_t count = read_u32();
    (void)read_u32();
    if (count == 0) {
        errno = EINVAL;
        fail(target, "empty delta");
    }

    struct edit *edits = calloc(count, sizeof(*edits));
    if (!edits) fail(target, "calloc");
    uint32_t max_len = 0;
    for (uint32_t i = 0; i < count; i++) {
        edits[i].offset = read_u64();
        edits[i].len = read_u32();
        edits[i].before = malloc(edits[i].len ? edits[i].len : 1);
        edits[i].after = malloc(edits[i].len ? edits[i].len : 1);
        if (!edits[i].before || !edits[i].after) fail(target, "malloc");
        read_exact(edits[i].before, edits[i].len);
        read_exact(edits[i].after, edits[i].len);
        if (edits[i].len > max_len) max_len = edits[i].len;
    }

    int rfd = open(target, O_RDONLY | O_NOFOLLOW);
    if (rfd < 0) fail(target, "open");
    struct stat st;
    if (fstat(rfd, &st) < 0) fail(target, "fstat");
    if (!S_ISREG(st.st_mode) || (uint64_t)st.st_size != expected_size) {
        fprintf(stderr, "a7-cache-patch: %s: size mismatch (got %lld, expected %llu)\n",
                target, (long long)st.st_size, (unsigned long long)expected_size);
        return 1;
    }

    uint8_t *buf = malloc(max_len ? max_len : 1);
    if (!buf) fail(target, "malloc");
    int all_before = 1, all_after = 1;
    uint32_t first_bad = 0;
    for (uint32_t i = 0; i < count; i++) {
        pread_exact(rfd, target, buf, edits[i].len, edits[i].offset);
        if (memcmp(buf, edits[i].before, edits[i].len) != 0) {
            if (all_before) first_bad = i;
            all_before = 0;
        }
        if (memcmp(buf, edits[i].after, edits[i].len) != 0) {
            all_after = 0;
        }
    }
    close(rfd);

    if (all_after) {
        printf("{\"status\":\"already_patched\",\"edits\":%u}\n", count);
        return 0;
    }
    if (!all_before) {
        fprintf(stderr, "a7-cache-patch: %s: unexpected bytes at edit %u offset 0x%llx\n",
                target, first_bad, (unsigned long long)edits[first_bad].offset);
        return 1;
    }

    size_t staged_len = strlen(target) + 32;
    char *staged = malloc(staged_len);
    if (!staged) fail(target, "malloc");
    snprintf(staged, staged_len, "%s.a7patch.tmp", target);
    if (unlink(staged) && errno != ENOENT) fail(staged, "unlink stale temp");
    if (clonefile(target, staged, 0) < 0) fail(staged, "clonefile");

    int wfd = open(staged, O_RDWR | O_NOFOLLOW);
    if (wfd < 0) {
        unlink(staged);
        fail(staged, "open staged");
    }
    for (uint32_t i = 0; i < count; i++) {
        pwrite_exact(wfd, staged, edits[i].after, edits[i].len, edits[i].offset);
    }
    for (uint32_t i = 0; i < count; i++) {
        pread_exact(wfd, staged, buf, edits[i].len, edits[i].offset);
        if (memcmp(buf, edits[i].after, edits[i].len) != 0) {
            close(wfd);
            unlink(staged);
            errno = EIO;
            fail(staged, "readback mismatch");
        }
    }
    if (fchmod(wfd, st.st_mode & 07777) < 0 || fchown(wfd, st.st_uid, st.st_gid) < 0 || fsync(wfd) < 0) {
        close(wfd);
        unlink(staged);
        fail(staged, "finalize staged");
    }
    close(wfd);

    if (renamex_np(target, staged, RENAME_SWAP) < 0) {
        unlink(staged);
        fail(target, "renamex_np");
    }
    if (unlink(staged) < 0) fail(staged, "unlink old");
    fsync_parent(target);

    printf("{\"status\":\"patched\",\"edits\":%u}\n", count);
    return 0;
}
