.section ".text.boot"

.global _start

_start:
    ldr x0, =stack_top
    mov sp, x0

    bl kernel_main

hang:
    b hang

.section .bss
.align 4
.space 4096

stack_top:
