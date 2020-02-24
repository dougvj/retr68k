.section .vector_table, "aw"
.long 0x00200000
.long reset


.altmacro
.macro debug_vector_entry num
.long debug_vector_\num
.endm

.macro debug_vector_entries start, until
debug_vector_entry %start
.if \until-\start
debug_vector_entries (\start+1), \until
.endif
.endm

debug_vector_entries 2 100
debug_vector_entries 101 200
debug_vector_entries 201 255
