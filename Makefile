CC := clang
ELF_LD := $(or $(shell command -v ld.lld 2>/dev/null),$(shell command -v aarch64-none-elf-ld 2>/dev/null))
LD := $(if $(ELF_LD),$(ELF_LD),ld.lld)
QEMU := qemu-system-aarch64

TARGET := aarch64-none-elf
OBJS := boot.o kernel.o uart.o

CFLAGS := -target $(TARGET) -ffreestanding -nostdlib -fno-builtin
CFLAGS += -Idrivers -Iinclude -Wall -Wextra

.PHONY: all clean check-linker run

all: kernel.elf

run: kernel.elf
	$(QEMU) -M virt -cpu cortex-a53 -nographic -kernel kernel.elf

kernel.elf: $(OBJS) | check-linker
	$(LD) -T linker/linker.ld $(OBJS) -o $@

boot.o: boot/boot.S
	$(CC) $(CFLAGS) -c $< -o $@

kernel.o: kernel/kernel.c drivers/uart.h
	$(CC) $(CFLAGS) -c $< -o $@

uart.o: drivers/uart.c drivers/uart.h
	$(CC) $(CFLAGS) -c $< -o $@

check-linker:
	@if ! command -v "$(LD)" >/dev/null 2>&1; then \
		printf '%s\n' "error: no AArch64 ELF linker found. Install LLVM lld or an aarch64-none-elf toolchain."; \
		printf '%s\n' "       Tried: ld.lld, aarch64-none-elf-ld"; \
		exit 1; \
	fi

clean:
	rm -f $(OBJS) kernel.elf
