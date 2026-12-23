#ifndef A7_GPU_TIME_STAMP_QUEUE_H
#define A7_GPU_TIME_STAMP_QUEUE_H
#include <libkern/c++/OSObject.h>
#include <IOKit/IOTypes.h>
class AGXG3FirmwareChannelStorage;

/* Normal13 resource-manager lifetime with the common A7/13 twelve-byte GPU
 * record. The enclosing firmware service owns/serializes the borrowed pool
 * and keeps it alive until hardware users stop and this object is released.
 */
class AGXG3TimeStampQueue : public OSObject {
    OSDeclareDefaultStructors(AGXG3TimeStampQueue)
    AGXG3FirmwareChannelStorage *storage;
    UInt32 element;
    UInt32 reserved28;
    UInt32 *cpu;
    UInt64 gpu;
    UInt32 mode;
    bool force_address_bit31;
public:
    using OSObject::init;
    static AGXG3TimeStampQueue *withStorage(AGXG3FirmwareChannelStorage *, bool forceAddressBit31);
    void free() override;
    virtual bool init(AGXG3FirmwareChannelStorage *, bool forceAddressBit31);
    virtual void setMode(UInt32 enabled);
    virtual UInt32 reset();
    UInt64 gpuAddress() const { return gpu; }
};
static_assert(sizeof(AGXG3TimeStampQueue) == 56, "source13 timestamp queue and borrowed storage");
#endif
