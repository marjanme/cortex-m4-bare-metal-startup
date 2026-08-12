# STM32F407 bare-metal SysTick example

Bare-metal STM32F407VGT6 project that builds the startup code, vector table,
linker script, GPIO control, and SysTick-driven LED application without vendor
libraries. It targets the STM32F407G-DISC1 board.

## What it demonstrates

- A C implementation of the Cortex-M4 vector table and reset handler
- Manual initialization of the `.data` and `.bss` sections
- A custom linker script defining the Flash and SRAM layout
- Direct register access for the Discovery board's four user LEDs
- SysTick interrupts generated from the default 16 MHz HSI clock

The green, orange, red, and blue LEDs on PD12-PD15 toggle every 1, 2, 3, and 4
seconds respectively.

## Build

Requirements:

- GNU Arm Embedded Toolchain with `arm-none-eabi-gcc` and
  `arm-none-eabi-ld` on `PATH`
- GNU Make

```sh
make final
```

The resulting ELF file is written to `Build/final.elf`.

To remove generated object and ELF files:

```sh
make clean
```

## Notes

- The timing assumes the reset-default 16 MHz HSI system clock.
- Each LED period is the interval between state changes.
- The project is intended to expose the low-level startup and linking process;
  it is not a general-purpose runtime.
