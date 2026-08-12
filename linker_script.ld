MEMORY
{
    FLASH (rx) : ORIGIN = 0x08000000 , LENGTH = 1K
    SRAM (rwx) : ORIGIN = 0x20000000 , LENGTH = 128K
}


_estack = ORIGIN(SRAM) + LENGTH(SRAM);


SECTIONS
{
    .isr_vector :       ALIGN(4)   { *(.isr_vector) }               >FLASH
    .text :             ALIGN(4)   { *(.text) }                     >FLASH
    .data :             ALIGN(4)   { _data_vma = .; *(.data) }      >SRAM AT >FLASH
    .bss :              ALIGN(4)   { _bss_vma = .;  *(.bss) }       >SRAM AT >FLASH
    .rodata :           ALIGN(4)   { *(.rodata) }                   >FLASH
    .comment :          ALIGN(4)   { *(.comment) }                  >FLASH
    .ARM.attributes :   ALIGN(4)   { *(.ARM.attributes) }           >FLASH
}

_data_lma = LOADADDR(.data);
_data_size = SIZEOF(.data);
_bss_lma = LOADADDR(.bss);
_bss_size = SIZEOF(.bss);

ENTRY(Reset_Handler)