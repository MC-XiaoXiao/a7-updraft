/* Read the daemon's activation state through the native iOS 13 client. */
#include <CoreFoundation/CoreFoundation.h>
#include <dlfcn.h>
#include <stdio.h>

int main(void)
{
    void *library = dlopen("/System/Library/PrivateFrameworks/MobileActivation.framework/MobileActivation", RTLD_NOW);
    if (!library) { fprintf(stderr, "%s\n", dlerror()); return 1; }
    CFStringRef (*getState)(void) = dlsym(library, "MAEGetActivationState");
    if (!getState) { fprintf(stderr, "%s\n", dlerror()); return 1; }
    CFStringRef state = getState();
    if (!state || CFGetTypeID(state) != CFStringGetTypeID()) {
        fprintf(stderr, "MobileActivation returned no activation state\n");
        return 1;
    }
    char value[128];
    if (!CFStringGetCString(state, value, sizeof(value), kCFStringEncodingUTF8)) return 1;
    puts(value);
    return 0;
}
