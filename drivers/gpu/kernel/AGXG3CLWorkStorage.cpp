#include "AGXG3CLWorkStorage.h"

bool AGXG3CLWorkStorage::init(AGXG3Accelerator *owner, UInt32 depth, bool force)
{
    if (!records.init(owner,704,UInt32(3*depth)) || !records.prepare()) {
        free();
        return false;
    }
    records_prepared = true;
    commands.init(owner,2,force);
    if (!commands.allocate(192,records.slotCount()) || !commands.prepare()) {
        free();
        return false;
    }
    commands_prepared = true;
    return true;
}

void AGXG3CLWorkStorage::free()
{
    if (commands_prepared) {
        commands.complete();
        commands_prepared = false;
    }
    commands.free();
    if (records_prepared) {
        records.complete();
        records_prepared = false;
    }
    records.free();
}
