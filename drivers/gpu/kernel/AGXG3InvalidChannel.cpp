/* A7 invalid-channel876c3a8/876c6a0 on the retained13 FIFO ABI. */
#include "AGXG3InvalidChannel.h"
#include "AGXG3B0Accelerator.h"
#include "AGXG3ServiceRuntime.h"
#include <kern/debug.h>

OSDefineMetaClassAndStructors(AGXG3InvalidChannel, IOAccelFIFOChannel2)

bool AGXG3InvalidChannel::init(AGXG3B0Accelerator *owner, AGXG3ServiceRuntime *service)
{
    runtime = service;
    return initFIFO(owner, 127, 1, 144, 144);
}

void AGXG3InvalidChannel::restart() { runtime->restartForHardwareError(this, nullptr); }

void AGXG3InvalidChannel::submitHardwareWork(IOAccelCommandDescriptor13 *)
{
    panic("AGXInvalidChannel::submitBuffer not implemented");
}

void AGXG3InvalidChannel::resetHardwareAndReplay()
{
    panic("AGXInvalidChannel::resetHardwareAndReplay not implemented");
}

const char *AGXG3InvalidChannel::hardwareDiagnosis(UInt32 *)
{
    panic("AGXInvalidChannel::getHardwareDiagnosisReport not implemented");
}
