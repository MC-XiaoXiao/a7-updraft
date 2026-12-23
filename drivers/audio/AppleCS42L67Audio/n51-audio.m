// Exercise the native iOS audio session and AudioQueue PCM path over USB.
#import <AVFoundation/AVFoundation.h>
#import <AudioToolbox/AudioToolbox.h>
#import <Foundation/Foundation.h>
#include <math.h>
#include <stdatomic.h>
#include <unistd.h>

typedef struct {
    double rate;
    uint64_t phase;
    atomic_uint_fast64_t callbacks;
    atomic_int error;
    atomic_bool stopping;
    uint64_t samples;
    double squares;
    int peak;
} PCMState;

static void enqueue(PCMState *state, AudioQueueRef queue, AudioQueueBufferRef buffer) {
    if (atomic_load(&state->stopping)) return;
    OSStatus status = AudioQueueEnqueueBuffer(queue, buffer, 0, NULL);
    if (status && !(status == kAudioQueueErr_EnqueueDuringReset && atomic_load(&state->stopping)))
        atomic_store(&state->error, status);
}

static void output(void *context, AudioQueueRef queue, AudioQueueBufferRef buffer) {
    PCMState *state = context;
    int16_t *pcm = buffer->mAudioData;
    unsigned count = buffer->mAudioDataBytesCapacity / sizeof(*pcm);
    for (unsigned i = 0; i < count; ++i)
        pcm[i] = (int16_t)(1310.0 * sin(2.0 * M_PI * 440.0 * state->phase++ / state->rate));
    buffer->mAudioDataByteSize = count * sizeof(*pcm);
    atomic_fetch_add(&state->callbacks, 1);
    enqueue(state, queue, buffer);
}

static void input(void *context, AudioQueueRef queue, AudioQueueBufferRef buffer,
                  const AudioTimeStamp *time, UInt32 packets,
                  const AudioStreamPacketDescription *descriptions) {
    (void)time; (void)packets; (void)descriptions;
    PCMState *state = context;
    const int16_t *pcm = buffer->mAudioData;
    unsigned count = buffer->mAudioDataByteSize / sizeof(*pcm);
    for (unsigned i = 0; i < count; ++i) {
        double sample = pcm[i];
        state->squares += sample * sample;
        int peak = abs((int)pcm[i]);
        if (peak > state->peak) state->peak = peak;
    }
    state->samples += count;
    atomic_fetch_add(&state->callbacks, 1);
    enqueue(state, queue, buffer);
}

static NSArray *ports(NSArray<AVAudioSessionPortDescription *> *values) {
    NSMutableArray *result = [NSMutableArray array];
    for (AVAudioSessionPortDescription *port in values)
        [result addObject:@{@"type": port.portType, @"name": port.portName,
                            @"uid": port.UID, @"channels": @(port.channels.count)}];
    return result;
}

static int emit(NSDictionary *report, int code) {
    NSData *data = [NSJSONSerialization dataWithJSONObject:report options:0 error:NULL];
    fwrite(data.bytes, 1, data.length, stdout);
    putchar('\n');
    return code;
}

int main(int argc, const char **argv) {
    @autoreleasepool {
        NSString *action = argc > 1 ? @(argv[1]) : @"status";
        BOOL record = [action isEqualToString:@"record"];
        BOOL play = [action isEqualToString:@"play"];
        if (!record && !play && ![action isEqualToString:@"status"]) {
            fprintf(stderr, "Usage: n51-audio [status|play|record] [seconds: 0.1..10] [speaker|receiver]\n");
            return 2;
        }
        double seconds = argc > 2 ? atof(argv[2]) : 2.0;
        if (!isfinite(seconds) || seconds < 0.1 || seconds > 10.0) return 2;
        BOOL receiver = argc > 3 && !strcmp(argv[3], "receiver");
        AVAudioSession *session = [AVAudioSession sharedInstance];
        NSError *error = nil;
        NSString *category = record || receiver ? AVAudioSessionCategoryPlayAndRecord : AVAudioSessionCategoryPlayback;
        AVAudioSessionCategoryOptions options = record ? AVAudioSessionCategoryOptionDefaultToSpeaker : 0;
        if (![session setCategory:category mode:AVAudioSessionModeDefault options:options error:&error] ||
            ![session setActive:YES error:&error])
            return emit(@{@"stage": @"session", @"error": error.description ?: @"unknown"}, 1);
        NSMutableDictionary *report = [@{@"action": action, @"sample_rate": @(session.sampleRate),
            @"output_channels": @(session.outputNumberOfChannels),
            @"input_channels": @(session.inputNumberOfChannels),
            @"outputs": ports(session.currentRoute.outputs), @"inputs": ports(session.currentRoute.inputs),
            @"available_inputs": ports(session.availableInputs),
            @"output_volume": @(session.outputVolume), @"record_permission": @(session.recordPermission)} mutableCopy];
        int result = 0;
        if (play || record) {
            PCMState state = {.rate = session.sampleRate};
            AudioStreamBasicDescription format = {.mSampleRate = state.rate,
                .mFormatID = kAudioFormatLinearPCM, .mFormatFlags = kLinearPCMFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked,
                .mBytesPerPacket = 2, .mFramesPerPacket = 1, .mBytesPerFrame = 2,
                .mChannelsPerFrame = 1, .mBitsPerChannel = 16};
            AudioQueueRef queue = NULL;
            OSStatus status = record ? AudioQueueNewInput(&format, input, &state, NULL, NULL, 0, &queue) :
                                      AudioQueueNewOutput(&format, output, &state, NULL, NULL, 0, &queue);
            report[@"queue_create"] = @(status);
            unsigned primed = 0;
            BOOL clockValid = NO;
            if (!status) {
                if (play) status = AudioQueueSetParameter(queue, kAudioQueueParam_Volume, 0.25f);
                for (unsigned i = 0; i < 3 && !status; ++i) {
                    AudioQueueBufferRef buffer;
                    status = AudioQueueAllocateBuffer(queue, 2048, &buffer);
                    if (status) break;
                    if (record) status = AudioQueueEnqueueBuffer(queue, buffer, 0, NULL);
                    else { output(&state, queue, buffer); ++primed; status = atomic_load(&state.error); }
                }
                report[@"queue_prepare"] = @(status);
                if (!status) {
                    status = AudioQueueStart(queue, NULL);
                    report[@"queue_start"] = @(status);
                    if (!status) {
                        CFAbsoluteTime deadline = CFAbsoluteTimeGetCurrent() + seconds;
                        while (CFAbsoluteTimeGetCurrent() < deadline) {
                            CFRunLoopRunInMode(kCFRunLoopDefaultMode,
                                fmin(0.05, deadline - CFAbsoluteTimeGetCurrent()), false);
                            usleep(1000);
                        }
                        AudioTimeStamp timestamp = {0};
                        Boolean discontinuity = false;
                        OSStatus clock = AudioQueueGetCurrentTime(queue, NULL, &timestamp, &discontinuity);
                        report[@"clock_status"] = @(clock);
                        report[@"sample_time"] = @(timestamp.mSampleTime);
                        report[@"timestamp_flags"] = @(timestamp.mFlags);
                        clockValid = !clock && (timestamp.mFlags & kAudioTimeStampSampleTimeValid) && timestamp.mSampleTime > 0;
                    }
                }
                atomic_store(&state.stopping, true);
                OSStatus stopped = AudioQueueStop(queue, true);
                OSStatus disposed = AudioQueueDispose(queue, true);
                report[@"queue_stop"] = @(stopped);
                report[@"queue_dispose"] = @(disposed);
                if (!status) status = stopped ?: disposed;
            }
            uint64_t callbacks = atomic_load(&state.callbacks) - primed;
            report[@"callbacks"] = @(callbacks);
            report[@"callback_error"] = @(atomic_load(&state.error));
            report[@"input_samples"] = @(state.samples);
            report[@"input_peak"] = @(state.peak);
            report[@"input_rms"] = @(state.samples ? sqrt(state.squares / state.samples) : 0);
            report[@"requested_seconds"] = @(seconds);
            report[@"tone_hz"] = @440;
            result = status || atomic_load(&state.error) || !callbacks || !clockValid || (record && !state.samples);
        }
        [session setActive:NO withOptions:AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation error:NULL];
        report[@"passed"] = @(!result);
        return emit(report, result);
    }
}
