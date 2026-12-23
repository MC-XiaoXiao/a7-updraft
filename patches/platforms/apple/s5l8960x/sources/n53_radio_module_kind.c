/*
 * N53 missing-module-field candidate for the native Unknown constructor branch.
 *
 * Original selection remains in libTelephonyUtilDynamic. Product 0x10 is N53;
 * its native radio hardware config is the value consumed by CommCenter's
 * radio-module factory. No other board's HardwareConfiguration is substituted.
 *
 * Call only at the end of GsmRadioPersonality's native Unknown branch, passing
 * the original module kind, then store the result in that branch's module-kind
 * field. This restores that one field, not the complete N53 capability profile.
 */
extern unsigned TelephonyRadiosGetProduct(void);
extern unsigned TelephonyRadiosGetHardwareConfig(void);

unsigned N53UnknownRadioModuleKind(unsigned original_kind)
{
    if (TelephonyRadiosGetProduct() == 0x10)
        return TelephonyRadiosGetHardwareConfig();
    return original_kind;
}
