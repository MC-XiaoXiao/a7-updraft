#import <Foundation/Foundation.h>
#import <dispatch/dispatch.h>

@interface WPDaemonServer : NSObject
- (void)startListening;
@end

static WPDaemonServer *server;

__attribute__((constructor))
static void startWirelessProximity(void)
{
    // bluetoothd enters its main run loop after registering the Bluetooth server.
    dispatch_async(dispatch_get_main_queue(), ^{
        server = [WPDaemonServer new];
        [server startListening];
    });
}
