# Notes for our reference. We will remove this before merging to master.
# multiboot_header.S is needed to make your binary Multiboot2-compliant.
# Use x86_64-elf-* toolchain or adapt to your toolchain names.
AS = x86_64-elf-as
CC = x86_64-elf-gcc
LD = x86_64-elf-ld
OBJCOPY = x86_64-elf-objcopy

CFLAGS = -m64 -ffreestanding -O2 -Wall -Wextra -fno-pic -fno-stack-protector -fno-builtin
LDFLAGS = -T link.ld

all: iso/boot/kernel.elf plug-os.iso

kernel.o: kernel.c
	$(CC) $(CFLAGS) -c kernel.c -o kernel.o

entry.o: entry.S
	$(AS) --64 entry.S -o entry.o

multiboot_header.o: multiboot_header.S
	$(AS) multiboot_header.S -o multiboot_header.o

kernel.elf: multiboot_header.o entry.o kernel.o
	$(LD) $(LDFLAGS) -o kernel.elf multiboot_header.o entry.o kernel.o

iso/boot/kernel.elf: kernel.elf
	mkdir -p iso/boot/grub
	cp kernel.elf iso/boot/
	cp grub.cfg iso/boot/grub/

os.iso:
	grub-mkrescue -o os.iso iso/    # on some systems you may need grub2-mkrescue

clean:
	rm -rf *.o kernel.elf iso os.iso
