// Apple Inc. N51 / 16H88 implementation rebuilt against the iOS 13 memory-descriptor ABI.
#include "AppleBCMWLANChipImage.h"
#include <IOKit/IOLib.h>

extern "C" void n51_wifi_chip_log(OSObject *, const char *, ...)
    __asm__("_n51_wifi_user_native_fffffff005f568b8");

OSDefineMetaClassAndStructors(AppleBCMWLANChipImage, OSObject)

static bool logEnabled(OSObject *logger)
{
    const auto *policy = *reinterpret_cast<const UInt8 *const *>(reinterpret_cast<const UInt8 *>(logger) + 312);
    return *reinterpret_cast<const SInt32 *>(policy + 8) >= 1;
}

bool AppleBCMWLANChipImage::initializeRanges14(
    UInt64 capacity, UInt64 firmwareOffset, UInt64 firmwareLength,
    UInt64 provisionOffset, UInt64 provisionLength, UInt64 nvramOffset, UInt64 nvramLength,
    UInt64 regOffset, UInt64 regLength, UInt64 txcapOffset, UInt64 txcapLength,
    OSObject *newLogger, UInt64 alignment)
{
    if (!OSObject::init())
        return false;
    logger = newLogger;
    if (!logger) {
        IOLog("%s::%s(): Unable to get debug logger\n", getMetaClass()->getClassName(), "initWithRange");
        return false;
    }
    logger->retain();
    if (nvramOffset < provisionOffset + provisionLength || provisionOffset < firmwareOffset + firmwareLength
        || txcapOffset + txcapLength > capacity || (regOffset < nvramOffset + nvramLength && regLength)
        || (txcapOffset < regOffset + regLength && txcapLength)) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d: the ranges are wrong, image size %lld, fw %lld:%lld, provision %lld:%lld, nvram %lld:%lld reg %lld:%lld txcap %lld:%lld\n",
                              "initWithRange", 95, capacity, firmwareOffset, firmwareLength,
                              provisionOffset, provisionLength, nvramOffset, nvramLength,
                              regOffset, regLength, txcapOffset, txcapLength);
        return false;
    }
    ranges = {{firmwareOffset, firmwareLength}, {provisionOffset, provisionLength},
              {nvramOffset, nvramLength}, {regOffset, regLength}, {txcapOffset, txcapLength}};
    image = IOBufferMemoryDescriptor::inTaskWithOptions(kernel_task, 3, capacity, alignment);
    if (!image) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d: Failed to create fImage\n", "initWithRange", 107);
        return false;
    }
    imageStatus = 0;
    return true;
}

AppleBCMWLANChipImage *AppleBCMWLANChipImage::create(UInt64 capacity, const LegacyImageRanges *layout,
                                                   OSObject *logger, UInt64 alignment)
{
    auto *object = new AppleBCMWLANChipImage;
    if (object && !object->initializeRanges14(capacity, layout->firmware.offset, layout->firmware.length,
                                             layout->provisioning.offset, layout->provisioning.length,
                                             layout->nvram.offset, layout->nvram.length,
                                             layout->regulatory.offset, layout->regulatory.length,
                                             layout->txcap.offset, layout->txcap.length, logger, alignment)) {
        object->release();
        return nullptr;
    }
    return object;
}

void AppleBCMWLANChipImage::free()
{
    if (regulatoryMap) regulatoryMap->release();
    regulatoryMap = nullptr;
    if (nvramMap) nvramMap->release();
    nvramMap = nullptr;
    if (firmwareMap) firmwareMap->release();
    firmwareMap = nullptr;
    if (image) image->release();
    image = nullptr;
    if (logger) logger->release();
    logger = nullptr;
    // The original free method leaves txcapMap untouched.
    OSObject::free();
}

IOReturn AppleBCMWLANChipImage::prepareMapping(task_t task, LegacyImageMap *output)
{
    firmwareMap = image->createMappingInTask(task, 0, 1, ranges.firmware.offset, ranges.firmware.length);
    if (!firmwareMap) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d: Failed to create fFirmwareMap\n", "prepareMapping", 152);
        return kIOReturnVMError;
    }
    output->words[0] = firmwareMap->getAddress();
    output->words[1] = firmwareMap->getLength();
    nvramMap = image->createMappingInTask(task, 0, 1, ranges.nvram.offset, ranges.nvram.length);
    if (!nvramMap) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d: Failed to create fNVRAMMap\n", "prepareMapping", 161);
        return kIOReturnVMError;
    }
    output->words[3] = nvramMap->getAddress();
    output->words[4] = nvramMap->getLength();
    if (ranges.regulatory.length) {
        regulatoryMap = image->createMappingInTask(task, 0, 1, ranges.regulatory.offset, ranges.regulatory.length);
        if (!regulatoryMap) {
            if (logEnabled(logger))
                n51_wifi_chip_log(logger, "%s@%d: Failed to create fRegTable\n", "prepareMapping", 171);
            return kIOReturnVMError;
        }
        output->words[5] = regulatoryMap->getAddress();
        output->words[6] = regulatoryMap->getLength();
    }
    if (!ranges.txcap.length)
        return kIOReturnSuccess;
    txcapMap = image->createMappingInTask(task, 0, 1, ranges.txcap.offset, ranges.txcap.length);
    if (!txcapMap) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d: Failed to create fRegTable\n", "prepareMapping", 182);
        return kIOReturnVMError;
    }
    output->words[8] = txcapMap->getAddress();
    output->words[9] = txcapMap->getLength();
    return kIOReturnSuccess;
}

IOReturn AppleBCMWLANChipImage::completeMapping(const LegacyImageMap *input)
{
    if (nvramMap) { nvramMap->release(); nvramMap = nullptr; }
    if (firmwareMap) { firmwareMap->release(); firmwareMap = nullptr; }
    if (regulatoryMap) { regulatoryMap->release(); regulatoryMap = nullptr; }
    if (txcapMap) { txcapMap->release(); txcapMap = nullptr; }
    if (ranges.nvram.length > input->words[4])
        ranges.nvram.length = input->words[4];
    else if (ranges.nvram.length < input->words[4]) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d:user space set NVRAM file too big %lld, expected %lld\n",
                              "completeMapping", 233, input->words[4], ranges.nvram.length);
        return kIOReturnBadArgument;
    }
    if (ranges.firmware.length < input->words[1]) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d:user space set Firmware file too big %lld, expected %lld\n",
                              "completeMapping", 243, input->words[1], ranges.firmware.length);
        return kIOReturnBadArgument;
    }
    if (ranges.regulatory.length < input->words[6]) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d:user space set Reg file too big %lld, expected %lld\n",
                              "completeMapping", 251, input->words[6], ranges.regulatory.length);
        return kIOReturnBadArgument;
    }
    if (ranges.txcap.length < input->words[9]) {
        if (logEnabled(logger))
            n51_wifi_chip_log(logger, "%s@%d:user space set TxCap Table too big %lld, expected %lld\n",
                              "completeMapping", 259, input->words[9], ranges.txcap.length);
        return kIOReturnBadArgument;
    }
    return kIOReturnSuccess;
}

IOReturn AppleBCMWLANChipImage::invoke(OSObject *owner, Action action)
{
    return action(owner, image, &ranges);
}

extern "C" {
AppleBCMWLANChipImage *n51_create_chip_image(UInt64 capacity, const LegacyImageRanges *ranges,
                                           OSObject *logger, UInt64 alignment)
    __asm__("_n51_wifi_core_code_fffffff00806e5b8");
AppleBCMWLANChipImage *n51_create_chip_image(UInt64 capacity, const LegacyImageRanges *ranges,
                                           OSObject *logger, UInt64 alignment)
{ return AppleBCMWLANChipImage::create(capacity, ranges, logger, alignment); }
IOReturn n51_prepare_image_mapping(AppleBCMWLANChipImage *object, task_t task, LegacyImageMap *output)
    __asm__("_n51_wifi_core_code_fffffff00806e688");
IOReturn n51_prepare_image_mapping(AppleBCMWLANChipImage *object, task_t task, LegacyImageMap *output)
{ return object->prepareMapping(task, output); }
IOReturn n51_complete_image_mapping(AppleBCMWLANChipImage *object, const LegacyImageMap *input)
    __asm__("_n51_wifi_core_code_fffffff00806e8bc");
IOReturn n51_complete_image_mapping(AppleBCMWLANChipImage *object, const LegacyImageMap *input)
{ return object->completeMapping(input); }
IOReturn n51_invoke_chip_image(AppleBCMWLANChipImage *object, OSObject *owner, AppleBCMWLANChipImage::Action action)
    __asm__("_n51_wifi_core_code_fffffff00806ea8c");
IOReturn n51_invoke_chip_image(AppleBCMWLANChipImage *object, OSObject *owner, AppleBCMWLANChipImage::Action action)
{ return object->invoke(owner, action); }
IOReturn n51_inspect_chip_image(AppleBCMWLANChipImage *object, OSObject *owner, AppleBCMWLANChipImage::Action action)
    __asm__("_n51_wifi_core_code_fffffff00806eaa4");
IOReturn n51_inspect_chip_image(AppleBCMWLANChipImage *object, OSObject *owner, AppleBCMWLANChipImage::Action action)
{ return object->invoke(owner, action); }
}
