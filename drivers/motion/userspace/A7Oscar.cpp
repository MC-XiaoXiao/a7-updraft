// 20H392 and 21H16 locationd (arm64). Keep the host's
// CLMotionCoprocessor, motion silo, HID manager and packet visitors.
// Only the AppleOscarCMA wire protocol comes from 19H422 CLOscar.
#include <CoreFoundation/CoreFoundation.h>
#include <IOKit/IOKitLib.h>
#include <dispatch/dispatch.h>
#include <mach-o/dyld.h>
#include <algorithm>
#include <cstring>
#include <memory>
#include <vector>

extern "C" uint64_t IOHIDEventGetTimeStamp(void *);
extern "C" void IOHIDEventGetVendorDefinedData(void *, uint8_t **, long *);

namespace {
uintptr_t image;

namespace abi {
#ifdef A7_OSCAR_21H16 // j71bap
constexpr uintptr_t timeSync = 0x10c0908;
constexpr uintptr_t wallTime = 0x170598;
constexpr uintptr_t publish = 0x15b210;
constexpr uintptr_t configure = 0xaa3fc;
constexpr uintptr_t configureFull = 0xa9f10;
constexpr uintptr_t timestamp = 0x1369bc;
constexpr uintptr_t invalidate = 0x10c0c88;
constexpr uintptr_t visit = 0x136a78;
constexpr uintptr_t hidCallback = 0xad2658;
constexpr uintptr_t destroy = 0x10c5834;
constexpr uintptr_t motionSilo = 0x136c88;
constexpr uintptr_t dispatch = 0xab790;
constexpr uintptr_t construct = 0x10c3ec4;
constexpr uintptr_t activityEnabled = 0x10c1034;
constexpr uintptr_t stepsEnabled = 0x87218;
constexpr uintptr_t initConfig = 0x10c1084;
constexpr uintptr_t capabilities = 0x1ce8f8;
constexpr uintptr_t hidManager = 0xad0124;
constexpr uintptr_t hidMatch = 0x199118c;
constexpr uintptr_t ctorSlot = 0x238bff8;

constexpr unsigned baseSize = 0x720, methodCount = 116, notifierCount = 52;
constexpr unsigned configureSlot = 68, enableSlot = 71;
constexpr unsigned activities = 0x190, steps = 0x1a8, elevations = 0x1c0, activitySource = 0x240;
#else // 20H392, j71sap and d20ap
constexpr uintptr_t timeSync = 0xba0cbc;
constexpr uintptr_t wallTime = 0xba0f00;
constexpr uintptr_t publish = 0x66fdec;
constexpr uintptr_t configure = 0x25ab34;
constexpr uintptr_t configureFull = 0x25ac00;
constexpr uintptr_t timestamp = 0x10f959c;
constexpr uintptr_t invalidate = 0xba0f4c;
constexpr uintptr_t visit = 0xbb01b8;
constexpr uintptr_t hidCallback = 0x6b558c;
constexpr uintptr_t destroy = 0xba5430;
constexpr uintptr_t motionSilo = 0x683d7c;
constexpr uintptr_t dispatch = 0x683e4c;
constexpr uintptr_t construct = 0xba3d70;
constexpr uintptr_t activityEnabled = 0xba1b08;
constexpr uintptr_t stepsEnabled = 0xbad0f4;
constexpr uintptr_t initConfig = 0xba1b54;
constexpr uintptr_t capabilities = 0x3b5670;
constexpr uintptr_t hidManager = 0x6b2110;
constexpr uintptr_t hidMatch = 0x1316a34;
constexpr uintptr_t ctorSlot = 0x1cefff8;

constexpr unsigned baseSize = 0x728, methodCount = 113, notifierCount = 48;
constexpr unsigned configureSlot = 64, enableSlot = 67;
constexpr unsigned activities = 0x180, steps = 0x198, elevations = 0x1b0, activitySource = 0x230;
#endif
} // namespace abi

template<class Function> Function *host(uintptr_t offset) {
    return reinterpret_cast<Function *>(image + offset);
}

template<class T> T load(const uint8_t *p) {
    T result;
    memcpy(&result, p, sizeof(result));
    return result;
}

// 19H422 ca0170 / ca158c / ca0cdc. The final segment can be short.
template<size_t Size> struct History {
    uint8_t bytes[Size];
    int last = -1;

    bool append(const uint8_t *packet) {
        unsigned index = packet[1], length = load<uint16_t>(packet + 2);
        unsigned start = 200 * index;
        if ((index && int(index) != last + 1) || length > 200 || start + length > Size)
            return false;
        memcpy(bytes + start, packet + 12, length);
        last = index;
        return start + length == Size;
    }
};

struct Oscar;
struct Driver {
    void **vtable;
    Oscar *owner;
};

struct Oscar {
    alignas(8) uint8_t base[abi::baseSize];
    void *primary[2 + abi::methodCount]; // offset-to-top, RTTI, virtual methods
    Driver driver;
    std::shared_ptr<void> hid;
    IONotificationPortRef port;
    io_iterator_t services;
    io_object_t interest = IO_OBJECT_NULL;
    io_connect_t connection = IO_OBJECT_NULL;
    History<0x4f9> steps;
    History<0x35e> activities;
    History<0x17f5> pedometer;

    template<class T> T &field(unsigned off) {
        return *reinterpret_cast<T *>(base + off);
    }
};

// Native history records shared by both locationd builds.
struct Step {
    double time, wall;
    uint64_t reserved;
    uint32_t count;
    uint8_t pad[12];
    double stride;
    uint64_t floors;
    uint8_t pad2[16];
    double active;
    uint8_t tail[0x50];
};

struct Activity {
    double time, wall;
    uint64_t reserved;
    uint32_t flags;
    uint8_t confidence, stationary;
    uint8_t pad[10];
    uint64_t micros;
    uint8_t pad2[12];
    uint8_t source;
    uint8_t tail[0x6b];
};

struct alignas(8) Elevation {
    double time;
    double wall;
    uint64_t updown;
    uint8_t tail[0x28];
};
static_assert(sizeof(Elevation) == 0x40, "");

uint32_t expand(uint32_t previous, uint8_t low) {
    return (previous & ~255u) + low + (low < uint8_t(previous) ? 256 : 0);
}

uint32_t expand16(uint32_t previous, uint16_t low) {
    return (previous & ~65535u) + low + (low < uint16_t(previous) ? 65536 : 0);
}

void steps(Oscar *o, const uint8_t *b, bool pedometer, double time, double frame) {
    host<void(Oscar *)>(abi::timeSync)(o);
    auto &records = o->field<std::vector<Step>>(abi::steps);
    auto &elevations = o->field<std::vector<Elevation>>(abi::elevations);
    auto add = [&](uint64_t ticks, uint32_t count, uint8_t stride, uint64_t floors, float active) {
        Step record{};
        record.time = time + (double(ticks) - frame) / 1e6;
        record.wall = host<double(Oscar *, double)>(abi::wallTime)(o, record.time);
        record.count = count;
        record.stride = stride / 100.0;
        record.floors = floors;
        record.active = active;
        records.push_back(record);
    };
    auto add_elev = [&](uint64_t ticks, uint64_t updown) {
        Elevation record{};
        record.time = time + (double(ticks) - frame) / 1e6;
        record.wall = host<double(Oscar *, double)>(abi::wallTime)(o, record.time);
        record.updown = updown;
        elevations.push_back(record);
    };
    auto p = b + (pedometer ? 0x25 : 0x11);
    for (unsigned i = 0; i < load<uint16_t>(b); ++i, p += pedometer ? 33 : 13) {
        uint64_t t = load<uint64_t>(p);
        add(t, load<uint32_t>(p + 8), p[12],
            pedometer ? load<uint64_t>(p + 13) : 0, pedometer ? load<float>(p + 29) : 0);
        if (pedometer)
            add_elev(t, load<uint64_t>(p + 0x15));
    }
    uint32_t count = load<uint32_t>(b + 4);
    uint64_t ticks = load<uint64_t>(b + 8);
    uint32_t up = pedometer ? load<uint32_t>(b + 17) : 0;
    uint32_t down = pedometer ? load<uint32_t>(b + 21) : 0;
    uint32_t elev_up = pedometer ? load<uint32_t>(b + 0x19) : 0;
    uint32_t elev_dn = pedometer ? load<uint32_t>(b + 0x1d) : 0;
    p = b + (pedometer ? 0x445 : 0x1b1);
    for (unsigned i = 0; i < b[2]; ++i, p += pedometer ? 12 : 2, ticks += 10000000) {
        count = expand(count, p[0]);
        if (pedometer) {
            up = expand(up, p[2]);
            down = expand(down, p[3]);
            elev_up = expand16(elev_up, load<uint16_t>(p + 4));
            elev_dn = expand16(elev_dn, load<uint16_t>(p + 6));
        }
        add(ticks, count, p[1], up | (uint64_t(down) << 32), pedometer ? load<float>(p + 8) : 0);
        if (pedometer)
            add_elev(ticks, elev_up | (uint64_t(elev_dn) << 32));
    }
    std::sort(records.begin(), records.end(), [](const Step &a, const Step &b) {
        return a.time < b.time;
    });
    if (pedometer) {
        std::sort(elevations.begin(), elevations.end(), [](const Elevation &a, const Elevation &b) {
            return a.time < b.time;
        });
    }
}

void activities(Oscar *o, const uint8_t *b, double time, double frame) {
    static const uint32_t flags[] = {
        196608, 1, 2, 4, 12, 16, 32, 64, 128, 256, 512, 4096, 8192, 12288, 16384
    };
    unsigned count = load<uint16_t>(b + 8);
    auto &records = o->field<std::vector<Activity>>(abi::activities);
    for (unsigned i = 0; i < count; ++i) {
        uint8_t state = b[10 + i];
        if ((i && !((state ^ b[9 + i]) & 127)) || (state & 15) == 15)
            continue;
        host<void(Oscar *)>(abi::timeSync)(o);
        Activity record{};
        record.time = time;
        record.micros = load<uint64_t>(b) - 5000000ULL * (count - 1 - i);
        record.wall = host<double(Oscar *, double)>(abi::wallTime)(o, time + (double(record.micros) - frame) / 1e6);
        record.flags = flags[state & 15];
        record.confidence = (state >> 4) & 3;
        record.stationary = (state >> 6) & 1;
        record.source = o->base[abi::activitySource];
        if (!records.empty()) {
            host<void(Oscar *, unsigned, const void *, size_t)>(abi::publish)(o, 1, &records.back(), sizeof(Activity));
            records.pop_back();
        }
        records.push_back(record);
    }
}

kern_return_t send(Driver *driver, const uint8_t *bytes, size_t size, void *out, size_t *length) {
    uint8_t wire[54];
    if (bytes[0] == 6) {
        // 19H422 has an extra urgent-calibration byte before reset.
        memcpy(wire, bytes, 29);
        wire[29] = 0;
#ifdef A7_OSCAR_21H16
        // Skip enableStepCountPeriodFast (47) and the SPU-only byte
        // before compassCoexDuringBasebandUse (54) in the 0x41-byte config.
        memcpy(wire + 30, bytes + 29, 18);
        memcpy(wire + 48, bytes + 48, 5);
        wire[53] = bytes[54];
#else
        memcpy(wire + 30, bytes + 29, 23);
        wire[53] = bytes[53];
#endif
        bytes = wire;
        size = sizeof(wire);
    } else if (bytes[0] == 0x11 && size == 12) {
        size = 8;
    }
    // CLOscar::send has no reply body. The native driver queue supplies
    // a 256-byte reply buffer and consumes the IOReturn.
    *length = 0;
    return IOConnectCallStructMethod(driver->owner->connection, 0, bytes, size, out, length);
}

void enable(Oscar *o, bool on) {
    if (IOConnectCallStructMethod(o->connection, on ? 1 : 2, nullptr, 0, nullptr, nullptr) == KERN_SUCCESS && on)
        host<void(Oscar *, bool)>(abi::configure)(o, true);
}

void event(Oscar *o, void *, void *, void *hidEvent) {
    uint8_t *p;
    long size;
    IOHIDEventGetVendorDefinedData(hidEvent, &p, &size);
    if (!p || size <= 0)
        return;
    double time = host<double(uint64_t)>(abi::timestamp)(IOHIDEventGetTimeStamp(hidEvent));
    o->field<double>(0x160) = time;
    uint8_t packet[119]{};
    switch (p[0]) {
    case 3:
        if (size == 105) {
            memcpy(packet, p, 0x44);
            memcpy(packet + 0x5e, p + 0x50, 25);
            p = packet;
            size = 119;
        }
        break;
    case 4:
        if (size == 65) {
            memcpy(packet, p, 0x30);
            packet[3] = p[0x30];
            memcpy(packet + 0x34, p + 0x31, 12);
            p = packet;
            size = 64;
        }
        break;
    case 6:
        o->base[0xd8] = 1;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 100000), o->field<dispatch_queue_t>(0xc0), ^{
            host<void(Oscar *, bool)>(abi::configure)(o, true);
        });
        host<void(Oscar *)>(abi::invalidate)(o);
        return;
    case 7:
        if (size == 212 && o->steps.append(p))
            steps(o, o->steps.bytes, false, time, load<uint64_t>(p + 4));
        return;
    case 9:
        if (size == 212 && o->activities.append(p))
            activities(o, o->activities.bytes, time, load<uint64_t>(p + 4));
        return;
    case 0x13:
        if (size == 212 && o->pedometer.append(p))
            steps(o, o->pedometer.bytes, true, time, load<uint64_t>(p + 4));
        return;
    }
    host<void(Oscar *, const void *, size_t, const double *)>(abi::visit)(o, p, size, &time);
}

// 19H422 ca1f44: only the last two of the four general-interest messages
// invalidate the current activity.
void interest(void *context, io_service_t, natural_t message, void *) {
    if (message == 0xe3ff8102 || message == 0xe3ff8103)
        host<void(Oscar *)>(abi::invalidate)(static_cast<Oscar *>(context));
}

void matched(void *context, io_iterator_t services) {
    auto o = static_cast<Oscar *>(context);
    while (io_service_t service = IOIteratorNext(services)) {
        if (o->interest)
            IOObjectRelease(o->interest);
        IOServiceAddInterestNotification(o->port, service, kIOGeneralInterest, interest, o, &o->interest);
        if (o->connection)
            IOServiceClose(o->connection);
        kern_return_t status = IOServiceOpen(service, mach_task_self(), 1, &o->connection);
        IOObjectRelease(service);
        if (status == KERN_SUCCESS)
            host<void(Oscar *, bool)>(abi::configure)(o, true);
    }
}

using Callback = decltype(&event);
void destroy(Oscar *o) {
    host<void(void *, Callback, Oscar *)>(abi::hidCallback)(o->hid.get(), nullptr, nullptr);
    if (o->interest)
        IOObjectRelease(o->interest);
    IOObjectRelease(o->services);
    IONotificationPortDestroy(o->port);
    if (o->connection)
        IOServiceClose(o->connection);
    host<void(Oscar *)>(abi::destroy)(o);
    o->~Oscar();
}

void dispose(Oscar *o) {
    destroy(o);
    ::operator delete(o);
}

Oscar *create(bool flag) {
    auto o = new Oscar;
    auto silo = host<void *()>(abi::motionSilo)();
    host<void(void *, dispatch_block_t)>(abi::dispatch)(silo, ^{
        host<void(Oscar *, const char *, int, bool)>(abi::construct)(o, "CLOscar", abi::notifierCount, flag);
        auto &vtable = o->field<void **>(0);
        memcpy(o->primary, vtable - 2, sizeof(o->primary));
        vtable = o->primary + 2;
        vtable[0] = reinterpret_cast<void *>(destroy);
        vtable[1] = reinterpret_cast<void *>(dispose);
        // Host configure(bool) -> configure(bool, queue, block) -> driver[10].
        vtable[abi::configureSlot] = reinterpret_cast<void *>(image + abi::configure);
        vtable[abi::configureSlot + 1] = reinterpret_cast<void *>(image + abi::configureFull);
        vtable[abi::enableSlot] = reinterpret_cast<void *>(enable);
        static void *methods[11];
        methods[10] = reinterpret_cast<void *>(send);
        o->driver = {methods, o};
        // Install before the first configuration.
        o->field<Driver *>(0xc8) = &o->driver;
        auto cfg = o->base + 0xd9;
        cfg[1] = host<bool()>(abi::activityEnabled)();
        cfg[2] = host<bool(Oscar *)>(abi::stepsEnabled)(o);
        cfg[10] = 0xff;
        auto caps = host<uint64_t()>(abi::capabilities)();
        host<void(Oscar *, unsigned, bool)>(abi::initConfig)(o, (caps >> 8) & 8, flag);

        struct Match { uint32_t page, usage; bool flags; };
        const Match cma{0xff00, 14, false};
        auto manager = host<void *()>(abi::hidManager)();
        o->hid = host<std::shared_ptr<void>(void *, const Match *)>(abi::hidMatch)(manager, &cma);
        host<void(void *, Callback, Oscar *)>(abi::hidCallback)(o->hid.get(), event, o);
        o->port = IONotificationPortCreate(0);
        CFRunLoopAddSource(CFRunLoopGetCurrent(), IONotificationPortGetRunLoopSource(o->port), kCFRunLoopDefaultMode);
        IOServiceAddMatchingNotification(o->port, kIOFirstMatchNotification, IOServiceMatching("AppleOscarCMA"),
                                         matched, o, &o->services);
        matched(o, o->services);
    });
    return o;
}

__attribute__((constructor)) void install() {
    image = reinterpret_cast<uintptr_t>(_dyld_get_image_header(0));
    *reinterpret_cast<decltype(&create) *>(image + abi::ctorSlot) = create;
}
} // namespace
