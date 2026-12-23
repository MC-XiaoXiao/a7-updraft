#ifndef A7_GPU_PARAMETER_BUFFER_BLOCK_H
#define A7_GPU_PARAMETER_BUFFER_BLOCK_H
#include <IOKit/IOMemoryDescriptor.h>

/*13 parameter-block prefix. List links and manager metadata are filled by
 * the parameter manager, not by the physical block initializer.
 */
class AGXG3ParameterBufferBlock : public OSObject {
    OSDeclareAbstractStructors(AGXG3ParameterBufferBlock)
    AGXG3ParameterBufferBlock *list_next;
    AGXG3ParameterBufferBlock **list_previous;
    UInt32 list_index, reserved36;
    UInt32 *page_list_cpu;
    UInt32 page_list_meta, reserved52;
public:
    using OSObject::init;
    virtual IOReturn setPurgeable(IOOptionBits state) = 0;
    virtual IOByteCount getLength() = 0;
    virtual bool prepare() = 0;
    virtual IOReturn complete() = 0;
    void setPageList(UInt32 *cpu, UInt32 index, UInt32 meta) {
        list_index = index;
        page_list_cpu = cpu;
        page_list_meta = meta;
    }
    UInt32 *pageList() const { return page_list_cpu; }
    UInt32 pageListIndex() const { return list_index; }
    UInt32 pageListMeta() const { return page_list_meta; }
    AGXG3ParameterBufferBlock *nextBlock() const { return list_next; }
    void setNextBlock(AGXG3ParameterBufferBlock *block) { list_next = block; }
    AGXG3ParameterBufferBlock **nextLink() { return &list_next; }
    AGXG3ParameterBufferBlock **previousLink() const { return list_previous; }
    void setPreviousLink(AGXG3ParameterBufferBlock **link) { list_previous = link; }
};
static_assert(sizeof(AGXG3ParameterBufferBlock) == 56, "13 parameter block prefix");

/* Descriptor ownership belongs to the physical parameter manager. Native
 * destroyBlock releases/clears it before releasing the block; free14 itself
 * only calls OSObject::free. No implicit retain/release is added here.
 */
class AGXG3ParameterBufferBlockPhysical : public AGXG3ParameterBufferBlock {
    OSDeclareDefaultStructors(AGXG3ParameterBufferBlockPhysical)
    IOMemoryDescriptor *descriptor;
public:
    static AGXG3ParameterBufferBlockPhysical *create();
    bool init() override;
    void free() override;
    IOReturn setPurgeable(IOOptionBits state) override;
    IOByteCount getLength() override;
    bool prepare() override;
    IOReturn complete() override;
    static IOByteCount unitSize();
    /* A7 physical-manager page-list producer. The manager supplies its mapped
     * list, with link word0 followed by CPU-page entries. Descriptor preparation
     * and list capacity remain the manager's responsibility, as native.
     */
    bool writePhysicalPages(UInt32 *pageList, bool changed);
    void setDescriptor(IOMemoryDescriptor *memory) { descriptor = memory; }
    IOMemoryDescriptor *memoryDescriptor() const { return descriptor; }
};
static_assert(sizeof(AGXG3ParameterBufferBlockPhysical) == 64, "13 physical parameter block");
#endif
