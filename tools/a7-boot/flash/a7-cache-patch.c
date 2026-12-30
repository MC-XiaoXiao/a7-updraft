/*
 * a7-cache-patch <target-file> [expected-cdhash]
 *
 * Applies an A7CP1 or A7CP2 binary delta stream from stdin to an APFS file using
 * copy-on-write clonefile() + pwrite() + atomic renamex_np(RENAME_SWAP).
 *
 * Stream format (little-endian):
 *   "A7CP1\0\0\0" | u64 expected_size | u32 count | u32 reserved
 *   or "A7CP2\0\0\0" | u64 expected_size, final_size, sig_offset, sig_size
 *                    | u32 count | stock_cdhash[20]
 *   repeated count times:
 *     u64 offset | u32 len | before[len] | after[len]
 *   A7CP2 only: replacement signature[sig_size]
 */
#include <CommonCrypto/CommonDigest.h>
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
#define MAX_HASH_SIZE 48
#define CDHASH_LEN 20
static const uint8_t MAGIC[MAGIC_LEN] = {'A', '7', 'C', 'P', '1', 0, 0, 0};

struct edit {
    uint64_t offset;
    uint32_t len;
    uint8_t *before;
    uint8_t *after;
};

struct cd_info {
    uint64_t sig_offset;
    uint64_t cd_offset;
    uint64_t hashes_start;
    uint64_t hashes_end;
    uint64_t page_size;
    uint32_t cd_len;
    uint32_t code_limit;
    uint8_t hash_size;
    uint8_t hash_type;
};

static uint32_t be32(const uint8_t *p) {
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
}

static uint64_t le64(const uint8_t *p) {
    uint64_t v = 0;
    for (int i = 0; i < 8; i++) v |= (uint64_t)p[i] << (i * 8);
    return v;
}

static int parse_hex(const char *s, uint8_t *out, size_t len) {
    if (strlen(s) != len * 2) return -1;
    for (size_t i = 0; i < len; i++) {
        uint8_t byte = 0;
        for (int j = 0; j < 2; j++) {
            char c = s[i * 2 + j];
            uint8_t nibble;
            if (c >= '0' && c <= '9') nibble = (uint8_t)(c - '0');
            else if (c >= 'a' && c <= 'f') nibble = (uint8_t)(c - 'a' + 10);
            else if (c >= 'A' && c <= 'F') nibble = (uint8_t)(c - 'A' + 10);
            else return -1;
            byte = (uint8_t)((byte << 4) | nibble);
        }
        out[i] = byte;
    }
    return 0;
}

static void format_hex(const uint8_t *in, size_t len, char *out) {
    static const char hex[] = "0123456789abcdef";
    for (size_t i = 0; i < len; i++) {
        out[i * 2] = hex[in[i] >> 4];
        out[i * 2 + 1] = hex[in[i] & 0xf];
    }
    out[len * 2] = 0;
}

static int hash_buffer(uint8_t hash_type, const uint8_t *data, size_t len, uint8_t out[MAX_HASH_SIZE]) {
    if (hash_type == 1) {
        CC_SHA1(data, (CC_LONG)len, out);
        return 0;
    }
    if (hash_type == 2 || hash_type == 3) {
        CC_SHA256(data, (CC_LONG)len, out);
        return 0;
    }
    if (hash_type == 4) {
        CC_SHA384(data, (CC_LONG)len, out);
        return 0;
    }
    return -1;
}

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

static int parse_dyld_cd(int fd, const char *path, uint64_t file_size, struct cd_info *cd) {
    if (file_size < 56) return -1;
    uint8_t hdr[56];
    pread_exact(fd, path, hdr, sizeof(hdr), 0);
    if (memcmp(hdr, "dyld_v1   arm64\0", 16) != 0) return -1;
    uint64_t sig_off = le64(hdr + 40);
    uint64_t sig_sz = le64(hdr + 48);
    if (sig_off >= file_size || sig_sz < 12 || sig_sz > file_size - sig_off) return -1;

    uint8_t sb[12];
    pread_exact(fd, path, sb, sizeof(sb), sig_off);
    if (be32(sb) != 0xfade0cc0) return -1;
    uint32_t sb_count = be32(sb + 8);
    if (sb_count == 0 || sb_count > 32 || 12ULL + (uint64_t)sb_count * 8 > sig_sz) return -1;

    uint64_t cd_off = 0;
    uint32_t cd_len = 0;
    for (uint32_t i = 0; i < sb_count; i++) {
        uint8_t entry[8], bh[8];
        pread_exact(fd, path, entry, sizeof(entry), sig_off + 12 + (uint64_t)i * 8);
        uint32_t rel = be32(entry + 4);
        if ((uint64_t)rel + 8 > sig_sz) return -1;
        pread_exact(fd, path, bh, sizeof(bh), sig_off + rel);
        if (be32(bh) == 0xfade0c02) {
            cd_off = sig_off + rel;
            cd_len = be32(bh + 4);
            break;
        }
    }
    if (!cd_off || cd_len < 40 || (uint64_t)cd_len > file_size - cd_off) return -1;

    uint8_t cdh[40];
    pread_exact(fd, path, cdh, sizeof(cdh), cd_off);
    uint32_t hash_off = be32(cdh + 16);
    uint32_t n_code = be32(cdh + 28);
    uint32_t limit = be32(cdh + 32);
    uint8_t hash_size = cdh[36];
    uint8_t hash_type = cdh[37];
    uint8_t page_shift = cdh[39];
    if (limit != sig_off || hash_size == 0 || hash_size > MAX_HASH_SIZE || page_shift < 12 || page_shift > 16)
        return -1;
    uint64_t page_size = 1ULL << page_shift;
    if (n_code != (limit + page_size - 1) / page_size) return -1;
    uint64_t slots_bytes = (uint64_t)n_code * hash_size;
    if ((uint64_t)hash_off > cd_len || slots_bytes > cd_len - hash_off) return -1;
    if (hash_type != 1 && hash_type != 2 && hash_type != 3 && hash_type != 4) return -1;

    cd->sig_offset = sig_off;
    cd->cd_offset = cd_off;
    cd->cd_len = cd_len;
    cd->hashes_start = cd_off + hash_off;
    cd->hashes_end = cd->hashes_start + slots_bytes;
    cd->page_size = page_size;
    cd->code_limit = limit;
    cd->hash_size = hash_size;
    cd->hash_type = hash_type;
    return 0;
}

static int compute_cdhash(int fd, const char *path, const struct cd_info *cd, uint8_t out[CDHASH_LEN]) {
    uint8_t chunk[65536];
    uint8_t digest[MAX_HASH_SIZE];
    uint64_t off = cd->cd_offset;
    uint32_t rem = cd->cd_len;
    if (cd->hash_type == 1) {
        CC_SHA1_CTX ctx;
        CC_SHA1_Init(&ctx);
        while (rem) {
            size_t n = rem < sizeof(chunk) ? rem : sizeof(chunk);
            pread_exact(fd, path, chunk, n, off);
            CC_SHA1_Update(&ctx, chunk, (CC_LONG)n);
            off += n;
            rem -= (uint32_t)n;
        }
        CC_SHA1_Final(digest, &ctx);
    } else if (cd->hash_type == 2 || cd->hash_type == 3) {
        CC_SHA256_CTX ctx;
        CC_SHA256_Init(&ctx);
        while (rem) {
            size_t n = rem < sizeof(chunk) ? rem : sizeof(chunk);
            pread_exact(fd, path, chunk, n, off);
            CC_SHA256_Update(&ctx, chunk, (CC_LONG)n);
            off += n;
            rem -= (uint32_t)n;
        }
        CC_SHA256_Final(digest, &ctx);
    } else if (cd->hash_type == 4) {
        CC_SHA512_CTX ctx;
        CC_SHA384_Init(&ctx);
        while (rem) {
            size_t n = rem < sizeof(chunk) ? rem : sizeof(chunk);
            pread_exact(fd, path, chunk, n, off);
            CC_SHA384_Update(&ctx, chunk, (CC_LONG)n);
            off += n;
            rem -= (uint32_t)n;
        }
        CC_SHA384_Final(digest, &ctx);
    } else {
        return -1;
    }
    memcpy(out, digest, CDHASH_LEN);
    return 0;
}

static int is_code_edit(const struct cd_info *cd, const struct edit *e) {
    return e->len > 0 && e->offset < cd->sig_offset && e->len <= cd->sig_offset - e->offset;
}

static int is_slot_edit(const struct cd_info *cd, const struct edit *e, uint64_t *page_num) {
    if (e->len != cd->hash_size || e->offset < cd->hashes_start || e->offset + e->len > cd->hashes_end)
        return 0;
    if ((e->offset - cd->hashes_start) % cd->hash_size != 0)
        return 0;
    if (page_num) *page_num = (e->offset - cd->hashes_start) / cd->hash_size;
    return 1;
}

/*
 * Allow upgrading an already-patched dyld cache by verifying every touched page's
 * current hash against its on-disk CodeDirectory slot and verifying that applying
 * the delta's code edits produces the exact CodeDirectory hash expected by the delta.
 */
static int verify_dyld_upgrade(int rfd, const char *target, const struct cd_info *cd,
                               const struct edit *edits, uint32_t count) {
    uint8_t *page_buf = malloc((size_t)cd->page_size);
    if (!page_buf) fail(target, "malloc");

    for (uint32_t i = 0; i < count; i++) {
        if (is_code_edit(cd, &edits[i])) {
            uint64_t first_p = edits[i].offset / cd->page_size;
            uint64_t last_p = (edits[i].offset + edits[i].len - 1) / cd->page_size;
            for (uint64_t p = first_p; p <= last_p; p++) {
                uint64_t slot_off = cd->hashes_start + p * cd->hash_size;
                int found = 0;
                for (uint32_t j = 0; j < count; j++) {
                    if (edits[j].offset == slot_off && edits[j].len == cd->hash_size) {
                        found = 1;
                        break;
                    }
                }
                if (!found) {
                    free(page_buf);
                    return -1;
                }
            }
        } else if (!is_slot_edit(cd, &edits[i], NULL)) {
            uint8_t *tmp = malloc(edits[i].len ? edits[i].len : 1);
            if (!tmp) fail(target, "malloc");
            pread_exact(rfd, target, tmp, edits[i].len, edits[i].offset);
            int ok = memcmp(tmp, edits[i].before, edits[i].len) == 0 ||
                     memcmp(tmp, edits[i].after, edits[i].len) == 0;
            free(tmp);
            if (!ok) {
                free(page_buf);
                return -1;
            }
        }
    }

    for (uint32_t s = 0; s < count; s++) {
        uint64_t p = 0;
        if (!is_slot_edit(cd, &edits[s], &p)) continue;

        uint64_t page_start = p * cd->page_size;
        uint64_t page_end = page_start + cd->page_size;
        if (page_end > cd->code_limit) page_end = cd->code_limit;
        size_t page_len = (size_t)(page_end - page_start);

        pread_exact(rfd, target, page_buf, page_len, page_start);

        uint8_t cur_slot[MAX_HASH_SIZE], cur_digest[MAX_HASH_SIZE], new_digest[MAX_HASH_SIZE];
        pread_exact(rfd, target, cur_slot, cd->hash_size, edits[s].offset);
        if (hash_buffer(cd->hash_type, page_buf, page_len, cur_digest) != 0 ||
            memcmp(cur_digest, cur_slot, cd->hash_size) != 0) {
            fprintf(stderr, "a7-cache-patch: %s: page %llu current hash mismatch against CodeDirectory\n",
                    target, (unsigned long long)p);
            free(page_buf);
            return -1;
        }

        for (uint32_t c = 0; c < count; c++) {
            if (!is_code_edit(cd, &edits[c])) continue;
            uint64_t e_start = edits[c].offset;
            uint64_t e_end = e_start + edits[c].len;
            if (e_start >= page_end || e_end <= page_start) continue;
            uint64_t lo = e_start > page_start ? e_start : page_start;
            uint64_t hi = e_end < page_end ? e_end : page_end;
            memcpy(page_buf + (lo - page_start), edits[c].after + (lo - e_start), (size_t)(hi - lo));
        }

        if (hash_buffer(cd->hash_type, page_buf, page_len, new_digest) != 0 ||
            memcmp(new_digest, edits[s].after, cd->hash_size) != 0) {
            fprintf(stderr, "a7-cache-patch: %s: page %llu post-patch hash mismatch\n",
                    target, (unsigned long long)p);
            free(page_buf);
            return -1;
        }
    }

    free(page_buf);
    return 0;
}

static int verify_touched_current_pages(int fd, const char *path, const struct cd_info *cd,
                                        const struct edit *edits, uint32_t count) {
    uint8_t *page_buf = malloc((size_t)cd->page_size);
    if (!page_buf) fail(path, "malloc");
    for (uint32_t i = 0; i < count; i++) {
        if (!is_code_edit(cd, &edits[i])) continue;
        uint64_t first_p = edits[i].offset / cd->page_size;
        uint64_t last_p = (edits[i].offset + edits[i].len - 1) / cd->page_size;
        for (uint64_t p = first_p; p <= last_p; p++) {
            uint64_t page_start = p * cd->page_size;
            uint64_t page_end = page_start + cd->page_size;
            if (page_end > cd->code_limit) page_end = cd->code_limit;
            pread_exact(fd, path, page_buf, (size_t)(page_end - page_start), page_start);
            uint8_t slot[MAX_HASH_SIZE], digest[MAX_HASH_SIZE];
            pread_exact(fd, path, slot, cd->hash_size, cd->hashes_start + p * cd->hash_size);
            if (hash_buffer(cd->hash_type, page_buf, (size_t)(page_end - page_start), digest) != 0 ||
                memcmp(digest, slot, cd->hash_size) != 0) {
                fprintf(stderr, "a7-cache-patch: %s: page %llu current hash mismatch against CodeDirectory\n",
                        path, (unsigned long long)p);
                free(page_buf);
                return -1;
            }
        }
    }
    free(page_buf);
    return 0;
}

static int verify_all_pages(int fd, const char *path, const struct cd_info *cd) {
    uint8_t *page_buf = malloc((size_t)cd->page_size);
    if (!page_buf) fail(path, "malloc");
    uint64_t n_pages = (cd->code_limit + cd->page_size - 1) / cd->page_size;
    for (uint64_t p = 0; p < n_pages; p++) {
        uint64_t page_start = p * cd->page_size;
        uint64_t page_end = page_start + cd->page_size;
        if (page_end > cd->code_limit) page_end = cd->code_limit;
        pread_exact(fd, path, page_buf, (size_t)(page_end - page_start), page_start);
        uint8_t slot[MAX_HASH_SIZE], digest[MAX_HASH_SIZE];
        pread_exact(fd, path, slot, cd->hash_size, cd->hashes_start + p * cd->hash_size);
        if (hash_buffer(cd->hash_type, page_buf, (size_t)(page_end - page_start), digest) != 0 ||
            memcmp(digest, slot, cd->hash_size) != 0) {
            fprintf(stderr, "a7-cache-patch: %s: upgraded page %llu hash mismatch against CodeDirectory\n",
                    path, (unsigned long long)p);
            free(page_buf);
            return -1;
        }
    }
    free(page_buf);
    return 0;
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
    if (argc != 2 && argc != 3) {
        fprintf(stderr, "usage: a7-cache-patch <target-file> [expected-cdhash]\n");
        return 2;
    }
    const char *target = argv[1];
    int has_expected_cdhash = (argc == 3);
    uint8_t expected_cdhash[CDHASH_LEN];
    if (has_expected_cdhash && parse_hex(argv[2], expected_cdhash, CDHASH_LEN) != 0) {
        fprintf(stderr, "a7-cache-patch: invalid expected cdhash: %s\n", argv[2]);
        return 2;
    }

    uint8_t magic[MAGIC_LEN];
    read_exact(magic, MAGIC_LEN);
    int v2 = memcmp(magic, "A7CP2\0\0", MAGIC_LEN) == 0;
    if (!v2 && memcmp(magic, MAGIC, MAGIC_LEN) != 0) {
        errno = EINVAL;
        fail(target, "invalid delta magic");
    }
    uint64_t expected_size = read_u64();
    uint64_t final_size = v2 ? read_u64() : expected_size;
    uint64_t sig_offset = v2 ? read_u64() : 0;
    uint64_t sig_size = v2 ? read_u64() : 0;
    uint32_t count = read_u32();
    uint8_t stock_cdhash[CDHASH_LEN];
    if (v2) read_exact(stock_cdhash, CDHASH_LEN);
    else (void)read_u32();
    if (!v2 && count == 0) {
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

    uint8_t *signature = NULL;
    if (v2) {
        signature = malloc(sig_size);
        if (!signature) fail(target, "malloc");
        read_exact(signature, sig_size);
    }

    int rfd = open(target, O_RDONLY | O_NOFOLLOW);
    if (rfd < 0) fail(target, "open");
    struct stat st;
    if (fstat(rfd, &st) < 0) fail(target, "fstat");
    uint64_t file_size = (uint64_t)st.st_size;
    if (!S_ISREG(st.st_mode) || (file_size != expected_size && file_size != final_size)) {
        fprintf(stderr, "a7-cache-patch: %s: size mismatch (got %lld, expected %llu)\n",
                target, (long long)st.st_size, (unsigned long long)expected_size);
        return 1;
    }

    struct cd_info cd;
    int has_cd = (parse_dyld_cd(rfd, target, file_size, &cd) == 0);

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

    if (file_size == final_size && all_after) {
        char cdhex[CDHASH_LEN * 2 + 1] = "";
        if (has_cd) {
            uint8_t got[CDHASH_LEN];
            if (compute_cdhash(rfd, target, &cd, got) != 0) {
                fprintf(stderr, "a7-cache-patch: %s: failed to compute CodeDirectory hash\n", target);
                return 1;
            }
            format_hex(got, CDHASH_LEN, cdhex);
            if (has_expected_cdhash && memcmp(got, expected_cdhash, CDHASH_LEN) != 0) {
                fprintf(stderr, "a7-cache-patch: %s: cdhash mismatch (got %s, expected %s)\n",
                        target, cdhex, argv[2]);
                return 1;
            }
        } else if (v2 || has_expected_cdhash) {
            fprintf(stderr, "a7-cache-patch: %s: cannot verify cdhash without dyld CodeDirectory\n", target);
            return 1;
        }
        close(rfd);
        if (cdhex[0]) {
            printf("{\"status\":\"already_patched\",\"edits\":%u,\"cdhash\":\"%s\"}\n", count, cdhex);
        } else {
            printf("{\"status\":\"already_patched\",\"edits\":%u}\n", count);
        }
        return 0;
    }
    int v2_upgrade = 0;
    if (v2) {
        if (file_size == expected_size) {
            uint8_t got[CDHASH_LEN];
            if (!has_cd || compute_cdhash(rfd, target, &cd, got) != 0 ||
                memcmp(got, stock_cdhash, CDHASH_LEN) != 0 || !all_before) {
                fprintf(stderr, "a7-cache-patch: %s: stock cache mismatch\n", target);
                return 1;
            }
        } else if (has_cd && verify_touched_current_pages(rfd, target, &cd, edits, count) == 0) {
            v2_upgrade = 1;
        } else {
            fprintf(stderr, "a7-cache-patch: %s: stock cache mismatch\n", target);
            return 1;
        }
    } else if (!all_before) {
        if (!has_cd || verify_dyld_upgrade(rfd, target, &cd, edits, count) != 0) {
            fprintf(stderr, "a7-cache-patch: %s: unexpected bytes at edit %u offset 0x%llx\n",
                    target, first_bad, (unsigned long long)edits[first_bad].offset);
            close(rfd);
            return 1;
        }
    }
    close(rfd);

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
    if (v2) {
        pwrite_exact(wfd, staged, signature, sig_size, sig_offset);
        if (ftruncate(wfd, (off_t)final_size) < 0) fail(staged, "ftruncate");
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
    char cdhex[CDHASH_LEN * 2 + 1] = "";
    if (has_cd) {
        uint8_t got[CDHASH_LEN];
        if ((v2 && parse_dyld_cd(wfd, staged, final_size, &cd) != 0) ||
            (v2_upgrade && verify_all_pages(wfd, staged, &cd) != 0) ||
            compute_cdhash(wfd, staged, &cd, got) != 0) {
            close(wfd);
            unlink(staged);
            fprintf(stderr, "a7-cache-patch: %s: failed to compute patched CodeDirectory hash\n", staged);
            return 1;
        }
        format_hex(got, CDHASH_LEN, cdhex);
        if (has_expected_cdhash && memcmp(got, expected_cdhash, CDHASH_LEN) != 0) {
            close(wfd);
            unlink(staged);
            fprintf(stderr, "a7-cache-patch: %s: patched cdhash mismatch (got %s, expected %s)\n",
                    target, cdhex, argv[2]);
            return 1;
        }
    } else if (has_expected_cdhash) {
        close(wfd);
        unlink(staged);
        fprintf(stderr, "a7-cache-patch: %s: cannot verify cdhash without dyld CodeDirectory\n", target);
        return 1;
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

    if (cdhex[0]) {
        printf("{\"status\":\"patched\",\"edits\":%u,\"cdhash\":\"%s\"}\n", count, cdhex);
    } else {
        printf("{\"status\":\"patched\",\"edits\":%u}\n", count);
    }
    return 0;
}
