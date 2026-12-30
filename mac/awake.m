// Keeps macOS from slowing Burl down while it works for someone who has switched to another app.
// Without this a scan in the background drops to the lowest priority and takes many times longer.
// The computer may still go to sleep as usual.
#import <Foundation/Foundation.h>

static id<NSObject> activity;

void burl_awake_begin(void) {
    if (activity) return;
    activity = [NSProcessInfo.processInfo beginActivityWithOptions:NSActivityUserInitiatedAllowingIdleSystemSleep
                                                            reason:@"Measuring files"];
}

void burl_awake_end(void) {
    if (!activity) return;
    [NSProcessInfo.processInfo endActivity:activity];
    activity = nil;
}
