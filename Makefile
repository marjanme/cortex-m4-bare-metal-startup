CC=arm-none-eabi-gcc
COMP_FLAGS=-mcpu=cortex-m4 -mthumb -I./Inc

final: Build/final.elf
all: Build/main.o Build/led.o Build/startup.o

Build/main.o:Src/main.c
	$(CC) $(COMP_FLAGS) -c $^ -o $@

Build/led.o:Src/led.c
	$(CC) $(COMP_FLAGS) -c $^ -o $@

Build/startup.o:Src/startup.c
	$(CC) $(COMP_FLAGS) -c $^ -o $@

Build/final.elf: Build/main.o Build/led.o Build/startup.o
	arm-none-eabi-ld $^ -o $@ -T linker_script.ld

clean:
	rm -rf Build/*
