/* Typed views of the original encoder's private work records. */
#ifndef A7_VXE_RESTORED_TYPES_H
#define A7_VXE_RESTORED_TYPES_H
#include "AppleVXE380.h"
class H264IOSurfaceBuf;

template <typename T> inline T &VXEField(void *object, UInt32 offset) {
    return *reinterpret_cast<T *>(static_cast<UInt8 *>(object) + offset);
}
template <typename T> inline const T &VXEField(const void *object, UInt32 offset) {
    return *reinterpret_cast<const T *>(static_cast<const UInt8 *>(object) + offset);
}

struct VXE380MemoryInfo {
    H264IOSurfaceBuf *buffer;
    UInt64 physical;
    UInt64 virtualAddress;
    UInt32 gartOffset;
    UInt32 reserved28;
    UInt64 length;
};
static_assert(sizeof(VXE380MemoryInfo) == 40, "Donor memory-info layout");

struct VXE380SecurityPacket {
    void *client;
    UInt32 clientID;
    UInt32 frameID;
    UInt32 types;
    UInt32 sequence;
    UInt8 locked;
    UInt8 reserved25[7];
};
static_assert(sizeof(VXE380SecurityPacket) == 32, "Donor security queue entry");

class VXE380SecurityCheck {
public:
    IOLock *lock;
    UInt32 mask;
    UInt32 capacity;
    UInt32 debugFlags;
    UInt32 packetCount;
    UInt32 start;
    UInt32 end;
    VXE380SecurityPacket *queue;
    UInt32 extraPacketCount;
    UInt32 extraStart;
    UInt32 extraEnd;
    UInt32 reserved52;
    VXE380SecurityPacket *extraQueue;
    void *clients[4];
    UInt32 clientIDs[4];
    UInt32 clientCount;
    UInt32 reserved116;
    explicit VXE380SecurityCheck(UInt32);
    ~VXE380SecurityCheck();
    static void *operator new(size_t);
    static void operator delete(void *);
    IOReturn addClient(const void *, UInt32);
    IOReturn removeClient(const void *, UInt32);
    bool checkClient(const void *, UInt32, const char *, bool);
    bool isRegistered(const void *, UInt32, const char *, bool);
    UInt32 packetsOfType(UInt32);
    void verifyQueue(const char *);
    void dumpQueue(const char *);
    UInt32 enqueueExtra(const void *, UInt32 clientID, UInt32 counter, UInt32 passengers, UInt32 priority);
    void peek(void **client, UInt32 *clientID, UInt32 *frameID, UInt32 *type);
    UInt32 enqueuePacket(const void *, UInt32 clientID, UInt32 counter, UInt32 passengers, UInt32 priority);
    void dequeuePacket(void **client, UInt32 *clientID, UInt32 *frameID, UInt32 *type);
    IOReturn changeEverybodysPriority(const void *, UInt32 clientID, UInt32 priority);
};
static_assert(sizeof(VXE380SecurityCheck) == 120, "Donor security manager");
void VXESnapshotDPB(void *dpb, void *snapshot, UInt32 frameNumber, const char *reason);
struct VXE380FrameQueue {
    H264IOSurfaceBuf *buffer;
    UInt32 capacity;
    UInt32 reserved12;
    UInt64 base;
    VXE380FrameQueue();
    ~VXE380FrameQueue();
    static void *operator new(size_t);
    static void operator delete(void *);
    IOReturn mapSurface(IOSurface *, IOSurfaceRoot *, IOService *, IOCommandGate *, UInt32 flags);
};
static_assert(sizeof(VXE380FrameQueue) == 24, "Donor frame queue");
void *VXEFrameAt(void *, UInt32 counter);
#endif
