#pragma once

#include <map>
#include <vector>
#include <string>

#include <Macho.h>
#include <Kext.h>

struct PrelinkTextLayoutEntry
{
    Kext* kext;
    uint64_t offset;
    uint64_t serialized_size;
    uint32_t resource_allocation = 0;
    uint32_t resource_ncmds = 0;
};

struct PrelinkTextLayout
{
    uint32_t size = 0;
    uint64_t section_offset = 0;
    std::vector<PrelinkTextLayoutEntry> entries;
};

class KernelMacho : public Macho
{
private:
    /* data */
public:
    std::vector<Kext *> kexts;
    XMLDocument prlink_info_doc;
    uint64_t prelink_text_base;

    virtual void format_macho() override;
    bool export_symbol(const std::string& name, uint64_t address);

    Kext *find_kext(const char *id);

    using Macho::Macho;
    uint32_t source_version_major();
    uint32_t get_prelink_text_size();
    PrelinkTextLayout get_prelink_text_layout();
    bool copy_prelink_text(const PrelinkTextLayout& layout, void* buffer);
    uint32_t get_prelink_segment_size(const char* seg_name, uint64_t align);
    uint32_t get_prelink_data_size(uint64_t align);
};

