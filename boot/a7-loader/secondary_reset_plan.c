/* SPDX-License-Identifier: MIT
 * Public Mach-O/Apple DeviceTree formats. No firmware function addresses.
 * RVBAR offset/mask follow PongoOS src/boot/patches.S (checkra1n team).
 */
#include "secondary_reset_plan.h"
#include <string.h>

static uint32_t u32(const unsigned char *p)
{ uint32_t v; memcpy(&v,p,sizeof(v)); return v; }
static uint64_t u64(const unsigned char *p)
{ uint64_t v; memcpy(&v,p,sizeof(v)); return v; }
static int extent(size_t offset, size_t count, size_t size)
{ return offset <= size && count <= size-offset; }

struct cpu_tree {
    uint32_t boot_cpu, cpu_id, cpu_count, secondary_count, containers;
    uint64_t private_register, boot_private_register;
};

static int key(const unsigned char *p,const char *name)
{ return memcmp(p,name,strlen(name)+1)==0; }

static int scan_tree(const unsigned char *tree,size_t size,size_t *cursor,
                     unsigned depth,int cpu_parent,struct cpu_tree *cpus)
{
    if (depth>64 || !extent(*cursor,8,size)) return -1;
    uint32_t properties=u32(tree+*cursor),children=u32(tree+*cursor+4);
    *cursor+=8;
    const unsigned char *name=NULL,*type=NULL,*reg=NULL,*private_reg=NULL,*state=NULL;
    size_t name_len=0,type_len=0,reg_len=0,private_len=0,state_len=0;
    for (uint32_t i=0;i<properties;i++) {
        if (!extent(*cursor,36,size)) return -1;
        const unsigned char *p=tree+*cursor;
        size_t length=u32(p+32)&0xffffffu;
        size_t padded=(length+3)&~(size_t)3;
        *cursor+=36;
        if (!extent(*cursor,padded,size)) return -1;
        const unsigned char *value=tree+*cursor;
#define PROPERTY(k,v,l) if(key(p,k)){if(v)return -1;v=value;l=length;}
        PROPERTY("name",name,name_len)
        PROPERTY("device_type",type,type_len)
        PROPERTY("reg",reg,reg_len)
        PROPERTY("reg-private",private_reg,private_len)
        PROPERTY("state",state,state_len)
#undef PROPERTY
        *cursor+=padded;
    }
    int container=depth==1 && name && name_len==5 && !memcmp(name,"cpus",5);
    if (container) cpus->containers++;
    if (cpu_parent) {
        if (!type || type_len!=4 || memcmp(type,"cpu",4) || !reg || reg_len!=4)
            return -1;
        uint32_t number=u32(reg);
        if (number>255) return -1;
        cpus->cpu_count++;
        if (number!=cpus->boot_cpu) {
            if (!state || state_len!=8 || memcmp(state,"waiting",8) ||
                !private_reg || private_len!=8) return -1;
            cpus->cpu_id=number;cpus->private_register=u64(private_reg);
            cpus->secondary_count++;
        } else if (private_reg && private_len==8) {
            cpus->boot_private_register=u64(private_reg);
        }
    }
    for (uint32_t i=0;i<children;i++)
        if (scan_tree(tree,size,cursor,depth+1,container,cpus)) return -1;
    return 0;
}

static uint64_t rvbar_address(uint64_t private_register)
{
    if (!private_register || private_register>UINT64_MAX-0x40000) return 0;
    uint64_t rvbar=private_register+0x40000;
    return (rvbar&7) || rvbar>=(1ULL<<36) ? 0 : rvbar;
}

int a7_plan_cpu_reset(const void *input,size_t size,const void *tree,
    size_t tree_size,uint64_t base,uint64_t end,uint64_t physical,uint32_t boot_cpu,
    struct a7_secondary_reset_plan *plan,uint64_t *boot_reset_register)
{
    if (!input || !tree || !plan || size<32 || base>=end || boot_cpu>255)
        return -1;
    const unsigned char *image=input;
    if (u32(image)!=0xfeedfacf || u32(image+4)!=0x0100000c) return -1;
    uint32_t commands=u32(image+16),command_size=u32(image+20);
    if (!extent(32,command_size,size) || commands>command_size/8) return -1;
    size_t position=32,command_end=32+(size_t)command_size;
    const unsigned char *symbols=NULL;
    uint64_t entry=0;
    for (uint32_t i=0;i<commands;i++) {
        if (!extent(position,8,command_end)) return -1;
        uint32_t kind=u32(image+position),length=u32(image+position+4);
        if (length<8 || (length&3) || !extent(position,length,command_end)) return -1;
        if (kind==2) {
            if (symbols || length<24) return -1;
            symbols=image+position;
        }
        if (kind==5 && length>=16+34*8) entry=u64(image+position+16+32*8);
        if (kind==0x19 && length<72) return -1;
        position+=length;
    }
    if (position!=command_end) return -1;
    uint64_t reset=0;
    if (symbols) {
        size_t symoff=u32(symbols+8),count=u32(symbols+12);
        size_t stroff=u32(symbols+16),strings=u32(symbols+20);
        if (symoff>size || count>(size-symoff)/16 || !strings ||
            !extent(stroff,strings,size)) return -1;
        for (size_t i=0;i<count;i++) {
            const unsigned char *symbol=image+symoff+16*i;
            size_t index=u32(symbol);
            if (index>=strings) return -1;
            const char *name=(const char *)image+stroff+index;
            size_t available=strings-index;
            const char *terminator=memchr(name,0,available);
            if (!terminator) return -1;
            if ((size_t)(terminator-name)==sizeof("_LowResetVectorBase")-1 &&
                !memcmp(name,"_LowResetVectorBase",sizeof("_LowResetVectorBase"))) {
                if (reset || (symbol[4]&0xe0) || (symbol[4]&0x0e)!=0x0e ||
                    !symbol[5]) return -1;
                reset=u64(symbol+8);
            }
        }
    }
    if (!reset && entry) reset=entry&~0xfffULL;
    if (!reset || (reset&0x7ff) || reset<base || reset>=end ||
        physical>UINT64_MAX-(reset-base)) return -1;
    uint64_t reset_pa=physical+(reset-base);
    if ((reset_pa&0x7ff) || reset_pa>=(1ULL<<36)) return -1;
    int executable=0;
    position=32;
    for (uint32_t i=0;i<commands;i++) {
        const unsigned char *command=image+position;
        if (u32(command)==0x19) {
            uint64_t address=u64(command+24),length=u64(command+48);
            uint64_t file=u64(command+40);
            if (length>u64(command+32)) return -1;
            if ((u32(command+60)&4) && reset>=address && reset-address<length) {
                uint64_t delta=reset-address;
                if (length-delta<4 || file>size || delta>size-file ||
                    !extent((size_t)(file+delta),4,size) || executable) return -1;
                if ((u32(image+file+delta)&0xfc000000)!=0x14000000) return -1;
                executable=1;
            }
        }
        position+=u32(command+4);
    }
    if (!executable) return -1;
    struct cpu_tree cpus={.boot_cpu=boot_cpu};size_t cursor=0;
    if (scan_tree(tree,tree_size,&cursor,0,0,&cpus) || cursor!=tree_size ||
        cpus.containers!=1 || cpus.cpu_count!=2 || cpus.secondary_count!=1)
        return -1;
    uint64_t rvbar=rvbar_address(cpus.private_register);
    if (!rvbar) return -1;
    if (boot_reset_register) {
        uint64_t boot_rvbar=rvbar_address(cpus.boot_private_register);
        if (!boot_rvbar || boot_rvbar==rvbar) return -1;
        *boot_reset_register=boot_rvbar;
    }
    *plan=(struct a7_secondary_reset_plan){reset,reset_pa,rvbar,cpus.cpu_id};
    return 0;
}

int a7_plan_secondary_reset(const void *input,size_t size,const void *tree,
    size_t tree_size,uint64_t base,uint64_t end,uint64_t physical,
    uint32_t boot_cpu,struct a7_secondary_reset_plan *plan)
{
    return a7_plan_cpu_reset(input,size,tree,tree_size,base,end,physical,
                             boot_cpu,plan,NULL);
}
