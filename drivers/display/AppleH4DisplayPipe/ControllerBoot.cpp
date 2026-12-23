/* Reconstructed from Apple Inc., N51/16H88 setDefaultValues/checkBootArgs
 * and gatherIBootSettingsFromBlocksRegisters. KSF/ALSS/SPLC are absent on N51.
 */
#include "MobileDisplayPipe.h"
#include "NativeControllerObjects.h"
#include "ColorDriver.h"
#include <pexpert/pexpert.h>
#include <sys/systm.h>

void N51MobileDisplayPipe::readControllerPanelDepth(IOService *provider)
{
    boot.panelDepth=3;
    UInt32 depth;
    if (N51Display::word(provider,"display-panel-bit-depth",depth)) {
        switch (depth) {
        case 6: boot.panelDepth=4;break;
        case 8: boot.panelDepth=3;break;
        case 10:boot.panelDepth=2;break;
        case 12:boot.panelDepth=1;break;
        case 14:boot.panelDepth=0;break;
        default:panic("N51 display: unexpected panel bit depth %u",depth);
        }
    }
}

void N51MobileDisplayPipe::readControllerBootArguments()
{
    boot.panicOnDiscrepancy=true;
    UInt32 value;
    if (PE_parse_boot_argn("iomfb_panic_on_iboot_discrepancy",&value,sizeof(value)))
        boot.panicOnDiscrepancy=value!=0;
    static const char *const arguments[]={
        "iomfb_force_block_AppleDisplayPipe","iomfb_force_block_AppleDisplayBackEnd0",
        "iomfb_force_block_CLCD","iomfb_force_block_InlineScaler",
        "iomfb_force_block_MobileImageEnhancement","iomfb_force_block_SamsungScaler",
        "iomfb_force_block_AmbientAdaptivePixel","iomfb_force_block_Cropper",
        "iomfb_force_block_Dither","iomfb_force_block_WhitePointCorrection",
        "iomfb_force_block_PanelResponseCorrection","iomfb_force_block_DynamicPixelBacklight",
        "iomfb_force_block_AppleParameterBuffer","iomfb_force_block_ADBE0ColorManager",
        "iomfb_force_block_AmbientLightSensorStatistics","iomfb_force_block_SubPixelLayoutCompensation",
        "iomfb_force_block_ADBEVftgDown","iomfb_force_block_ADP_PIODMA","iomfb_force_block_TconESD"};
    for (unsigned block=0;block<19;++block)
        if (PE_parse_boot_argn(arguments[block],&value,sizeof(value))) boot.forceBlocks[block]=value!=0;
}

void N51MobileDisplayPipe::gatherControllerBootSettings()
{
    auto *timing=controller.timingBackend();
    for (unsigned block=0;block<19;++block) {
        // A7 has no cropper; the original profile feature for block 7 is false.
        if (block==7 || !timing->blockEnabled(block)) continue;
        OSObject *driver=nullptr;
        switch (block) {
        case 1: driver=timing;break;
        case 6: driver=aap;break;
        case 8: driver=dither;break;
        case 11:driver=dpb;break;
        case 13: {
            auto *color=controller.colorBackend();
            if (color && color->supportsColorManager()) driver=color;
            break;
        }
        }
        if (!driver) {
            if (boot.panicOnDiscrepancy)
                panic("N51 display: block %u is unbypassed but has no driver; iomfb_panic_on_iboot_discrepancy=0 disables this panic",block);
            IOLog("N51 display: block %u is unbypassed but has no driver\n",block);
            continue;
        }
        if (block==8) {
            boot.ditherMatchesPanel=n51_controller_dither_depth(driver)==boot.panelDepth;
            if (!boot.ditherMatchesPanel) IOLog("N51 display: iBoot dither does not match panel depth %u\n",boot.panelDepth);
        } else if (block==11) {
            boot.dpbPWM=n51_controller_dpb_pwm(driver);
            boot.dpbGamma=n51_controller_dpb_gamma_enabled(
                reinterpret_cast<UInt8 *>(driver)+N51ControllerObjectsABI::DPB_gamma_interface_field);
        }
    }
}
