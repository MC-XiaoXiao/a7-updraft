#pragma once
#include "VXESurfaceLayout.h"

#if VXE_HAS_KERN_OS_MALLOC
#define VXE_ALLOC _kern_os_malloc
#else
#define VXE_ALLOC _n51_vxe_alloc
#endif

#ifndef __ASSEMBLER__
#include <stddef.h>
#if VXE_HAS_KERN_OS_MALLOC
extern "C" void *vxeAllocate(size_t) asm("_kern_os_malloc");
extern "C" void vxeFree(void *) asm("_kern_os_free");
#else
extern "C" void *vxeAllocate(size_t) asm("_n51_vxe_alloc");
extern "C" void vxeFree(void *) asm("__ZdlPv");
#endif
#endif
