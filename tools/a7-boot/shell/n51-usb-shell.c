/* User-mode PTY bridge for A7DebugUSB. IOKit declarations are from KTRW.
 */
#include <IOKitLib.h>
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/select.h>
#include <sys/wait.h>
#include <termios.h>
#include <unistd.h>
#include <util.h>
#include "ShellChannel.h"

static volatile sig_atomic_t running = 1;
static void stop(int signal) { (void)signal; running = 0; }

int main(void)
{
    io_service_t service = 0;
    while (!service) {
        service = IOServiceGetMatchingService(kIOMasterPortDefault, IOServiceMatching("A7DebugUSB"));
        if (!service) sleep(1);
    }
    io_connect_t connection = 0;
    kern_return_t result = IOServiceOpen(service, mach_task_self(), A7_SHELL_CLIENT_TYPE, &connection);
    IOObjectRelease(service);
    if (result) { fprintf(stderr, "IOServiceOpen: 0x%x\n", result); return 1; }
    int master;
    struct winsize size = {.ws_row = 40, .ws_col = 120};
    pid_t child = forkpty(&master, NULL, NULL, &size);
    if (child < 0) { perror("forkpty"); IOServiceClose(connection); return 1; }
    if (!child) {
        setenv("PATH", "/usr/local/n51/bin:/usr/bin:/bin:/usr/sbin:/sbin", 1);
        setenv("TERM", "xterm", 1);
        setenv("HOME", "/var/root", 1);
        setenv("PS1", "n51# ", 1);
        setenv("DYLD_LIBRARY_PATH", "/usr/local/n51/lib", 1);
        chdir("/var/root");
        execl("/usr/local/n51/bin/bash", "bash", "--noprofile", "--norc", "-i", NULL);
        perror("exec bash"); _exit(127);
    }
    fcntl(master, F_SETFL, O_NONBLOCK);
    signal(SIGTERM, stop); signal(SIGINT, stop);
    unsigned char input[A7_SHELL_CHUNK], output[A7_SHELL_CHUNK];
    size_t input_size = 0, input_offset = 0, output_size = 0;
    enum { idle_threshold = 4, active_wait_us = 5000, idle_wait_us = 50000 };
    int idle_polls = 0;
    while (running) {
        if (!input_size) {
            input_offset = 0; input_size = sizeof(input);
            result = IOConnectCallMethod(connection, 0, NULL, 0, NULL, 0, NULL, NULL, input, &input_size);
            if (result) break;
        }
        if (output_size) {
            result = IOConnectCallMethod(connection, 1, NULL, 0, output, output_size, NULL, NULL, NULL, NULL);
            if (!result) output_size = 0;
            else if (result != (kern_return_t)0xe00002dbU) break; // Full stream: wait for the host ACK.
        }
        fd_set reads, writes;
        FD_ZERO(&reads); FD_ZERO(&writes);
        if (!output_size) FD_SET(master, &reads);
        if (input_size) FD_SET(master, &writes);
        int idle = !input_size && !output_size;
        struct timeval timeout = {
            .tv_sec = 0,
            .tv_usec = idle && idle_polls == idle_threshold ? idle_wait_us : active_wait_us
        };
        int ready = select(master + 1, &reads, &writes, NULL, &timeout);
        if (ready < 0) { if (errno == EINTR) continue; perror("select"); break; }
        if (ready || !idle) idle_polls = 0;
        else if (idle_polls < idle_threshold) ++idle_polls;
        if (FD_ISSET(master, &writes)) {
            ssize_t count = write(master, input + input_offset, input_size);
            if (count > 0) { input_offset += count; input_size -= count; }
            else if (count < 0 && errno != EAGAIN && errno != EINTR) break;
        }
        if (FD_ISSET(master, &reads)) {
            ssize_t count = read(master, output, sizeof(output));
            if (count > 0) output_size = count;
            else if (!count || (errno != EAGAIN && errno != EINTR)) break;
        }
    }
    close(master); kill(child, SIGHUP); waitpid(child, NULL, 0);
    IOServiceClose(connection);
    return result ? 1 : 0;
}
