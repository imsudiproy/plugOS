    .section .multiboot, "a"
    .align 8
    .long 0xE85250D6           /* multiboot2 magic */
    .long 0                      /* architecture (0 = i386) - fine for GRUB */
    .long multiboot_header_end - multiboot_header /* header length placeholder */
    .long 0                      /* checksum placeholder (computed at link or filled later) */

    /* --- tags go here (info request, entry address, etc). Example: end tag --- */
    .long 0                      /* tag type = end (0) */
    .long 8                      /* size = 8 (tag header size) */

multiboot_header_end:
