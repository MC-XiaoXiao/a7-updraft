/* Temporary CPU icon scaling for J96 17H35 while the A7 GPU is unavailable.
 * Reuse MobileIcons' CoreGraphics import stubs and its original stack frame.
 * Input: x0 = borrowed CGImageRef, d0 = scale. Output: owned CGImageRef.
 * Link this body at __LICGImageCreateCoreImageLanczosScaled + 0x24.
 */
.text
.global n51_icon_scale
n51_icon_scale:
    mov x19, x0
    fmov d8, d0
    bl CGImageGetWidth
    ucvtf d0, x0
    fmul d0, d0, d8
    frintp d0, d0
    fcvtzu x21, d0
    mov x0, x19
    bl CGImageGetHeight
    ucvtf d0, x0
    fmul d0, d0, d8
    frintp d0, d0
    fcvtzu x22, d0
    bl CGColorSpaceCreateDeviceRGB
    mov x23, x0
    mov x5, x0
    mov x0, xzr
    mov x1, x21
    mov x2, x22
    mov x3, #8
    mov x4, xzr
    mov x6, #0x2002 // kCGBitmapByteOrder32Little | kCGImageAlphaPremultipliedFirst
    bl CGBitmapContextCreate
    mov x24, x0
    mov x0, x23
    bl CGColorSpaceRelease
    mov x20, xzr
    cbz x24, done
    mov x0, x24
    mov x1, #3 // kCGInterpolationHigh
    bl CGContextSetInterpolationQuality
    mov x0, x24
    mov x1, x19
    fmov d0, xzr
    fmov d1, xzr
    ucvtf d2, x21
    ucvtf d3, x22
    bl CGContextDrawImage
    mov x0, x24
    bl CGBitmapContextCreateImage
    mov x20, x0
    mov x0, x24
    bl CGContextRelease
done:
    b MobileIconsScaleReturn
