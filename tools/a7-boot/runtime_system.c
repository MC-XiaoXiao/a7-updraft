/* Runtime directory mounts using XNU's native bindfs ABI. */
#include <sys/mount.h>
#include <stdio.h>
#include <string.h>

int main(int argc, char **argv)
{
    int result;
    if (argc == 2 && strcmp(argv[1], "status") == 0) {
        struct statfs *mounts;
        int count = getmntinfo(&mounts, MNT_NOWAIT);
        for (int i = 0; i < count; ++i)
            printf("%s on %s (%s, flags=0x%x)\n", mounts[i].f_mntfromname,
                   mounts[i].f_mntonname, mounts[i].f_fstypename, mounts[i].f_flags);
        return 0;
    }
    if (argc == 4 && (strcmp(argv[1], "mount") == 0 || strcmp(argv[1], "replace") == 0)) {
        if (strcmp(argv[1], "replace") == 0) {
            struct statfs current;
            if (statfs(argv[3], &current)) {
                perror("statfs");
                return 1;
            }
            if (strcmp(current.f_fstypename, "bindfs") == 0 &&
                strcmp(current.f_mntonname, argv[3]) == 0 && unmount(argv[3], 0)) {
                perror("unmount");
                return 1;
            }
        }
        /* bindfs_mount copies a pathname directly, not a pointer structure. */
        result = mount("bindfs", argv[3], MNT_RDONLY, argv[2]);
    } else if (argc == 3 && strcmp(argv[1], "unmount") == 0) {
        result = unmount(argv[2], 0);
    } else {
        fprintf(stderr, "usage: a7-system status | mount|replace SOURCE TARGET | unmount TARGET\n");
        return 2;
    }
    if (result) {
        perror(argv[1]);
        return 1;
    }
    return 0;
}
