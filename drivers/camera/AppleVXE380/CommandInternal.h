#ifndef A7_VXE_COMMAND_INTERNAL_H
#define A7_VXE_COMMAND_INTERNAL_H
#include "RestoredTypes.h"
void VXE380LowCommand(AppleVXE380Driver *, void *context, UInt32 command, UInt32 *sync, const VXE380MemoryInfo *);
void VXE380HighCommand(AppleVXE380Driver *, void *context, UInt32 command, UInt32 *sync, const void *data, UInt32 size);
IOReturn VXE380SetupFirmware(AppleVXE380Driver *, void *context, UInt32 method);
IOReturn VXE380LoadContext(AppleVXE380Driver *, void *context, UInt32 multipass);
IOReturn VXE380StoreContext(AppleVXE380Driver *, void *context);
IOReturn VXE380EndOfStream(AppleVXE380Driver *, void *context, UInt32 frame);
IOReturn VXE380FlushStream(AppleVXE380Driver *, void *context, UInt32 frame);
IOReturn VXE380WaitForResults(AppleVXE380Driver *, void *client, void *frame);
#endif
