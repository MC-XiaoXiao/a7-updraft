/* SPDX-License-Identifier: MIT */
#include <pongo.h>
#include "secondary_reset.h"
#include "secondary_reset_plan.h"

extern uint64_t el3_secondary_reset_version(void);
extern uint64_t el3_configure_secondary_reset(uint64_t,uint64_t,uint64_t);
extern const unsigned char secondary_reset_vector[],secondary_reset_vector_end[];
extern void *alloc_static(uint32_t);
extern uint64_t vatophys_static(void *);
extern long write(int,const void *,size_t);

static void report(const char *name,uint64_t value)
{
    char text[96];
    int size=snprintf(text,sizeof(text),"secondary_reset.%s=0x%016llx\n",
                      name,(unsigned long long)value);
    if (size>0 && (size_t)size<sizeof(text)) write(1,text,(size_t)size);
}

int a7_install_secondary_reset(const void *image,size_t image_size,
    const void *tree,size_t tree_size,uint64_t base,uint64_t end,uint64_t physical,
    bool program_boot_cpu,uint64_t *reserved_page)
{
    if (!reserved_page || el3_secondary_reset_version()!=2) {
        report("abi_error",1);return -1;
    }
    *reserved_page=0;
    uint64_t mpidr;
    __asm__ volatile("mrs %0, mpidr_el1":"=r"(mpidr));
    struct a7_secondary_reset_plan plan;
    uint64_t boot_register=0;
    if (a7_plan_cpu_reset(image,image_size,tree,tree_size,base,end,
                         physical,(uint32_t)mpidr&255,&plan,
                         program_boot_cpu ? &boot_register : NULL)) {
        report("invalid_plan",1);return -1;
    }
    report("cpu",plan.cpu_id);
    report("register",plan.reset_register);
    report("kernel_entry",plan.reset_physical);
    size_t code_size=secondary_reset_vector_end-secondary_reset_vector;
    if (!code_size || code_size>0x4000) { report("template_size_error",code_size);return -1; }
    void *page=alloc_static(0x4000);
    uint64_t page_pa=vatophys_static(page);
    if (page_pa<0x800000000ULL || page_pa>=(1ULL<<36) || (page_pa&0x3fff)) {
        report("page_error",page_pa);return -1;
    }
    memset(page,0,0x4000);
    memcpy(page,secondary_reset_vector,code_size);
    // EL3 stores entry data through the physical alias. Remove all dirty
    // Secure EL1 cache lines before SMC so later cleanup cannot overwrite it.
    cache_clean_and_invalidate(page,0x4000);
    report("reserved_page",page_pa);
    uint64_t result=el3_configure_secondary_reset(plan.reset_register,
                                                plan.reset_physical,page_pa);
    report("status",result);
    if (!result && program_boot_cpu) {
        report("boot_register",boot_register);
        result=el3_configure_secondary_reset(boot_register,plan.reset_physical,page_pa);
        report("boot_status",result);
    }
    if (!result) *reserved_page=page_pa;
    return result ? -1 : 0;
}
