/* SPDX-License-Identifier: MIT
 * PongoOS module: map a project Mach-O and translate iOS12 boot_args for XNU.
 * Uses the Pongo module API plus the project's handoff trace export.
 */
#include <pongo.h>
#include <mach-o/loader.h>
#ifdef A7_SECONDARY_RESET
#include "secondary_reset.h"
#endif
extern long write(int, const void *, size_t);
#define kCacheableView 0x400000000ULL

/* This Pongo revision's stdout _write_r returns its consumed length (zero).
 * Bypass newlib buffering so a full buffer cannot suppress later diagnostics. */
static void say(const char *line)
{
    write(1, line, strlen(line));
    write(1, "\n", 1);
}
#define puts say

extern void *alloc_static(uint32_t);
extern uint64_t vatophys_static(void *);
extern uint32_t *gFramebuffer;
extern void a7_exit_mark(unsigned);
extern void a7_jump_probe(void *, uint64_t);
extern uint32_t a7_native_kernel_handoff;
extern uint32_t a7_native_handoff_abi;
extern uint32_t socnum;

/* Pongo's packed union places its tail fields four bytes past the natural
 * XNU layout. Use the actual 6153 ABI instead of that convenience union. */
struct a7_boot_args {
    uint16_t Revision, Version;
    uint64_t virtBase, physBase, memSize, topOfKernelData;
    struct Boot_Video Video;
    uint32_t machineType;
    void *deviceTreeP;
    uint32_t deviceTreeLength;
    char CommandLine[608];
    uint64_t bootFlags, memSizeActual;
};
_Static_assert(__builtin_offsetof(struct a7_boot_args, CommandLine) == 0x6c, "command line ABI");
_Static_assert(__builtin_offsetof(struct a7_boot_args, bootFlags) == 0x2d0, "6153 flags ABI");
_Static_assert(sizeof(struct a7_boot_args) == 0x2e0, "6153 boot_args ABI");
struct a7_boot_args_17 {
    char prefix[__builtin_offsetof(struct a7_boot_args, CommandLine)];
    char CommandLine[1024];
    uint64_t bootFlags, memSizeActual;
};
_Static_assert(__builtin_offsetof(struct a7_boot_args_17, bootFlags) == 0x470, "10063 flags ABI");
_Static_assert(__builtin_offsetof(struct a7_boot_args_17, memSizeActual) == 0x478, "10063 RAM ABI");
_Static_assert(sizeof(struct a7_boot_args_17) == 0x480, "10063 boot_args ABI");
static struct a7_boot_args *prepared_args;
static struct a7_boot_args *prepared_args_view;
static unsigned char *prepared_tree;
static uint64_t prepared_entry;
static uint32_t prepared_handoff_mode = 1;
static unsigned char *filesystem_patch;
static uint32_t filesystem_patch_size;

static int has_boot_token(const char *line, const char *token)
{
    size_t length = strlen(token);
    const char *match = line;
    while ((match = strstr(match, token))) {
        if ((match == line || match[-1] == ' ' || match[-1] == '\t') &&
            (!match[length] || match[length] == ' ' || match[length] == '\t')) return 1;
        ++match;
    }
    return 0;
}

static void print_value(const char *name, uint64_t value)
{
    char buffer[100];
    const char hex[] = "0123456789abcdef";
    unsigned n = 0;
    while (*name && n < 75) buffer[n++] = *name++;
    buffer[n++] = '='; buffer[n++] = '0'; buffer[n++] = 'x';
    for (int i = 60; i >= 0; i -= 4) buffer[n++] = hex[(value >> i) & 15];
    buffer[n] = 0;
    puts(buffer);
}

static void memory_map(const char *command, char *args)
{
    (void)command; (void)args;
    dt_node_t *tree = prepared_tree ? (void *)prepared_tree : gDeviceTree;
    uint32_t length = prepared_args_view ? prepared_args_view->deviceTreeLength : gBootArgs->deviceTreeLength;
    uint32_t checked = 0;
    if (dt_check(tree, length, &checked) || checked != length) {
        puts("a7memmap: invalid device tree; no ranges read"); return;
    }
    dt_node_t *node = dt_find(tree, "/chosen/memory-map");
    if (!node) { puts("a7memmap: missing chosen/memory-map"); return; }
    /* Read only the four handoff objects. Avoid callbacks through Pongo's
     * legacy 32-bit DT ABI and unbounded diagnostic console output. */
    static const char *names[] = {"SEPFW", "TrustCache", "DeviceTree", "BootArgs"};
    for (unsigned i = 0; i < sizeof(names) / sizeof(names[0]); ++i) {
        uint32_t size = 0;
        void *value = dt_prop(node, names[i], &size);
        if (value && size == sizeof(struct memmap)) {
            struct memmap range;
            memcpy(&range, value, sizeof(range));
            puts(names[i]);
            print_value("  address", range.addr);
            print_value("  size", range.size);
        }
    }
}

/* Read-only A7 handoff evidence. iBoot's SEPFW map is a reservation; its
 * existence does not establish that it contains firmware or that SEP booted.
 * Never drain the receive FIFO here: Pongo owns it until the kernel handoff.
 */
static void sep_snapshot(const char *command, char *args)
{
    (void)command; (void)args;
    if (socnum != 0x8960) {
        puts("a7sepinfo: requires S5L8960X");
        return;
    }
    print_value("sep.soc", socnum);
    volatile uint32_t *tz = (void *)(gIOBase + 0x900);
    print_value("tz0.reg2", tz[2]);
    print_value("tz1.reg3", tz[3]);
    print_value("tz0.lock", tz[4]);
    print_value("tz1.lock", tz[5]);
    print_value("tz0.base", 0x800000000ULL + ((uint64_t)(tz[2] & 0xffff) << 20));
    print_value("tz0.end", 0x800000000ULL + ((uint64_t)((tz[2] >> 16) + 1) << 20));
    dt_node_t *sep = dt_find(gDeviceTree, "/arm-io/sep");
    uint32_t size = 0;
    uint64_t *reg = sep ? dt_prop(sep, "reg", &size) : NULL;
    if (!reg || size < 16 || reg[0] != 0x0d000000) {
        puts("a7sepinfo: unrecognized A7 SEP register range");
        return;
    }
    /* Native AppleA7IOPV1 uses +0x1000, with the receive FIFO at +0x1038.
     * Pongo's generic +0x4000 / +0x4034 layout does not support A7. */
    print_value("sep.device-tree.register-base", gIOBase + reg[0]);
    print_value("sep.device-tree.register-size", reg[1]);
    volatile uint32_t *mailbox = (void *)(gIOBase + reg[0] + 0x1000);
    print_value("sep.mailbox.send-status", mailbox[2]);
    print_value("sep.mailbox.receive-status", mailbox[8]);
    uint32_t *booted = dt_prop(sep, "sepfw-booted", &size);
    print_value("sep.booted-property-present", booted != NULL);
    if (booted && size == 4) print_value("sep.booted-property", *booted);
    dt_node_t *chosen = dt_find(gDeviceTree, "/chosen");
    uint32_t *loaded = chosen ? dt_prop(chosen, "sepfw-loaded", &size) : NULL;
    print_value("sep.loaded-property-present", loaded != NULL);
    if (loaded && size == 4) print_value("sep.loaded-property", *loaded);
    dt_node_t *map = dt_find(gDeviceTree, "/chosen/memory-map");
    struct memmap *fw = map ? dt_prop(map, "SEPFW", &size) : NULL;
    if (fw && size == sizeof(*fw) && fw->addr >= 0x800000000ULL &&
        fw->addr <= 0x840000000ULL - 32 && fw->size >= 32 &&
        fw->size <= 0x840000000ULL - fw->addr) {
        print_value("sep.firmware.reservation-address", fw->addr);
        print_value("sep.firmware.reservation-size", fw->size);
        /* Only the first 32 bytes of the firmware reservation are read. */
        unsigned char *prefix = (void *)(kCacheableView + fw->addr - 0x800000000ULL);
        uint64_t word;
        for (unsigned i = 0; i < 4; ++i) {
            memcpy(&word, prefix + 8 * i, sizeof(word));
            print_value("sep.firmware.prefix-word", word);
        }
    }
    puts("a7sepinfo: no ROM commands sent; receive FIFO untouched");
}

static void snapshot(const char *command, char *args)
{
    (void)command; (void)args;
    a7_exit_mark(0); /* Positive control while USB and Pongo mappings work. */
    a7_jump_probe(gFramebuffer, gBootArgs->Video.v_rowBytes);
    cache_clean_and_invalidate(gFramebuffer, gBootArgs->Video.v_rowBytes * 16);
    puts("A7 loader snapshot v2 (handoff trace)");
    print_value("handoff.abi", a7_native_handoff_abi);
    print_value("trace.framebuffer", (uint64_t)gFramebuffer);
    print_value("trace.cell0", ((volatile uint32_t *)gFramebuffer)[256]);
    print_value("trace.jump_probe", *(volatile uint32_t *)((uint64_t)gFramebuffer +
        8 * gBootArgs->Video.v_rowBytes + 19 * 128));
    uint64_t reg;
#define CPU_REG(label, name) do { __asm__ volatile("mrs %0, " #name : "=r"(reg)); print_value(label, reg); } while (0)
    CPU_REG("cpu.CurrentEL", CurrentEL);
    CPU_REG("cpu.MMFR0", id_aa64mmfr0_el1);
    CPU_REG("cpu.PFR0", id_aa64pfr0_el1);
    CPU_REG("cpu.SCTLR", sctlr_el1);
    CPU_REG("cpu.TCR", tcr_el1);
    CPU_REG("cpu.CPACR", cpacr_el1);
    CPU_REG("cpu.TTBR0", ttbr0_el1);
    CPU_REG("cpu.TTBR1", ttbr1_el1);
    CPU_REG("cpu.HID1", s3_0_c15_c1_0);
#undef CPU_REG
    print_value("boot_args", (uint64_t)gBootArgs);
    print_value("entry", (uint64_t)gEntryPoint);
    print_value("virtBase", gBootArgs->virtBase);
    print_value("physBase", gBootArgs->physBase);
    print_value("memSize", gBootArgs->memSize);
    print_value("topOfKernelData", gTopOfKernelData);
    print_value("deviceTree", (uint64_t)gBootArgs->deviceTreeP);
    print_value("deviceTreeLength", gBootArgs->deviceTreeLength);
    print_value("video.base", gBootArgs->Video.v_baseAddr);
    print_value("video.display", gBootArgs->Video.v_display);
    print_value("video.rowBytes", gBootArgs->Video.v_rowBytes);
    print_value("video.width", gBootArgs->Video.v_width);
    print_value("video.height", gBootArgs->Video.v_height);
    print_value("video.depth", gBootArgs->Video.v_depth);
    print_value("iOS12.bootFlags", *(uint64_t *)((char *)gBootArgs + 0x170));
    print_value("iOS12.memSizeActual", *(uint64_t *)((char *)gBootArgs + 0x178));
    print_value("ioBase", gIOBase);
    dt_node_t *sep = dt_find(gDeviceTree, "/arm-io/sep");
    uint32_t sep_length = 0;
    uint32_t *booted = sep ? dt_prop(sep, "sepfw-booted", &sep_length) : NULL;
    print_value("sep.booted-property-present", booted != NULL);
    if (booted && sep_length == 4) print_value("sep.booted-property", *booted);
}

static void handoff(void)
{
    if (!prepared_args) panic("a7load must precede bootx");
    puts("A7 P0: handing off to prepared XNU");
    struct a7_boot_args *next = (void *)((uint64_t)prepared_args - 0x800000000ULL + kCacheableView);
    uint64_t video = (uint64_t)gFramebuffer;
    for (unsigned y = 0; y < 8; y++)
        for (unsigned x = 0; x < 128; x++)
            *(volatile uint32_t *)(video + y * next->Video.v_rowBytes + x * 4) = 0xff3030;
    cache_clean_and_invalidate((void *)video, next->Video.v_rowBytes * 8);
    a7_native_kernel_handoff = prepared_handoff_mode;
    gBootArgs = (boot_args *)prepared_args;
    gEntryPoint = (void *)prepared_entry;
}

static uint64_t round_up(uint64_t value, uint64_t alignment)
{
    return (value + alignment - 1) & ~(alignment - 1);
}

static void load_memory_image(const char *name)
{
    uint64_t size = round_up(loader_xfer_recv_count, 0x4000);
    void *image = alloc_static(size);
    memset(image, 0, size);
    memcpy(image, loader_xfer_recv_data, loader_xfer_recv_count);
    struct a7_boot_args *next = prepared_args_view;
    dt_node_t *tree = prepared_tree ? (void *)prepared_tree : gDeviceTree;
    dt_node_t *node = dt_find(tree, "/chosen/memory-map");
    uint32_t length;
    struct memmap *map = dt_prop(node, name, &length);
    if (!map) map = dt_alloc_memmap(node, name);
    map->addr = vatophys_static(image);
    map->size = size;
    cache_clean_and_invalidate(image, size);
    if (next) {
        next->topOfKernelData = gTopOfKernelData;
        cache_clean_and_invalidate(tree, next->deviceTreeLength);
        cache_clean_and_invalidate(next, sizeof(*next));
    }
    puts(name);
    print_value("image.address", map->addr);
    print_value("image.size", map->size);
}

static void load_ramdisk(const char *command, char *args)
{
    (void)command; (void)args;
    load_memory_image("RAMDisk");
}

static void load_trustcache(const char *command, char *args)
{
    (void)command; (void)args;
    load_memory_image("TrustCache");
}

static uint64_t image_physical_base(uint64_t allocation, uint64_t virtual_base)
{
    // start.s creates 2 MiB bootstrap block mappings. The first loaded VA
    // and PA must have the same offset within a block, including prelink.
    return allocation + ((virtual_base - allocation) & (0x200000 - 1));
}

static void update_memory_range(dt_node_t *map, const char *name,
    uint64_t address, uint64_t size)
{
    uint32_t length = 0;
    void *value = dt_prop(map, name, &length);
    if (!value) return;
    if (length != sizeof(struct memmap)) panic("a7load: invalid memory-map range");
    struct memmap range = { address, size };
    memcpy(value, &range, sizeof(range));
}

static void add_amfi_boot_property(unsigned char *tree, uint32_t *length)
{
    dt_node_t *chosen = dt_find((dt_node_t *)tree, "/chosen");
    if (dt_prop(chosen, "amfi-only-platform-code", NULL)) return;
    unsigned char *tail = (void *)chosen->prop;
    for (uint32_t i = 0; i < chosen->nprop; ++i) {
        dt_prop_t *property = (void *)tail;
        tail += sizeof(*property) + round_up(property->len & 0x7fffffff, 4);
    }
    uint32_t size = sizeof(dt_prop_t) + sizeof(uint32_t);
    memmove(tail + size, tail, tree + *length - tail);
    dt_prop_t *property = (void *)tail;
    memset(property, 0, size);
    strlcpy(property->key, "amfi-only-platform-code", sizeof(property->key));
    property->len = sizeof(uint32_t);
    /* Zero permits ordinary code as well as platform code, matching this
     * ramdisk's explicit AMFI development boot arguments. */
    ++chosen->nprop;
    *length += size;
}

static void remove_secure_root_prefix(unsigned char *tree, uint32_t *length)
{
    dt_node_t *root = (void *)tree;
    unsigned char *cursor = (void *)root->prop;
    for (uint32_t i = 0; i < root->nprop; ++i) {
        dt_prop_t *property = (void *)cursor;
        uint32_t size = sizeof(*property) + round_up(property->len & 0x7fffffff, 4);
        if (!strcmp(property->key, "secure-root-prefix")) {
            memmove(cursor, cursor + size, tree + *length - cursor - size);
            --root->nprop;
            *length -= size;
            return;
        }
        cursor += size;
    }
}

/* Validate the uploaded software-only DT before using its node extents. */
static const unsigned char *dt_extent(const unsigned char *cursor,
    const unsigned char *end, unsigned depth)
{
    if (depth > 16 || cursor > end || (size_t)(end - cursor) < sizeof(dt_node_t))
        panic("a7dtpatch: invalid node");
    const dt_node_t *node = (const void *)cursor;
    cursor += sizeof(*node);
    for (uint32_t i = 0; i < node->nprop; ++i) {
        if ((size_t)(end - cursor) < sizeof(dt_prop_t)) panic("a7dtpatch: short property");
        const dt_prop_t *p = (const void *)cursor;
        uint64_t size = sizeof(*p) + round_up(p->len & 0x7fffffff, 4);
        if (!memchr(p->key, 0, sizeof(p->key)) || size > (uint64_t)(end - cursor))
            panic("a7dtpatch: invalid property");
        if (!strcmp(p->key, "AAPL,phandle")) panic("a7dtpatch: phandles are not permitted");
        cursor += size;
    }
    for (uint32_t i = 0; i < node->nchld; ++i) cursor = dt_extent(cursor, end, depth + 1);
    return cursor;
}

static void load_dt_patch(const char *command, char *args)
{
    (void)command; (void)args;
    const unsigned char *data = (void *)loader_xfer_recv_data;
    uint32_t size = loader_xfer_recv_count;
    if (prepared_args || filesystem_patch || size < sizeof(dt_node_t) || size > 16384)
        panic("a7dtpatch: upload one fragment before a7load");
    if (dt_extent(data, data + size, 0) != data + size)
        panic("a7dtpatch: trailing bytes");
    dt_node_t *root = (void *)data;
    if (root->nprop != 1 || root->nchld != 2 ||
        !dt_find(root, "/filesystems/fstab") || !dt_find(root, "/osenvironments"))
        panic("a7dtpatch: expected filesystems and osenvironments only");
    filesystem_patch = alloc_static(round_up(size, 0x4000));
    memcpy(filesystem_patch, data, size);
    filesystem_patch_size = size;
    print_value("ios13.dt-fragment-bytes", size);
}

static void set_dt_property(unsigned char *tree, uint32_t *length, uint32_t capacity,
    const char *path, const char *name, const void *value, uint32_t size)
{
    dt_node_t *node = dt_find((void *)tree, path);
    if (!node) panic("a7load: missing DT property parent");
    unsigned char *cursor = (void *)node->prop;
    for (uint32_t i = 0; i < node->nprop; ++i) {
        dt_prop_t *p = (void *)cursor;
        uint32_t old_size = sizeof(*p) + round_up(p->len & 0x7fffffff, 4);
        if (!strcmp(p->key, name)) {
            memmove(cursor, cursor + old_size, tree + *length - cursor - old_size);
            *length -= old_size;
            --node->nprop;
            break;
        }
        cursor += old_size;
    }
    uint32_t new_size = sizeof(dt_prop_t) + round_up(size, 4);
    if (*length > capacity || new_size > capacity - *length) panic("a7load: DT capacity exceeded");
    memmove(cursor + new_size, cursor, tree + *length - cursor);
    dt_prop_t *p = (void *)cursor;
    memset(p, 0, new_size);
    strlcpy(p->key, name, sizeof(p->key));
    p->len = size;
    memcpy(p->val, value, size);
    ++node->nprop;
    *length += new_size;
}

/* N51/N53 A7 phones have 1 GiB at 0x800000000. This describes physical
 * DRAM, including the TZ0 and display reservations, not allocator bounds. */
static void apply_ios14_dram(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    const uint64_t base = 0x800000000ULL;
    const uint64_t size = 0x40000000ULL;
    set_dt_property(tree, length, capacity, "/chosen", "dram-base", &base, sizeof(base));
    set_dt_property(tree, length, capacity, "/chosen", "dram-size", &size, sizeof(size));
    print_value("ios14.dram-base", base);
    print_value("ios14.dram-size", size);
}

/* Darwin 20 sizes the NVRAM image before importing iBoot's proxy bytes. */
static void apply_ios14_nvram(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    uint32_t size;
    dt_prop(dt_find((void *)tree, "/chosen"), "nvram-proxy-data", &size);
    set_dt_property(tree, length, capacity, "/chosen", "nvram-total-size", &size, sizeof(size));
    print_value("ios14.nvram-total-size", size);
}

/* A7 legacy power-domain records: four header bytes and a 16-byte name.
 * N53 16H81 and 18H17 insert four power-state selector bytes before the name.
 * The legacy A7 table has no selector mapping, as on the J96 18H17 table. */
static void apply_ios14_power_domains(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    uint32_t size;
    const unsigned char *old = dt_prop(dt_find((void *)tree, "/arm-io/pmgr"), "power-domains", &size);
    /* Native 12.5.x iBoot already supplies the three 24-byte A7 records. */
    if (size == 72) return;
    if (size != 60) panic("a7load: unexpected iOS14 PMGR power-domains size");
    uint32_t count = size / 20;
    unsigned char converted[count * 24];
    for (uint32_t i = 0; i < count; ++i) {
        memcpy(converted + i * 24, old + i * 20, 4);
        memset(converted + i * 24 + 4, 0, 4);
        memcpy(converted + i * 24 + 8, old + i * 20 + 4, 16);
    }
    set_dt_property(tree, length, capacity, "/arm-io/pmgr", "power-domains", converted, sizeof(converted));
    print_value("ios14.power-domain-count", count);
}

static void reverse_word(unsigned char *value)
{
    unsigned char t = value[0];
    value[0] = value[3];
    value[3] = t;
    t = value[1];
    value[1] = value[2];
    value[2] = t;
}

/* iBoot-4513 keeps the legacy A7 tree's scalar properties, but serializes
 * phandle fields and function-record headers in its newer byte order.  The
 * 16H81 IOKit path consumes the older representation.  Convert only those
 * typed fields; function payloads and opaque calibration blobs stay byte
 * exact. */
static unsigned char *normalize_ios12_node(unsigned char *cursor)
{
    dt_node_t *node = (void *)cursor;
    unsigned char *p = (unsigned char *)node->prop;
    for (uint32_t i = 0; i < node->nprop; ++i) {
        dt_prop_t *property = (void *)p;
        if (!strcmp(property->key, "AAPL,phandle") ||
            !strcmp(property->key, "interrupt-parent") ||
            !strcmp(property->key, "dma-parent") ||
            !strcmp(property->key, "iommu-parent") ||
            !strcmp(property->key, "dock")) {
            for (uint32_t off = 0; off < property->len; off += 4)
                reverse_word((unsigned char *)property->val + off);
        } else if (!strncmp(property->key, "function-", 9) && property->len >= 4) {
            reverse_word((unsigned char *)property->val);
        }
        p += sizeof(*property) + round_up(property->len, 4);
    }
    for (uint32_t i = 0; i < node->nchld; ++i)
        p = normalize_ios12_node(p);
    return p;
}

static void normalize_ios12_dt(unsigned char *tree)
{
    uint32_t size = 0;
    unsigned char *phandle = dt_prop((void *)tree, "AAPL,phandle", &size);
    if (!phandle || size != 4 || phandle[0] != 1) return;
    normalize_ios12_node(tree);
    print_value("ios12.dt-format", 1);
}

/* ApplePMGR 318.260.5 walks power-domains in 24-byte records.  Older iBoot
 * supplies the 20-byte A7 records, so add the selector field when needed;
 * native 4513 records already have the format the kernel consumes. */
static void apply_ios12_power_domains(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    uint32_t size;
    const unsigned char *old = dt_prop(dt_find((void *)tree, "/arm-io/pmgr"), "power-domains", &size);
    if (size == 72) return;
    if (size != 60) panic("a7load: unexpected iOS12 PMGR power-domains size");
    uint32_t count = size / 20;
    unsigned char converted[count * 24];
    for (uint32_t i = 0; i < count; ++i) {
        memcpy(converted + i * 24, old + i * 20, 4);
        memset(converted + i * 24 + 4, 0, 4);
        memcpy(converted + i * 24 + 8, old + i * 20 + 4, 16);
    }
    set_dt_property(tree, length, capacity, "/arm-io/pmgr", "power-domains", converted, sizeof(converted));
    print_value("ios12.power-domain-count", count);
}

/* 4513 stores the preloaded ANS image as segment-ranges and leaves the
 * legacy region fields empty.  The 16H81 RTBuddy path reads only these two
 * 64-bit fields before mapping the preloaded image. */
static void apply_ios12_ans_region(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    uint64_t base = 0x83f8000;
    uint64_t size = 0x8000;
    set_dt_property(tree, length, capacity, "/arm-io/ans/iop-ans-nub",
                    "region-base", &base, sizeof(base));
    set_dt_property(tree, length, capacity, "/arm-io/ans/iop-ans-nub",
                    "region-size", &size, sizeof(size));
    print_value("ios12.ans-region-base", base);
    print_value("ios12.ans-region-size", size);
}

/* The old GPIO function payload already contains pin and configuration.
 * EDT GPIO descriptors append the controller role to those same eight bytes. */
static void apply_ios14_i2c_gpio(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    const char *paths[] = {"/arm-io/i2c0", "/arm-io/i2c1", "/arm-io/i2c2", "/arm-io/i2c3"};
    const char *old_names[] = {"function-iic_sda", "function-iic_scl"};
    const char *names[] = {"gpio-iic_sda", "gpio-iic_scl"};
    for (unsigned i = 0; i < sizeof(paths) / sizeof(paths[0]); ++i) {
        if (!dt_find((void *)tree, paths[i])) continue;
        for (unsigned j = 0; j < 2; ++j) {
            const unsigned char *old = dt_prop(dt_find((void *)tree, paths[i]), old_names[j], 0);
            unsigned char descriptor[12];
            memcpy(descriptor, old + 8, 8);
            memcpy(descriptor + 8, "AP\0", 4);
            set_dt_property(tree, length, capacity, paths[i], names[j], descriptor, sizeof(descriptor));
        }
    }
}

/* 16H81/18H17 AppleARMPMUCharger obtains its power source through dock_parent.
 * Reuse the A7 dock reference already supplied to the USB device. */
static void apply_ios14_charger_dock(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    unsigned char reference[8];
    const void *value = dt_prop(dt_find((void *)tree, "/arm-io/usb-complex/usb-device"), "function-dock_parent", 0);
    memcpy(reference, value, sizeof(reference));
    set_dt_property(tree, length, capacity, "/charger", "function-dock_parent", reference, sizeof(reference));
}

/* IODARTFamily 237 reads dead-mappings as uint64_t address/length pairs.
 * The A7 JPEG reservation uses the same values in two uint32_t cells. */
static void apply_ios14_jpeg_mapping(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    const char *path = "/arm-io/dart-jpeg/mapper-jpeg";
    uint32_t size;
    const void *value = dt_prop(dt_find((void *)tree, path), "dead-mappings", &size);
    if (size == 16) return;
    uint32_t old[2];
    memcpy(old, value, sizeof(old));
    const uint64_t mapping[2] = {old[0], old[1]};
    set_dt_property(tree, length, capacity, path, "dead-mappings", mapping, sizeof(mapping));
}

static void append_software_dt(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    if (!filesystem_patch) panic("a7load: filesystem profile requires a7dtpatch");
    dt_node_t *root = (void *)tree;
    dt_node_t *fragment = (void *)filesystem_patch;
    if (dt_find(root, "/filesystems") || dt_find(root, "/osenvironments"))
        panic("a7load: inherited DT already has filesystem nodes");
    dt_prop_t *name = (void *)fragment->prop;
    uint32_t prefix = sizeof(*fragment) + sizeof(*name) + round_up(name->len & 0x7fffffff, 4);
    uint32_t added = filesystem_patch_size - prefix;
    if (*length > capacity || added > capacity - *length) panic("a7load: DT fragment too large");
    memcpy(tree + *length, filesystem_patch + prefix, added);
    *length += added;
    root->nchld += 2;
}

static void ios13_root_device(const char *line, char *device, size_t line_size)
{
    const char *rd = line;
    while ((rd = strstr(rd, "rd="))) {
        if (rd == line || rd[-1] == ' ' || rd[-1] == '\t') {
            rd += 3;
            size_t prefix = !strncmp(rd, "disk0s1s", 8) ? 8 :
                !strncmp(rd, "disk1s", 6) ? 6 : 0;
            if (!prefix) break;
            const char *end = rd + prefix;
            while (*end >= '0' && *end <= '9') ++end;
            if (end == rd + prefix || (*end && *end != ' ' && *end != '\t') ||
                end - line >= line_size) break;
            memcpy(device, rd, end - rd);
            device[end - rd] = 0;
            return;
        }
        ++rd;
    }
    panic("a7load: ios13 bundle requires rd=disk0s1s<N> or rd=disk1s<N>");
}

static void apply_ios13_dt(unsigned char *tree, uint32_t *length, uint32_t capacity,
                           const char *device)
{
    append_software_dt(tree, length, capacity);
    static const char *properties[] = {
        "amfi-allows-trust-cache-load", "amfi-only-platform-code",
        "disable-accessory-firmware", "disable-av-content-protection",
        "disable-transport-rm", "display-boot-rotation", "ephemeral-storage",
        "max-env-partition", "max-env-var-data-size", "max-env-var-name-size",
        "protected-data-access", "sepfw-load-at-boot", "use-recovery-securityd"
    };
    for (unsigned i = 0; i < sizeof(properties) / sizeof(properties[0]); ++i) {
        uint32_t value = !strcmp(properties[i], "protected-data-access") ||
            !strcmp(properties[i], "sepfw-load-at-boot");
        set_dt_property(tree, length, capacity, "/chosen", properties[i], &value, 4);
    }
    const char environment[32] = {0};
    set_dt_property(tree, length, capacity, "/chosen", "osenvironment", environment, sizeof(environment));
    /* IOFindBSDRoot tries the inherited container match before rd=. */
    static const char format[] =
        "<dict><key>IOProviderClass</key><string>IOService</string>"
        "<key>BSD Name</key><string>%s</string></dict>";
    char root_matching[sizeof(format) + sizeof(((struct a7_boot_args_17 *)0)->CommandLine)];
    int size = snprintf(root_matching, sizeof(root_matching), format, device);
    set_dt_property(tree, length, capacity, "/chosen", "root-matching", root_matching, size + 1);
    uint32_t zero = 0;
    set_dt_property(tree, length, capacity, "/arm-io/sep/iop-sep-nub", "rom-panic-bytes", &zero, 4);
    print_value("ios13.deviceTreeLength", *length);
    puts("ios13.filesystems: System role=1, Data role=64; no Baseband-Data/xART/Update mounts");
    snprintf(root_matching, sizeof(root_matching), "ios13.root-device: %s (chosen/root-matching)", device);
    puts(root_matching);
}

static void apply_ios14_recovery_dt(unsigned char *tree, uint32_t *length, uint32_t capacity)
{
    append_software_dt(tree, length, capacity);
    /* Values from 18H17 /osenvironments/recovery-environment. The uploaded
     * fragment already selects its ephemeral recovery-data fstab. */
    static const struct { const char *name; uint32_t value; } properties[] = {
        {"ephemeral-storage", 1}, {"sepfw-load-at-boot", 0},
        {"protected-data-access", 0}, {"amfi-allows-trust-cache-load", 1},
        {"disable-av-content-protection", 1}, {"use-recovery-securityd", 1},
        {"disable-accessory-firmware", 1}
    };
    for (unsigned i = 0; i < sizeof(properties) / sizeof(properties[0]); ++i)
        set_dt_property(tree, length, capacity, "/chosen", properties[i].name,
                        &properties[i].value, sizeof(properties[i].value));
    const char environment[32] = "recovery";
    set_dt_property(tree, length, capacity, "/chosen", "osenvironment", environment, sizeof(environment));
    const char root_matching[] =
        "<dict><key>IOProviderClass</key><string>IOService</string>"
        "<key>BSD Name</key><string>md0</string></dict>";
    set_dt_property(tree, length, capacity, "/chosen", "root-matching", root_matching, sizeof(root_matching));
    puts("ios14.recovery: native recovery environment; md0 root; ephemeral RAM data");
}

/* XNU reclaims the prefix below its lowest boot object (TrustCache), and
 * does not map arbitrary gaps between TrustCache and kernel segments. Keep
 * SEPFW in the writable boot-data tail after the kernel, before topOfKernelData.
 * Align it for the 16K VM page size instead of the inherited N51 4K slot.
 */
static uint64_t relocate_sep_firmware(uint64_t *length)
{
    dt_node_t *map = dt_find(gDeviceTree, "/chosen/memory-map");
    uint32_t size = 0;
    void *property = map ? dt_prop(map, "SEPFW", &size) : NULL;
    struct memmap original;
    if (!property || size != sizeof(original))
        panic("a7load: missing SEPFW reservation");
    memcpy(&original, property, sizeof(original));
    if (!original.size || original.size > 0x1000000 ||
        original.addr < gBootArgs->physBase ||
        original.addr - gBootArgs->physBase > gBootArgs->memSize ||
        original.size > gBootArgs->memSize - (original.addr - gBootArgs->physBase))
        panic("a7load: invalid SEPFW reservation");
    *length = round_up(original.size, 0x4000);
    unsigned char *copy = alloc_static(*length);
    uint64_t physical = vatophys_static(copy);
    if ((physical & 0x3fff) ||
        (physical < original.addr + original.size && original.addr < physical + *length))
        panic("a7load: overlapping SEPFW relocation");
    memcpy(copy, (void *)(kCacheableView + original.addr - 0x800000000ULL), original.size);
    memset(copy + original.size, 0, *length - original.size);
    cache_clean_and_invalidate(copy, *length);
    print_value("new.SEPFW.address", physical);
    print_value("new.SEPFW.size", *length);
    return physical;
}

/* Under non-secure handoff there is no Watchtower EL3 monitor. Stub the single
 * monitor_call (smc #0x11; ret) to mov x0, #0; ret so stock and custom kernels
 * run their native idle/WFI paths without a7.no-monitor=1 or custom DT gates. */
static int patch_monitor_call(const struct mach_header_64 *header,
                              unsigned char *image, uint64_t base)
{
    const unsigned char *p = (const unsigned char *)(header + 1);
    uint64_t found_va = 0;
    uint32_t *found_ptr = NULL;
    unsigned count = 0;
    for (uint32_t i = 0; i < header->ncmds; i++) {
        const struct load_command *lc = (const void *)p;
        if (lc->cmd == LC_SEGMENT_64) {
            const struct segment_command_64 *seg = (const void *)p;
            if (!strncmp(seg->segname, "__TEXT_EXEC", 16) && seg->filesize >= 8) {
                uint32_t *words = (uint32_t *)(image + (seg->vmaddr - base));
                uint64_t nwords = seg->filesize / 4;
                for (uint64_t j = 0; j + 1 < nwords; ++j) {
                    if (words[j] == 0xd4000223U && words[j + 1] == 0xd65f03c0U) {
                        found_va = seg->vmaddr + j * 4;
                        found_ptr = &words[j];
                        ++count;
                    }
                }
            }
        }
        p += lc->cmdsize;
    }
    if (count > 1) {
        puts("a7load: unexpected multiple monitor_call sites");
        return -1;
    }
    if (count == 1) {
        *found_ptr = 0xd2800000U;
    }
    print_value("monitor_call.patched", found_va);
    return 0;
}

static void load_kernel(const char *command, char *args)
{
    (void)command;
    struct mach_header_64 *header = (void *)loader_xfer_recv_data;
    if (loader_xfer_recv_count < sizeof(*header) || header->magic != MH_MAGIC_64 ||
        header->cputype != 0x100000c || header->filetype != MH_EXECUTE ||
        header->sizeofcmds > loader_xfer_recv_count - sizeof(*header)) {
        puts("a7load: expected an arm64 Mach-O kernelcache"); return;
    }
    uint64_t base = UINT64_MAX, text_base = 0, end = 0, entry = 0;
    unsigned char *p = (void *)(header + 1);
    unsigned char *limit = p + header->sizeofcmds;
    for (uint32_t i = 0; i < header->ncmds; i++) {
        struct load_command *lc = (void *)p;
        if (p + sizeof(*lc) > limit || lc->cmdsize < sizeof(*lc) || p + lc->cmdsize > limit) {
            puts("a7load: invalid Mach-O commands"); return;
        }
        if (lc->cmd == LC_SEGMENT_64) {
            struct segment_command_64 *seg = (void *)p;
            if (lc->cmdsize < sizeof(*seg) || seg->filesize > seg->vmsize ||
                seg->fileoff > loader_xfer_recv_count ||
                seg->filesize > loader_xfer_recv_count - seg->fileoff) {
                puts("a7load: invalid segment extent"); return;
            }
            if (!strcmp(seg->segname, "__TEXT")) text_base = seg->vmaddr;
            if (seg->vmsize) {
                if (seg->vmaddr > UINT64_MAX - seg->vmsize) {
                    puts("a7load: overflowing segment extent"); return;
                }
                // Native prelinked code/constant segments precede __TEXT.
                // Preserve their link addresses within one physical span.
                if (seg->vmaddr < base) base = seg->vmaddr;
                if (seg->vmaddr + seg->vmsize > end) end = seg->vmaddr + seg->vmsize;
            }
        }
        if (lc->cmd == LC_UNIXTHREAD && lc->cmdsize >= 16 + 34 * 8)
            entry = *(uint64_t *)(p + 16 + 32 * 8);
        p += lc->cmdsize;
    }
    if (text_base != 0xfffffff007004000ULL || end <= base || end - base > 64 * 1024 * 1024 ||
        entry < base || entry >= end) {
        puts("a7load: unsupported link address, size or entry"); return;
    }
    p = (void *)(header + 1);
    for (uint32_t i = 0; i < header->ncmds; i++) {
        struct load_command *lc = (void *)p;
        if (lc->cmd == LC_SEGMENT_64) {
            struct segment_command_64 *seg = (void *)p;
            if (seg->vmsize && (seg->vmaddr < base || seg->vmaddr + seg->vmsize > end)) {
                puts("a7load: segment outside kernel span"); return;
            }
        }
        p += lc->cmdsize;
    }
    const char *line = *args ? args : "-v keepsyms=1 debug=0x14e serial=0 a7.usb=0 a7.boot-stop=0 radar_20804515=0 a7.handoff-ns=1 cpus=1 wfi=0 jtag=1";
    uint64_t sepfw_size = 0, sepfw_pa = 0;
    uint64_t image_size = round_up(end - base, 0x4000);
    uint64_t dt_size = round_up(gBootArgs->deviceTreeLength + filesystem_patch_size + 4096, 0x4000);
    unsigned char *allocation = alloc_static(image_size + dt_size + 0x208000);
    if (has_boot_token(line, "a7.ios12=1") || has_boot_token(line, "a7.ios13=1") ||
        has_boot_token(line, "a7.disk=1") || has_boot_token(line, "a7.sep=1"))
        sepfw_pa = relocate_sep_firmware(&sepfw_size);
    uint64_t allocation_pa = vatophys_static(allocation);
    uint64_t kernel_pa = image_physical_base(allocation_pa, base);
    unsigned char *image = allocation + kernel_pa - allocation_pa;
    memset(image, 0, image_size);
    p = (void *)(header + 1);
    for (uint32_t i = 0; i < header->ncmds; i++) {
        struct load_command *lc = (void *)p;
        if (lc->cmd == LC_SEGMENT_64) {
            struct segment_command_64 *seg = (void *)p;
            if (seg->filesize) memcpy(image + seg->vmaddr - base,
                loader_xfer_recv_data + seg->fileoff, seg->filesize);
        }
        p += lc->cmdsize;
    }
    uint64_t old_dt_pa = (uint64_t)gBootArgs->deviceTreeP - gBootArgs->virtBase + gBootArgs->physBase;
    unsigned char *dt = image + image_size;
    memcpy(dt, (void *)(old_dt_pa - 0x800000000ULL + kCacheableView), gBootArgs->deviceTreeLength);
    struct a7_boot_args *next = (void *)(dt + dt_size);
    const int ios17 = has_boot_token(line, "a7.ios17=1");
    struct a7_boot_args_17 *next17 = (void *)next;
    size_t line_size = ios17 ? sizeof(next17->CommandLine) : sizeof(next->CommandLine);
    memset(next, 0, ios17 ? sizeof(*next17) : sizeof(*next));
    memcpy(next, gBootArgs, __builtin_offsetof(struct a7_boot_args, CommandLine));
    uint32_t checked_dt_size = 0;
    if (dt_check((void *)dt, next->deviceTreeLength, &checked_dt_size))
        panic("a7load: invalid inherited DeviceTree");
    /* Firmware can include zero alignment bytes in deviceTreeLength. New
     * root children must follow the last parsed node, before that padding. */
    for (uint32_t i = checked_dt_size; i < next->deviceTreeLength; ++i)
        if (dt[i]) panic("a7load: nonzero trailing DeviceTree bytes");
    print_value("inherited.deviceTreeParsedLength", checked_dt_size);
    next->deviceTreeLength = checked_dt_size;
    next->Revision = 2;
    next->Version = 2;
    /* Keep inherited RAM-backed objects (notably TrustCache) in the physical
     * aperture. Relocating the image does not relocate those DT references. */
    next->physBase = gBootArgs->physBase;
    next->virtBase = base - (kernel_pa - next->physBase);
    next->memSize = gBootArgs->memSize;
    uint64_t flags = *(uint64_t *)((char *)gBootArgs + 0x170);
    uint64_t actual = *(uint64_t *)((char *)gBootArgs + 0x178);
    if (!actual) actual = gBootArgs->memSize;
    if (ios17) {
        next17->bootFlags = flags;
        next17->memSizeActual = actual;
    } else {
        next->bootFlags = flags;
        next->memSizeActual = actual;
    }
    next->deviceTreeP = (void *)(next->virtBase + vatophys_static(dt) - next->physBase);
    /* Pongo aliases the framebuffer; XNU needs its physical address. */
    uint64_t video = gBootArgs->Video.v_baseAddr & ~3ULL;
    if (video >= kCacheableView && video < 0x800000000ULL)
        video = vatophys_static((void *)video);
    next->Video.v_baseAddr = video | 1;
    next->Video.v_display = 0;
    if (has_boot_token(line, "a7.ios13=1") || has_boot_token(line, "a7.disk=1")) {
        char device[sizeof(next17->CommandLine)];
        ios13_root_device(line, device, line_size);
        apply_ios13_dt(dt, &next->deviceTreeLength, dt_size, device);
    }
    if (has_boot_token(line, "a7.recoveryfs=1"))
        apply_ios14_recovery_dt(dt, &next->deviceTreeLength, dt_size);
    if (has_boot_token(line, "rd=md0")) {
        /* This uploaded RAM root has no hardware AES SecureRoot callback.
         * Use AppleARMPE's existing no-prefix initialization branch. */
        remove_secure_root_prefix(dt, &next->deviceTreeLength);
        add_amfi_boot_property(dt, &next->deviceTreeLength);
    }
    if (has_boot_token(line, "a7.ios12=1")) {
        normalize_ios12_dt(dt);
        apply_ios12_power_domains(dt, &next->deviceTreeLength, dt_size);
        apply_ios14_charger_dock(dt, &next->deviceTreeLength, dt_size);
        apply_ios12_ans_region(dt, &next->deviceTreeLength, dt_size);
    }
    const int ios16_or_17 = ios17 || has_boot_token(line, "a7.ios16=1");
    const int ios15_to_17 = ios16_or_17 || has_boot_token(line, "a7.ios15=1");
    if (has_boot_token(line, "a7.ios14=1") || ios15_to_17) {
        apply_ios14_power_domains(dt, &next->deviceTreeLength, dt_size);
        apply_ios14_charger_dock(dt, &next->deviceTreeLength, dt_size);
    }
    if (has_boot_token(line, "a7.ios12=1")) {
        /* 4513 iBEC marks its preloaded ANS as running at handoff. The
         * 3406 tree lacks this flag; 16H81 RTBuddy then waits indefinitely
         * for an ANS firmware service instead of adopting the boot IOP. */
        uint32_t running = 1;
        set_dt_property(dt, &next->deviceTreeLength, dt_size,
                        "/arm-io/ans/iop-ans-nub", "running", &running, sizeof(running));
        /* The inherited ANS completes hello/roll-call but remains Ready.
         * Use RTBuddy's native resume path to request the ON power state. */
        set_dt_property(dt, &next->deviceTreeLength, dt_size,
                        "/arm-io/ans/iop-ans-nub", "quiesced", &running, sizeof(running));
    }
    if (has_boot_token(line, "a7.ios14=1") || ios15_to_17) {
        apply_ios14_dram(dt, &next->deviceTreeLength, dt_size);
        apply_ios14_nvram(dt, &next->deviceTreeLength, dt_size);
        set_dt_property(dt, &next->deviceTreeLength, dt_size, "/arm-io/gpio", "role", "AP", sizeof("AP"));
        apply_ios14_i2c_gpio(dt, &next->deviceTreeLength, dt_size);
        apply_ios14_jpeg_mapping(dt, &next->deviceTreeLength, dt_size);
    }
    if (ios15_to_17) {
        const char *compatible = dt_prop((void *)dt, "compatible", NULL);
        if (compatible[0] == 'J' && (compatible[1] == '7' || compatible[1] == '8'))
            set_dt_property(dt, &next->deviceTreeLength, dt_size,
                            "/product", "ui-pinned-app", "", 0);
        uint32_t nvram_size;
        dt_prop(dt_find((void *)dt, "/chosen"), "nvram-proxy-data", &nvram_size);
        set_dt_property(dt, &next->deviceTreeLength, dt_size,
                        "/chosen", "nvram-bank-size", &nvram_size, sizeof(nvram_size));
        if (ios16_or_17) {
            uint32_t bank_count = 1, current_bank = 0;
            set_dt_property(dt, &next->deviceTreeLength, dt_size,
                            "/chosen", "nvram-bank-count", &bank_count, sizeof(bank_count));
            set_dt_property(dt, &next->deviceTreeLength, dt_size,
                            "/chosen", "nvram-current-bank", &current_bank, sizeof(current_bank));
        }
        uint32_t quiesced = 1;
        set_dt_property(dt, &next->deviceTreeLength, dt_size,
                        "/arm-io/ans/iop-ans-nub", "quiesced", &quiesced, sizeof(quiesced));
    }
    if (has_boot_token(line, "a7.sep=1") || ios15_to_17) {
        uint32_t panic_bytes = ios15_to_17 ? 48 : 0;
        set_dt_property(dt, &next->deviceTreeLength, dt_size,
            "/arm-io/sep/iop-sep-nub", "rom-panic-bytes", &panic_bytes, sizeof(panic_bytes));
    }
    /* Native PMGR's diagnostic boot arguments require PE's debug-enabled
     * property. Change only our RAM copy and only on an explicit request.
     */
    if (has_boot_token(line, "a7.debug-enabled=1")) {
        dt_node_t *chosen = dt_find((dt_node_t *)dt, "/chosen");
        uint32_t length = 0;
        uint32_t *enabled = chosen ? dt_prop(chosen, "debug-enabled", &length) : NULL;
        if (!enabled || length != sizeof(*enabled))
            panic("a7load: missing 32-bit chosen/debug-enabled");
        *enabled = 1;
        print_value("new.debug-enabled", *enabled);
    }
    prepared_handoff_mode = strstr(line, "a7.handoff-stock=1") ? 0 :
        strstr(line, "a7.handoff-ns=1") ? 2 : 1;
    if (prepared_handoff_mode == 2 && a7_native_handoff_abi != 2)
        panic("Non-secure handoff requires Pongo A7 ABI 2");
    if (socnum == 0x8960 && prepared_handoff_mode == 2) {
        if (patch_monitor_call(header, image, base)) return;
    }
    int want_reset = has_boot_token(line, "a7.secondary-reset=1") ||
        (socnum == 0x8960 && prepared_handoff_mode == 2 &&
         !has_boot_token(line, "a7.secondary-reset=0"));
    if (want_reset) {
#ifdef A7_SECONDARY_RESET
        if (socnum != 0x8960 || prepared_handoff_mode != 2) {
            puts("a7load: secondary reset requires A7 non-secure handoff");
            return;
        }
        uint64_t reset_page = 0;
        prepared_args = NULL;
        prepared_args_view = NULL;
        prepared_tree = NULL;
        if (a7_install_secondary_reset(header, loader_xfer_recv_count, dt,
                next->deviceTreeLength, base, end, kernel_pa, true, &reset_page)) return;
        struct memmap reset_range = {reset_page, 0x4000};
        set_dt_property(dt, &next->deviceTreeLength, dt_size, "/chosen/memory-map",
                        "A7SecondaryReset", &reset_range, sizeof(reset_range));
        uint32_t ready = 1;
        set_dt_property(dt, &next->deviceTreeLength, dt_size, "/chosen",
                        "a7-wfi-reset", &ready, sizeof(ready));
        dt_node_t *chosen = dt_find((void *)dt, "/chosen");
        dt_node_t *memory_map = dt_find((void *)dt, "/chosen/memory-map");
        const unsigned char *marker = dt_prop(chosen, "a7-wfi-reset", NULL);
        const unsigned char *range = dt_prop(memory_map, "A7SecondaryReset", NULL);
        print_value("secondary_reset.ready_offset", marker - dt);
        print_value("secondary_reset.range_offset", range - dt);
#else
        if (has_boot_token(line, "a7.secondary-reset=1")) {
            puts("a7load: this loader has no secondary reset service");
            return;
        }
#endif
    }
    strlcpy(ios17 ? next17->CommandLine : next->CommandLine, line, line_size);
    if (has_boot_token(line, "a7.ios12=1")) {
        /* XNU 4903 has a 256-byte command line; its two 64-bit tail
         * fields are at 0x170/0x178 rather than 6153's 0x2d0/0x2d8. */
        memcpy((char *)next + 0x170, &next->bootFlags, 16);
    }
    next->topOfKernelData = gTopOfKernelData;
    prepared_args = (void *)vatophys_static(next);
    prepared_args_view = next;
    prepared_tree = dt;
    prepared_entry = kernel_pa + entry - base;
    dt_node_t *map = dt_find((dt_node_t *)dt, "/chosen/memory-map");
    if (!map) panic("a7load: missing memory-map");
    if (sepfw_pa) update_memory_range(map, "SEPFW", sepfw_pa, sepfw_size);
    update_memory_range(map, "BootArgs", (uint64_t)prepared_args, 0x4000);
    update_memory_range(map, "DeviceTree", vatophys_static(dt), next->deviceTreeLength);
    p = (void *)(header + 1);
    for (uint32_t i = 0; i < header->ncmds; i++) {
        struct load_command *lc = (void *)p;
        if (lc->cmd == LC_SEGMENT_64) {
            struct segment_command_64 *seg = (void *)p;
            char name[24] = "Kernel-";
            memcpy(name + 7, seg->segname, 16);
            update_memory_range(map, name, kernel_pa + seg->vmaddr - base, seg->vmsize);
        }
        p += lc->cmdsize;
    }
    checked_dt_size = 0;
    if (dt_check((void *)dt, next->deviceTreeLength, &checked_dt_size) ||
        checked_dt_size != next->deviceTreeLength)
        panic("a7load: final DeviceTree extent mismatch");
    cache_clean_and_invalidate(allocation, gTopOfKernelData - allocation_pa);
    print_value("new.physBase", next->physBase);
    print_value("new.virtBase", next->virtBase);
    print_value("new.memSize", next->memSize);
    print_value("new.kernel", kernel_pa);
    print_value("new.entry", prepared_entry);
    print_value("new.boot_args", (uint64_t)prepared_args);
    print_value("new.topOfKernelData", gTopOfKernelData);
    print_value("new.video", next->Video.v_baseAddr);
    print_value("new.handoff_mode", prepared_handoff_mode);
    puts("A7 image prepared; bootx commits the handoff");
}

void module_entry(void)
{
    preboot_hook = handoff;
    command_register("a7info", "snapshot inherited A7 boot state", snapshot);
    command_register("a7dtpatch", "retain iOS13 filesystem fragment before a7load", load_dt_patch);
    command_register("a7memmap", "show inherited physical memory-map ranges", memory_map);
    command_register("a7sepinfo", "read A7 TZ/SEP handoff state without ROM commands", sep_snapshot);
    command_register("a7ramdisk", "attach uploaded root ramdisk after a7load", load_ramdisk);
    command_register("a7trustcache", "retain uploaded boot trust caches before a7load", load_trustcache);
    command_register("a7load", "prepare uploaded Mach-O and boot_args", load_kernel);
}

char *module_name = "a7_xnu_loader";
struct pongo_exports exported_symbols[] = {{.name = 0, .value = 0}};
