NATIVE_CC=gcc
CC=m68k-elf-cc
CFLAGS=-march=68000 -s -O3
ASMFLAGS=-march=68000
AS=m68k-elf-as
OBJDUMP=m68k-elf-objdump
OBJCOPY=m68k-elf-objcopy
LD=m68k-elf-ld
ASM_SRC = $(wildcard *.asm)
C_SRC = $(wildcard *.c) $(wildcard drivers/*.c)
C_OBJECTS = $(C_SRC:%.c=%.o) 
ASM_OBJECTS = $(ASM_SRC:%.asm=%.o)
ASM_BLOBS = $(ASM_BLOB_SRC:%.S=%.bin)
EEPROM=W29C040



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
	$(LD) -T rom.ld $^ -o rom.elf

$(C_OBJECTS): %.o: %.c
	$(CC) -c $^ $(CFLAGS) -o $@


$(ASM_OBJECTS): %.o: %.asm $(ASM_BLOBS) 
	$(AS) $< $(ASMFLAGS) -o $@

clean:
	-rm *.o *.bin *.elf *.sym ./drivers/*.o ./build-util/rom-split
