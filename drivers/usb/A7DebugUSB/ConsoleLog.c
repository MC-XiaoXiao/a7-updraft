/* Snapshot XNU's existing console message buffer inside the transport kext.
 * The msgbuf declaration comes from the headers of the kernel being built.
 * No kernel output hook, patched instruction or private field offset is used.
 */
#include <stdint.h>
#include <sys/msgbuf.h>
#include <libkern/version.h>
#include "Transport.h"

extern struct msgbuf *msgbufp;
#if VERSION_MAJOR >= 20
extern void bsd_log_lock_safe(void);
#else
extern void bsd_log_lock(void);
#endif
extern void bsd_log_unlock(void);

#define CONSOLE_SIZE 65536U
static char console_bytes[CONSOLE_SIZE];
static uint32_t console_next;
static const char *native_bytes;
static uint32_t native_size, native_cursor;

void a7_usb_console_update(void)
{
#if VERSION_MAJOR >= 20
    bsd_log_lock_safe();
#else
    bsd_log_lock();
#endif
    const struct msgbuf *buffer = msgbufp;
    if (buffer && buffer->msg_magic == MSG_MAGIC && buffer->msg_bufc &&
        buffer->msg_size > 0 && buffer->msg_size <= MAX_MSG_BSIZE &&
        buffer->msg_bufx >= 0 && buffer->msg_bufx < buffer->msg_size) {
        uint32_t size = (uint32_t)buffer->msg_size, end = (uint32_t)buffer->msg_bufx;
        uint32_t count;
        if (native_bytes != buffer->msg_bufc || native_size != size) {
            // Initial/resized buffer: retain the newest window in native order.
            count = size < CONSOLE_SIZE ? size : CONSOLE_SIZE;
            native_cursor = (end + size - count) % size;
        } else {
            count = (end + size - native_cursor) % size;
        }
        native_bytes = buffer->msg_bufc;
        native_size = size;
        for (uint32_t i = 0; i < count; ++i) {
            char c = native_bytes[native_cursor];
            if (c) console_bytes[console_next++ % CONSOLE_SIZE] = c;
            native_cursor = (native_cursor + 1) % size;
        }
    }
    bsd_log_unlock();
}

void a7_usb_console_info(uint32_t *first, uint32_t *next)
{
    *first = console_next > CONSOLE_SIZE ? console_next - CONSOLE_SIZE : 0;
    *next = console_next;
}

uint32_t a7_usb_console_read(uint32_t cursor, void *buffer, uint32_t length)
{
    uint32_t first = console_next > CONSOLE_SIZE ? console_next - CONSOLE_SIZE : 0;
    if (cursor < first || cursor > console_next) return 0;
    if (length > console_next - cursor) length = console_next - cursor;
    char *bytes = buffer;
    for (uint32_t i = 0; i < length; ++i) bytes[i] = console_bytes[(cursor + i) % CONSOLE_SIZE];
    return length;
}
