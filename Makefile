NATIVE_CC=gcc
CC=m68k-elf-cc
CFLAGS=-march=68000 -O3 -I./ -Wall -Wextra -g
ASMFLAGS=-march=68000
AS=m68k-elf-as
OBJDUMP=m68k-elf-objdump
OBJCOPY=m68k-elf-objcopy
LD=m68k-elf-gcc
LDFLAGS=-march=68000 -nostdlib -L/home/dougvj/x-tools/.build/m68k-elf/buildtools/lib/gcc/m68k-elf/10.2.0 -lgcc
ASM_SRC = $(wildcard *.asm)
C_SRC = $(wildcard *.c) $(wildcard drivers/*.c)
C_OBJECTS = $(C_SRC:%.c=%.o)
C_ASM_DBG = $(C_SRC:%.c=%.dbg.s)
ASM_OBJECTS = $(ASM_SRC:%.asm=%.o)
ASM_BLOBS = $(ASM_BLOB_SRC:%.S=%.bin)
GIT_REV = $(shell git rev-parse --short HEAD)
EEPROM=W29C040

CFLAGS += -DGIT_REV=\"$(GIT_REV)\"


rom_high.bin rom_low.bin: rom.bin build-util/rom-split
	./build-util/rom-split ./rom.bin ./rom_high.bin ./rom_low.bin

flash-high: rom_high.bin
	minipro -p $(EEPROM) -w $^

flash-low: rom_low.bin
	minipro -p $(EEPROM) -w $^

build-util/rom-split: ./build-util/rom-split.c
	$(NATIVE_CC) $^ -DSPLIT_BIG_ENDIAN -o ./build-util/rom-split

rom.sym: rom.elf
	$(OBJDUMP) -t rom.elf | sed '1,/SYMBOL TABLE/d; s/ .* / /; /^$$/d' > rom.sym

rom.bin: rom.elf rom.sym
	$(OBJCOPY) --gap-fill 0x00 --pad-to 0x100000 -O binary rom.elf rom.bin

rom.elf: $(C_OBJECTS) $(ASM_OBJECTS)
	$(LD) $(LDFLAGS) -T rom.ld $^ -o rom.elf

$(C_ASM_DBG): %.dbg.s: %.c
	$(CC) -c $^ $(CFLAGS) -o $(@:%.dbg.s=%.dbg.o)
	$(OBJDUMP) -d -r -C -w -S $(@:%.dbg.s=%.dbg.o) > $@

$(C_OBJECTS): %.o: %.c
	$(CC) -c $^ -flto $(CFLAGS) -o $@


$(ASM_OBJECTS): %.o: %.asm $(ASM_BLOBS)
	$(AS) $< $(ASMFLAGS) -o $@

clean:
	-rm *.o *.bin *.elf *.sym *.dbg.s ./drivers/*.o ./build-util/rom-split
