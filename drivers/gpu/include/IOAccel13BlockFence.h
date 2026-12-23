#ifndef A7_GPU_IOACCEL13_BLOCK_FENCE_H
#define A7_GPU_IOACCEL13_BLOCK_FENCE_H
#include <libkern/c++/OSObject.h>
#include <IOKit/IOTypes.h>
#include <IOKit/IOUserClient.h>
class IOGraphicsAccelerator2;
class IOAccelSubmitter2;

/* Retained family notification endpoint, including native async-reference
 * retention/release. Shared240 and native block fences consume this object.
 */
class IOAccelBlockFencePort2 : public OSObject {
    OSDeclareDefaultStructors(IOAccelBlockFencePort2)
    io_user_reference_t reference[8];
public:
    void free() override;
    virtual bool initAsyncReference(const io_user_reference_t *);
};
static_assert(sizeof(IOAccelBlockFencePort2)==80,"native13 block-fence async port");

class IOAccelEventFence : public OSObject {
    OSDeclareAbstractStructors(IOAccelEventFence)
    UInt64 nativeState[23];
protected:
    IOGraphicsAccelerator2 *fenceAccelerator() const {
        return *reinterpret_cast<IOGraphicsAccelerator2 *const *>(reinterpret_cast<const UInt8 *>(this)+16);
    }
public:
    void free() override;
    virtual bool initEventFence(IOGraphicsAccelerator2 *, IOAccelSubmitter2 *);
    virtual void fencePassed() = 0;
};
static_assert(sizeof(IOAccelEventFence)==200,"native13 event fence prefix");

class IOAccelBlockFence : public IOAccelEventFence {
    OSDeclareAbstractStructors(IOAccelBlockFence)
    UInt64 nativeState[5];
public:
    void free() override;
    void fencePassed() override;
    virtual bool initBlockFence(IOGraphicsAccelerator2 *, IOAccelSubmitter2 *, OSObject *, UInt64, UInt64);
    virtual void getTimeStamps(UInt64 *, UInt64 *);
};
static_assert(sizeof(IOAccelBlockFence)==240,"native13 block fence prefix and19 slots");
#endif
