// J71s 20H392 AppleSEPGenericTransfer, J85m 16H88 AppleMesaSEPDriver.
// The stock transact owns locking, OOL setup/wipe, timeout, reset and IOFreeData.
#include <stdint.h>
#include <stddef.h>

typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
typedef struct GT GT;
typedef struct {
    u8 *data;
    u64 size;
    u8 owned, wire;
    u16 parameter, subcommand;
    u64 offset;
    u16 sequence, echo;
    u32 operation;
    int status;
    u32 flags, phase;
    GT *owner;
    void *allocation;
} Transfer;
struct GT {
    u8 prefix[16];
    void *event;
    u32 limit, service;
    u8 reserved[0x30];
    u8 *tx;
    u64 txSize;
    void *rxDescriptor;
    u8 *rx;
    u64 rxSize;
    void *handler;
    Transfer transfer;
};
typedef struct Block {
    u64 header[2];
    int (*invoke)(struct Block *, u64);
} Block;
_Static_assert(offsetof(GT, transfer) == 0x80 && offsetof(GT, rx) == 0x68 &&
               offsetof(Transfer, owned) == 0x10 && offsetof(Transfer, operation) == 0x24 &&
               offsetof(Transfer, status) == 0x28 && offsetof(Transfer, flags) == 0x2c &&
               offsetof(Transfer, owner) == 0x38, "20H392 GT");

enum { SBIO = 0x7362696f, First = 0x16, More, Ack, Page = 4096 };
enum { Idle, Reading, Writing, Direct };
extern int gt_pack(Transfer *, u8 *, u64);
extern int gt_send(Transfer *, u32);
extern int gt_raw(GT *, u64);
extern void gt_wake(void *);
extern void *thread_set_allocation_name(void *);
extern void *IOMallocZeroData(size_t);
extern int gt_receive(GT *, void *, const u64 *, Block *);

__asm__(".text\n"
        "gt_receive: sub sp, sp, #0x80\n"
        "b gt_receive_resume\n");

// Only operations emitted by the two Mesa transaction wrappers. SeaCookie
// subtypes come from the caller, including the pairs sharing a single opcode.
static const u8 wire[] = {
    [1]=2, [3]=4, 5, 6, 7, 8, 9, 10, 11, 12, 13,
    [0x14]=0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1e, 0x1f,
    [0x1e]=0x24, 0x25, [0x21]=0x27, 0x28, 0x28, 0x29, 0x2b,
    [0x27]=0x2d, 0x2e, [0x2b]=0x30, 0x31, 0x32, 0x33,
    [0x30]=0x35, 0x36, 0x37, 0x38, [0x36]=0x3b, 0x3c, 0x3d, 0x3f, 0x40,
    [0x3c]=0x42, 0x43, 0x44, [0x41]=0x47, 0x48, 0x49, 0x4a,
    [0x48]=0x4f, [0x7e]=0x20
};

static u64 packet(u8 type, u16 arg, u16 n)
{
    return 8 | (u64)type << 8 | (u64)arg << 16 | (u64)n << 48;
}

int mesa_drop(GT *gt, u32 op, u32 flags, u32 user)
{
    return gt_raw(gt, packet(0x2c, user, 0));
}

int mesa_pack(Transfer *t, u8 *tx, u64 capacity)
{
    if (t->owner->service != SBIO) return gt_pack(t, tx, capacity);
    u32 op = t->operation;
    u8 *p = t->data;
    u64 n = t->size;
    if (op >= 0x54 && op <= 0x6f) {
        t->subcommand = op - (op >= 0x61 ? 0x54 : 0x53);
        if (op == 0x6c) n = t->size = 4;
        t->wire = First;
        t->phase = Writing;
        t->sequence = 1;
        *(u32 *)tx = n;
        *(u16 *)(tx + 4) = t->subcommand;
        tx += 6;
        if (n > Page - 6) n = Page - 6;
    } else {
        t->phase = Direct;
        if (t->flags >> 31) {
            t->parameter = (u16)t->flags;
            if (t->parameter > 7) return 0xe00002c7;
            t->wire = t->flags & (1u << 30) ? 0x4b :
                      op == 0x4a || op == 0x4c || op == 0x4e || op == 0x51 || op == 0x52 ? 0x4c : 0x4d;
        } else {
            t->wire = wire[op];
            if (!t->wire) return 0xe00002c7;
            if (op == 0x37 || op == 0x38) n = 4;
            if (op == 3) n = 0x30;
            if (op == 0x25) { p += 8; n = 0x2c; }
            if (op == 0x14 || op == 0x15 || op == 0x1b || op == 0x7e) {
                t->parameter = *(u16 *)p - (op == 0x15 || op == 0x7e);
                n = 0;
            }
            if (op == 0x1a || op == 0x23) t->parameter = 1;
        }
        // 16H88 sepSendCommand requires writtenToSEP == length.
        if (n > capacity) return 0xe00002db;
        if (op == 6) {
            // ImageProcessingInit: 20H392 inserts capture statistics at +0x4f.
            __builtin_memcpy(tx, p, 0x4f);
            __builtin_memcpy(tx + 0x4f, p + 0x67, n - 0x67);
            t->offset = n - 0x18;
            return 0;
        }
    }
    t->offset = n;
    if (n) __builtin_memcpy(tx, p, n);
    return 0;
}

int mesa_send(Transfer *t, u32 request)
{
    if (t->owner->service != SBIO) return gt_send(t, request);
    return gt_raw(t->owner, packet(t->wire, t->parameter, t->offset + (t->wire == First ? 6 : 0)));
}

static int finish(Transfer *t, int status)
{
    t->status = status;
    t->phase = Idle;
    gt_wake(t->owner->event);
    return 0;
}

static int allocate(Transfer *t, u64 size)
{
    // Both native drivers call the allocator even for an empty reply.
    void *old = thread_set_allocation_name(t->allocation);
    t->data = IOMallocZeroData(size);
    thread_set_allocation_name(old);
    t->size = size;
    t->owned = 1;
    return t->data ? 0 : 12;
}

int mesa_receive(GT *gt, void *context, const u64 *message, Block *block)
{
    if (gt->service != SBIO) return gt_receive(gt, context, message, block);
    u64 word = *message;
    u8 type = word >> 8;
    u16 param = word >> 16;
    u64 n = word >> 48;
    u8 notify = type == 0xe ? 1 : type == 0x3e ? 2 : type == 0x26 ? 3 : 0;
    if (notify) return block->invoke(block, (word & ~0xff00ULL) | (notify << 8));
    Transfer *t = &gt->transfer;
    u8 *src = gt->rx;
    if (t->phase == Idle) return 0;
    if (t->phase == Direct) {
        if (type != t->wire || n > Page) return finish(t, 22);
        int enrollment = type == 9 && n == 0xc80;
        if (param && !(enrollment && param == 0x56)) return finish(t, (int16_t)param);
        // Inverse of 20H392's v1 event conversions. The expanded statistics
        // precede the trailing fields in enroll and match, and end the BG record.
        u64 split = enrollment ? 0xc60 : type == 10 && n == 0xc8a ? 0xc72 :
                    type == 0x27 && n == 0xc76 ? 0xc76 : 0;
        if (allocate(t, n + (split ? 24 : 0))) return finish(t, 12);
        if (split) __builtin_memcpy(t->data, src, split);
        if (n != split) __builtin_memcpy(t->data + split + (split ? 24 : 0), src + split, n - split);
        if (param) *(u16 *)(t->data + 2) = param;
        return finish(t, 0);
    }
    int error;
    if (type == Ack) {
        if (param) return finish(t, (int16_t)param);
        if (t->phase != Writing) return finish(t, 22);
        n = t->size - t->offset;
        if (n > Page) n = Page;
        if (n) __builtin_memcpy(gt->tx, t->data + t->offset, n);
        t->offset += n;
        error = gt_raw(gt, packet(More, t->sequence++, n));
    } else {
        if (type == First) {
            if (t->phase != Writing || t->offset != t->size || n < 8 || param)
                return finish(t, 22);
            u32 total = *(u32 *)src;
            if (total > 0x4b000) return finish(t, 28);
            n -= 8;
            if (n != (total < Page - 8 ? total : Page - 8)) return finish(t, 22);
            // 16H88 0859284c resets the transfer before installing the reply.
            t->sequence = 0;
            t->echo = *(u16 *)(src + 4);
            t->status = *(int16_t *)(src + 6);
            if (allocate(t, total)) return finish(t, 12);
            t->phase = Reading;
            t->offset = 0;
            src += 8;
        } else {
            if (type != More || t->phase != Reading || param != t->sequence + 1 ||
                n != (t->size - t->offset < Page ? t->size - t->offset : Page)) return finish(t, 22);
            t->sequence = param;
        }
        if (n) __builtin_memcpy(t->data + t->offset, src, n);
        t->offset += n;
        if (t->offset == t->size) {
            // sepTransactWorker verifies the echo only after the last More.
            if (t->echo != (0x8000 | t->subcommand)) return finish(t, 22);
            return finish(t, t->status == 11 ? 0xe00002c7 : t->status);
        }
        error = gt_raw(gt, packet(Ack, 0, 0));
    }
    return error ? finish(t, error) : 0;
}
