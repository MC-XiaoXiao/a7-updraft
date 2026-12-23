#include <dlfcn.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <unistd.h>

int main(int argc, char **argv)
{
    setbuf(stdout, NULL);
    if (argc == 2 && !strcmp(argv[1], "--sync")) {
        sync();
        puts("FILESYSTEM_SYNCED");
        return 0;
    }
    int frontend = 0, sandbox = 0;
    const char *path = NULL;
    for (int i = 1; i < argc; ++i) {
        if (!strcmp(argv[i], "--frontend")) frontend = 1;
        else if (!strcmp(argv[i], "--sandbox")) sandbox = 1;
        else if (argv[i][0] == '-' || path) {
            path = NULL;
            break;
        } else path = argv[i];
    }
    if (!path) {
        fprintf(stderr, "usage: %s [--frontend] [--sandbox] COMPILER_LIBRARY | --sync\n", argv[0]);
        return 2;
    }
    if (sandbox) {
        void *seatbelt = dlopen("/usr/lib/system/libsystem_sandbox.dylib", RTLD_NOW | RTLD_LOCAL);
        int (*initialize)(const char *, uint64_t, char **) = seatbelt ?
            (int (*)(const char *, uint64_t, char **))dlsym(seatbelt, "sandbox_init") : NULL;
        if (!initialize) {
            fprintf(stderr, "sandbox_init unavailable: %s\n", dlerror());
            return 1;
        }
        char *error = NULL;
        int rc = initialize("MTLCompilerService", 1, &error);
        printf("SANDBOX_INIT_RC=%d\n", rc);
        if (rc) {
            fprintf(stderr, "sandbox_init: %s\n", error ? error : "unknown error");
            return 1;
        }
    }
    printf("DLOPEN_PATH=%s\n", path);
    void *library = dlopen(path, RTLD_NOW | RTLD_LOCAL);
    if (!library) {
        fprintf(stderr, "dlopen: %s\n", dlerror());
        return 1;
    }
    const char *backend_names[] = {"MTLCompilerCreate", "MTLCompilerDelete",
        "MTLCompilerBuildRequestWithOptions", "MTLCompilerReleaseReply"};
    const char *frontend_names[] = {"MTLCodeGenServiceCreate", "MTLCodeGenServiceDestroy",
        "MTLCodeGenServiceBuildRequest", "MTLCodeGenServiceSetPluginPath"};
    const char **names = frontend ? frontend_names : backend_names;
    for (unsigned i = 0; i < 4; ++i) {
        void *symbol = dlsym(library, names[i]);
        if (!symbol) {
            fprintf(stderr, "%s: %s\n", names[i], dlerror());
            return 1;
        }
        printf("%s=%p\n", names[i], symbol);
    }
    puts(frontend ? "NATIVE_FRONTEND_LOADED" : "A7_COMPILER_LOADED");
    return 0;
}
