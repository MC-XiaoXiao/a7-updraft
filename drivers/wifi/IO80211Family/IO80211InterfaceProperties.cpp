#include <IOKit/IORegistryEntry.h>
#include <libkern/libkern.h>

// Both IONetworkStack and IO80211VirtualInterface publish BSD Name through slot 26.
extern "C" bool n51_wifi_set_interface_property(IORegistryEntry *entry, const char *key,
                                               const char *value)
{
    const bool result = entry->IORegistryEntry::setProperty(key, value);
    if (strcmp(key, "BSD Name") == 0) {
        if (entry->metaCast("IO80211Interface"))
            entry->IORegistryEntry::setProperty("IO80211InterfaceRole", "Infrastructure");
        else if (!entry->metaCast("AppleBCMWLANIO80211APSTAInterface"))
            return result;
        entry->IORegistryEntry::setProperty("IOInterfaceName", value);
    }
    return result;
}
