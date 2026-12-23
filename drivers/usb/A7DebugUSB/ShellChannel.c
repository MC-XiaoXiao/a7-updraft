#include "ShellChannel.h"
#define CAPACITY 65536U
struct stream {
    unsigned char bytes[CAPACITY];
    uint32_t first, next;
};
static struct stream input, output;
static bool connected;

static void append(struct stream *stream, const void *data, uint32_t size)
{
    const unsigned char *bytes = data;
    for (uint32_t i = 0; i < size; ++i) stream->bytes[stream->next++ % CAPACITY] = bytes[i];
}

static uint32_t copy(const struct stream *stream, uint32_t cursor, void *data, uint32_t size)
{
    if (cursor - stream->first > stream->next - stream->first) return 0;
    if (size > stream->next - cursor) size = stream->next - cursor;
    unsigned char *bytes = data;
    for (uint32_t i = 0; i < size; ++i) bytes[i] = stream->bytes[(cursor + i) % CAPACITY];
    return size;
}

void a7_shell_connect(bool online)
{
    connected = online;
    if (online) input.first = input.next = output.first = output.next = 0;
}

void a7_shell_info(struct A7ShellInfo *info)
{
    *info = (struct A7ShellInfo){0x41375348, 1, connected, input.first, input.next, output.first, output.next};
}

bool a7_shell_input(uint32_t cursor, const void *data, uint32_t size)
{
    if (!connected || size > A7_SHELL_CHUNK) return false;
    // Retrying a completed USB OUT transfer must not execute input twice.
    if (cursor != input.next) return input.next - cursor <= CAPACITY && size <= input.next - cursor;
    if (size > CAPACITY - (input.next - input.first)) return false;
    append(&input, data, size);
    return true;
}

uint32_t a7_shell_receive(void *data, uint32_t size)
{
    if (size > A7_SHELL_CHUNK) size = A7_SHELL_CHUNK;
    size = copy(&input, input.first, data, size);
    input.first += size;
    return size;
}

bool a7_shell_send(const void *data, uint32_t size)
{
    if (size > A7_SHELL_CHUNK || size > CAPACITY - (output.next - output.first)) return false;
    append(&output, data, size);
    return true;
}

uint32_t a7_shell_output(uint32_t cursor, void *data, uint32_t size)
{
    return copy(&output, cursor, data, size);
}

bool a7_shell_ack(uint32_t cursor)
{
    if (cursor - output.first > output.next - output.first) return false;
    output.first = cursor;
    return true;
}
