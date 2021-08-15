OUTPUT_FORMAT("elf32-m68k")
OUTPUT("rom.bin")
OUTPUT_ARCH("m68k");
ENTRY("rom_main")

MEMORY
{
    RAM (rw) : ORIGIN = 0x100000, LENGTH = 1M
    ROM (rx) : ORIGIN = 0x0, LENGTH = 1M
}

SECTIONS
{
    .vector_table 0x0 : {
        *(.vector_table*)
    }
    .reset 0x400 : {
        *(.reset*) 
    }
    /* RAM test is in its own section so we can verify that there is no stack
     * that will be used 
     */
    .ram_test . : {
        *(.ram_test*) 
    }
    .text . :  {
        *(.text*)
    } 
    .rodata . : {
        *(.rodata*) 
    } 
    .data : AT(ADDR(.rodata) + SIZEOF(.rodata)) {
        _data_start = .;
        *(.data)
        _data_end = .;
    } > RAM 
}
