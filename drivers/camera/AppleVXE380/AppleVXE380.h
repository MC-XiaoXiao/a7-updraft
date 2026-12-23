/* AppleVXE380 445.6.0 interface recovered from the N51 16H88 binary.
 * Source restoration for the 17H35 IOKit ABI. See local/camera/vxe/Report.md.
 */
#ifndef A7_APPLEVXE380_H
#define A7_APPLEVXE380_H
#include <IOKit/IOService.h>
#include <IOKit/IOUserClient.h>
#include <IOKit/IOCommandGate.h>
#include <IOKit/IOWorkLoop.h>
#include <IOKit/IOFilterInterruptEventSource.h>
#include <IOKit/IOTimerEventSource.h>
#include <IOKit/IOLocks.h>
#include <IOKit/IOMemoryDescriptor.h>
#include <IOKit/IOBufferMemoryDescriptor.h>
#include <IOKit/IODMACommand.h>
#include <IOKit/IORangeAllocator.h>

class IOSurface;
class IOSurfaceRoot;
class AppleARMIODevice;
class AppleVXE380UserClient;
struct VXE380MemoryInfo;

struct VXE380DeviceInfo {
    volatile UInt32 *registers;
    UInt32 deviceType;
    UInt32 deviceTypeOverride;
    UInt32 hardwareConfig2;
    UInt32 hardwareConfig3;
    UInt32 coreRevision;
    UInt32 hardwareConfig;
    UInt32 pipelineCount;
    bool preH6;
    UInt8 reserved[3];
    UInt32 getDeviceType(bool powered, bool clocked);
};
static_assert(sizeof(VXE380DeviceInfo) == 40, "Donor hardware-info layout");

class VXE380MMUManager {
public:
    IOBufferMemoryDescriptor *directoryDescriptor;
    UInt32 *directory;
    IOPhysicalAddress64 directoryPhysical;
    IOBufferMemoryDescriptor *pageDescriptor;
    UInt32 *pages;
    UInt64 pageCount;
    IORangeAllocator *rangeAllocator;
    IODMACommand *dmaCommand;
    bool extendedMMU;
    UInt8 reserved65[7];
    volatile UInt32 *registers;
    UInt32 coreRevision;
    UInt32 hardwareConfig;
    UInt32 mmuType;
    UInt32 physicalShift;
    VXE380MMUManager();
    bool initialize(volatile UInt32 *);
    void release();
    bool checkAllMappingsReleased(UInt32 *);
    UInt64 getDirectoryAddress();
    IOReturn addMemoryDescToGart(IOMemoryDescriptor *, UInt32 *offset, UInt32 flags);
    bool mapMemoryDescriptor(IOMemoryDescriptor *, UInt64 offset);
    void removeMemoryDescFromGart(UInt32 offset, UInt64 length, UInt32 flags);
    void unmapMemoryDescriptor(UInt64 length, UInt32 offset);
};
static_assert(sizeof(VXE380MMUManager) == 96, "Donor MMU layout");

struct VXE380DriverState {
    IOService *provider;                         // 136
    IOCommandGate *commandGate;                  // 144
    IOWorkLoop *workLoop;                        // 152
    AppleARMIODevice *powerProvider;             // 160
    IOMemoryMap *registerMap;                    // 168
    volatile UInt32 *registers;                  // 176
    IOSurfaceRoot *surfaceRoot;                  // 184
    IOLock *lock;                                // 192
    UInt8 reserved200;
    bool powered;
    bool clocked;
    UInt8 reserved203;
    UInt32 clockRate;                            // 204
    IOFilterInterruptEventSource *interrupt;     // 208
    IOTimerEventSource *timer;                   // 216
    UInt8 started;                              // 224
    UInt8 reserved225[7];
    VXE380MMUManager *mmu;                       // 232
    UInt32 debugFlags;                          // 240
    UInt32 reserved244;
    bool supportsH4;                            // 248
    bool automaticPower;                        // 249
    UInt8 reserved250[6];
    VXE380DeviceInfo *deviceInfo;                // 256
    bool supportsH5;                            // 264
    UInt8 reserved265[3];
    UInt32 clockMode;                           // 268
    UInt32 highSpeedClockCount;                 // 272
    UInt32 schedulingLimit;                     // 276
    bool limitedThroughput;                     // 280
    UInt8 schedulingFlags[2];                   // 281
    UInt8 reserved283[5];
    UInt64 clients;                             // 288
    UInt32 pending;                             // 296
    UInt8 reserved300[20];
    UInt16 reserved320;
    UInt8 reserved322[326];
    UInt32 firmwareOffsets[4];                  // 648
    UInt8 retainedState664[18672 - 664];
};
static_assert(sizeof(VXE380DriverState) == 18672 - 136, "Donor driver state");
static_assert(__builtin_offsetof(VXE380DriverState, provider) == 0, "Donor provider offset");
static_assert(__builtin_offsetof(VXE380DriverState, powered) == 201 - 136, "Donor power byte");
static_assert(__builtin_offsetof(VXE380DriverState, clockRate) == 204 - 136, "Donor clock rate");
static_assert(__builtin_offsetof(VXE380DriverState, mmu) == 232 - 136, "Donor MMU pointer");
static_assert(__builtin_offsetof(VXE380DriverState, debugFlags) == 240 - 136, "Donor debug flags");
static_assert(__builtin_offsetof(VXE380DriverState, deviceInfo) == 256 - 136, "Donor hardware info");
static_assert(__builtin_offsetof(VXE380DriverState, clients) == 288 - 136, "Donor client list");
static_assert(__builtin_offsetof(VXE380DriverState, firmwareOffsets) == 648 - 136, "Donor firmware offsets");

class AppleVXE380Driver : public IOService {
    OSDeclareDefaultStructors(AppleVXE380Driver)
    friend class AppleVXE380UserClient;
    VXE380DriverState state;
public:
    bool init(OSDictionary *) override;
    void free() override;
    IOService *probe(IOService *, SInt32 *) override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    IOReturn newUserClient(task_t, void *, UInt32, OSDictionary *, IOUserClient **) override;
    IOReturn setPowerState(unsigned long, IOService *) override;
    virtual bool openClient(AppleVXE380UserClient *);
    virtual IOReturn closeClient(AppleVXE380UserClient *);
    virtual void originalNoOperation();
    virtual IOReturn initializePowerManagement(IOService *);

    IOReturn createInterruptSource();
    IOReturn createTimerSource();
    void releaseTimerSource();
    void releaseInterruptSource();
    void lock();
    void unlock();
    IOReturn requestPrivatePower(unsigned long);
    IOSurface *lookupSurface(UInt32 surfaceID, task_t);
    IOReturn submitCommand(AppleVXE380UserClient *, UInt32, void *);
    IOReturn releaseClientResources(AppleVXE380UserClient *);
    void powerOffHardware(UInt32 fromTimer);
    void powerOnHardware(UInt32 fromTimer);
    void clockOnHardware(UInt32 workaround, UInt32 overrideClock, const char *reason);
    void clockOffHardware(UInt32 workaround, const char *reason);
    void enableInterrupt(bool);
    void enableTimer(bool);
    IOReturn scheduleCommands();
    void debugSnapshot(const void *);
    void dumpDriverInfo();
    void dumpInterruptRegisters();
    void dumpInterruptFlags();
    IOReturn waitForSync(void *client, UInt32 pipe, UInt32 required, UInt32 *last, bool);
    IOReturn reclaimEncodedFrame(void *client, void *frame);
    IOReturn encodeAndSendB(void *client, bool);
    IOReturn encodeAndSendIntraWasInter(void *client);
    UInt32 findSourceSlot(void *context, VXE380MemoryInfo *source);
    IOReturn releaseSourceSlot(void *context, UInt32 slot);
    UInt32 dequeueHighCommand(void *fifo, UInt8 *, UInt32 *, const UInt32 *, void *);
    UInt64 readRegister(UInt32 bank, UInt32 offset, UInt32 *);
    UInt64 writeRegister(UInt32 bank, UInt32 offset, UInt32 value);
    IOReturn getHardwarePipeCount(UInt32 *);
    IOReturn initializeHardware(UInt32 *pipeCount);
    void enableHardwareInterrupts();
    void flushMMUCache();
    bool configureMMU(UInt32 bank);
    IOReturn deinitializeFirmware(void *);
    IOReturn releaseMemoryInfo(VXE380MemoryInfo *);
    IOReturn completeFrameMemoryInfo(void *client, VXE380MemoryInfo *, UInt32);
    IOReturn createMemoryInfo(VXE380MemoryInfo *, UInt32 size, UInt32 clear, UInt32 map, const char *);
    IOReturn fillMemoryInfoFromSurface(VXE380MemoryInfo *, IOSurface *, UInt32 map, const char *);
    IOReturn acquireSourceSlot(void *context, VXE380MemoryInfo **, UInt8 *);
    IOReturn encodeAndSendFrame(void *client, void *frame, void *sourceRecord, bool, bool);
    void printFirmwareEndPC(void *firmwareContext);
    bool compareFirmwareSync(void *, UInt32 required, UInt32 writeback);
    void acquireMTXBus(void *);
    void releaseMTXBus(void *);
    UInt32 readMTXRegister(void *, UInt32 reg);
    void writeMTXRegister(void *, UInt32 reg, UInt32 value);
    UInt32 selectFirmwareBuild(void *, UInt32 build, UInt32 select);
    void uploadFirmwareRegisters(void *, UInt32 memoryID, UInt32 destination, UInt32 words, const UInt32 *);
    void transferFirmwareDMA(void *, UInt32 channel, UInt32 sourceGart, UInt32 sourceOffset, UInt32 destination, UInt16 words, UInt32 direction);
    void setFirmwareTarget(void *);
    void uploadFirmwareDMA(void *);
    void uploadFirmware(void *);
    UInt32 loadFirmware(void *, UInt32 method);
    UInt32 initializeFirmware(void *, UInt32 build);
    void startFirmware(void *);
    void kickFirmware(void *, UInt32 kickCount, UInt32 track);
    void dumpFirmwareWriteback(void *);
    IOReturn processCodedBuffers(void *context, void *frame, void *feedback);
    UInt32 getRateControlStats(void *context, const void *feedback, void *stats);
    IOReturn pollRegister(UInt32 bank, UInt32 offset, SInt32 check, UInt64 expected, UInt64 mask, UInt32 count, UInt64 delay, UInt8 useDelay);
    IOReturn setLowCommandFIFO(UInt8);
    IOReturn setHighCommandFIFO(void *, UInt32);
    void resetHighCommandFIFO(void *);
    IOReturn releaseClientMappings(const void *);
    UInt32 destroyEncoderContext(void *);
    IOReturn loadFirmwareForClient(const void *, void *frame);
    IOReturn createClientContext(const void *, void *frame);
    IOReturn loadClientContext(const void *, void *frame);
    IOReturn storeClientContext(const void *, void *frame);
    IOReturn encodeClientFrame(const void *, void *frame);
    IOReturn completeClientFrames(const void *, void *frame);
    IOReturn resetClientMultipass(const void *, void *frame);
    IOReturn cleanYUVCache(void *);
    UInt32 countPendingB(void *client);
    IOReturn mapYUVInput(void *client, VXE380MemoryInfo *, IOSurface *, const char *, UInt32 frame, UInt32 cache, UInt32 mapKernel);
    IOReturn preinitializeContext(void *client, UInt16 width, UInt16 height, UInt16 hierarchical,
        UInt32 pipes, UInt8 weightedPrediction, UInt8 implicitBiPred, UInt8 enableInpCtrl,
        UInt8 enableStats, UInt8 enableSelStatsFlags);

    static IOReturn commandGateAction(OSObject *, void *, void *, void *, void *);
    static IOReturn gatedSetPowerState(OSObject *, void *, void *, void *, void *);
    static IOReturn gatedOpenClient(OSObject *, void *, void *, void *, void *);
    static IOReturn gatedCloseClient(OSObject *, void *, void *, void *, void *);
    static IOReturn gatedSubmitCommand(OSObject *, void *, void *, void *, void *);
    static IOReturn gatedReleaseClientResources(OSObject *, void *, void *, void *, void *);
    static void interruptAction(OSObject *, IOInterruptEventSource *, int);
    static bool interruptFilter(OSObject *, IOFilterInterruptEventSource *);
    static void timerAction(OSObject *, IOTimerEventSource *);
};

struct VXE380ClientState {
    AppleVXE380Driver *driver;                   // 216
    IOWorkLoop *workLoop;                        // 224
    task_t task;                                // 232
    mach_port_t notificationPort;               // 240
    UInt64 completionCallback;                  // 248
    UInt64 completionRefcon;                    // 256
    io_user_reference_t asyncReference[8];      // 264
    UInt32 deviceType;                          // 328
    UInt32 reserved332;
    IOSurface *frameQueue;                      // 336
    IOSurface *complexityMap;                   // 344
    IOSurface *intraWasInter;                   // 352
    IOSurface *codedOutput[6];                  // 360
    IOSurface *decodedPictures[16][2];          // 408
};
static_assert(sizeof(VXE380ClientState) == 664 - 216, "Donor client state");
static_assert(__builtin_offsetof(VXE380ClientState, asyncReference) == 264 - 216, "Donor async references");
static_assert(__builtin_offsetof(VXE380ClientState, deviceType) == 328 - 216, "Donor client hardware type");
static_assert(__builtin_offsetof(VXE380ClientState, frameQueue) == 336 - 216, "Donor frame queue surface");
static_assert(__builtin_offsetof(VXE380ClientState, decodedPictures) == 408 - 216, "Donor decoded surfaces");

class AppleVXE380UserClient : public IOUserClient {
    OSDeclareDefaultStructors(AppleVXE380UserClient)
    VXE380ClientState state;
    static const IOExternalMethodDispatch methods[9];
public:
    void free() override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    bool terminate(IOOptionBits) override;
    bool finalize(IOOptionBits) override;
    IOReturn message(UInt32, IOService *, void *) override;
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *, OSObject *, void *) override;
    IOReturn registerNotificationPort(mach_port_t, UInt32, io_user_reference_t) override;
    IOReturn clientClose() override;
    IOReturn clientDied() override;
    virtual bool initWithDriver(AppleVXE380Driver *, task_t, void *, UInt32, OSDictionary *);
    static AppleVXE380UserClient *withDriver(AppleVXE380Driver *, task_t, void *, UInt32, OSDictionary *);

    IOReturn openEncoder(const UInt32 *, UInt32 *);
    IOReturn closeEncoder();
    IOReturn setCallback(const UInt64 *, UInt32 *, mach_port_t, const io_user_reference_t *, UInt32);
    IOReturn setSessionSettings(void *, UInt32 *);
    IOReturn stopSession(const UInt32 *, UInt32 *);
    IOReturn completeFrames(const UInt32 *, UInt32 *);
    IOReturn encodeFrame(void *, UInt32 *);
    IOReturn preinitialize(void *, UInt32 *);
    IOReturn resetBetweenPasses(const UInt32 *, UInt32 *);
    IOReturn sendFrame(UInt32 counter, UInt32 type, IOReturn result);

    static IOReturn dispatchOpen(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn dispatchClose(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn dispatchCallback(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn dispatchSettings(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn dispatchStop(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn dispatchComplete(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn dispatchEncode(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn dispatchPreinitialize(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn dispatchReset(OSObject *, void *, IOExternalMethodArguments *);
};
static_assert(sizeof(AppleVXE380Driver) == 18672, "Donor driver instance");
static_assert(sizeof(AppleVXE380UserClient) == 664, "Donor client instance");
#endif
