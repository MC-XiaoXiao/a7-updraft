// Invalidate the measured audio-only source cache after installing N51 formats.
#import <Foundation/Foundation.h>
#include <unistd.h>
#include <stdio.h>

int main(void)
{
    if (setgid(501) || setuid(501)) return 1;
    @autoreleasepool {
        CFStringRef domain = CFSTR("com.apple.celestial");
        CFStringRef key = CFSTR("CaptureSourceInfo");
        CFTypeRef before = CFPreferencesCopyAppValue(key, domain);
        CFPreferencesSetAppValue(key, NULL, domain);
        Boolean synchronized = CFPreferencesAppSynchronize(domain);
        CFTypeRef after = CFPreferencesCopyAppValue(key, domain);
        NSDictionary *result = @{@"uid":@(getuid()), @"previous_value_present":@(before != NULL),
                                 @"synchronized":@(synchronized), @"value_removed":@(after == NULL)};
        NSData *data = [NSJSONSerialization dataWithJSONObject:result options:0 error:NULL];
        fwrite(data.bytes, 1, data.length, stdout);
        fputc('\n', stdout);
        if (before) CFRelease(before);
        if (after) CFRelease(after);
        return !synchronized || after != NULL;
    }
}
