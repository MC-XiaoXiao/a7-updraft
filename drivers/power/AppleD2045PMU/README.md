# AppleD2045PMU (iPhone 5s / N51 Integrated PMU Kext)

Single integrated IOKit kext replacing the standalone PMU, RTC, PWM, and charger drivers for S5L8960X (`pmu,d2045`).

## Class Hierarchy

- `AppleD2045PMU : AppleDialogPMU : IOInterruptController` — matches `AppleARMIICDevice` (`pmu,d2045`); inherits native I2C, register locking, workloop, and restart hooks; implements D2045 init, IRQs, GPIO, ADC, sleep/wake, and shutdown; publishes `IOPMU`, interrupt controller, and `IOFunctionParent00000048`.
- `AppleD2045PMURTC : AppleARMRTC` — shares PMU I2C transport; preserves 47-bit signed UTC offset, 32768 Hz counter, calendar alarms, and `setChargerWakeAlarm`.
- `AppleD2045PMUPWM : AppleARMPWM` — child of `/arm-io/i2c0/pmu/vib-pwm`; restores `0x580`/`0x581` duty scaling while using the target `AppleARMPWM` framework.
- `AppleD2045PMUPowerSource : AppleARMFunctionCharger` — charger backend; requires native `AppleTriStar` (`IOFunctionParent00000078`, listed in `Build.json` `runtime_roots`) for dock charging initialization.

## Platform Functions & ABI

- `Functions.cpp` / `Regulators.h` implement `GPIO`, `GPIc`, `pmuL`, `pmuA`, `adcI/T/V`, `STAT`, `pmuR`, `chrg`, and the 19-entry LDO table (including touch LDO15).
- Parent layouts and vtable counts are extracted dynamically from the target kernelcache (`tools/project/analysis/d2045_pmu_abi.py`); never copy `16H88` object offsets or vtable slots into iOS 13+.

## Build

```sh
./project.sh build drivers --board n51ap --driver AppleS5L8960XPMGR --driver AppleD2045PMU
```
