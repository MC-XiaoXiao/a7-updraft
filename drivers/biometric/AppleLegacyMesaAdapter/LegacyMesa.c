// 17H35 AppleBiometricSEP transport for the 16H62 sbio endpoint.
// The original transact owns the gate, wait, transfer reset, OOL wipe and IOFree.
#include <stdint.h>
#include <stddef.h>

extern void *IOMalloc(size_t);
extern void *thread_set_allocation_name(void *);
extern void IOLog(const char *, ...);

enum { Idle, Direct, Writing, Reading };
enum { First = 0x16, More = 0x17, Ack = 0x18, Page = 0x1000, MaxGT = 0x4b000 };
enum { Invalid = 0x16, NoSpace = 0x1c, NoMemory = 12,
       BadArgument = (int)0xe00002c2, Unsupported = (int)0xe00002c7,
       Aborted = (int)0xe00002eb };

typedef struct SEP SEP;
typedef struct {
    uint8_t *data;
    uint64_t size, offset;
    uint32_t command;
    int32_t result;
    uint32_t flags;  // bit 0: borrowed. Upper half: direct parameter or GT reply echo.
    uint16_t counter;
    uint8_t phase, wire;
    SEP *owner;
    void *allocationName;
} Transfer;

struct SEP {
    uint8_t prefix[0x10];
    void *event;
    uint32_t limit, endpoint;
    uint8_t reserved[0x30];
    uint8_t *tx;
    uint64_t txSize;
    void *rxDescriptor;
    uint8_t *rx;
    uint64_t rxSize;
    void *reserved78;
    Transfer transfer;
};
typedef struct Block {
    uintptr_t header[2];
    int (*invoke)(struct Block *, uint64_t);
} Block;
_Static_assert(offsetof(SEP, transfer) == 0x80 && offsetof(SEP, rx) == 0x68, "OOL");
_Static_assert(offsetof(Transfer, command) == 0x18 && offsetof(Transfer, result) == 0x1c &&
               offsetof(Transfer, flags) == 0x20 && offsetof(Transfer, owner) == 0x28 &&
               sizeof(Transfer) == 0x38, "gt reset span and owner");

// Plain integers, populated after prelink. No entries in the kernel slide bitmap.
volatile struct {
    uint64_t marker, self, send, wake, receive, disable;
} lmDispatch = { .marker = 0x313056414d4c3845ULL };
#define TARGET(field, type) ((type)(uintptr_t)(lmDispatch.field + (uintptr_t)&lmDispatch - lmDispatch.self))
typedef int (*Send)(SEP *, uint64_t);
typedef void (*Wake)(void *);
typedef void (*Receive)(SEP *, void *, uint64_t *, Block *);
typedef int (*Disable)(SEP *);

static const uint8_t direct[] = {
    // Index = 17H35 command. Zero denotes no direct request.
    0, 2, 0, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17,
    0x12, 0, 0, 0, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1e, 0x1f, 0x20, 0, 0x24, 0x25,
    0, 0x27, 0x28, 0x28, 0x29, 0x2b, 0, 0x2d, 0x2e, 0x2f, 0x2f, 0x30, 0x31, 0x32, 0x33, 0x34,
    0x35, 0x36, 0x37, 0x38, 0, 0, 0x3b, 0x3c, 0x3d, 0x3f, 0x40, 0x41, 0x42, 0x43, 0x44, 0,
    0, 0x47, 0x48, 0x49, 0x4a, 0x4b, 0x4b, 0, 0x4f, 0x4d, 0x4c, 0x4d, 0x4c, 0x4d, 0x4c, 0x4d,
    0, 0x4c, 0x4c, 0x4d
};
static const uint8_t generic[] = {
    // 0x54 .. 0x6f
    1, 2, 3, 4, 5, 0, 7, 8, 9, 10, 0, 12, 0, 13, 14, 15,
    16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27
};

static uint64_t mailbox(uint8_t req, uint16_t param, uint16_t len)
{
    return 8 | (uint64_t)req << 8 | (uint64_t)param << 16 | (uint64_t)len << 48;
}

static uint16_t half(const uint8_t *p)
{
    return p[0] | p[1] << 8;
}

static size_t chunk(size_t n, size_t limit)
{
    return n < limit ? n : limit;
}

static void copy(void *dst, const void *src, size_t n)
{
    if (n) __builtin_memcpy(dst, src, n);
}

static void report(uint8_t req, int code)
{
    // Suppress repeated recovery loops. No command tags, user IDs or payloads.
    static uint64_t previous;
    uint64_t key = (uint64_t)req << 32 | (uint32_t)code;
    if (previous != key) {
        previous = key;
        IOLog("LegacyMesa: req=%x error=%x\n", (unsigned)req, (unsigned)code);
    }
}

int lmPack(Transfer *t, uint8_t *tx, size_t capacity)
{
    uint32_t cmd = t->command;
    uint16_t param = 0;
    const uint8_t *src = t->data;
    size_t n = t->size;

    // Caller-local tags survive transact's full-width command comparison.
    if (cmd >> 16 == 1) {
        param = (uint16_t)cmd;
        cmd = 0x2a;
    } else if (cmd >= 0x4a0 && cmd <= 0x537) {
        param = cmd & 15;
        cmd >>= 4;
    }
    if (cmd < sizeof(direct) && direct[cmd]) {
        t->wire = direct[cmd];
        switch (cmd) {
        case 0x14: case 0x1b:
            param = half(src);
            n = 0;
            break;
        case 0x15: case 0x1c:
            param = half(src) - 1; // UID/GID/STATIC/TEST: 1/2/3/5 -> 0/1/2/4
            n = 0;
            break;
        case 0x1a: case 0x23: param = 1; break;
        case 0x25: src += 8; n = 0x2c; break;
        case 0x45: case 0x51: param = 4; break;
        case 0x46: case 0x52: param = 7; break;
        case 0x4c: case 0x4d: param = 2; break;
        }
        if (n > Page || n > capacity) return BadArgument;
        t->flags |= (uint32_t)param << 16;
        t->phase = Direct;
    } else if (cmd >= 0x54 && cmd <= 0x6f && generic[cmd - 0x54]) {
        t->wire = generic[cmd - 0x54];
        if (n > MaxGT) return NoSpace;
        n = chunk(n, Page - 6);
        if (n + 6 > capacity) return BadArgument;
        uint32_t total = t->size;
        __builtin_memcpy(tx, &total, 4);
        tx[4] = t->wire;
        tx[5] = 0;
        tx += 6;
        t->counter = 1;
        t->phase = Writing;
    } else {
        report(0, Unsupported);
        return Unsupported;
    }
    copy(tx, src, n);
    t->offset = n;
    return 0;
}

int lmSend(Transfer *t, unsigned request, unsigned value)
{
    uint64_t msg = t->phase == Direct ? mailbox(t->wire, t->flags >> 16, t->offset)
                                      : mailbox(First, 0, t->offset + 6);
    return TARGET(send, Send)(t->owner, msg);
}

int lmToken(SEP *sep, unsigned request, unsigned param, uint32_t user)
{
    return TARGET(send, Send)(sep, mailbox(0x2c, user, 0));
}

static int allocate(Transfer *t, size_t n)
{
    t->data = NULL;
    t->offset = 0;
    t->size = n;
    t->flags = 0;
    void *old = thread_set_allocation_name(t->allocationName);
    t->data = IOMalloc(n);
    if (t->data && n) __builtin_memset(t->data, 0, n);
    thread_set_allocation_name(old);
    return t->data ? 0 : NoMemory;
}

static void finish(Transfer *t, int result)
{
    t->phase = Idle;
    t->result = result;
    if (result) report(t->wire, result);
    TARGET(wake, Wake)(t->owner->event);
}

// A continuation never wakes the synchronous caller. Only completion or an
// error releases it. The original reset frees any partial owned allocation.
static void respond(Transfer *t, uint64_t msg)
{
    int ret = TARGET(send, Send)(t->owner, msg);
    if (ret) finish(t, ret);
}

void lmReceive(SEP *sep, void *refcon, uint64_t *message, Block *block)
{
    if (!message || !block || sep->endpoint != 8 || (uint8_t)*message != 8)
        return TARGET(receive, Receive)(sep, refcon, message, block);

    uint64_t msg = *message;
    uint8_t req = msg >> 8;
    uint16_t param = msg >> 16;
    size_t n = msg >> 48;
    uint8_t notification = req == 0x0e ? 1 : req == 0x3e ? 2 : req == 0x26 ? 3 : 0;
    if (notification) {
        block->invoke(block, (msg & ~0xff00ULL) | (uint64_t)notification << 8);
        return;
    }

    Transfer *t = &sep->transfer;
    if (t->phase == Idle) return;
    const uint8_t *src = sep->rx;
    if (t->phase == Direct) {
        if (req != t->wire || n > Page || n > sep->rxSize)
            return finish(t, BadArgument);
        int ret = allocate(t, n);
        if (ret) return finish(t, ret);
        copy(t->data, src, n);
        if (t->wire == 9 && (int16_t)param == 0x56 && n == 0xc80) {
            t->data[2] = 0x56;
            t->data[3] = 0x00;
            return finish(t, 0);
        }
        return finish(t, (int16_t)param);
    }
    if (req == Ack) {
        if (param) return finish(t, (int16_t)param);
        if (t->phase != Writing) return finish(t, Invalid);
        n = chunk(t->size - t->offset, Page);
        if (n > sep->txSize) return finish(t, Invalid);
        if (n) copy(sep->tx, t->data + t->offset, n);
        t->offset += n;
        return respond(t, mailbox(More, t->counter++, n));
    }
    if (n > Page || n > sep->rxSize) return finish(t, Invalid);
    if (req == First) {
        if (t->phase != Writing || t->offset != t->size || n < 8 || param)
            return finish(t, Invalid);
        uint32_t total;
        __builtin_memcpy(&total, src, 4);
        if (total > MaxGT) return finish(t, NoSpace);
        n -= 8;
        if (n != chunk(total, Page - 8)) return finish(t, Invalid);
        int ret = allocate(t, total);
        if (ret) return finish(t, ret);
        t->flags = (uint32_t)half(src + 4) << 16;
        t->result = (int16_t)half(src + 6);
        t->counter = 0;
        t->phase = Reading;
        src += 8;
    } else if (req == More) {
        if (t->phase != Reading || param != t->counter + 1 ||
            n != chunk(t->size - t->offset, Page)) return finish(t, Invalid);
        ++t->counter;
    } else {
        return finish(t, Invalid);
    }
    if (n) copy(t->data + t->offset, src, n);
    t->offset += n;
    if (t->offset < t->size) return respond(t, mailbox(Ack, 0, 0));
    // 16H62 checks the echo only after sepSendCommand drains the entire reply.
    if ((t->flags >> 16) != (0x8000u | t->wire)) return finish(t, Invalid);
    finish(t, t->result == 11 ? Unsupported : t->result);
}

int lmDisable(SEP *sep)
{
    if (sep->transfer.phase != Idle) finish(&sep->transfer, Aborted);
    return TARGET(disable, Disable)(sep);
}
