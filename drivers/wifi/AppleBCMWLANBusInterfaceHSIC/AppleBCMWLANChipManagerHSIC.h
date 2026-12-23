#pragma once

#include "../AppleBCMWLANCoreLegacy/AppleBCMWLANChipManager.h"

class AppleBCMWLANChipManagerHSIC : public AppleBCMWLANChipManager {
    OSDeclareAbstractStructors(AppleBCMWLANChipManagerHSIC)

public:
    void free() override;
    virtual UInt32 indexedAddress18(SInt32 index) = 0;
    virtual UInt32 identifier19() = 0;
    virtual bool initializeHsic20(const LegacyBusLoggerPrefix *bus);
};

#define N51_DECLARE_HSIC_CHIP_MODEL(model, ...) \
class AppleBCMWLANChipManagerHSIC##model : public AppleBCMWLANChipManagerHSIC { \
    OSDeclareDefaultStructors(AppleBCMWLANChipManagerHSIC##model) \
public: \
    static AppleBCMWLANChipManagerHSIC##model *create(const LegacyBusLoggerPrefix *bus); \
    UInt32 value14() override; \
    __VA_ARGS__ \
    const char *className16() override; \
    UInt32 indexedAddress18(SInt32 index) override; \
    UInt32 identifier19() override; \
}; \
static_assert(sizeof(AppleBCMWLANChipManagerHSIC##model) == 24, "Original HSIC chip-manager layout")

N51_DECLARE_HSIC_CHIP_MODEL(4330, );
N51_DECLARE_HSIC_CHIP_MODEL(4334, );
N51_DECLARE_HSIC_CHIP_MODEL(43342, UInt32 value15() override;);
N51_DECLARE_HSIC_CHIP_MODEL(4324, UInt32 value15() override;);
#undef N51_DECLARE_HSIC_CHIP_MODEL
