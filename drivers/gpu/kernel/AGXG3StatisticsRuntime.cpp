/* Source reconstruction of A7 AGXStatistics::createReporters (877a4c4).
 * Native13 IOReporter objects own all channel/state storage. Channel IDs,
 * categories, units and histogram segments are the original A7 values.
 */
#include "AGXG3StatisticsRuntime.h"
#include <IOKit/IOService.h>
#include <IOKit/IOKernelReporters.h>
#include <libkern/c++/OSSet.h>
#include <libkern/c++/OSData.h>
#include <mach/mach_time.h>

bool AGXG3StatisticsRuntime::init(IOService *service)
{
    state.task_lock = IOLockAlloc();
    reporters = OSSet::withCapacity(1);
    if (!state.task_lock || !reporters) { free(); return false; }
    IOHistogramSegmentConfig segments[3] = {
        {2400, 0, 0, 4}, {12000, 0, 1, 34}, {816000, 0, 2, 16}
    };
    // donor +136
    {
        auto r = IOSimpleReporter::with(service, 2, 0x300007600000000ULL);
        if (!r) { free(); return false; }
        owned[0] = r;
        r->addChannel(0x454E45524759ULL, "GPU Energy");
        r->setValue(0x454E45524759ULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "Energy Model", 0) != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +200
    {
        auto r = IOSimpleReporter::with(service, 0x8000, 0x6400000000000000ULL);
        if (!r) { free(); return false; }
        owned[1] = r;
        r->addChannel(0x5A4F4E4530ULL, "GPU Power Zone Filter 0");
        r->addChannel(0x5A4F4E4531ULL, "GPU Power Zone Filter 1");
        r->addChannel(0x5A4F4E4532ULL, "GPU Power Zone Filter 2");
        r->addChannel(0x5A4F4E4533ULL, "GPU Power Zone Filter 3");
        r->addChannel(0x5A4F4E4534ULL, "GPU Power Zone Filter 4");
        r->addChannel(0x46494C544552ULL, "GPU Power Filter");
        r->setValue(0x5A4F4E4530ULL, 0);
        r->setValue(0x5A4F4E4531ULL, 0);
        r->setValue(0x5A4F4E4532ULL, 0);
        r->setValue(0x5A4F4E4533ULL, 0);
        r->setValue(0x5A4F4E4534ULL, 0);
        r->setValue(0x46494C544552ULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "Power Zone Filters") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +208
    {
        auto r = IOSimpleReporter::with(service, 2, 10);
        if (!r) { free(); return false; }
        owned[2] = r;
        r->addChannel(0x54454D5053554D00ULL, "Average Sum");
        r->setValue(0x54454D5053554D00ULL, 0);
        r->addChannel(0x54454D50434E5400ULL, "Average Sum Count");
        r->setValue(0x54454D50434E5400ULL, 0);
        r->addChannel(0x54454D504D494E00ULL, "Min");
        r->setValue(0x54454D504D494E00ULL, 0);
        r->addChannel(0x54454D504D415800ULL, "Max");
        r->setValue(0x54454D504D415800ULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "Temperature") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +144
    {
        auto r = IOStateReporter::with(service, 2, 7, 0x101000000000000ULL);
        if (!r) { free(); return false; }
        owned[3] = r;
        r->addChannel(0x4750555048ULL, 0);
        r->setStateID(0x4750555048ULL, 0, 0x4F46460000000000ULL);
        r->setStateID(0x4750555048ULL, 1, 0x5031000000000000ULL);
        r->setStateID(0x4750555048ULL, 2, 0x5032000000000000ULL);
        r->setStateID(0x4750555048ULL, 3, 0x5033000000000000ULL);
        r->setStateID(0x4750555048ULL, 4, 0x5034000000000000ULL);
        r->setStateID(0x4750555048ULL, 5, 0x5035000000000000ULL);
        r->setStateID(0x4750555048ULL, 6, 0x5036000000000000ULL);
        r->setStateID(0x4750555048ULL, 7, 0x5037000000000000ULL);
        r->setStateID(0x4750555048ULL, 8, 0x5038000000000000ULL);
        r->setStateID(0x4750555048ULL, 9, 0x5039000000000000ULL);
        r->setStateID(0x4750555048ULL, 10, 0x5031300000000000ULL);
        r->setStateID(0x4750555048ULL, 11, 0x5031310000000000ULL);
        r->setStateID(0x4750555048ULL, 12, 0x5031320000000000ULL);
        r->setStateID(0x4750555048ULL, 13, 0x5031330000000000ULL);
        r->setStateID(0x4750555048ULL, 14, 0x5031340000000000ULL);
        r->setStateID(0x4750555048ULL, 15, 0x5031350000000000ULL);
        r->incrementChannelState(0x4750555048ULL, 0x4F46460000000000ULL, 0, 1, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "GPU Performance States") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +152
    {
        auto r = IOStateReporter::with(service, 2, 11, 0x101000000000000ULL);
        if (!r) { free(); return false; }
        owned[4] = r;
        r->addChannel(0x47505544564448ULL, 0);
        r->setStateID(0x47505544564448ULL, 0, 0x302D392500000000ULL);
        r->setStateID(0x47505544564448ULL, 1, 0x31302D3139250000ULL);
        r->setStateID(0x47505544564448ULL, 2, 0x32302D3239250000ULL);
        r->setStateID(0x47505544564448ULL, 3, 0x33302D3339250000ULL);
        r->setStateID(0x47505544564448ULL, 4, 0x34302D3439250000ULL);
        r->setStateID(0x47505544564448ULL, 5, 0x35302D3539250000ULL);
        r->setStateID(0x47505544564448ULL, 6, 0x36302D3639250000ULL);
        r->setStateID(0x47505544564448ULL, 7, 0x37302D3739250000ULL);
        r->setStateID(0x47505544564448ULL, 8, 0x38302D3839250000ULL);
        r->setStateID(0x47505544564448ULL, 9, 0x39302D3939250000ULL);
        r->setStateID(0x47505544564448ULL, 10, 0x3130302500000000ULL);
        r->setState(0x3130302500000000ULL);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "DVD Request States") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +160
    {
        auto r = IOStateReporter::with(service, 2, 17, 0x101000000000000ULL);
        if (!r) { free(); return false; }
        owned[5] = r;
        r->addChannel(0x4750555F434C544DULL, 0);
        r->setStateID(0x4750555F434C544DULL, 0, 0x4F46460000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 1, 0x5031000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 2, 0x5032000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 3, 0x5033000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 4, 0x5034000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 5, 0x5035000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 6, 0x5036000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 7, 0x5037000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 8, 0x5038000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 9, 0x5039000000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 10, 0x5031300000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 11, 0x5031310000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 12, 0x5031320000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 13, 0x5031330000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 14, 0x5031340000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 15, 0x5031350000000000ULL);
        r->setStateID(0x4750555F434C544DULL, 16, 0x4E4F5F434C544D00ULL);
        r->incrementChannelState(0x4750555F434C544DULL, 0x4E4F5F434C544D00ULL, 0, 1, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "CLTM-induced GPU Performance States") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +168
    {
        auto r = IOHistogramReporter::with(service, 2, 0x47505541637448ULL, "GPU Active Time", 0x101000000000000ULL, 3, segments);
        if (!r) { free(); return false; }
        owned[6] = r;
        r->tallyValue(0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "Active Time Histogram") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +176
    {
        auto r = IOHistogramReporter::with(service, 2, 0x47505549646C48ULL, "GPU Idle Time", 0x101000000000000ULL, 3, segments);
        if (!r) { free(); return false; }
        owned[7] = r;
        r->tallyValue(0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "Idle Time Histogram") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +184
    {
        auto r = IOSimpleReporter::with(service, 2, 0x6400000000000000ULL);
        if (!r) { free(); return false; }
        owned[8] = r;
        r->addChannel(0x5556434F554E54ULL, "UVWarn Instances");
        r->addChannel(0x5556414354495645ULL, "UVWarn Active");
        r->setValue(0x5556434F554E54ULL, 0);
        r->setValue(0x5556414354495645ULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "UV Warn State") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +192
    {
        auto r = IOSimpleReporter::with(service, 256, 0x6400000000000000ULL);
        if (!r) { free(); return false; }
        owned[9] = r;
        r->addChannel(0x5245535441525454ULL, "Total Restarts");
        r->setValue(0x5245535441525454ULL, 0);
        r->addChannel(0x5245535441525455ULL, "Unknown Restarts");
        r->setValue(0x5245535441525455ULL, 0);
        r->addChannel(0x4D53455256455244ULL, "mediaserverd Restarts");
        r->setValue(0x4D53455256455244ULL, 0);
        r->addChannel(0x5253543336323233ULL, "36223");
        r->setValue(0x5253543336323233ULL, 0);
        r->addChannel(0x5253543431383139ULL, "41819");
        r->setValue(0x5253543431383139ULL, 0);
        r->addChannel(0x5253543432383232ULL, "42822");
        r->setValue(0x5253543432383232ULL, 0);
        r->addChannel(0x444D4B494C4CULL, "DM Kill Count");
        r->setValue(0x444D4B494C4CULL, 0);
        r->addChannel(0x4754504B494C4CULL, "GTP Kill Count");
        r->setValue(0x4754504B494C4CULL, 0);
        r->addChannel(0x4652474B494C4CULL, "FRG Kill Count");
        r->setValue(0x4652474B494C4CULL, 0);
        r->addChannel(0x43444D4B494C4CULL, "CDM Kill Count");
        r->setValue(0x43444D4B494C4CULL, 0);
        r->addChannel(0x4D454D4641494CULL, "Memless Render Failed");
        r->setValue(0x4D454D4641494CULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "Issue Counts") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +216
    {
        auto r = IOSimpleReporter::with(service, 256, 0x6400000000000000ULL);
        if (!r) { free(); return false; }
        owned[10] = r;
        r->addChannel(0x4754503000300000ULL, "Channel 0");
        r->setValue(0x4754503000300000ULL, 0);
        r->addChannel(0x4754503100300000ULL, "Channel 1");
        r->setValue(0x4754503100300000ULL, 0);
        r->addChannel(0x4754503200300000ULL, "Channel 2");
        r->setValue(0x4754503200300000ULL, 0);
        r->addChannel(0x4754503300300000ULL, "Channel 3");
        r->setValue(0x4754503300300000ULL, 0);
        r->addChannel(0x475450494E56414CULL, "Invalid");
        r->setValue(0x475450494E56414CULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "GTP vChannel Usage") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +224
    {
        auto r = IOSimpleReporter::with(service, 256, 0x6400000000000000ULL);
        if (!r) { free(); return false; }
        owned[11] = r;
        r->addChannel(0x4652473000300000ULL, "Channel 0");
        r->setValue(0x4652473000300000ULL, 0);
        r->addChannel(0x4652473100300000ULL, "Channel 1");
        r->setValue(0x4652473100300000ULL, 0);
        r->addChannel(0x4652473200300000ULL, "Channel 2");
        r->setValue(0x4652473200300000ULL, 0);
        r->addChannel(0x4652473300300000ULL, "Channel 3");
        r->setValue(0x4652473300300000ULL, 0);
        r->addChannel(0x465247494E56414CULL, "Invalid");
        r->setValue(0x465247494E56414CULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "FRG vChannel Usage") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +232
    {
        auto r = IOSimpleReporter::with(service, 256, 0x6400000000000000ULL);
        if (!r) { free(); return false; }
        owned[12] = r;
        r->addChannel(0x43444D3000300000ULL, "Channel 0");
        r->setValue(0x43444D3000300000ULL, 0);
        r->addChannel(0x43444D3100300000ULL, "Channel 1");
        r->setValue(0x43444D3100300000ULL, 0);
        r->addChannel(0x43444D3200300000ULL, "Channel 2");
        r->setValue(0x43444D3200300000ULL, 0);
        r->addChannel(0x43444D3300300000ULL, "Channel 3");
        r->setValue(0x43444D3300300000ULL, 0);
        r->addChannel(0x43444D494E56414CULL, "Invalid");
        r->setValue(0x43444D494E56414CULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "CDM vChannel Usage") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +240
    {
        auto r = IOSimpleReporter::with(service, 2, 0x100007980000018ULL);
        if (!r) { free(); return false; }
        owned[13] = r;
        r->addChannel(0x505A454E47414745ULL, "GPU Discrete Power Zone Engaged");
        r->setValue(0x505A454E47414745ULL, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Discrete Power Zone Engaged", 0) != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +248
    {
        auto r = IOStateReporter::with(service, 2, 7, 0x101000000000000ULL);
        if (!r) { free(); return false; }
        owned[14] = r;
        r->addChannel(0x505A5253444E4359ULL, 0);
        r->setStateID(0x505A5253444E4359ULL, 0, 0x4E4F5F5A4F4E4500ULL);
        r->setStateID(0x505A5253444E4359ULL, 1, 0x534C4F57434C544DULL);
        r->setStateID(0x505A5253444E4359ULL, 2, 0x5A4F4E4530ULL);
        r->setStateID(0x505A5253444E4359ULL, 3, 0x5A4F4E4531ULL);
        r->setStateID(0x505A5253444E4359ULL, 4, 0x5A4F4E4532ULL);
        r->setStateID(0x505A5253444E4359ULL, 5, 0x5A4F4E4533ULL);
        r->setStateID(0x505A5253444E4359ULL, 6, 0x5A4F4E4534ULL);
        r->incrementChannelState(0x505A5253444E4359ULL, 0x4E4F5F5A4F4E4500ULL, 0, 1, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "GPU Discrete Power Zone Residency") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +256
    {
        auto r = IOStateReporter::with(service, 2, 10, 0x101000000000000ULL);
        if (!r) { free(); return false; }
        owned[15] = r;
        r->addChannel(0x5057524354524CULL, 0);
        r->setStateID(0x5057524354524CULL, 0, 0x49444C455F4F4646ULL);
        r->setStateID(0x5057524354524CULL, 1, 0x5045524600000000ULL);
        r->setStateID(0x5057524354524CULL, 2, 0x504F574552000000ULL);
        r->setStateID(0x5057524354524CULL, 3, 0x5057525F5A4F4E45ULL);
        r->setStateID(0x5057524354524CULL, 4, 0x464153545F444945ULL);
        r->setStateID(0x5057524354524CULL, 5, 0x5554000000000000ULL);
        r->setStateID(0x5057524354524CULL, 6, 0x5052464C494D4954ULL);
        r->setStateID(0x5057524354524CULL, 7, 0x50504D4C494D4954ULL);
        r->setStateID(0x5057524354524CULL, 8, 0x434C544D4C494D49ULL);
        r->setStateID(0x5057524354524CULL, 9, 0x50504D5441524745ULL);
        r->incrementChannelState(0x5057524354524CULL, 0x49444C455F4F4646ULL, 0, 1, 0);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "GPU Power Controller States") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    // donor +264
    {
        auto r = IOStateReporter::with(service, 2, 11, 0x101000000000000ULL);
        if (!r) { free(); return false; }
        owned[16] = r;
        r->addChannel(0x4750555F50504D00ULL, 0);
        r->setStateID(0x4750555F50504D00ULL, 0, 0x302D392500000000ULL);
        r->setStateID(0x4750555F50504D00ULL, 1, 0x31302D3139250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 2, 0x32302D3239250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 3, 0x33302D3339250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 4, 0x34302D3439250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 5, 0x35302D3539250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 6, 0x36302D3639250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 7, 0x37302D3739250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 8, 0x38302D3839250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 9, 0x39302D3939250000ULL);
        r->setStateID(0x4750555F50504D00ULL, 10, 0x3130302500000000ULL);
        r->setState(0x3130302500000000ULL);
        if (IOReportLegend::addReporterLegend(service, r, "GPU Stats", "PPM Target as % of Max GPU Power") != kIOReturnSuccess ||
            !reporters->setObject(r)) { free(); return false; }
    }
    state.energy = static_cast<IOSimpleReporter *>(owned[0]);
    state.performance = static_cast<IOStateReporter *>(owned[3]);
    state.cltm = static_cast<IOStateReporter *>(owned[5]);
    state.power_histogram = static_cast<IOHistogramReporter *>(owned[7]);
    state.performance_histogram = static_cast<IOHistogramReporter *>(owned[6]);
    state.uv = static_cast<IOSimpleReporter *>(owned[8]);
    state.restart = static_cast<IOSimpleReporter *>(owned[9]);
    state.zones = static_cast<IOSimpleReporter *>(owned[1]);
    state.temperature = static_cast<IOSimpleReporter *>(owned[2]);
    state.zone_engaged_reporter = static_cast<IOSimpleReporter *>(owned[13]);
    state.residency = static_cast<IOStateReporter *>(owned[14]);
    state.power_control = static_cast<IOStateReporter *>(owned[15]);
    channels.reporters[0] = static_cast<IOSimpleReporter *>(owned[10]);
    channels.channel_ids[0][0] = 0x4754503000300000ULL;
    channels.channel_ids[0][1] = 0x4754503100300000ULL;
    channels.channel_ids[0][2] = 0x4754503200300000ULL;
    channels.channel_ids[0][3] = 0x4754503300300000ULL;
    channels.reporters[1] = static_cast<IOSimpleReporter *>(owned[11]);
    channels.channel_ids[1][0] = 0x4652473000300000ULL;
    channels.channel_ids[1][1] = 0x4652473100300000ULL;
    channels.channel_ids[1][2] = 0x4652473200300000ULL;
    channels.channel_ids[1][3] = 0x4652473300300000ULL;
    channels.reporters[2] = static_cast<IOSimpleReporter *>(owned[12]);
    channels.channel_ids[2][0] = 0x43444D3000300000ULL;
    channels.channel_ids[2][1] = 0x43444D3100300000ULL;
    channels.channel_ids[2][2] = 0x43444D3200300000ULL;
    channels.channel_ids[2][3] = 0x43444D3300300000ULL;
    state.performance_ids[0] = 0x4F46460000000000ULL;
    state.performance_ids[1] = 0x5031000000000000ULL;
    state.performance_ids[2] = 0x5032000000000000ULL;
    state.performance_ids[3] = 0x5033000000000000ULL;
    state.performance_ids[4] = 0x5034000000000000ULL;
    state.performance_ids[5] = 0x5035000000000000ULL;
    state.performance_ids[6] = 0x5036000000000000ULL;
    state.performance_ids[7] = 0x5037000000000000ULL;
    state.performance_ids[8] = 0x5038000000000000ULL;
    state.performance_ids[9] = 0x5039000000000000ULL;
    state.performance_ids[10] = 0x5031300000000000ULL;
    state.performance_ids[11] = 0x5031310000000000ULL;
    state.performance_ids[12] = 0x5031320000000000ULL;
    state.performance_ids[13] = 0x5031330000000000ULL;
    state.performance_ids[14] = 0x5031340000000000ULL;
    state.performance_ids[15] = 0x5031350000000000ULL;
    state.residency_ids[0] = 0x4E4F5F5A4F4E4500ULL;
    state.residency_ids[1] = 0x534C4F57434C544DULL;
    state.residency_ids[2] = 0x5A4F4E4530ULL;
    state.residency_ids[3] = 0x5A4F4E4531ULL;
    state.residency_ids[4] = 0x5A4F4E4532ULL;
    state.residency_ids[5] = 0x5A4F4E4533ULL;
    state.residency_ids[6] = 0x5A4F4E4534ULL;
    state.power_control_ids[0] = 0x49444C455F4F4646ULL;
    state.power_control_ids[1] = 0x5045524600000000ULL;
    state.power_control_ids[2] = 0x504F574552000000ULL;
    state.power_control_ids[3] = 0x5057525F5A4F4E45ULL;
    state.power_control_ids[4] = 0x464153545F444945ULL;
    state.power_control_ids[5] = 0x5554000000000000ULL;
    state.power_control_ids[6] = 0x5052464C494D4954ULL;
    state.power_control_ids[7] = 0x50504D4C494D4954ULL;
    state.power_control_ids[8] = 0x434C544D4C494D49ULL;
    state.power_control_ids[9] = 0x50504D5441524745ULL;
    UInt64 now = mach_absolute_time();
    state.performance_state = {0x4f46460000000000ULL, now};
    state.cltm_state = {0x4e4f5f434c544d00ULL, now};
    state.residency_state = {0x4e4f5f5a4f4e4500ULL, now};
    state.power_state = {0x49444c455f4f4646ULL, now};
    consumer.init(&state);
    service->setProperty("IOReportLegendPublic", true);
    return true;
}

void AGXG3StatisticsRuntime::free()
{
    if (reporters) { reporters->release(); reporters = nullptr; }
    for (auto &r : owned) {
        if (r) { r->release(); r = nullptr; }
    }
    if (state.task_lock) { IOLockFree(state.task_lock); state.task_lock = nullptr; }
    state = {};
    channels = {};
}

IOReturn AGXG3StatisticsRuntime::configureReport(IOReportChannelList *list,
        IOReportConfigureAction action, void *result, void *destination)
{
    return IOReporter::configureAllReports(reporters, list, action, result, destination);
}

IOReturn AGXG3StatisticsRuntime::updateReport(IOReportChannelList *list,
        IOReportUpdateAction action, void *result, void *destination)
{
    return IOReporter::updateAllReports(reporters, list,
        static_cast<IOReportConfigureAction>(action), result, destination);
}

// G3 877c528 accounts through the snapshot minus 24,000 absolute ticks.
void AGXG3StatisticsRuntime::advance(UInt64 now)
{
    UInt64 end = now - 24000;
    auto advanceState = [end](IOStateReporter *reporter, UInt64 channel, AGXG3StatisticsTimeline &timeline) {
        reporter->incrementChannelState(channel, timeline.id, end - timeline.time, 0, 0);
        timeline.time = end;
    };
    if (end > state.performance_state.time)
        advanceState(state.performance, 0x4750555048, state.performance_state);
    if (end > state.cltm_state.time)
        advanceState(state.cltm, 0x4750555f434c544d, state.cltm_state);
    if (end > state.power_state.time) {
        if (state.zone_engaged)
            state.zone_engaged_reporter->incrementValue(0x505a454e47414745, end - state.power_state.time);
        advanceState(state.residency, 0x505a5253444e4359, state.residency_state);
        advanceState(state.power_control, 0x4750555048, state.power_state);
    }
}

UInt64 AGXG3StatisticsRuntime::energy() const
{
    return state.energy->getValue(0x454e45524759);
}

OSData *AGXG3StatisticsRuntime::copyTemperature() const
{
    auto data = OSData::withCapacity(2);
    UInt64 sum = state.temperature->getValue(0x54454d5053554d00);
    UInt64 count = state.temperature->getValue(0x54454d50434e5400);
    data->appendBytes(&sum, sizeof(sum));
    data->appendBytes(&count, sizeof(count));
    return data;
}

void AGXG3StatisticsRuntime::setInitialPowerTarget(UInt32 bucket)
{
    // Original8757738 uses state indices (single channel index0), not IDs.
    static_cast<IOStateReporter *>(owned[4])->setStateByIndices(0, bucket);
}

void AGXG3StatisticsRuntime::noteChannelError(UInt32 kind, UInt32 engine)
{
    if (!kind) {
        state.restart->incrementValue(0x4d454d4641494cULL, 1);
    } else {
        static const UInt64 ids[3] = {0x4754504b494c4cULL, 0x4652474b494c4cULL, 0x43444d4b494c4cULL};
        if (engine < 3) state.restart->incrementValue(ids[engine], 1);
        state.restart->incrementValue(0x444d4b494c4cULL, 1);
    }
}
