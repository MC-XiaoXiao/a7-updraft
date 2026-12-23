/* Restore the native N51 Mav7 personality and BBU branches on17H35.
 * Original loader machine code and exception tables: Apple Inc.,
 * libBBUpdaterDynamic.dylib16H88/17H35. Only its address operands are relocated.
 * The native13 constructors, RTTI, error paths and non-radio1 paths are reused.
 * Source evidence and relocation manifest are emitted by the adjacent generator.
 */
#include <stdint.h>
extern unsigned TelephonyRadiosGetProduct(void);
extern unsigned TelephonyRadiosGetHardwareConfig(void);
void N51UnknownRadioPersonality(void *object) {
    if (TelephonyRadiosGetProduct() != 0x0f) return;
    unsigned char *p = object;
    *(uint32_t *)(p + 0x1c8) = TelephonyRadiosGetHardwareConfig();
    *(uint32_t *)(p + 0x158) = 1; /* 17H35 kMav7; 16H88 used 2. */
    *(uint32_t *)(p + 0xac) = 1;  /* Native N51 kAlwaysOn. */
    *(uint32_t *)(p + 0x1d0) = 0; /* Native N51 iPhone carrier directory. */
    *(uint32_t *)(p + 0x120) = 5; /* Native N51 packet contexts; 16H88 offset 0x114. */
}
