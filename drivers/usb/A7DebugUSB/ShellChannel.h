/* Debug byte stream. All access runs on the A7DebugUSB workloop.
 */
#pragma once
#include <stdbool.h>
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
#define A7_SHELL_CLIENT_TYPE 0xa700U
#define A7_SHELL_CHUNK 4096U
#define A7_SHELL_INFO 0x44U
#define A7_SHELL_INPUT 0x45U
#define A7_SHELL_OUTPUT 0x46U
#define A7_SHELL_ACK 0x47U
struct A7ShellInfo {
    uint32_t magic, version, online, input_read, input_next, output_first, output_next;
};
void a7_shell_connect(bool online);
void a7_shell_info(struct A7ShellInfo *);
bool a7_shell_input(uint32_t cursor, const void *, uint32_t size);
uint32_t a7_shell_receive(void *, uint32_t size);
bool a7_shell_send(const void *, uint32_t size);
uint32_t a7_shell_output(uint32_t cursor, void *, uint32_t size);
bool a7_shell_ack(uint32_t cursor);
#ifdef __cplusplus
}
#endif
