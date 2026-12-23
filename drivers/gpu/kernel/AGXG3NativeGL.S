#include "AGXG3NativeGL.h"
.text
.p2align 2
.globl _agxg3_native_gl_command_finish
_agxg3_native_gl_command_finish:
    ldr x8, [x0]
    ldr x8, [x8, #(AGXG3_NATIVE_GL_COMMAND_FINISH_SLOT * 8)]
    br x8
