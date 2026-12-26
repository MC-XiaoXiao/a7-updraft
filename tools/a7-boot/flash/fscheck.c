/* Read-only post-install verification for A7 APFS filesystem deployment. */
#include <CommonCrypto/CommonDigest.h>
#include <dirent.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

static void quoted(const char *s) {
    putchar('"');
    for (; *s; s++) {
        unsigned char c = *s;
        if (c == '"' || c == '\\') {
            putchar('\\');
            putchar(c);
        } else if (c < 32) {
            printf("\\u%04x", c);
        } else {
            putchar(c);
        }
    }
    putchar('"');
}

static int entry(const char *path, int recursive, int hash) {
    struct stat s;
    if (lstat(path, &s)) {
        perror(path);
        return 1;
    }
    printf("{\"path\":");
    quoted(path);
    printf(",\"uid\":%u,\"gid\":%u,\"mode\":%u,\"size\":%lld",
           s.st_uid, s.st_gid, s.st_mode, (long long)s.st_size);
    if (S_ISLNK(s.st_mode)) {
        char b[4096];
        ssize_t n = readlink(path, b, sizeof(b) - 1);
        if (n < 0)
            return 1;
        b[n] = 0;
        printf(",\"link\":");
        quoted(b);
    }
    if (hash && S_ISREG(s.st_mode)) {
        FILE *f = fopen(path, "rb");
        if (!f) {
            perror(path);
            return 1;
        }
        CC_SHA256_CTX ctx;
        CC_SHA256_Init(&ctx);
        unsigned char data[65536], digest[CC_SHA256_DIGEST_LENGTH];
        size_t n;
        while ((n = fread(data, 1, sizeof(data), f)))
            CC_SHA256_Update(&ctx, data, (CC_LONG)n);
        if (ferror(f)) {
            fclose(f);
            return 1;
        }
        fclose(f);
        CC_SHA256_Final(digest, &ctx);
        printf(",\"sha256\":\"");
        for (unsigned i = 0; i < sizeof(digest); i++)
            printf("%02x", digest[i]);
        putchar('"');
    }
    puts("}");
    if (recursive && S_ISDIR(s.st_mode)) {
        DIR *d = opendir(path);
        if (!d) {
            perror(path);
            return 1;
        }
        struct dirent *e;
        while ((e = readdir(d))) {
            if (!strcmp(e->d_name, ".") || !strcmp(e->d_name, ".."))
                continue;
            char b[8192];
            int n = snprintf(b, sizeof(b), "%s/%s", path, e->d_name);
            if (n < 0 || n >= (int)sizeof(b) || entry(b, 1, 0)) {
                closedir(d);
                return 1;
            }
        }
        closedir(d);
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc == 2 && !strcmp(argv[1], "digest-stdin")) {
        char p[8192];
        while (fgets(p, sizeof(p), stdin)) {
            p[strcspn(p, "\n")] = 0;
            if (entry(p, 0, 1))
                return 1;
        }
        return 0;
    }
    if (argc < 3) {
        fprintf(stderr, "usage: fscheck space|tree|digest PATH...\n");
        return 2;
    }
    for (int i = 2; i < argc; i++) {
        if (!strcmp(argv[1], "space")) {
            struct statfs s;
            if (statfs(argv[i], &s)) {
                perror(argv[i]);
                return 1;
            }
            printf("{\"path\":");
            quoted(argv[i]);
            printf(",\"block_size\":%u,\"blocks\":%llu,\"free_blocks\":%llu,\"available_blocks\":%llu}\n",
                   s.f_bsize, (unsigned long long)s.f_blocks,
                   (unsigned long long)s.f_bfree, (unsigned long long)s.f_bavail);
        } else if (entry(argv[i], !strcmp(argv[1], "tree"), !strcmp(argv[1], "digest"))) {
            return 1;
        }
    }
    return 0;
}
