.section .reset, "aw"
.global reset

.macro test_ram pattern
    move.w \pattern, (%a2)
    move.b (%a2), %d2
    lsl #8, %d2
    move.b 1(%a2), %d2
    cmp.w \pattern, %d2
    bne fail
.endm 

reset:
    jsr rom_main
    move.l #0x100000, %a2
    move.l #0xDF00B0, %a3
    move.b #0x00, %d4
    move.w #0x4000, %sr | Enable interrupts, maintain S
loop:
    cmp 0x200000, %a2
    bne cont
    move.l #0x100000,%a2
cont:
    move.l %a2, %d4
    lsr.l #6, %d4
    lsr.l #6, %d4
    move.b %d4, (%a3)
    test_ram #0xAA55
    test_ram #0x55AA
    test_ram #0x5A5A
    test_ram #0xA5A5
    test_ram #0xFFFF
    test_ram #0x0000
    test_ram #0x1234
    add #2, %a2
    bra loop
fail:
    move.w %a2, %d2
    move.b #0x55, (%a3)
    move.b #0xAA, (%a3)
    movep.w %d2, (%a3,0)
    swap.w %d2
    movep.w %d2, (%a3,0)
    jmp fail


.altmacro
.macro debug_vector vector
.global debug_vector_\vector
debug_vector_\vector:
    move.l #0xDF00B0, %a0
1:
    move.b #\vector, (%a0)
    jmp 1b
.endm


.macro debug_vector_rep start until
debug_vector %start
.if \until-\start
    debug_vector_rep (\start+1), \until
.endif
.endm

| Have to split it up because gnu has a max nested macro limit
debug_vector_rep 2 100
debug_vector_rep 101 200
debug_vector_rep 201 255
