/* N51 Clutch runtime regression: QoS progress, wake latency and TG lifetime. */
#include <dlfcn.h>
#include <errno.h>
#include <mach/mach.h>
#include <pthread.h>
#include <pthread/qos.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/sysctl.h>
#include <time.h>
#include <unistd.h>

#define WORKERS 6
#define SAMPLES 8192
#define WI_JOINABLE 1u
#define WI_GROUP 2u
static int (*wi_create)(void **, uint32_t);
static int (*wi_join)(void *);
static int (*wi_leave)(void);
static int (*wi_destroy)(void *);
static atomic_bool start, stop;
static atomic_uint ready;
static uint64_t deadline, begin_ns;
static bool groups, split_groups = true;
struct worker { pthread_t thread; qos_class_t qos; uint64_t iterations, cpu_ns, group, last_ns, max_gap_ns, active_seconds; int error, policy, priority; };
static struct worker workers[WORKERS];
static uint64_t latency[SAMPLES];
static size_t samples;
static uint64_t now_ns(clockid_t clock)
{
    struct timespec t;
    if (clock_gettime(clock, &t)) { perror("clock_gettime"); exit(2); }
    return (uint64_t)t.tv_sec * 1000000000 + (uint64_t)t.tv_nsec;
}
static int read_ctl(const char *name, void *value, size_t bytes)
{
    size_t size = bytes;
    return sysctlbyname(name, value, &size, NULL, 0) || size != bytes;
}
static uint64_t group_id(void)
{
    uint64_t id = UINT64_MAX;
    if (groups && read_ctl("kern.thread_group_id", &id, sizeof(id))) return UINT64_MAX;
    return id;
}
static int lifecycle(unsigned cycles)
{
    uint64_t home = group_id();
    if (home == UINT64_MAX) return 1;
    uint32_t before = 0, after = 0;
    if (read_ctl("kern.thread_groups_count", &before, sizeof(before))) return 1;
    for (unsigned i = 0; i < cycles; ++i) {
        void *interval = NULL;
        bool joinable = (i & 1) != 0;
        if (wi_create(&interval, WI_GROUP | (joinable ? WI_JOINABLE : 0))) return 1;
        if (joinable && wi_join(interval)) return 1;
        uint64_t adopted = group_id();
        if (adopted == UINT64_MAX || adopted == home) return 1;
        /* A voucher update must preserve the explicit work-interval override. */
        mach_port_t self = mach_thread_self();
        kern_return_t kr = thread_set_mach_voucher(self, MACH_PORT_NULL);
        mach_port_deallocate(mach_task_self(), self);
        if (kr || group_id() != adopted) return 1;
        if (joinable && wi_leave()) return 1;
        if (wi_destroy(interval) || group_id() != home) return 1;
    }
    /* Joinable ports are freed by asynchronous no-senders delivery. */
    usleep(300000);
    if (read_ctl("kern.thread_groups_count", &after, sizeof(after))) return 1;
    bool passed = after <= before + 8;
    printf("{\"stage\":\"lifecycle\",\"cycles\":%u,\"home_group\":%llu,\"groups_before\":%u,\"groups_after\":%u,\"passed\":%s}\n",
           cycles, (unsigned long long)home, before, after, passed ? "true" : "false");
    return !passed;
}
static void *busy(void *arg)
{
    struct worker *w = arg;
    w->error = pthread_set_qos_class_self_np(w->qos, 0);
    void *interval = NULL;
    if (groups) {
        if (split_groups && wi_create(&interval, WI_GROUP)) w->error = errno ? errno : EIO;
        w->group = group_id();
        if (w->group == UINT64_MAX) w->error = EIO;
    }
    thread_extended_info_data_t info = {0};
    mach_msg_type_number_t count = THREAD_EXTENDED_INFO_COUNT;
    mach_port_t self = mach_thread_self();
    kern_return_t kr = thread_info(self, THREAD_EXTENDED_INFO, (thread_info_t)&info, &count);
    mach_port_deallocate(mach_task_self(), self);
    if (kr) w->error = EIO;
    w->policy = info.pth_policy;
    w->priority = info.pth_priority;
    atomic_fetch_add_explicit(&ready, 1, memory_order_release);
    while (!atomic_load_explicit(&start, memory_order_acquire)) usleep(1000);
    uint64_t cpu = now_ns(CLOCK_THREAD_CPUTIME_ID), value = 0x12345678;
    w->last_ns = begin_ns;
    while (!atomic_load_explicit(&stop, memory_order_relaxed)) {
        for (unsigned j = 0; j < 8192; ++j) value = value * 6364136223846793005ULL + 1;
        __asm__ volatile("" : "+r"(value));
        w->iterations += 8192;
        uint64_t now = now_ns(CLOCK_MONOTONIC);
        uint64_t gap = now - w->last_ns;
        if (gap > w->max_gap_ns) w->max_gap_ns = gap;
        w->last_ns = now;
        uint64_t second = (now - begin_ns) / 1000000000;
        if (second < 64) w->active_seconds |= 1ULL << second;
        if (now >= deadline) break;
    }
    w->cpu_ns = now_ns(CLOCK_THREAD_CPUTIME_ID) - cpu;
    uint64_t final_gap = deadline > w->last_ns ? deadline - w->last_ns : 0;
    if (final_gap > w->max_gap_ns) w->max_gap_ns = final_gap;
    if (interval && wi_destroy(interval)) w->error = errno ? errno : EIO;
    return NULL;
}
static int compare(const void *a, const void *b)
{
    uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b;
    return (x > y) - (x < y);
}
int main(int argc, char **argv)
{
    unsigned seconds = 10, cycles = 128;
    if (argc == 2 && strcmp(argv[1], "--sync") == 0) { sync(); return 0; }
    if (argc > 1) {
        char *end; unsigned long n = strtoul(argv[1], &end, 10);
        if (*end || n < 1 || n > 60) { fputs("usage: n51-sched-test [seconds:1..60] [cycles:1..4096] [--shared-group]\n", stderr); return 2; }
        seconds = (unsigned)n;
    }
    if (argc > 2) {
        char *end; unsigned long n = strtoul(argv[2], &end, 10);
        if (*end || n < 1 || n > 4096) return 2;
        cycles = (unsigned)n;
    }
    if (argc == 4 && strcmp(argv[3], "--shared-group") == 0) split_groups = false;
    else if (argc > 3) return 2;
    char scheduler[48] = {0}; size_t size = sizeof(scheduler);
    int supported = 0, cpus = 0;
    if (sysctlbyname("kern.sched", scheduler, &size, NULL, 0) ||
        read_ctl("kern.thread_groups_supported", &supported, sizeof(supported)) ||
        read_ctl("hw.activecpu", &cpus, sizeof(cpus))) return 2;
    groups = supported && strcmp(scheduler, "clutch") == 0;
    wi_create = dlsym(RTLD_DEFAULT, "work_interval_create");
    wi_join = dlsym(RTLD_DEFAULT, "work_interval_join");
    wi_leave = dlsym(RTLD_DEFAULT, "work_interval_leave");
    wi_destroy = dlsym(RTLD_DEFAULT, "work_interval_destroy");
    if (groups && (!wi_create || !wi_join || !wi_leave || !wi_destroy)) return 2;
    printf("{\"stage\":\"kernel\",\"scheduler\":\"%s\",\"thread_groups\":%d,\"active_cpus\":%d,\"separate_workgroups\":%s}\n", scheduler, supported, cpus, split_groups ? "true" : "false");
    fflush(stdout);
    if (groups && lifecycle(cycles)) { fputs("lifecycle failed\n", stderr); return 1; }
    const qos_class_t qos[] = {QOS_CLASS_USER_INTERACTIVE, QOS_CLASS_USER_INITIATED,
        QOS_CLASS_DEFAULT, QOS_CLASS_UTILITY, QOS_CLASS_BACKGROUND, QOS_CLASS_DEFAULT};
    for (int i = 0; i < WORKERS; ++i) {
        workers[i].qos = qos[i];
        int error = pthread_create(&workers[i].thread, NULL, busy, &workers[i]);
        if (error) { fprintf(stderr, "pthread_create: %s\n", strerror(error)); exit(2); }
    }
    uint64_t ready_deadline = now_ns(CLOCK_MONOTONIC) + 10000000000;
    while (atomic_load_explicit(&ready, memory_order_acquire) < WORKERS) {
        if (now_ns(CLOCK_MONOTONIC) > ready_deadline) { fputs("workers did not initialize in 10 seconds\n", stderr); exit(2); }
        usleep(1000);
    }
    pthread_set_qos_class_self_np(QOS_CLASS_USER_INTERACTIVE, 0);
    uint64_t begin = now_ns(CLOCK_MONOTONIC);
    begin_ns = begin;
    deadline = begin + (uint64_t)seconds * 1000000000;
    atomic_store_explicit(&start, true, memory_order_release);
    while (now_ns(CLOCK_MONOTONIC) < deadline && samples < SAMPLES) {
        uint64_t target = now_ns(CLOCK_MONOTONIC) + 10000000;
        struct timespec delay = {0, 10000000};
        while (nanosleep(&delay, &delay) && errno == EINTR) {}
        uint64_t woke = now_ns(CLOCK_MONOTONIC);
        latency[samples++] = woke > target ? woke - target : 0;
    }
    atomic_store_explicit(&stop, true, memory_order_relaxed);
    bool passed = true;
    for (int i = 0; i < WORKERS; ++i) {
        pthread_join(workers[i].thread, NULL);
        if (workers[i].error || !workers[i].iterations || workers[i].cpu_ns < 1000000 || workers[i].max_gap_ns > 2000000000ULL) passed = false;
        if (groups) for (int j = 0; j < i; ++j) {
            bool same_group = workers[i].group == workers[j].group;
            if (same_group == split_groups) passed = false;
        }
        printf("{\"stage\":\"worker\",\"index\":%d,\"qos\":%u,\"group\":%llu,\"iterations\":%llu,\"cpu_ns\":%llu,\"max_gap_ms\":%.3f,\"active_seconds_mask\":%llu,\"policy\":%d,\"priority\":%d,\"error\":%d}\n",
               i, workers[i].qos, (unsigned long long)workers[i].group,
               (unsigned long long)workers[i].iterations, (unsigned long long)workers[i].cpu_ns, workers[i].max_gap_ns / 1000000.0, (unsigned long long)workers[i].active_seconds, workers[i].policy, workers[i].priority, workers[i].error);
    }
    qsort(latency, samples, sizeof(latency[0]), compare);
    if (!samples) return 1;
    double p99 = latency[(samples - 1) * 99 / 100] / 1000000.0;
    if (p99 > 250) passed = false;
    printf("{\"stage\":\"result\",\"elapsed_ms\":%.3f,\"wake_samples\":%zu,\"wake_p99_ms\":%.3f,\"wake_max_ms\":%.3f,\"passed\":%s}\n",
           (now_ns(CLOCK_MONOTONIC) - begin) / 1000000.0, samples, p99, latency[samples - 1] / 1000000.0, passed ? "true" : "false");
    return passed ? 0 : 1;
}
