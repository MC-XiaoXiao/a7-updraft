#ifndef A7_GPU_AGXG3_CONTROL_H
#define A7_GPU_AGXG3_CONTROL_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Bus operations use an already mapped and powered GPU register aperture. */
typedef struct {
    void *context;
    uint32_t (*read32)(void *context, uint32_t offset);
    void (*write32)(void *context, uint32_t offset, uint32_t value);
    void (*delay_us)(void *context, uint32_t usecs);
    void (*write64)(void *context, uint32_t offset, uint64_t value);
} AGXG3Bus;

/* Physical catalog address, without PTE encoding. The register index preserves
 * the G3 HAL's 16-bit arithmetic. Callers own context allocation and ordering.
 */
void agxg3_bind_catalog(const AGXG3Bus *bus, uint16_t context, uint64_t physical_address);
/* Hardware portion of AGXMetaFirmware::reset: GPU power, clocks and mapped
 * firmware/shared parameters must already be ready. Leaves reset asserted.
 * release_firmware_reset only releases it; it does not report firmware alive.
 */
void agxg3_reset_firmware(const AGXG3Bus *bus, uint64_t device_catalog_physical_address);
void agxg3_release_firmware_reset(const AGXG3Bus *bus);

/* Returns the original HAL's success/failure result. The 3,000,000 us polls
 * and 10 us intervals below are stock G3 protocol behavior, not new limits.
 */
int agxg3_halt_firmware(const AGXG3Bus *bus, uint32_t flags);

/* META slave-port operations preserve the stock 100,000 us polling behavior.
 * Stock code continues the transaction after that wait expires; a timeout is
 * not converted into an invented error result or a skipped register write.
 */
void agxg3_meta_write(const AGXG3Bus *bus, uint32_t address, uint32_t value);
uint32_t agxg3_meta_read(const AGXG3Bus *bus, uint32_t address);

#ifdef __cplusplus
}
#endif
#endif
