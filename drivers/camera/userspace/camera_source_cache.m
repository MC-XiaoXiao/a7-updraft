// Invalidate the capture source cache after installing camera formats.
#import <Foundation/Foundation.h>
#include <unistd.h>
#include <stdio.h>

int main(void)
{
    if (setgid(501) || setuid(501)) return 1;
    @autoreleasepool {
        CFStringRef key = CFSTR("CaptureSourceInfo");
        NSMutableDictionary *results = [NSMutableDictionary dictionary];
        int status = 0;
        for (NSString *name in @[@"com.apple.celestial", @"com.apple.cameracapture",
                                  @"com.apple.cameracapture.volatile"]) {
            CFStringRef domain = (__bridge CFStringRef)name;
            CFTypeRef before = CFPreferencesCopyAppValue(key, domain);
            CFPreferencesSetAppValue(key, NULL, domain);
            Boolean synchronized = CFPreferencesAppSynchronize(domain);
            CFTypeRef after = CFPreferencesCopyAppValue(key, domain);
            results[name] = @{@"previous_value_present":@(before != NULL),
                              @"synchronized":@(synchronized), @"value_removed":@(after == NULL)};
            status |= !synchronized || after != NULL;
            if (before) CFRelease(before);
            if (after) CFRelease(after);
        }
        NSData *data = [NSJSONSerialization dataWithJSONObject:results options:0 error:NULL];
        fwrite(data.bytes, 1, data.length, stdout);
        fputc('\n', stdout);
        return status;
    }
}
