/* Reconstructed from Apple Inc., N51/16H88 controller block factories.
 * Backends are the selected iOS 13 AAP PreH8, DPB V1 and Dither H6.
 */
#include "MobileDisplayPipe.h"
#include "A7Profile.h"
#include "IOAV.h"
#include "NativeControllerObjects.h"
#include <IOKit/IOLib.h>
#include <libkern/c++/OSBoolean.h>

void N51MobileDisplayPipe::initializeControllerIOAV(IOService *provider)
{
    // Original internal-display notifications only advance KSF. N51 has no
    // KSF_version, so its native handler needs neither callback nor context.
    ioav=N51DisplayIOAV::create(provider);
    if (!ioav) IOLog("N51 display: IOAV internal display initialization failed\n");
}

bool N51MobileDisplayPipe::initializeControllerObjects(IOService *provider)
{
    auto *profile=N51A7Profile::shared();
    auto *timing=controller.timingBackend();
    if (timing->blockEnabled(11) || boot.forceBlocks[11]) dpb=profile->createInitializedDPB(provider,this);
    publishSubtitleCapacity();
    aap=profile->createInitializedAAP(provider);
    (void)setProperty("ALSSSupported",kOSBooleanFalse);
    (void)setProperty("SPLCSupported",kOSBooleanFalse);
    for (unsigned block=0;block<19;++block)
        if (boot.forceBlocks[block]) timing->forceBlock(block);
    if (controller.startColor(this)!=kIOReturnSuccess) return false;
    const auto &timings=controller.timings();
    if (timing->blockEnabled(8))
        dither=profile->createInitializedDither(provider,timings.width(),timings.height());
    gatherControllerBootSettings();
    return true;
}

void N51MobileDisplayPipe::registerAccess(bool enabled)
{
    N51H4DisplayPipe::registerAccess(enabled);
    if (dpb) n51_controller_block_access(dpb,enabled);
    if (aap) n51_controller_block_access(aap,enabled);
    if (dither) n51_controller_block_access(dither,enabled);
}

void N51MobileDisplayPipe::releaseControllerObjects()
{
    if (ioav) (void)static_cast<N51DisplayIOAV *>(ioav)->stop();
    OSObject *objects[]={contrastFunction,ioav,dither,dpb,aap};
    contrastFunction=nullptr;
    ioav=dither=dpb=aap=nullptr;
    for (auto *object:objects) if (object) object->release();
}
