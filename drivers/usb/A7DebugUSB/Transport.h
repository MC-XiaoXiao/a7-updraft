#pragma once
#include <stdbool.h>
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
struct A7USBResources {
    uintptr_t controller, phy, complex, clock_gates;
    unsigned char *dma_bytes;
    uint64_t dma_physical;
    uint32_t phy_config[2];
};
bool a7_usb_transport_start(const struct A7USBResources *);
uint32_t a7_usb_transport_poll(void);
uint32_t a7_usb_transport_poll_active(bool *active);
bool a7_usb_is_configured(void);
uint32_t a7_usb_host_current_limit(void);
bool a7_usb_panic_host_connected(void);
bool a7_usb_transport_stop(void);
void a7_usb_console_update(void);
void a7_usb_console_info(uint32_t *first, uint32_t *next);
uint32_t a7_usb_console_read(uint32_t cursor, void *bytes, uint32_t length);
#ifdef __cplusplus
}
#endif
