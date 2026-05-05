ENTRY(vectors_start) /* Entry point is now vectors_start, not reset_handler */
SECTIONS /* program sections */
{
    . = 0x0; /* Load at address 0 - vector table must be here! */
    .text : { *(.text) } /* all text in .text section */
    .data : { *(.data) } /* all data in .data section */
    .bss : { *(.bss) } /* all bss in .bss section */
    .data : { image0.o }
    . = ALIGN(8);
    . = . + 0x1000; /* 4KB stack space */
    svc_stack_top = .;
    . = . + 0x1000; /* 4kB of IRQ stack space */
    irq_stack_top = .;
}