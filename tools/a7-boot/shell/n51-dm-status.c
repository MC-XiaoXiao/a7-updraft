/* Read the native DataMigration service's current phase (17H35 ABI).
 */
#include <CoreFoundation/CoreFoundation.h>
#include <dlfcn.h>
#include <stdio.h>
int main(void)
{
    void *library = dlopen("/System/Library/PrivateFrameworks/DataMigration.framework/DataMigration", RTLD_NOW);
    if (!library) { fprintf(stderr, "%s\n", dlerror()); return 1; }
    CFStringRef (*copyPhase)(void) = dlsym(library, "DMCopyMigrationPhaseDescription");
    if (!copyPhase) { fprintf(stderr, "%s\n", dlerror()); return 1; }
    CFStringRef phase = copyPhase();
    if (phase) { CFShow(phase); CFRelease(phase); }
    else puts("DataMigration returned no current phase");
    dlclose(library);
    return 0;
}
