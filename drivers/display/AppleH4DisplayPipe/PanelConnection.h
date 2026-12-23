/* Reconstructed from Apple Inc., N51/16H88 lcd_fun_search; iOS 13 ABI. */
#pragma once
#include <AppleDisplay/Functions.h>
#include <IOKit/IOCommandGate.h>

class N51PanelConnection final : public OSObject {
    OSDeclareDefaultStructors(N51PanelConnection)
    IOService *provider=nullptr;
    IOCommandGate *gate=nullptr;
    IOWorkLoop *loop=nullptr;
    AppleARMFunction *function=nullptr;
    bool acceptingFunction=true;
    static void search(void *,void *,void *,void *);
    static IOReturn publish(OSObject *,void *,void *,void *,void *);
    void free() override;
public:
    // The queued search owns a reference independently of the caller. It
    // only publishes a function under the framebuffer gate; it never powers
    // the panel or calls back into a framebuffer that may already be stopping.
    static IOReturn create(IOService *,IOCommandGate *,N51PanelConnection *&);
    // Both methods run under the framebuffer gate. Completion storage is
    // owned by the controller and remains valid until the panel action ends.
    IOReturn power(bool,N51Display::PanelCompletion *,UInt64 *);
    bool available() const { return function!=nullptr; }
    void disconnect();
};
