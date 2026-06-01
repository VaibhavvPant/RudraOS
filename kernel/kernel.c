#include "uart.h"

void kernel_main()
{
    uart_puts("\n");
    uart_puts("=================================\n");
    uart_puts("         RUDRA OS v0.1\n");
    uart_puts("=================================\n");
    uart_puts("ARM64 Kernel Started\n");
    uart_puts("Welcome to Rudra OS\n");

    while(1)
    {
    }
}