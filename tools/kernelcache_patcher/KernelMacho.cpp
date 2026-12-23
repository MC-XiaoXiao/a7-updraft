#include <KernelMacho.h>
#include <Plist.h>

Kext *KernelMacho::find_kext(const char *id)
{
    for(auto kext : kexts) {
        if(!strcmp(kext->kext_id, id)) {
            return kext;
        }
    }
    return NULL;
}

void KernelMacho::format_macho()
{
    Macho::format_macho();


    if (find_segment("__PRELINK_DATA")) {
        is_newer_ver = true;
        printf("Kernel has __PRELINK_DATA!\n");
    }
}


// Run before init_symbols(): symbol names point directly into the string table.
bool KernelMacho::export_symbol(const std::string& name, uint64_t address)
{
    constexpr uint8_t N_SECT = 0x0e;
    uint8_t ordinal = 0, section = 0;
    for (auto* segment : segments()) {
        auto* sections = reinterpret_cast<const section_64_t*>(segment + 1);
        for (uint32_t i = 0; i < segment->nsects; ++i) {
            ++ordinal;
            if (address >= sections[i].addr && address - sections[i].addr < sections[i].size)
                section = ordinal;
        }
    }
    if (!section)
        return false;

    // XNU's nlists and strings are the last two tables in __LINKEDIT.
    auto* sym = reinterpret_cast<symtab_command*>(find_command(LC_SYMTAB));
    auto* dysym = reinterpret_cast<dysymtab_command*>(find_command(LC_DYSYMTAB));
    auto* link = static_cast<segment_command_64_t*>(find_segment("__LINKEDIT"));
    const uint32_t index = dysym ? dysym->iextdefsym + dysym->nextdefsym : sym->nsyms;
    const uint32_t insert = sym->symoff + index * sizeof(nlist_64);
    const uint32_t old_end = sym->stroff + sym->strsize;
    const uint32_t end = old_end + sizeof(nlist_64) + name.size() + 1;
    const uint32_t aligned_end = ALIGN_UP(end, 4096);
    const nlist_64 entry = {{sym->strsize}, N_SECT | N_EXT, section, 0, address};
    if (dysym) {
        ++dysym->nextdefsym;
        dysym->iundefsym = index + 1;
        for (uint32_t i = 0; i < dysym->nextrel; ++i) {
            auto& r = reinterpret_cast<relocation_info*>(file_buf + dysym->extreloff)[i];
            if (r.r_symbolnum >= index)
                ++r.r_symbolnum;
        }
        for (uint32_t i = 0; i < dysym->nindirectsyms; ++i) {
            auto& slot = reinterpret_cast<uint32_t*>(file_buf + dysym->indirectsymoff)[i];
            if (slot >= index && slot < sym->nsyms)
                ++slot;
        }
    }
    ++sym->nsyms;
    sym->stroff += sizeof(entry);
    sym->strsize += name.size() + 1;
    link->filesize = link->vmsize = aligned_end - link->fileoff;
    const uint32_t prelink_start = ALIGN_UP(aligned_end, ARM64_VM_PAGE_SIZE);
    if (prelink_start > file_size) {
        file_size = prelink_start;
        file_buf = static_cast<char*>(realloc(file_buf, file_size));
        header = reinterpret_cast<mach_header_64_t*>(file_buf);
    }
    // Insert after the defined externals, ahead of any undefined nlists.
    memmove(file_buf + insert + sizeof(entry), file_buf + insert, old_end - insert);
    memcpy(file_buf + insert, &entry, sizeof(entry));
    memcpy(file_buf + old_end + sizeof(entry), name.c_str(), name.size() + 1);
    memset(file_buf + end, 0, prelink_start - end);
    return true;
}

uint32_t KernelMacho::get_prelink_text_size()
{
    uint32_t size = 0;
    for (auto kext : kexts) {
        if (kext->exec_macho) {
            segment_command_64_t* text_seg = (segment_command_64_t*)(kext->exec_macho->find_segment("__TEXT"));
            if (text_seg) {
                size += ALIGN_UP(text_seg->vmsize, SEG_ALIGN);
            } else if (kext->exec_macho->header) {
                if (kext->exec_macho->header->sizeofcmds) {
                    size += ALIGN_UP(sizeof(mach_header_64_t) + kext->exec_macho->header->sizeofcmds, SEG_ALIGN);
                }
            }
        }
    }

    return size;
}

uint32_t KernelMacho::source_version_major()
{
    // LC_SOURCE_VERSION's first component occupies its upper 24 bits.
    auto* command = find_command(0x2a);
    if (!command)
        return 0;
    uint64_t version;
    memcpy(&version, reinterpret_cast<const char*>(command) + 8, sizeof(version));
    return version >> 40;
}

PrelinkTextLayout KernelMacho::get_prelink_text_layout()
{
    PrelinkTextLayout layout;
    uint64_t cursor = 0;
    size_t previous_text = 0;
    bool has_previous_text = false;
    std::vector<size_t> resources;
    for (auto* kext : kexts) {
        if (!kext->exec_macho)
            continue;
        auto* image = kext->exec_macho;
        auto* text = static_cast<segment_command_64_t*>(image->find_segment("__TEXT"));
        if (text && text->filesize) {
            const uint64_t padding = (text->vmaddr - cursor) & 0xfff;
            // KCGEN follows serialized TEXT.filesize, not arbitrary zero gaps.
            // Move an intervening resource-header block with this padding.
            if (has_previous_text)
                layout.entries[previous_text].serialized_size += padding;
            else
                layout.section_offset = padding;
            for (size_t index : resources)
                layout.entries[index].offset += padding;
            resources.clear();
            cursor += padding;
            layout.size += padding + ALIGN_UP(text->vmsize, SEG_ALIGN);
            previous_text = layout.entries.size();
            has_previous_text = true;
            layout.entries.push_back({kext, cursor, text->filesize});
            cursor += ALIGN_UP(text->filesize, SEG_ALIGN);
        } else if (image->header->sizeofcmds) {
            // Match the existing resource-only header normalization in Patcher.
            const uint32_t allocation = ALIGN_UP(sizeof(mach_header_64_t)
                + image->header->sizeofcmds, SEG_ALIGN);
            uint32_t valid = 0, used = sizeof(mach_header_64_t);
            while (valid < image->header->ncmds && used + sizeof(load_command) <= allocation) {
                auto* command = reinterpret_cast<const load_command*>(image->file_buf + used);
                if (command->cmdsize < 8 || (command->cmdsize & 7)
                    || command->cmdsize > allocation - used)
                    break;
                used += command->cmdsize;
                ++valid;
            }
            resources.push_back(layout.entries.size());
            layout.entries.push_back({kext, cursor, used, allocation, valid});
            cursor += ALIGN_UP(used - sizeof(mach_header_64_t), SEG_ALIGN);
            layout.size += allocation;
        }
    }
    return layout;
}

bool KernelMacho::copy_prelink_text(const PrelinkTextLayout& layout, void* buffer)
{
    for (const auto& entry : layout.entries) {
        auto* kext = entry.kext;
        auto* image = kext->exec_macho;
        auto* output = static_cast<char*>(buffer) + entry.offset;
        kext->text_off = entry.offset;
        kext->serialized_text_size = entry.serialized_size;
        auto* text = static_cast<segment_command_64_t*>(image->find_segment("__TEXT"));
        if (text && text->filesize) {
            memcpy(output, image->file_buf + text->fileoff, text->filesize);
            // Change only the serialized header. Relocation proofs still use
            // the original source segment's exact VM/file-backed bounds.
            auto* packed = reinterpret_cast<segment_command_64_t*>(output
                + (reinterpret_cast<char*>(text) - image->file_buf));
            packed->filesize = entry.serialized_size;
            packed->vmsize = entry.serialized_size;
        } else {
            memcpy(output, image->file_buf, entry.resource_allocation);
            auto* resource = plist_get_item(kext->kextInfoElement, "OSKernelResource");
            if (!resource || strcmp(resource->Name(), "true")) {
                printf("Unsupported executable Kext without __TEXT: %s\n", kext->kext_id);
                return false;
            }
            if (!entry.resource_ncmds)
                return false;
            auto* packed = reinterpret_cast<mach_header_64_t*>(output);
            packed->ncmds = entry.resource_ncmds;
            packed->sizeofcmds = entry.serialized_size - sizeof(*packed);
            packed->reserved = 0;
            memset(output + entry.serialized_size, 0,
                entry.resource_allocation - entry.serialized_size);
            uint32_t stride = ALIGN_UP(packed->sizeofcmds, SEG_ALIGN);
            if (stride < entry.serialized_size || stride > entry.resource_allocation) {
                printf("Resource header cannot satisfy XNU KCGEN walk: %s\n", kext->kext_id);
                return false;
            }
        }
    }
    return true;
}

uint32_t KernelMacho::get_prelink_segment_size(const char* seg_name, uint64_t align)
{
    uint32_t size = 0;

    for (auto kext : kexts) {
        if (kext->exec_macho) {
            segment_command_64_t* text_exec_seg = (segment_command_64_t*)(kext->exec_macho->find_segment(seg_name));
            if (text_exec_seg) {
                // Keep each constant segment's original page offset. A single
                // ADRP may address globals near both ends of one source page;
                // packing at a different offset can split those consumers
                // across two destination pages, which one ADRP cannot encode.
                if (!strcmp(seg_name, "__DATA_CONST"))
                    size = ALIGN_UP(size, 1 << 12) + (text_exec_seg->vmaddr & 0xfff);
                size += ALIGN_UP(text_exec_seg->vmsize, align);
            }
        }
    }

    return size;
}

uint32_t KernelMacho::get_prelink_data_size(uint64_t align)
{
    uint32_t size = 0;

    for (auto kext : kexts) {
        if (kext->exec_macho) {
            segment_command_64_t* text_exec_seg = (segment_command_64_t*)(kext->exec_macho->find_segment("__DATA"));
            if (text_exec_seg) {
                size = ALIGN_UP(size, 1 << 12) + (text_exec_seg->vmaddr & 0xfff);
                size += ALIGN_UP(text_exec_seg->vmsize, align);
            } else if (kext->data_size) {
                size += ALIGN_UP(kext->data_size, align);
            }
        }
    }

    return size;
}
