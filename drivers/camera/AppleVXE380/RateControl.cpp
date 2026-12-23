/* Native ERC accumulation, restored from AppleVXE380 445.6.0 / 16H88.
 * All scalar offsets belong to the original ERC objects. No new object fields.
 */
#include "InterruptInternal.h"
#include <libkern/libkern.h>
#pragma clang fp contract(off)

namespace {
inline UInt32 &u(void *p, UInt32 offset) { return VXEField<UInt32>(p, offset); }
inline UInt8 &b(void *p, UInt32 offset) { return VXEField<UInt8>(p, offset); }
inline double &d(void *p, UInt32 offset) { return VXEField<double>(p, offset); }
inline void *at(void *p, UInt32 offset) { return static_cast<UInt8 *>(p) + offset; }
inline UInt32 cu(const void *p, UInt32 offset) { return VXEField<UInt32>(p, offset); }
inline volatile UInt32 *registers(void *p) { return VXEField<volatile UInt32 *>(p, 8); }
inline bool intra(UInt32 type) { return type <= 8 && ((1U << type) & 0x189); }
inline UInt32 nativeUInt(double value) {
    UInt32 result;
    __asm__("fcvtzu %w0, %d1" : "=r"(result) : "w"(value));
    return result;
}
inline SInt32 nativeInt(double value) {
    SInt32 result;
    __asm__("fcvtzs %w0, %d1" : "=r"(result) : "w"(value));
    return result;
}
inline UInt32 nativeUInt(float value) {
    UInt32 result;
    __asm__("fcvtzu %w0, %s1" : "=r"(result) : "w"(value));
    return result;
}
inline UInt64 nativeUInt64(double value) {
    UInt64 result;
    __asm__("fcvtzu %0, %d1" : "=r"(result) : "w"(value));
    return result;
}
inline float &f(void *p, UInt32 offset) { return VXEField<float>(p, offset); }
inline double maximumNumber(double a, double c) {
    double result;
    __asm__("fmaxnm %d0, %d1, %d2" : "=w"(result) : "w"(a), "w"(c));
    return result;
}
inline double maximum(double a, double c) {
    double result;
    __asm__("fmax %d0, %d1, %d2" : "=w"(result) : "w"(a), "w"(c));
    return result;
}
inline UInt32 divide(UInt32 numerator, UInt32 denominator) {
    UInt32 result;
    __asm__("udiv %w0, %w1, %w2" : "=r"(result) : "r"(numerator), "r"(denominator));
    return result;
}
constexpr double quantizerScale[52] = {
    0.2125, 0.238523, 0.267733, 0.30052, 0.337323, 0.378632, 0.425,
    0.477046, 0.535466, 0.601041, 0.674645, 0.757264, 0.85, 0.954093,
    1.070933, 1.202082, 1.349291, 1.514528, 1.7, 1.908185, 2.141866,
    2.404163, 2.698582, 3.029056, 3.4, 3.816371, 4.283732, 4.808326,
    5.397164, 6.058111, 6.8, 7.632742, 8.567463, 9.616652, 10.794327,
    12.116223, 13.6, 15.265484, 17.134926, 19.233304, 21.588654,
    24.232445, 27.2, 30.530968, 34.269853, 38.466609, 43.177309,
    48.46489, 54.4, 61.061935, 68.539705, 76.933218
};

// 0xfffffff008709dd8 / 0xfffffff008709eb4.
UInt32 quantizer(double scale) {
    if (scale == 0.0 || !(scale >= 0.2125)) return 0;
    for (UInt32 i = 0; i < 51; ++i)
        if (quantizerScale[i] <= scale && quantizerScale[i + 1] >= scale)
            return scale / quantizerScale[i] <= quantizerScale[i + 1] / scale ? i : i + 1;
    return 51;
}
double scaleForQuantizer(UInt32 value) { return quantizerScale[value >= 51 ? 51 : value]; }

// 0xfffffff0087098d0. Preserve the donor's float approximation and magic word.
float squareRoot(float value) {
    UInt32 bits;
    memcpy(&bits, &value, 4);
    bits = 1597463174U - static_cast<UInt32>(static_cast<SInt32>(bits) >> 1);
    float estimate;
    memcpy(&estimate, &bits, 4);
    float half = value * 0.5f;
    estimate = (1.5f - ((half * estimate) * estimate)) * estimate;
    for (UInt32 i = 0; i < 3; ++i) estimate = estimate * (1.5f - estimate * (half * estimate));
    return 1.0f / estimate;
}

// 0xfffffff008709ed0. The final power approximation has two float sqrt rounds.
double updateComplexity(double *sum, double *weight, double value, double decay) {
    *sum = *sum * decay + value;
    *weight = *weight * decay + 1.0;
    double total = *sum;
    UInt32 order = total >= 10.0;
    if (total >= 100.0) order = 2;
    if (total >= 1000.0) order = 3;
    if (total >= 10000.0) order = 4;
    if (total >= 100000.0) order = 5;
    float mean = total / *weight;
    if (total >= 1000000.0) order = 6;
    if (total >= 10000000.0) order = 7;
    static constexpr double powers[8][2] = {
        {1.0, 1.0}, {10.0, 5.623413252}, {100.0, 31.6227766},
        {1000.0, 177.827941}, {10000.0, 1000.0}, {100000.0, 5623.413252},
        {1000000.0, 31622.7766}, {10000000.0, 177827.941}
    };
    float normalized = static_cast<double>(mean) / powers[order][0];
    float cube = (normalized * normalized) * normalized;
    return powers[order][1] * squareRoot(squareRoot(cube));
}

// 0xfffffff00870993c. All callers in these accumulation paths pass debug=0.
double variance(const double *history, UInt32 length, UInt32 pivot, UInt32 count) {
    double sum = 0.0;
    UInt32 position = pivot;
    for (UInt32 i = 0; i < count; ++i, --position) sum = sum + history[position % length];
    double mean = sum / static_cast<double>(count);
    double squares = 0.0;
    position = pivot;
    for (UInt32 i = 0; i < count; ++i, --position) {
        double delta = mean - history[position % length];
        squares = squares + delta * delta;
    }
    return squares / static_cast<double>(count);
}

void multiply3(const double *a, const double *c, double *result) {
    for (UInt32 row = 0; row < 3; ++row)
        for (UInt32 column = 0; column < 3; ++column) {
            double value = 0.0;
            for (UInt32 k = 0; k < 3; ++k) value = value + a[3 * row + k] * c[3 * k + column];
            result[3 * row + column] = value;
        }
}

// 0xfffffff00870a184. The original updates only column0 of the coefficient vector.
void updateModel(UInt32 pivot, const double *history, UInt32 length, double *coefficients,
        double *covariance, const double *left, const double *right, double predicted) {
    double measurement = history[pivot % length];
    double first[9], second[9], third[9], fourth[9], fifth[9], sixth[9], seventh[9], eighth[9];
    multiply3(left, covariance, first);
    multiply3(first, right, second);
    double residual = measurement - predicted;
    double denominator = second[0] + 0.99;
    multiply3(covariance, right, third);
    for (UInt32 i = 0; i < 9; i += 3) {
        double gain = third[i] / denominator;
        coefficients[i] = coefficients[i] + residual * gain;
    }
    multiply3(third, left, fourth);
    multiply3(fourth, covariance, fifth);
    for (UInt32 i = 0; i < 9; ++i) sixth[i] = covariance[i] - fifth[i];
    for (UInt32 i = 0; i < 9; ++i) seventh[i] = sixth[i] * 1.01010101;
    for (UInt32 i = 0; i < 9; ++i) eighth[i] = seventh[i] / denominator;
    memcpy(covariance, eighth, 72);
}

// 0xfffffff008703e64.
double sampleHardwareComplexity(void *controller, void *frame, UInt32 pass) {
    volatile UInt32 *regs = registers(controller);
    double sum = static_cast<double>(regs[1232]);
    UInt32 pipelines = u(controller, 16);
    if (pipelines >= 2) {
        sum = sum + static_cast<double>(regs[2256]);
        if (pipelines != 2) sum = sum + static_cast<double>(regs[3280]);
    }
    double value = sum / static_cast<double>(u(controller, 252));
    d(frame, 3496 + 8 * pass) = value;
    if (!pass) {
        UInt32 counter = u(controller, 1360);
        d(controller, 1280 + 8 * (counter & 7)) = value;
        if (counter) {
            double delta = d(controller, 1280 + 8 * ((counter - 1) & 7)) - value;
            if (delta < 0.0) delta = -delta;
            d(controller, 1352) = delta;
            d(controller, 1344) = value * 0.5 + d(controller, 1344) * 0.5;
        } else {
            d(controller, 1352) = 0.0;
            d(controller, 1344) = value;
        }
    }
    return value;
}

// 0xfffffff008703f38.
void updateMotion(void *controller, void *frame, const VXE380AccumulateStats *stats) {
    UInt32 type = u(frame, 3492);
    UInt32 index = u(controller, 1536);
    UInt32 slot = index & 7;
    if (intra(type)) {
        d(controller, 1392 + 8 * slot) = d(controller, 1392 + 8 * ((index - 1) & 7));
        d(controller, 1456 + 8 * slot) = d(controller, 1456 + 8 * ((index - 1) & 7));
    } else {
        d(controller, 1392 + 8 * slot) = stats->motionX;
        d(controller, 1456 + 8 * slot) = stats->motionY;
        if (index < 3) {
            d(controller, 1520) = stats->motionX;
            d(controller, 1528) = stats->motionY;
        } else {
            d(controller, 1520) = d(controller, 1520) * 0.5 + stats->motionX * 0.5;
            d(controller, 1528) = d(controller, 1528) * 0.5 + d(controller, 1456 + 8 * slot) * 0.5;
        }
    }
    d(frame, 3520) = d(controller, 1392 + 8 * slot);
    d(frame, 3528) = d(controller, 1456 + 8 * slot);
    d(frame, 3536) = d(controller, 1520);
    d(frame, 3544) = d(controller, 1528);
}

// 0xfffffff00870402c.
double calculateComplexity(void *controller, void *frame, UInt32 count, const VXE380AccumulateStats *stats) {
    if (!frame) { printf("RC2 ERROR: FrameInfo == NULL\n"); return d(controller, 1248); }
    UInt32 pass = u(frame, 16);
    if (pass >= 2) {
        printf("RC2 ERROR: FrameType multiPassEndPassCounterRC = %d\n", pass); return d(controller, 1248);
    }
    UInt64 first = cu(stats, 40) | static_cast<UInt64>(cu(stats, 48)) << 32;
    UInt64 second = cu(stats, 36) | static_cast<UInt64>(cu(stats, 44)) << 32;
    for (UInt32 offset = 1592; offset < 1640; offset += 8) d(controller, offset) = 0.5;
    UInt32 type = u(frame, 3492);
    if (count > 1) {
        if (intra(type) && u(controller, 60) != 1) {
            const UInt32 offsets[5] = {1544, 1560, 1576, 808, 824};
            for (UInt32 offset : offsets)
                d(controller, offset) = d(controller, offset) * 0.5
                    + (d(controller, offset) + d(controller, offset + 8) * 0.5) * 0.5;
        } else {
            const UInt32 offsets[5] = {1544, 1560, 1576, 808, 824};
            double samples[5] = {static_cast<double>(cu(stats, 60)), static_cast<double>(cu(stats, 52)),
                static_cast<double>(cu(stats, 56)), static_cast<double>(first), static_cast<double>(second)};
            for (UInt32 i = 0; i < 5; ++i) {
                double previous = d(controller, offsets[i]);
                double value = previous * 0.5 + samples[i] * 0.5;
                d(controller, offsets[i]) = value;
                d(controller, offsets[i] + 8) = value - previous;
            }
        }
    } else {
        d(controller, 1576) = static_cast<double>(cu(stats, 56));
        d(controller, 1544) = static_cast<double>(cu(stats, 60));
        d(controller, 1560) = static_cast<double>(cu(stats, 52));
        d(controller, 808) = static_cast<double>(first);
        d(controller, 824) = static_cast<double>(second);
    }
    double previous = d(controller, 1256);
    d(controller, 1264) = previous;
    double sample;
    double weight = 0.5;
    if (intra(type)) {
        sample = static_cast<double>(first);
        d(controller, 1256) = sample;
        if (u(controller, 60) != 1 && count) {
            d(controller, 1592) = 0.9;
            weight = 0.9;
        }
    } else {
        UInt32 nonzero = cu(stats, 60);
        if (!nonzero) nonzero = 1;
        sample = static_cast<double>(second) / static_cast<double>(nonzero + cu(stats, 56)) * static_cast<double>(nonzero)
            + static_cast<double>(first);
        d(controller, 1256) = sample;
    }
    double value = sample / static_cast<double>(u(controller, 252));
    d(controller, 1256) = value;
    UInt32 bFrames = u(controller, 340);
    if (bFrames == 3) {
        if (value > 100.0) { value = value + value * -0.15; d(controller, 1256) = value; }
    } else if (bFrames == 2 && value > 100.0) {
        value = value + value * -0.1;
        d(controller, 1256) = value;
    }
    double delta = previous - value;
    if (delta < 0.0) delta = -delta;
    d(controller, 1264) = delta;
    if (!count || (pass && (b(frame, 2904) || b(frame, 2905)) && (type == 3 || type == 0)))
        d(controller, 1248) = value;
    else d(controller, 1248) = weight * d(controller, 1248) + value * (1.0 - weight);
    return d(controller, 1248);
}
} // namespace

float VXE380RateControlSquareRoot(float value) { return squareRoot(value); }
double VXE380ScaleForQuantizer(UInt32 value) { return scaleForQuantizer(value); }
UInt32 VXE380QuantizerForScale(double value) { return quantizer(value); }

// 0xfffffff008702f0c. ERCDefault::Accumulate.
void AppleVXE380AccumulateDefaultRateControl(void *controller, void *frame,
        const VXE380AccumulateStats *stats, UInt8 *reencode) {
    if (!frame) { printf("RC2 ERROR: Accumulate FrameSettings == NULL\n"); return; }
    UInt32 pass = u(frame, 16);
    if (pass >= 2) {
        printf("RC2 ERROR: Accumulate multiPassEndPassCounterRC = %d\n", pass); return;
    }
    UInt32 type = u(frame, 3492);
    *reencode = type - 5 < 2;
    UInt32 sequence = u(frame, 24);
    if (!stats) { printf("RC2 ERROR: F %d stat == NULL\n", sequence); return; }
    UInt32 slot = 120 * (sequence & 511);
    double oldBits = d(controller, slot + 1672);
    UInt32 bits = stats->bits;
    if (oldBits > static_cast<double>(bits)) {
        bits += u(controller, 356);
        if (oldBits < static_cast<double>(bits)) bits = nativeUInt(oldBits);
    }
    UInt32 additional = u(controller, 360);
    VXEField<UInt64>(controller, 356) = 0;
    if (type - 5 <= 1 && b(controller, 82)) {
        if (b(controller, 80)) sampleHardwareComplexity(controller, frame, 0);
        return;
    }
    ++u(controller, 312);
    b(controller, 1376) = type - 7 < 2;
    double scale = d(controller, 624);
    if (intra(type)) scale = scale * d(controller, 176);
    else if (type == 2) scale = scale / d(controller, 184);
    d(controller, 640) = scale;
    d(controller, slot + 1656) = scale;
    if (type != 2 && pass) {
        d(controller, 64840) = oldBits + d(controller, 64840);
        d(controller, 64840) = d(controller, 64840)
            + oldBits * d(controller, 64424 + 8 * quantizer(scale)) / -100.0;
    }
    if (sequence >= 5) {
        d(controller, 71000 + 8 * pass) = scale + d(controller, 71000 + 8 * pass);
        ++u(controller, 71016 + 4 * pass);
        if (scale > d(controller, 71024 + 8 * pass)) d(controller, 71024 + 8 * pass) = scale;
        if (scale < d(controller, 71040 + 8 * pass)) d(controller, 71040 + 8 * pass) = scale;
        ++u(controller, 71088 + 8 * quantizer(scale) + 4 * pass);
    }
    if (type != 2) {
        u(controller, 71504 + 4 * pass) = sequence;
        if (d(controller, 480) < static_cast<double>(sequence))
            u(controller, 71504 + 4 * pass) = sequence - nativeUInt(d(controller, 480));
    }
    if (!b(controller, 168)) {
        if (b(controller, 80)) {
            sampleHardwareComplexity(controller, frame, 0);
            if (b(controller, 116))
                for (UInt32 i = 0; i < 5; ++i) u(frame, 1644 + 4 * i) = registers(controller)[1211 + i];
        }
        return;
    }
    u(controller, slot + 1664) = additional + bits;
    double encoded = static_cast<double>(additional + bits);
    d(controller, 71056 + 8 * pass) = d(controller, 71056 + 8 * pass) + encoded;
    UInt32 macroblocks = u(controller, 252);
    if (!sequence) {
        double correction = 0.0;
        if (b(controller, 81))
            correction = d(controller, 71056 + 8 * pass) / 100.0
                * (divide(u(controller, 40), macroblocks) < 1400 || b(controller, 304) ? 22.0 : 33.0);
        d(controller, 71056 + 8 * pass) = d(controller, 71056 + 8 * pass) - correction;
    }
    d(controller, 1640) = static_cast<float>(cu(stats, 76) + cu(stats, 72)) / static_cast<float>(macroblocks);
    u(frame, 3576) = 1;
    if (u(controller, 44) && type == 2) {
        double complexity = d(controller, 520);
        if (u(controller, 340) == 3) complexity = complexity + complexity * -0.1;
        else if (u(controller, 340) == 2) complexity = complexity + complexity * -0.05;
        UInt32 previousMotion = (u(controller, 1536) - 1) & 7;
        d(frame, 3520) = d(controller, 1392 + 8 * previousMotion);
        d(frame, 3528) = d(controller, 1456 + 8 * previousMotion);
        memcpy(at(frame, 3536), at(controller, 1520), 16);
        d(controller, 512) = d(controller, 512)
            + d(controller, 624) / d(controller, 184) * encoded / maximumNumber(complexity, 5.0);
        if (b(controller, 224) && cu(stats, 52) > u(controller, 220) * macroblocks / 100) {
            b(controller, 320) = 0;
            u(controller, 328) = 0;
            u(controller, 324) = 0;
            u(controller, 332) = 3;
            u(frame, 3576) = 0;
        }
    } else {
        d(controller, 616) = d(controller, 624);
        d(controller, 680) = encoded;
        u(controller, 688) = type;
        if (pass && d(controller, 728) > d(controller, 624) && sequence && (type == 3 || type == 0))
            d(controller, 616) = d(controller, 728);
        updateMotion(controller, frame, stats);
        ++u(controller, 1536);
        UInt32 count = u(controller, 1272);
        double complexity = calculateComplexity(controller, frame, count, stats);
        d(controller, 856 + 8 * (count & 15)) = complexity;
        if (count <= 1) {
            d(controller, 856) = complexity;
            for (UInt32 i = 1; i < 16; ++i) d(controller, 856 + 8 * i) = d(controller, 856 + 8 * (count & 15));
            complexity = d(controller, 856 + 8 * (count & 15));
        }
        double transformed = updateComplexity(&d(controller, 496), &d(controller, 504), complexity, 0.0);
        d(controller, 520) = transformed;
        d(controller, 984 + 8 * (count & 15)) = transformed;
        if (count <= 1) {
            d(controller, 984) = transformed;
            for (UInt32 i = 1; i < 16; ++i) d(controller, 984 + 8 * i) = d(controller, 984 + 8 * (count & 15));
        }
        if (sequence) transformed = d(controller, 1112) * 0.5 + d(controller, 984 + 8 * (count & 15)) * 0.5;
        double filtered = maximum(transformed, 1.0);
        d(controller, 1112) = filtered;
        d(controller, 1120 + 8 * (count & 15)) = transformed >= 1.0 ? transformed : 1.0;
        if (count <= 1) {
            double value = d(controller, 1120 + 8 * (count & 15));
            d(controller, 1120) = value;
            for (UInt32 i = 1; i < 16; ++i) d(controller, 1120 + 8 * i) = d(controller, 1120 + 8 * (count & 15));
        }
        if (sequence >= 20) {
            d(controller, 64920 + 8 * pass) = filtered + d(controller, 64920 + 8 * pass);
            ++u(controller, 64936 + 4 * pass);
            if (filtered > d(controller, 64944 + 8 * pass)) d(controller, 64944 + 8 * pass) = filtered;
            if (filtered < d(controller, 64960 + 8 * pass)) d(controller, 64960 + 8 * pass) = filtered;
            UInt32 bucket = nativeUInt((filtered + 1.0) * 0.5);
            if (bucket >= 1500) bucket = 1500;
            ++u(controller, 64976 + 4 * bucket);
            double deviation = squareRoot(static_cast<float>(variance(&d(controller, 1120), 16, count, count >= 16 ? 16 : count)));
            if (d(controller, 70984 + 8 * pass) < deviation) d(controller, 70984 + 8 * pass) = deviation;
        }
        double deviation = 0.0;
        if (sequence) deviation = squareRoot(static_cast<float>(variance(&d(controller, 984), 16, count, count >= 8 ? 8 : count)));
        d(controller, 848) = deviation;
        double baseComplexity = d(controller, 520);
        double cost = d(controller, 624) * encoded / maximumNumber(baseComplexity, 5.0);
        double retryCost = type - 7 < 2 ? cost : 0.0;
        d(controller, 512) = d(controller, 512) + (cost + retryCost);
        if (u(controller, 44) && b(controller, 224)) {
            UInt32 state = u(controller, 324);
            switch (state) {
                case 0: u(controller, 328) = b(controller, 320) ? 4 * macroblocks / 100 : 0; break;
                case 1: case 2: u(controller, 328) = 4 * macroblocks / 100; break;
                case 3: u(controller, 328) = 6 * macroblocks / 100; break;
                case 4: u(controller, 328) = 8 * macroblocks / 100; break;
                case 5: u(controller, 328) = 10 * macroblocks / 100; break;
                default: break;
            }
            if (state != 0) u(controller, 324) = state - 1;
            if (!sequence) b(controller, 320) = 0;
            else if (u(controller, 208) < nativeUInt(d(controller, 1520))
                    || u(controller, 212) < nativeUInt(d(controller, 1528))
                    || u(controller, 216) * macroblocks / 100 + u(controller, 328) < nativeUInt(d(controller, 1560))
                    || (cu(stats, 52) > 50 * macroblocks / 100 && !intra(type))) {
                b(controller, 320) = 0;
                VXEField<UInt64>(controller, 324) = 0;
                u(controller, 332) = 3;
                u(frame, 3576) = 0;
            } else if (!u(controller, 332)) {
                if (!b(controller, 320)) u(controller, 324) = 5;
                b(controller, 320) = 1;
            } else {
                b(controller, 320) = 0;
                VXEField<UInt64>(controller, 324) = 0;
                --u(controller, 332);
            }
        } else {
            b(controller, 320) = 1;
            u(controller, 328) = 0;
            u(controller, 324) = 0;
            u(controller, 332) = 3;
        }
        count = u(controller, 1272);
        if (count) updateModel(count, &d(controller, 984), 16, &d(controller, 63408),
            &d(controller, 63480), &d(controller, 63648), &d(controller, 63576), d(controller, 63568));
        else { d(controller, 63552) = baseComplexity; d(controller, 63560) = 1.0; }
        ++u(controller, 1272);
    }
    if (b(controller, 80)) {
        if (b(controller, 82) && u(frame, 3492) - 7 <= 1) {
            double sampled = sampleHardwareComplexity(controller, frame, 1);
            double previous = d(controller, 1280 + 8 * (u(controller, 1360) & 7));
            double difference = previous - sampled;
            double magnitude = difference < 0.0 ? -difference : difference;
            if (previous <= sampled || magnitude <= 1.0) d(controller, 1368) = 0.0;
            else {
                double percent = difference / previous * 100.0 + 0.5;
                d(controller, 1368) = percent;
                if (percent > 50.0) d(controller, 1368) = 50.0;
            }
        } else sampleHardwareComplexity(controller, frame, 0);
        if (!u(controller, 44) || u(frame, 3492) != 2) {
            UInt32 count = u(controller, 1360);
            if (count) updateModel(count, &d(controller, 1280), 8, &d(controller, 63096),
                &d(controller, 63168), &d(controller, 63336), &d(controller, 63264), d(controller, 63256));
            else {
                for (UInt32 i = 1; i < 8; ++i) d(controller, 1280 + 8 * i) = d(controller, 1280);
                d(controller, 63240) = d(controller, 1280);
                d(controller, 63248) = 1.0;
            }
            ++u(controller, 1360);
        }
        if (b(controller, 116)) {
            u(frame, 1640) = nativeUInt(d(controller, 1344));
            d(frame, 1664) = variance(&d(controller, 1280), 8, u(controller, 1360) - 1, 4);
            d(frame, 1672) = d(controller, 1352);
            for (UInt32 i = 0; i < 5; ++i) u(frame, 1644 + 4 * i) = registers(controller)[1211 + i];
        }
    }
    if (d(controller, 520) < 5.0) u(controller, 63988) = 4;
    else if (u(controller, 63988)) --u(controller, 63988);
    b(frame, 3514) = cu(stats, 52) >= 94 * macroblocks / 100 && !intra(u(frame, 3492));
    d(frame, 3552) = static_cast<double>(cu(stats, 52)) * 100.0 / static_cast<double>(macroblocks);
    d(frame, 3560) = d(frame, 3552);
    d(frame, 3568) = d(controller, 1560) * 100.0 / static_cast<double>(macroblocks);
    u(frame, 3592) = quantizer(d(controller, slot + 1656));
    u(frame, 3596) = quantizer(d(controller, 624));
    d(frame, 3600) = d(controller, 624);
    d(frame, 3608) = d(controller, 520) == 0.0 ? 0.01 : d(controller, 520);
    d(frame, 3616) = d(controller, 1112);
    d(frame, 3624) = d(controller, 848) / d(controller, 1112);
    memcpy(at(frame, 3636), static_cast<const UInt8 *>(static_cast<const void *>(stats)) + 56, 12);
    u(frame, 3648) = cu(stats, 52);
    b(frame, 3512) = pass ? b(frame, 2904) : 0;
    b(frame, 3513) = pass ? b(frame, 2905) : 0;
    b(controller, 63992) = pass && (b(frame, 2904) || b(frame, 2905));
    if (b(controller, 116)) {
        f(frame, 1552) = d(controller, 1640);
        const UInt32 sources[3] = {4, 20, 36};
        for (UInt32 i = 0; i < 3; ++i) {
            u(frame, 1616 + 8 * i) = cu(stats, sources[i] + 4);
            u(frame, 1620 + 8 * i) = cu(stats, sources[i]);
        }
        u(frame, 1700) = nativeUInt(d(controller, 1560));
        u(frame, 1704) = nativeUInt(d(controller, 1544));
        u(frame, 1708) = nativeUInt(d(controller, 1576));
        u(frame, 1688) = nativeUInt(d(controller, 808));
        u(frame, 1684) = nativeUInt(d(controller, 824));
        u(frame, 1692) = nativeUInt64(d(controller, 1256));
        u(frame, 1696) = nativeUInt64(d(controller, 1264));
        d(frame, 2024) = d(controller, 848);
        d(frame, 1864) = d(controller, 632);
        volatile UInt32 *regs = registers(controller);
        d(frame, 1896) = static_cast<double>(regs[1196]) * 0x1p-16;
        d(frame, 1904) = static_cast<double>(regs[1194]) * 0x1p-16;
        d(frame, 1912) = static_cast<double>(regs[1195]) * 0x1p-16;
        d(frame, 1920) = scaleForQuantizer(nativeUInt(d(controller, 1640) + 0.5));
        d(frame, 1928) = static_cast<double>(regs[1187]) * 0x1p-16;
        d(frame, 1888) = static_cast<double>(regs[1185]) * 0x1p-16;
        u(frame, 1680) = nativeUInt(d(controller, 856 + 8 * ((u(controller, 1272) - 1) & 15)));
        d(frame, 1848) = d(controller, 496) / d(controller, 504);
        d(frame, 1856) = d(controller, 512);
        d(frame, 1800) = d(controller, 71056 + 8 * pass);
    }
}

namespace {
inline UInt64 divide64(UInt64 numerator, UInt64 denominator) {
    UInt64 result;
    __asm__("udiv %0, %1, %2" : "=r"(result) : "r"(numerator), "r"(denominator));
    return result;
}

// 0xfffffff008707bc4. ERCStreaming::CalculateComplexity.
double streamingComplexity(void *controller, void *frame, const VXE380AccumulateStats *stats) {
    UInt64 intraSATD = cu(stats, 8) | static_cast<UInt64>(cu(stats, 16)) << 32;
    UInt64 interSATD = cu(stats, 4) | static_cast<UInt64>(cu(stats, 12)) << 32;
    UInt32 sequence = u(frame, 24);
    double macroblocks = static_cast<double>(u(controller, 252));
    double intraMB = static_cast<double>(cu(stats, 52));
    double interMB = static_cast<double>(cu(stats, 60));
    double halfSkip = static_cast<double>(cu(stats, 56) >> 1);
    d(controller, 31288) = static_cast<double>(intraSATD) / macroblocks;
    d(controller, 31304) = intraMB / macroblocks;
    d(controller, 31312) = interMB / macroblocks;
    const UInt32 sums[5] = {31504, 31528, 31552, 31616, 31640};
    const UInt32 decays[5] = {31600, 31584, 31576, 31592, 31608};
    double samples[5] = {interMB, intraMB, halfSkip,
        static_cast<double>(intraSATD), static_cast<double>(interSATD)};
    if (!sequence) {
        for (UInt32 i = 0; i < 5; ++i) d(controller, decays[i]) = 0.5;
        for (UInt32 i = 0; i < 5; ++i) d(controller, sums[i] + 8) = 1.0;
        d(controller, 31528) = intraMB;
        d(controller, 31616) = static_cast<double>(intraSATD);
        d(controller, 31640) = static_cast<double>(interSATD);
    } else if (sequence == 1) {
        for (UInt32 i = 0; i < 5; ++i) d(controller, sums[i]) = samples[i];
    } else if (intra(u(frame, 3492))) {
        for (UInt32 i = 0; i < 5; ++i) {
            UInt32 offset = sums[i];
            double value = d(controller, offset);
            double weight = d(controller, offset + 8);
            double decay = d(controller, decays[i]);
            d(controller, offset) = value / weight + (decay * value
                + d(controller, offset + 16) * 0.5 / weight);
            d(controller, offset + 8) = decay * weight + 1.0;
        }
    } else {
        for (UInt32 i = 0; i < 5; ++i) {
            UInt32 offset = sums[i];
            double previous = d(controller, offset);
            double weight = d(controller, offset + 8);
            double decay = d(controller, decays[i]);
            if (i == 2) {
                decay = previous / weight > halfSkip ? 0.5 : 0.9;
                d(controller, decays[i]) = decay;
            }
            double value = previous * decay + samples[i];
            d(controller, offset) = value;
            d(controller, offset + 8) = weight * decay + 1.0;
            d(controller, offset + 16) = value - previous;
        }
    }
    static const char *const negativeMessages[5] = {
        "VXE380 WARNING: filtered interMB < 0\n", "VXE380 WARNING: filtered intraMB < 0\n",
        "VXE380 WARNING: filtered skipMB < 0\n", "VXE380 WARNING: filtered IntraSATD < 0\n",
        "VXE380 WARNING: filtered InterSATD < 0\n"
    };
    for (UInt32 i = 0; i < 5; ++i)
        if (d(controller, sums[i]) / d(controller, sums[i] + 8) < 0.0) {
            printf("%s", negativeMessages[i]);
            d(controller, sums[i]) = 0.0;
        }
    static const char *const overflowMessages[3] = {
        "VXE380 WARNING: F %d filtered interMB > %d (= %d - %d %d)\n",
        "VXE380 WARNING: F %d filtered intraMB > %d (= %d - %d %d)\n",
        "VXE380 WARNING: F %d  filtered skipMB > %d (= %d - %d %d)\n"
    };
    for (UInt32 i = 0; i < 3; ++i) {
        double value = d(controller, sums[i]);
        double weight = d(controller, sums[i] + 8);
        if (value / weight > macroblocks) {
            if (b(controller, 108) & 0x20) {
                printf(overflowMessages[i], sequence, u(controller, 252), nativeUInt(value / weight),
                    nativeInt(value), nativeInt(weight * 1000.0));
                macroblocks = static_cast<double>(u(controller, 252));
                weight = d(controller, sums[i] + 8);
            }
            d(controller, sums[i]) = weight * macroblocks;
        }
    }
    double intraFiltered = d(controller, 31528) / d(controller, 31536);
    double skipFiltered = d(controller, 31552) / d(controller, 31560);
    if (b(controller, 116)) {
        u(frame, 1620) = divide64(interSATD, u(controller, 252));
        u(frame, 1616) = divide64(intraSATD, u(controller, 252));
        u(frame, 3648) = cu(stats, 52);
        memcpy(at(frame, 3636), static_cast<const UInt8 *>(static_cast<const void *>(stats)) + 56, 8);
        u(frame, 1704) = nativeUInt(d(controller, 31504) / d(controller, 31512));
        u(frame, 1700) = nativeUInt(intraFiltered);
        u(frame, 1708) = nativeUInt(skipFiltered);
    }
    macroblocks = static_cast<double>(u(controller, 252));
    double interPercent = (macroblocks - intraFiltered - skipFiltered) / macroblocks;
    double interWeight = interPercent;
    if (interPercent < 0.0) {
        interWeight = 0.0;
        if (b(controller, 108) & 0x20) {
            printf("VXE380 WARNING: F %d interPerc < 0 (%d)\n", sequence, nativeInt(interPercent * 1000.0));
            macroblocks = static_cast<double>(u(controller, 252));
        }
    }
    double filteredIntraSATD = d(controller, 31616) / d(controller, 31624) / macroblocks;
    double filteredInterSATD = d(controller, 31640) / d(controller, 31648) / macroblocks;
    if (b(controller, 116)) {
        u(frame, 1688) = nativeUInt(filteredIntraSATD);
        u(frame, 1684) = nativeUInt(filteredInterSATD);
    }
    double complexity = filteredIntraSATD + interWeight * filteredInterSATD;
    if (!sequence) complexity = complexity * 0.5;
    d(controller, 31296) = complexity;
    double sum = complexity + d(controller, 32104) * 0.5;
    d(controller, 32104) = sum;
    double weight = sequence ? d(controller, 32112) * 0.5 + 1.0 : 1.0;
    d(controller, 32112) = weight;
    if (sum / weight < complexity) {
        d(controller, 32104) = complexity + sum * 0.5;
        d(controller, 32112) = weight * 0.5 + 1.0;
    }
    return complexity;
}

// Shared diagnostic tails of 0xfffffff008708294; state changes remain in the caller.
void streamingRepeatWarning(void *controller, void *frame) {
    if (b(controller, 133) && b(frame, 1058) && (b(controller, 109) & 1))
        printf("VXE380 WARNING: this is also a REPEAT \n");
}
void streamingSoftWarning(void *controller, void *frame, UInt32 bits) {
    UInt32 soft = u(controller, 31200);
    if (soft < bits) {
        if (b(controller, 109) & 1)
            printf("VXE380 WARNING: F %d AFTER ReEncode SOFT == %d - bits = %d -> DANGER!!!!\n",
                u(frame, 24), soft, bits);
        streamingRepeatWarning(controller, frame);
    }
}
void streamingHardWarning(void *controller, void *frame, UInt32 bits, UInt8 *drop,
        UInt32 kind, bool limited, bool repeat, bool performDrop = true) {
    UInt32 consecutive = u(controller, 31680);
    UInt32 limit = u(controller, 136);
    bool cannotDrop = limited && consecutive >= limit;
    if (!cannotDrop && performDrop) {
        if (limited) u(controller, 31680) = ++consecutive;
        *drop = 1;
    }
    if (b(controller, 109) & 1) {
        const char *format;
        if (!limited) format = kind == 2
            ? "VXE380 WARNING: F %d AFTER Encode MAX qp HARD == %d - bits = %d -> SHOULD DROP  (qp %d avgqp %d) (previous bits %d)\n"
            : "VXE380 WARNING: F %d AFTER ReEncode HARD == %d - bits = %d -> SHOULD DROP (qp %d avgqp %d) (previous bits %d)\n";
        else if (kind == 0) format = cannotDrop
            ? "VXE380 WARNING: F %d HARD == %d - bits = %d - ideal %d -> SHOULD BUT CANNOT DROP (consecutive = %d max %d)  (qp %d avgqp %d) (previous bits %d)\n"
            : "VXE380 WARNING: F %d HARD == %d - bits = %d - ideal %d -> DROP (consecutive dropped %d max %d) (qp %d avgqp %d) (previous bits %d)\n";
        else if (kind == 1) format = cannotDrop
            ? "VXE380 WARNING: F %d AFTER ReEncode HARD == %d - bits = %d -> SHOULD BUT CANNOT DROP (consecutive = %d max %d) (qp %d avgqp %d) (previous bits %d)\n"
            : "VXE380 WARNING: F %d AFTER ReEncode HARD == %d - bits = %d -> DROP (consecutive dropped %d max %d) (qp %d avgqp %d) (previous bits %d)\n";
        else if (kind == 2) format = cannotDrop
            ? "VXE380 WARNING: F %d AFTER Encode MAX qp HARD == %d - bits = %d -> SHOULD BUT CANNOT DROP (consecutive = %d max %d) (qp %d avgqp %d) (previous bits %d)\n"
            : "VXE380 WARNING: F %d AFTER Encode MAX qp HARD == %d - bits = %d -> DROP (consecutive dropped %d max %d) (qp %d avgqp %d) (previous bits %d)\n";
        else format = cannotDrop
            ? "VXE380 WARNING: F %d HARD == %d - bits = %d -> SHOULD BUT CANNOT DROP (CHECK THIS ONE) (consecutive = %d max %d) (qp %d avgqp %d) (previous bits %d)\n"
            : "VXE380 WARNING: F %d HARD == %d - bits = %d -> DROP (CHECK THIS ONE) (consecutive dropped %d max %d) (qp %d avgqp %d) (previous bits %d)\n";
        UInt32 previous = u(controller, 368 + 120 * ((u(frame, 24) - 1) & 255));
        if (!limited) printf(format, u(frame, 24), u(controller, 31204), bits,
            u(controller, 31320), nativeInt(static_cast<double>(f(controller, 31324))), previous);
        else if (kind == 0) printf(format, u(frame, 24), u(controller, 31204), bits, u(controller, 31176),
            consecutive, limit, u(controller, 31320), nativeInt(static_cast<double>(f(controller, 31324))), previous);
        else printf(format, u(frame, 24), u(controller, 31204), bits, consecutive, limit,
            u(controller, 31320), nativeInt(static_cast<double>(f(controller, 31324))), previous);
    }
    if (repeat) streamingRepeatWarning(controller, frame);
}

// 0xfffffff008708294. Preserve the original flag word and the consecutive-drop policy.
bool streamingReencode(void *controller, void *frame, const VXE380AccumulateStats *stats, UInt8 *drop) {
    UInt32 bits = stats->bits;
    UInt32 sequence = u(frame, 24);
    double ideal = static_cast<double>(static_cast<SInt32>(u(controller, 31176)));
    SInt32 percent = nativeInt((static_cast<double>(bits) - ideal) / ideal * 100.0);
    u(controller, 31128) = percent;
    UInt32 soft = u(controller, 31200);
    UInt32 hard = u(controller, 31204);
    UInt32 minimum = static_cast<SInt32>(soft) > static_cast<SInt32>(hard) ? hard : soft;
    *drop = 0;
    if (b(controller, 116)) d(frame, 1816) = static_cast<double>(percent);
    if (!b(controller, 125)) {
        u(controller, 31672) = 0;
        if (hard >= bits) return false;
        if (b(controller, 134)) {
            if (!intra(u(frame, 3492))) streamingHardWarning(controller, frame, bits, drop, 0, true, false);
            streamingRepeatWarning(controller, frame);
        } else {
            // Even protected intra frames print the donor's SHOULD DROP message.
            streamingHardWarning(controller, frame, bits, drop, 1, false, false, !intra(u(frame, 3492)));
            streamingRepeatWarning(controller, frame);
        }
        return u(controller, 31672) != 0;
    }
    if (u(controller, 31672) || u(controller, 31688) <= u(controller, 128)) {
        u(controller, 31672) = 0;
        streamingSoftWarning(controller, frame, bits);
        if (u(controller, 31204) >= bits) return false;
        if (b(controller, 134)) {
            if (!intra(u(frame, 3492))) streamingHardWarning(controller, frame, bits, drop, 1, true, false);
        } else {
            streamingHardWarning(controller, frame, bits, drop, 1, false, false, !intra(u(frame, 3492)));
        }
        streamingRepeatWarning(controller, frame);
        return u(controller, 31672) != 0;
    }
    if (minimum >= bits) { u(controller, 31672) = 0; return false; }
    UInt32 type = u(frame, 3492);
    if (intra(type)) {
        if (!sequence) u(controller, 31672) = 0;
        else u(controller, 31672) = type == 8 || type == 3 ? 0x80000001U : 1;
        return u(controller, 31672) != 0;
    }
    if (d(controller, 31664) >= d(controller, 31096)) {
        streamingSoftWarning(controller, frame, bits);
        if (u(controller, 31204) >= bits) return u(controller, 31672) != 0;
        streamingHardWarning(controller, frame, bits, drop, 2, b(controller, 134), true);
        return u(controller, 31672) != 0;
    }
    if (static_cast<SInt32>(hard) <= 0 && b(controller, 134)) {
        streamingHardWarning(controller, frame, bits, drop, 3, true, false);
        return u(controller, 31672) != 0;
    }
    u(controller, 31672) = 1;
    if (b(controller, 133) && b(frame, 1058) && (b(controller, 109) & 1))
        printf("VXE380 WARNING: F %d REPEAT INTER perc POSITIVE %d - (bits %d maxS %d maxH %d ideal %d) RE-ENCODE (= %x)\n",
            sequence, percent, bits, soft, hard, u(controller, 31176), 1);
    return true;
}
} // namespace

// 0xfffffff0087071c4. ERCStreaming::Accumulate.
void AppleVXE380AccumulateStreamingRateControl(void *controller, void *frame,
        const VXE380AccumulateStats *stats, UInt8 *reencode, UInt8 *drop) {
    if (!frame) { printf("VXE380 ERROR: FrameSettings == NULL\n"); return; }
    UInt32 sequence = u(frame, 24);
    if (!stats) { printf("VXE380 ERROR: F %d stat == NULL\n", sequence); return; }
    UInt32 slot = 120 * (sequence & 255);
    u(controller, 368 + slot) = stats->bits;
    volatile UInt32 *regs = registers(controller);
    (void)regs[1184]; (void)regs[1185]; (void)regs[1208]; (void)regs[1207];
    (void)regs[1187]; (void)regs[1190]; (void)regs[1192];
    if (!b(controller, 168)) return;
    UInt32 intraMB = cu(stats, 52);
    UInt32 skipMB = cu(stats, 56);
    UInt32 interMB = cu(stats, 60);
    float intraCost = 0.0f;
    float interCost = 0.0f;
    if (intraMB) intraCost = static_cast<float>(cu(stats, 76)) / static_cast<float>(intraMB) * static_cast<float>(intraMB);
    if (skipMB + interMB) interCost = static_cast<float>(cu(stats, 72))
        / static_cast<float>(skipMB + interMB) * static_cast<float>(interMB);
    float total = intraCost + interCost;
    float skipped = skipMB ? f(controller, 31328) * static_cast<float>(skipMB) : 0.0f;
    total = total + skipped;
    float macroblocks = static_cast<float>(u(controller, 252));
    float filteredQP = total / macroblocks;
    f(controller, 31328) = filteredQP;
    UInt32 qp = regs[1184];
    u(controller, 31320) = qp;
    float averageQP = static_cast<float>(cu(stats, 76) + cu(stats, 72)) / macroblocks;
    f(controller, 31324) = averageQP;
    if (b(controller, 116)) {
        u(frame, 3592) = qp;
        f(frame, 1552) = averageQP;
        f(frame, 1556) = filteredQP;
    }
    double complexity = streamingComplexity(controller, frame, stats);
    if (b(controller, 80)) {
        double hardware = static_cast<double>(regs[1232]);
        UInt32 pipelines = u(controller, 16);
        if (pipelines >= 2) {
            hardware = hardware + static_cast<double>(regs[2256]);
            if (pipelines != 2) hardware = hardware + static_cast<double>(regs[3280]);
        }
        hardware = hardware / static_cast<double>(u(controller, 252));
        d(controller, 440 + slot) = hardware;
        d(controller, 31400 + 8 * (sequence & 7)) = hardware;
        UInt32 motion = regs[1210];
        u(controller, 31464 + 4 * (sequence & 7)) = motion;
        if (sequence) {
            if (!u(controller, 31672)) updateModel(sequence, &d(controller, 31400), 8,
                &d(controller, 31784), &d(controller, 31856), &d(controller, 32024),
                &d(controller, 31952), d(controller, 31944));
        } else {
            for (UInt32 i = 0; i < 8; ++i) u(controller, 31464 + 4 * i) = motion;
            for (UInt32 i = 0; i < 8; ++i) d(controller, 31400 + 8 * i) = hardware;
            d(controller, 31928) = hardware;
            d(controller, 31936) = 1.0;
        }
        u(controller, 31496) = nativeUInt(squareRoot(static_cast<float>(variance(&d(controller, 31400), 8, sequence, 4))) * 0.5f);
        d(frame, 3496) = hardware;
        if (b(controller, 116)) {
            u(frame, 1640) = u(controller, 31464 + 4 * (sequence & 7));
            d(frame, 1664) = 0.0;
            for (UInt32 i = 0; i < 5; ++i) u(frame, 1644 + 4 * i) = registers(controller)[1211 + i];
        }
    }
    d(controller, 31352) = d(controller, 31352) * 0.95;
    d(controller, 31360) = d(controller, 31360) * 0.95 + 1.0;
    double accumulatedScale = scaleForQuantizer(nativeUInt(static_cast<double>(f(controller, 31324)) + 0.5))
        + d(controller, 31352);
    d(controller, 31352) = accumulatedScale;
    if (b(controller, 116)) {
        d(frame, 1864) = accumulatedScale / d(controller, 31360);
        regs = registers(controller);
        d(frame, 1896) = static_cast<double>(regs[1196]) * 0x1p-16;
        d(frame, 1904) = static_cast<double>(regs[1194]) * 0x1p-16;
        d(frame, 1912) = static_cast<double>(regs[1195]) * 0x1p-16;
        d(frame, 1920) = scaleForQuantizer(nativeUInt(static_cast<double>(f(controller, 31324)) + 0.5));
        d(frame, 1928) = static_cast<double>(regs[1187]) * 0x1p-16;
        d(frame, 1888) = static_cast<double>(regs[1185]) * 0x1p-16;
    }
    d(controller, 384 + slot) = complexity;
    double transformed = updateComplexity(&d(controller, 31336), &d(controller, 31344), complexity, 0.0);
    d(controller, 392 + slot) = transformed;
    if (!(transformed > 5.0)) d(controller, 424 + slot) = d(controller, 424 + 120 * ((sequence - 1) & 255));
    else d(controller, 424 + slot) = scaleForQuantizer(nativeUInt(static_cast<double>(f(controller, 31324)) + 0.5))
        * static_cast<double>(static_cast<SInt32>(u(controller, 368 + slot))) / d(controller, 392 + slot);
    double filteredComplexity = d(controller, 32104) / d(controller, 32112);
    double sum = d(controller, 32120);
    double weight = d(controller, 32128);
    if (filteredComplexity > 5.0) {
        sum = sum * 0.5 + scaleForQuantizer(nativeUInt(static_cast<double>(f(controller, 31324)) + 0.5))
            * static_cast<double>(static_cast<SInt32>(u(controller, 368 + slot))) / filteredComplexity;
        d(controller, 32120) = sum;
        weight = sequence ? weight * 0.5 + 1.0 : 1.0;
        d(controller, 32128) = weight;
    }
    SInt32 predictedBits = nativeInt(maximumNumber(filteredComplexity, 1.0) * (sum / weight)
        / scaleForQuantizer(nativeUInt(static_cast<double>(f(controller, 31324)) + 0.5)));
    u(controller, 32136) = predictedBits;
    if (b(controller, 116)) u(frame, 1984) = predictedBits;
    if (sequence >= 5 && u(controller, 31672)) {
        b(controller, 31746) = 1;
        u(controller, 31688) = 0;
    } else {
        b(controller, 31746) = 0;
        ++u(controller, 31688);
    }
    b(controller, 31747) = 0;
    *reencode = streamingReencode(controller, frame, stats, drop);
    if (*reencode & 1) {
        VXEField<UInt16>(controller, 31744) = 0;
        b(frame, 1788) = 1;
        return;
    }
    UInt32 encoded = u(controller, 368 + slot);
    UInt32 target = u(controller, 404 + slot);
    double actual = static_cast<double>(static_cast<SInt32>(encoded));
    double expected = static_cast<double>(static_cast<SInt32>(target));
    double percent = (actual - expected) / expected * 100.0;
    if (*drop && b(controller, 134)) {
        if (b(controller, 109) & 1)
            printf("RC3: F %d DROP %d PERCENT (s %d ideal %d target %d soft %d hard %d re-enc %d idle %d numIdle %d)\n",
                sequence, nativeInt(percent), encoded, u(controller, 31176), target,
                u(controller, 31200), u(controller, 31204), b(controller, 31746), b(frame, 1058), u(controller, 31684));
        u(controller, 368 + slot) = 0;
        u(controller, 400 + slot) = 0;
        b(controller, 31747) = 1;
        return;
    }
    if ((b(controller, 108) & 0x20) && d(controller, 31120) * expected < actual)
        printf("RC3: F %d OVER BUDGET %d PERCENT (s %d ideal %d target %d soft %d hard %d re-enc %d idle %d numIdle %d)\n",
            sequence, nativeInt(percent), encoded, u(controller, 31176), target,
            u(controller, 31200), u(controller, 31204), b(controller, 31746), b(frame, 1058), u(controller, 31684));
    UInt32 bucket = 31776;
    if (percent < 0.0) bucket = 31748;
    else if (percent > 0.0 && percent <= 50.0) bucket = 31752;
    else if (percent > 50.0 && percent <= 100.0) bucket = 31756;
    else if (percent > 100.0 && percent <= 150.0) bucket = 31760;
    else if (percent > 150.0 && percent <= 200.0) bucket = 31764;
    else if (percent > 200.0 && percent <= 250.0) bucket = 31768;
    else if (percent > 250.0 && percent <= 300.0) bucket = 31772;
    ++u(controller, bucket);
    u(controller, 336) += u(controller, 400 + slot) + u(controller, 368 + slot);
    VXEField<UInt64>(controller, 31704) = VXEField<UInt64>(controller, 31712);
    VXEField<UInt64>(controller, 31728) = VXEField<UInt64>(controller, 31736);
    UInt32 type = u(frame, 3492);
    b(frame, 1528) = type == 3 || type == 8 || b(frame, 1057);
    VXEField<UInt16>(controller, 31744) = 0;
    VXEField<UInt64>(controller, 31676) = 0;
    ++u(controller, 288);
    if (b(controller, 133)) u(controller, 31684) = b(frame, 1058) ? u(controller, 31684) + 1 : 0;
    if (b(controller, 116)) {
        u(frame, 1680) = nativeUInt(complexity);
        d(frame, 3608) = d(controller, 31216);
        d(frame, 1848) = d(controller, 31336) / d(controller, 31344);
        UInt32 position = u(controller, 32852);
        u(frame, 2864) = position > 15 ? 0xbaaaaaad : u(controller, 32144 + 32 * position);
        u(frame, 2868) = u(controller, 32848);
    }
}

// Frame classification and interval tracking used by the native submit path.
#include "EncodeInternal.h"
namespace {
inline SInt64 &si(void *p, UInt32 offset) { return VXEField<SInt64>(p, offset); }
inline SInt64 nativeInt64(double value) {
    SInt64 result;
    __asm__("fcvtzs %0, %d1" : "=r"(result) : "w"(value));
    return result;
}
inline SInt64 signedDivide64(SInt64 value, SInt64 denominator) {
    SInt64 result;
    __asm__("sdiv %0, %1, %2" : "=r"(result) : "r"(value), "r"(denominator));
    return result;
}
// 0xfffffff0087043f4 and 0xfffffff008704464. x2/x3/w4 are live arguments
// despite the stripped donor's decompiler omitting them from both prototypes.
void defaultIntra(void *p, SInt64 number, SInt64 pts, UInt8 forced, bool idr) {
    u(p, 316) = idr ? 3 : 0;
    b(p, 800) = 0;
    u(p, 796) = u(p, 44);
    u(p, 340) = u(p, 336);
    u(p, 336) = 0;
    UInt32 index = idr ? 368 : 376;
    UInt32 interval = idr ? 264 : 256;
    UInt32 timestamp = idr ? 384 : 392;
    UInt32 duration = idr ? 288 : 272;
    UInt32 threshold = idr ? 296 : 280;
    if (forced) {
        si(p, index) = number;
        si(p, timestamp) = pts;
    } else {
        SInt64 previous = si(p, index);
        SInt64 delta = number - previous;
        SInt64 count = si(p, interval);
        si(p, index) = idr ? (delta > count ? previous + count : number)
                          : (delta < count ? number : previous + count);
        previous = si(p, timestamp);
        delta = pts - previous;
        bool advance = idr ? delta > si(p, threshold) : delta >= si(p, threshold);
        si(p, timestamp) = advance ? previous + si(p, duration) : pts;
    }
}

// 0xfffffff008704c74.
void defaultFrameRate(void *p, void *frame) {
    UInt32 number = u(frame, 24);
    SInt32 timeScale = static_cast<SInt32>(u(frame, 912));
    double rate;
    if (!number || !timeScale) {
        rate = d(p, 480);
        d(p, 488) = rate;
        d(p, 464) = static_cast<double>(number ? 0 : timeScale) / rate;
        d(p, 472) = d(p, 464);
    } else {
        double current = d(p, 1712 + 120 * (number & 511));
        double previous = d(p, 1712 + 120 * ((number + 511) & 511));
        double duration = current - previous;
        d(p, 464) = duration;
        if (duration > 0.0) {
            rate = static_cast<double>(timeScale) / duration;
            d(p, 472) = duration * 0.5 + d(p, 472) * 0.5;
        } else {
            printf("VXE380 WARNING: calcFPS F %d PTSdiff <= 0 (c %lld p %lld)-> default to previous fps %d PTStimescale %d\n",
                number, nativeInt64(current), nativeInt64(previous), nativeUInt(d(p, 480) * 10.0), timeScale);
            rate = d(p, 480);
        }
        if (number == 1) {
            d(p, 480) = rate;
            d(p, 488) = rate;
        }
        d(p, 480) = rate * 0.5 + d(p, 480) * 0.5;
        d(p, 488) = rate * 0.5 + d(p, 488) * 0.5;
    }
    if (b(p, 116)) {
        d(frame, 1936) = rate;
        d(frame, 1952) = d(p, 480);
        d(frame, 1960) = d(p, 488);
    }
}
}

// 0xfffffff0087044dc.
UInt32 VXE380DefaultFrameType(void *p, void *frame, UInt8 *drain) {
    u(p, 316) = 9;
    *drain = 0;
    if (!frame) { printf("RC2 ERROR: FrameInfo == NULL\n"); return u(p, 316); }
    UInt32 pass = u(frame, 16);
    if (pass >= 2) {
        printf("RC2 ERROR: FrameType multiPassEndPassCounterRC = %d\n", pass);
        return u(p, 316);
    }
    SInt64 number = u(frame, 24);
    SInt64 pts = si(frame, 896);
    si(p, 672) = pts;
    bool bEnabled;
    if (pass && b(frame, 12)) {
        UInt32 previousB = u(frame, 2968);
        bEnabled = previousB != 0;
        UInt32 count = u(p, 44);
        if (count >= 2) {
            if (static_cast<UInt32>(number) >= 5 && previousB == count
                && u(frame, 2972) == previousB && u(frame, 2976) == previousB && u(frame, 2980)) {
                u(p, 64848) = previousB;
            } else u(p, 64848) = 1;
        } else u(p, 64848) = count;
    } else if (b(frame, 12) && b(p, 240)) bEnabled = false;
    else {
        bEnabled = b(p, 320) != 0;
        if (!b(frame, 12) && b(frame, 1180)) {
            SInt32 rate = static_cast<SInt32>(u(frame, 1184));
            if (rate >= 1 && static_cast<UInt32>(rate) != u(p, 40)) bEnabled = false;
        }
    }
    if (!b(p, 241) && (number - si(p, 376) == si(p, 256) - 1
        || number - si(p, 368) == si(p, 264) - 1)) bEnabled = false;
    u(frame, 3580) = bEnabled;
    if (!static_cast<UInt32>(number)) {
        u(p, 316) = 3;
        b(p, 792) = 0;
        u(p, 796) = u(p, 44);
        u(p, 64848) = u(p, 44);
        b(p, 800) = 0;
        SInt32 scale = static_cast<SInt32>(u(frame, 912));
        SInt64 duration = nativeInt64(d(p, 72) * static_cast<double>(scale));
        si(p, 272) = duration;
        si(p, 280) = duration - signedDivide64(duration, 2000);
        si(p, 288) = duration;
        si(p, 296) = si(p, 280);
        si(p, 400) = number;
        si(p, 408) = pts;
        si(p, 384) = pts;
        si(p, 392) = pts;
        u(p, 308) = scale;
        si(p, 256) = u(p, 60);
        si(p, 264) = u(p, 56);
        si(p, 368) = number;
        si(p, 376) = number;
        b(p, 304) = si(p, 256) == 1 || si(p, 264) == 1;
    } else {
        bool hasPTS = pts && u(frame, 912);
        bool usePTS = b(p, 305) && hasPTS;
        bool delayIntra = false;
        UInt32 divisor = u(p, 172);
        if ((b(p, 112) & 1) && divisor != 0xcdcdcdcd && hasPTS)
            delayIntra = d(p, 63976) < d(p, 488) / static_cast<double>(divisor);
        b(p, 792) = b(frame, 1056);
        if (pass && (b(frame, 2906) || b(frame, 2904) || b(frame, 2905))) b(p, 792) = 1;
        if (b(p, 801)) { b(p, 792) = 1; b(p, 801) = 0; }
        SInt32 oldScale = static_cast<SInt32>(u(p, 308));
        SInt32 scale = static_cast<SInt32>(u(frame, 912));
        if (oldScale != scale) {
            if (b(p, 108) & 0x20)
                printf("VXE380 WARNING: f %d Why did you change the PTStimescale ???? recover... (old %d new %d)\n",
                    static_cast<UInt32>(number), oldScale, scale);
            SInt64 duration = nativeInt64(d(p, 72) * static_cast<double>(scale));
            si(p, 272) = duration;
            si(p, 280) = duration - signedDivide64(duration, 2000);
            si(p, 288) = duration;
            si(p, 296) = si(p, 280);
            si(p, 384) = signedDivide64(si(p, 384) * scale, oldScale);
            si(p, 392) = signedDivide64(si(p, 392) * scale, oldScale);
            si(p, 408) = signedDivide64(si(p, 408) * scale, oldScale);
            u(p, 308) = scale;
        }
        b(p, 304) = si(p, 256) == 1 || si(p, 264) == 1
            || (usePTS && d(p, 72) < 1.0 / d(p, 480));
        bool permitIntra = !b(frame, 1059);
        bool force = b(p, 792);
        bool intraPTS = usePTS && (pts - si(p, 392) >= si(p, 280) || force) && permitIntra;
        bool intraCount = (number - si(p, 376) >= si(p, 256) || force) && permitIntra;
        bool idrPTS = usePTS && (pts - si(p, 384) >= si(p, 296) || force) && permitIntra;
        bool idrCount = (number - si(p, 368) >= si(p, 264) || force) && permitIntra;
        UInt32 bCount = u(p, 44);
        bool chooseIntra = false;
        bool chooseB = false;
        bool drainB = false;
        if (bCount) {
            SInt32 remaining = static_cast<SInt32>(u(p, 796));
            if (remaining >= 1 && static_cast<UInt32>(remaining) < bCount) {
                if (!pass || !b(frame, 12) || u(p, 64848) == bCount) chooseB = true;
                else drainB = true;
            } else if (intraPTS || intraCount) {
                if (!b(p, 800) || !(idrCount || idrPTS || b(p, 48))) chooseIntra = true;
                else { u(p, 316) = 1; b(p, 800) = 0; }
            } else if (remaining >= 1) {
                if (bEnabled) chooseB = true;
                else drainB = true;
            } else { u(p, 316) = 1; b(p, 800) = 0; }
            if (chooseB) {
                u(p, 316) = 2;
                u(p, 796) = static_cast<UInt32>(remaining - 1);
                b(p, 800) = 1;
                u(p, 340) = 0;
                ++u(p, 336);
            } else if (drainB) {
                u(p, 316) = 1;
                b(p, 800) = 0;
                u(p, 796) = bCount;
                u(p, 340) = u(p, 336);
                u(p, 336) = 0;
                *drain = 1;
            } else if (!chooseIntra) {
                u(p, 796) = bCount;
                u(p, 340) = u(p, 336);
                u(p, 336) = 0;
            }
        } else {
            double previous = d(p, 1712 + 120 * ((static_cast<UInt32>(number) - 1) & 511));
            if (previous != 0.0 && pts && previous >= static_cast<double>(pts))
                printf("VXE380 WARNING: FrameType f %d rc.m_useIntervalDuration %s pts %lld <= p PTS %lld pp PTS %lld ppp PTS %lld\n",
                    static_cast<UInt32>(number), b(p, 305) ? "TRUE" : "FALSE", pts, nativeInt64(previous),
                    nativeInt64(d(p, 1712 + 120 * ((static_cast<UInt32>(number) + 510) & 511))),
                    nativeInt64(d(p, 1712 + 120 * ((static_cast<UInt32>(number) + 509) & 511))));
            chooseIntra = !delayIntra && (intraPTS || intraCount);
            if (!chooseIntra) {
                u(p, 316) = 1;
                b(p, 800) = 0;
                u(p, 796) = u(p, 44);
                u(p, 340) = u(p, 336);
                u(p, 336) = 0;
            }
        }
        if (chooseIntra) {
            defaultIntra(p, number, pts, b(p, 792), false);
            if (idrPTS || idrCount) defaultIntra(p, number, pts, b(p, 792), true);
        }
    }
    UInt32 type = u(p, 316);
    if (type == 8 || type == 3) u(p, 312) = 0;
    UInt32 history = 120 * (static_cast<UInt32>(number) & 511);
    u(p, history + 1728) = type;
    d(p, history + 1712) = static_cast<double>(si(frame, 896));
    u(p, history + 1732) = number;
    b(p, static_cast<UInt8>(number) + 63720) = 0;
    defaultFrameRate(p, frame);
    double budget = d(p, 480) > 0.0 ? static_cast<double>(u(p, 40)) / d(p, 480) : 0.0;
    d(p, history + 1672) = budget;
    if (pass && u(p, 316) == 2) {
        d(p, 64840) = budget + d(p, 64840);
        UInt32 q = quantizer(d(p, 1656 + 120 * ((static_cast<UInt32>(number) - 1) & 511)));
        d(p, 64840) = d(p, 64840) + budget * d(p, 64424 + 8 * q) / -100.0;
    }
    return u(p, 316);
}

// 0xfffffff008704f0c. Constant pairs read from donor 0x71793f0/0x7179400.
UInt32 VXE380DefaultIntraWasInter(void *p, void *frame) {
    if (!frame) { printf("RC2 ERROR: getIntraWasInterEnabled FrameSettings == NULL\n"); return 0; }
    UInt32 pass = u(frame, 16);
    if (pass >= 2) {
        printf("RC2 ERROR: getIntraWasInterEnabled multiPassEndPassCounterRC = %d\n", pass); return 0;
    }
    if (!b(p, 82) || b(p, 304)
        || (pass && (b(frame, 2906) || b(frame, 2904) || b(frame, 2905))) || u(frame, 24) < 2) return 0;
    double cost = d(p, 848) / d(p, 1112);
    if (pass && cost <= d(frame, 3016)) cost = d(frame, 3016);
    double low = d(p, 480) < 61.0 ? 0.04 : 0.03;
    double high = d(p, 480) < 61.0 ? 0.08 : 0.06;
    if (u(p, 44)) {
        if ((cost > 0.15 || d(p, 1520) > 1.4 || d(p, 1528) > 1.2)
            && (cost > low || d(p, 1520) > 3.5 || d(p, 1528) > 3.0)) {
            UInt32 q = quantizer(d(p, 616));
            if (cost > high || q < 28 || d(p, 1520) > 3.5 || d(p, 1528) > 3.0) return 0;
        }
    } else if (cost > low) return cost <= high && quantizer(d(p, 616)) > 27;
    return 1;
}

// 0xfffffff008708b94.
void VXE380StreamingForcedFrames(void *p, void *frame) {
    if (b(p, 31744) || b(frame, 1056)) b(frame, 1056) = 1;
    b(p, 31744) = 0;
    if (b(p, 31745) || b(frame, 1057)) b(frame, 1057) = 1;
    b(p, 31745) = 0;
}

// 0xfffffff008708900.
UInt32 VXE380StreamingFrameType(void *p, void *frame, UInt8 *drain) {
    u(p, 320) = 9;
    *drain = 0;
    if (!frame) { printf("VXE380 ERROR: FrameSettings == NULL\n"); return u(p, 320); }
    if (u(p, 31672) & 0x80000000) {
        u(p, 320) = 3;
        if (b(p, 124)) u(p, 32832) = 3;
        return 3;
    }
    SInt64 position = u(frame, 24);
    if (!static_cast<UInt32>(position)) {
        SInt32 scale = static_cast<SInt32>(u(frame, 912));
        b(p, 272) = scale != 0;
        double interval = d(p, 72);
        b(p, 273) = interval != 0.0;
        SInt64 pts;
        if (!scale || interval == 0.0) {
            si(p, 256) = u(p, 60);
            si(p, 264) = u(p, 56);
            u(p, 320) = 3;
            si(p, 296) = 0;
            si(p, 304) = 0;
            pts = scale ? si(frame, 896) : 0;
        } else {
            pts = si(frame, 896);
            SInt64 duration = nativeInt64(interval * static_cast<double>(scale));
            si(p, 256) = duration;
            si(p, 264) = duration;
            u(p, 320) = 3;
            si(p, 296) = pts;
            si(p, 304) = pts;
        }
        u(p, 276) = scale;
        si(p, 312) = pts;
    } else {
        if (b(p, 272)) {
            bool interval = b(p, 273);
            position = interval ? si(frame, 896) : static_cast<SInt64>(u(frame, 24));
            SInt32 scale = static_cast<SInt32>(u(frame, 912));
            if (u(p, 276) != static_cast<UInt32>(scale)) {
                if (b(p, 108) & 0x20)
                    printf("VXE380 WARNING: f %d Why did you change the PTStimescale ???? recover... (old %d new %d)\n",
                        u(frame, 24), u(p, 276), scale);
                SInt32 oldScale = static_cast<SInt32>(u(p, 276));
                if (interval) {
                    SInt64 duration = nativeInt64(d(p, 72) * static_cast<double>(scale));
                    si(p, 256) = duration;
                    si(p, 264) = u(p, 44) ? 3 * duration : duration;
                    si(p, 296) = signedDivide64(si(p, 296) * scale, oldScale);
                    si(p, 304) = signedDivide64(si(p, 304) * scale, oldScale);
                }
                si(p, 312) = signedDivide64(si(p, 312) * scale, oldScale);
                u(p, 276) = scale;
            }
        }
        bool selectIntra = position - si(p, 304) >= si(p, 256) || b(frame, 1056);
        if (!selectIntra && b(frame, 1057)) {
            UInt32 count = u(p, 32784);
            bool existing = false;
            for (UInt32 i = 0; i < count; ++i) {
                if (u(p, 32148 + 32 * i) == 2 && b(p, 32169 + 32 * i)) { existing = true; break; }
            }
            selectIntra = !existing && b(p, 124);
        }
        if (selectIntra) {
            u(p, 320) = 0;
            si(p, 304) = position;
            if (position - si(p, 296) >= si(p, 264) || b(frame, 1056)) {
                u(p, 320) = 3;
                si(p, 296) = position;
            }
        } else u(p, 320) = 1;
    }
    UInt32 result = u(p, 320);
    if (b(p, 124)) u(p, 32832) = result;
    if (result == 3 || result == 0) u(p, 288) = 0;
    return result;
}

// 0xfffffff0087097cc. The donor capture controller rejects this operation.
UInt32 VXE380CaptureFrameType(void *p, void *frame) {
    u(p, 248) = 9;
    printf(frame ? "VXE_ERC_CAPTURE ERROR: FrameType not available\n" : "VXE_ERC_CAPTURE ERROR: FrameSettings == NULL\n");
    return u(p, 248);
}

// 0xfffffff008704e50.
void VXE380DefaultFrameSkipped(void *p, void *frame) {
    if (frame) {
        printf("RC2 WARNING: frame %d dropped (kIOReturnNoSpace)\n", u(frame, 24));
        UInt32 type = u(frame, 3492);
        if (type <= 8 && ((1U << type) & 0x168)) {
            printf("RC2 WARNING: type %d -> force next one\n", type);
            b(p, 801) = 1;
        }
    }
}

// 0xfffffff008709760. This controller's native FWSetUp operation is unavailable.
UInt32 VXE380EncodeCaptureERC(void *, void *, void *frame, VXE380PictureManagement *next,
    VXE380PictureManagement *, UInt32 *) {
    if (!frame) printf("VXE_ERC_CAPTURE ERROR: FrameSettings == NULL\n");
    else if (!next) printf("VXE_ERC_CAPTURE ERROR: sPicMgmtParams == NULL\n");
    else printf("VXE_ERC_CAPTURE ERROR: FWSetUp not available\n");
    return 101;
}

// 0xfffffff0087094a4 -> 0xfffffff0087094bc.
void VXE380StreamingEncoded(void *p, void *frame) {
    if (b(p, 116)) {
        void *dpb = at(p, 32144);
        for (UInt32 i = 0; i < u(dpb, 640); ++i) {
            VXEField<UInt64>(frame, 2352 + 32 * i) = VXEField<UInt64>(dpb, 32 * i);
            memcpy(at(frame, 2360 + 32 * i), at(dpb, 8 + 32 * i), 16);
            b(frame, 2377 + 32 * i) = b(dpb, 25 + 32 * i);
            b(frame, 2376 + 32 * i) = b(dpb, 24 + 32 * i);
        }
        VXEField<UInt64>(frame, 2864) = 0xbaaaaaad;
    }
}
