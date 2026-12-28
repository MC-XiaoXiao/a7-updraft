/* XNU adapter for the PongoOS/KTRW Synopsys device controller.
 * Transport owned by A7DebugUSBService, with serialized IOKit polling.
 */
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <libkern/OSBase.h>
#include <libkern/libkern.h>
#include <pexpert/arm/a7_debug.h>
#include "Transport.h"
#include "ShellChannel.h"
#include "usb.h"

static uint32_t usb_ready, usb_failed;
static bool panic_host_connected;

bool a7_usb_panic_host_connected(void)
{
    return panic_host_connected;
}
static uint64_t tick_frequency;
static uintptr_t usb_clock_gates;
static const unsigned usb_gate_offsets[] = {0x158, 0x160, 0x188};
static unsigned char *dma_bytes;

static uint64_t ticks(void)
{
    uint64_t value;
    __asm__ volatile("mrs %0, cntpct_el0" : "=r"(value));
    return value;
}

static void spin(uint32_t us)
{
    uint64_t until = ticks() + tick_frequency * us / 1000000;
    while (ticks() < until) __asm__ volatile("yield");
}

static void cache_clean_and_invalidate(void *address, size_t size)
{
    uintptr_t end = (uintptr_t)address + size;
    for (uintptr_t p = (uintptr_t)address & ~63ULL; p < end; p += 64)
        __asm__ volatile("dc civac, %0" :: "r"(p) : "memory");
    __asm__ volatile("dsb sy" ::: "memory");
}

static void cache_invalidate(void *address, size_t size)
{
    uintptr_t end = (uintptr_t)address + size;
    for (uintptr_t p = (uintptr_t)address & ~63ULL; p < end; p += 64)
        __asm__ volatile("dc ivac, %0" :: "r"(p) : "memory");
    __asm__ volatile("dsb sy" ::: "memory");
}

static uint64_t gSynopsysBase, gSynopsysOTGBase, gSynopsysComplexBase;
static uint32_t gSynopsysCoreVersion;
static bool ep0_device_request(struct setup_packet *);
#include "synopsys_otg.c"

/* Reads use an absolute cursor. A lost USB response can be retried without
 * consuming bytes. The host detects overflow from first/next in GET_INFO. */
static uint32_t shell_input_cursor;
static bool shell_input_received(const void *bytes, uint32_t size)
{
    return a7_shell_input(shell_input_cursor, bytes, size);
}

static bool ep0_device_request(struct setup_packet *setup)
{
    static unsigned char response[4096];
    const uint32_t cursor = setup->wValue | ((uint32_t)setup->wIndex << 16);
    uint32_t panic_active, panic_length;
    a7_debug_panic_info(&panic_active, &panic_length);
    if (setup->bmRequestType == 0xc0 && setup->bRequest == 0x48 && setup->wLength == 28) {
        panic_host_connected = true;
        uint32_t info[7] = {0x4137504e, 1, panic_active, 0, panic_length, usb_failed, 0};
        ep0_begin_data_in_stage(info, sizeof(info), NULL);
        return true;
    }
    if (setup->bmRequestType == 0xc0 && setup->bRequest == 0x49 &&
        setup->wLength <= sizeof(response)) {
        uint32_t size = a7_debug_panic_read(cursor, response, setup->wLength);
        if (!size && setup->wLength) return false;
        ep0_begin_data_in_stage(response, size, NULL);
        return true;
    }
    /* A stopped CPU may own a console/shell lock. Only the panic API is safe. */
    if (panic_active) return false;
    if (setup->bmRequestType == 0x40 && setup->bRequest == A7_SHELL_INPUT &&
        setup->wLength && setup->wLength <= A7_SHELL_CHUNK) {
        shell_input_cursor = cursor;
        ep0_begin_data_out_stage(shell_input_received);
        return true;
    }
    if (setup->bmRequestType == 0x40 && setup->bRequest == A7_SHELL_ACK && !setup->wLength)
        return a7_shell_ack(cursor);
    if (setup->bmRequestType != 0xc0) return false;
    if (setup->bRequest == A7_SHELL_INFO && setup->wLength == sizeof(struct A7ShellInfo)) {
        struct A7ShellInfo info;
        a7_shell_info(&info);
        ep0_begin_data_in_stage(&info, sizeof(info), NULL);
        return true;
    }
    if (setup->bRequest == A7_SHELL_OUTPUT && setup->wLength <= sizeof(response)) {
        uint32_t size = a7_shell_output(cursor, response, setup->wLength);
        ep0_begin_data_in_stage(response, size, NULL);
        return true;
    }
    if ((setup->bRequest == 0x40 || setup->bRequest == 0x42) && setup->wLength == 28) {
        uint32_t info[7] = {0x41374442, 1, 0, 0, 0, usb_failed, gSynopsysCoreVersion};
        a7_debug_log_info(&info[2], &info[3], &info[4]);
        if (setup->bRequest == 0x42) a7_usb_console_info(&info[2], &info[3]);
        ep0_begin_data_in_stage(info, sizeof(info), NULL);
        return true;
    }
    if ((setup->bRequest == 0x41 || setup->bRequest == 0x43) && setup->wLength <= sizeof(response)) {
        uint32_t cursor = setup->wValue | ((uint32_t)setup->wIndex << 16);
        uint32_t size = setup->bRequest == 0x43 ? a7_usb_console_read(cursor, response, setup->wLength) :
                                               a7_debug_log_read(cursor, response, setup->wLength);
        if (!size && setup->wLength) return false;
        ep0_begin_data_in_stage(response, size, NULL);
        return true;
    }
    return false;
}

/* Called by the service work loop, or exclusively by the panic owner. */
uint32_t a7_usb_transport_poll(void)
{
    bool active;
    return a7_usb_transport_poll_active(&active);
}

uint32_t a7_usb_transport_poll_active(bool *active)
{
    if (!usb_ready) return usb_failed;
    if (usb_failed) return usb_failed;
    for (unsigned i = 0; usb_clock_gates && i < 3; ++i) {
        uint32_t state = *(volatile uint32_t *)(usb_clock_gates + usb_gate_offsets[i]);
        if ((state & 0xff) != 0xff) return 0x700U + i;
    }
    *active = usb_handler();
    return usb_failed;
}

/* KTRW usb_start: core soft reset, soft disconnect, then wait for AHB idle.
 * Bound both waits so an unresponsive controller cannot hang IOKit startup.
 */
static bool reset_controller(void)
{
    reg_write(rGRSTCTL, 1);
    uint64_t end = ticks() + tick_frequency / 100;
    while (reg_read(rGRSTCTL) & 1)
        if (ticks() >= end) { usb_failed = 0x801; return false; }
    reg_or(rDCTL, 2);
    end = ticks() + tick_frequency / 100;
    while (!(reg_read(rGRSTCTL) & 0x80000000U))
        if (ticks() >= end) { usb_failed = 0x802; return false; }
    return true;
}

bool a7_usb_transport_stop(void)
{
    usb_configuration = 0;
    if (!usb_ready) return true;
    for (unsigned i = 0; usb_clock_gates && i < 3; ++i) {
        if ((*(volatile uint32_t *)(usb_clock_gates + usb_gate_offsets[i]) & 0xff) != 0xff) {
            usb_ready = 0;
            return false;
        }
    }
    reg_or(rDCTL, 2);
    reg_write(rGINTMSK, 0);
    reg_and(rGAHBCFG, ~0x20U); /* Stop further DMA requests before releasing memory. */
    bool stopped = reset_controller();
    usb_ready = 0;
    return stopped;
}

bool a7_usb_transport_start(const struct A7USBResources *resources)
{
    if (usb_ready || !resources || !resources->dma_bytes || !resources->controller ||
        !resources->phy) return false;
    gSynopsysBase = resources->controller;
    gSynopsysOTGBase = resources->phy;
    gSynopsysComplexBase = resources->complex;
    usb_clock_gates = resources->clock_gates;
    dma_bytes = resources->dma_bytes;
    usb_failed = 0;
    usb_configuration = 0;
    panic_host_connected = false;
    __asm__ volatile("mrs %0, cntfrq_el0" : "=r"(tick_frequency));
    for (unsigned i = 0; usb_clock_gates && i < 3; ++i) {
        uint64_t end = ticks() + tick_frequency / 100;
        while ((*(volatile uint32_t *)(usb_clock_gates + usb_gate_offsets[i]) & 0xff) != 0xff) {
            if (ticks() >= end) { usb_failed = 0x700U + i; return false; }
        }
    }
    /* PMGR owns clock state. This kext must not cycle its gates behind PMGR. */
    if (gSynopsysComplexBase) {
        *(volatile uint32_t *)(gSynopsysComplexBase + 0x1c) = 0x108;
        *(volatile uint32_t *)(gSynopsysComplexBase + 0x5c) = 0x108;
    }
    *(volatile uint32_t *)(gSynopsysOTGBase + 8) = resources->phy_config[0];
    *(volatile uint32_t *)(gSynopsysOTGBase + 12) = resources->phy_config[1];
    *(volatile uint32_t *)gSynopsysOTGBase |= 1;
    spin(20);
    *(volatile uint32_t *)gSynopsysOTGBase &= 0xfffffff3;
    spin(20);
    *(volatile uint32_t *)gSynopsysOTGBase &= 0xfffffffe;
    spin(20);
    *(volatile uint32_t *)(gSynopsysOTGBase + 4) &= ~2U;
    spin(1500);
    uint64_t dma_phys = resources->dma_physical;
    memset(dma_bytes, 0, 16384);
    cache_clean_and_invalidate(dma_bytes, 16384);
    if (!reset_controller()) return false;
    gSynopsysCoreVersion = reg_read(rGSNPSID) & 0xffff;
    usb_done = false;
    reg_or(rDCTL, 2);
    reg_write(rGAHBCFG, 0x2e); /* DMA, global interrupt delivery disabled */
    reg_write(rGUSBCFG, 0x1408);
    reg_write(rDCFG, 4);
    reg_write(rGINTMSK, 0);
    reg_write(rDOEPMSK, 0);
    reg_write(rDIEPMSK, 0);
    reg_write(rDAINTMSK, 0);
    reg_write(rDIEPINT(0), 0x1f);
    reg_write(rDOEPINT(0), 0xf);
    reg_write(rGINTMSK, 0x1000);
    struct endpoint_state *ep[] = {&ep0_out, &ep0_in, &ep1_in, &ep2_out};
    for (unsigned i = 0; i < 4; i++) {
        ep[i]->default_xfer_dma_data = dma_bytes + i * DMA_BUFFER_SIZE;
        ep[i]->default_xfer_dma_phys = (uint32_t)(dma_phys + i * DMA_BUFFER_SIZE);
        ep[i]->default_xfer_dma_size = DMA_BUFFER_SIZE;
    }
    ep_out_activate(&ep0_out, 0, 64);
    ep_in_activate(&ep0_in, 0, 64, 0);
    *(volatile uint32_t *)(gSynopsysOTGBase + 4) |= 2;
    usb_ready = 1;
    reg_and(rDCTL, ~2U);
    return true;
}

uint32_t a7_usb_host_current_limit(void)
{
    if (!usb_ready || usb_failed || !usb_configuration) return 0;
    for (unsigned i = 0; usb_clock_gates && i < 3; ++i)
        if ((*(volatile uint32_t *)(usb_clock_gates + usb_gate_offsets[i]) & 0xff) != 0xff)
            return 0;
    /* DSTS.SuspSts: a suspended/unconfigured device has no charging budget.
     * Use the same 2 mA units as the descriptor accepted by this host. */
    if (reg_read(rDSTS) & 1) return 0;
    return 2U * get_configuration_descriptor(true)->configuration.bMaxPower;
}
