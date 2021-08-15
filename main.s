
main.o:     file format elf32-m68k


Disassembly of section .text:

00000000 <print_hex>:
    'E', 'F'
};

#define GET_NIBBLE(num, which) ((num >> (which * 4)) & 0xF)

flatten void print_hex(unsigned int num) {
       0:	48e7 3030      	moveml %d2-%d3/%a2-%a3,%sp@-
       4:	262f 0014      	movel %sp@(20),%d3
    mfp_uart_write("0x");
       8:	4879 0000 0000 	pea 0 <print_hex>	a: R_68K_32	.rodata.str1.1
       e:	4eb9 0000 0000 	jsr 0 <print_hex>	10: R_68K_32	mfp_uart_write
      14:	588f           	addql #4,%sp
      16:	741c           	moveq #28,%d2
      18:	47f9 0000 0000 	lea 0 <print_hex>,%a3	1a: R_68K_32	.rodata+0xc
      1e:	45f9 0000 0000 	lea 0 <print_hex>,%a2	20: R_68K_32	mfp_uart_write_char
    for (int i = 7; i >=0; i--) {
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
      24:	2003           	movel %d3,%d0
      26:	e4a8           	lsrl %d2,%d0
      28:	720f           	moveq #15,%d1
      2a:	c081           	andl %d1,%d0
      2c:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
      30:	4880           	extw %d0
      32:	3040           	moveaw %d0,%a0
      34:	2f08           	movel %a0,%sp@-
      36:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
      38:	5982           	subql #4,%d2
      3a:	588f           	addql #4,%sp
      3c:	70fc           	moveq #-4,%d0
      3e:	b082           	cmpl %d2,%d0
      40:	66e2           	bnes 24 <print_hex+0x24>
    }
}
      42:	4cdf 0c0c      	moveml %sp@+,%d2-%d3/%a2-%a3
      46:	4e75           	rts

00000048 <print_dec>:

static const unsigned short POW_OF_10[] = {
    0,1,10,100,1000,10000
};

flatten void print_dec(unsigned short num) {
      48:	48e7 2038      	moveml %d2/%a2-%a4,%sp@-
      4c:	342f 0016      	movew %sp@(22),%d2
    for (int i = 6; i > 0; i--) {
      50:	45f9 0000 0000 	lea 0 <print_hex>,%a2	52: R_68K_32	.rodata+0xc
      56:	49f9 0000 0000 	lea 0 <print_hex>,%a4	58: R_68K_32	.rodata+0xc
      5c:	47f9 0000 0000 	lea 0 <print_hex>,%a3	5e: R_68K_32	mfp_uart_write_char
        unsigned short divisor = POW_OF_10[i];
        unsigned short quotient = num / divisor;
        num = num % divisor;
      62:	3002           	movew %d2,%d0
      64:	0280 0000 ffff 	andil #65535,%d0
      6a:	80d2           	divuw %a2@,%d0
      6c:	2400           	movel %d0,%d2
      6e:	4842           	swap %d2
        mfp_uart_write_char(DIGIT_MAP[quotient]);
      70:	0280 0000 ffff 	andil #65535,%d0
      76:	1034 0800      	moveb %a4@(0000000000000000,%d0:l),%d0
      7a:	4880           	extw %d0
      7c:	3040           	moveaw %d0,%a0
      7e:	2f08           	movel %a0,%sp@-
      80:	4e93           	jsr %a3@
    for (int i = 6; i > 0; i--) {
      82:	558a           	subql #2,%a2
      84:	588f           	addql #4,%sp
      86:	b5fc 0000 0000 	cmpal #0,%a2	88: R_68K_32	.rodata
      8c:	66d4           	bnes 62 <print_dec+0x1a>
    }
}
      8e:	4cdf 1c04      	moveml %sp@+,%d2/%a2-%a4
      92:	4e75           	rts

00000094 <test_fail>:




flatten void test_fail(unsigned int ptr, unsigned int expected, unsigned int got) {
      94:	48e7 3c38      	moveml %d2-%d5/%a2-%a4,%sp@-
      98:	2a2f 0020      	movel %sp@(32),%d5
      9c:	282f 0024      	movel %sp@(36),%d4
      a0:	262f 0028      	movel %sp@(40),%d3
    mfp_uart_write("Test failure. addr: ");
      a4:	4879 0000 0000 	pea 0 <print_hex>	a6: R_68K_32	.rodata.str1.1+0x3
      aa:	49f9 0000 0000 	lea 0 <print_hex>,%a4	ac: R_68K_32	mfp_uart_write
      b0:	4e94           	jsr %a4@
    mfp_uart_write("0x");
      b2:	4879 0000 0000 	pea 0 <print_hex>	b4: R_68K_32	.rodata.str1.1
      b8:	4e94           	jsr %a4@
      ba:	508f           	addql #8,%sp
      bc:	741c           	moveq #28,%d2
      be:	45f9 0000 0000 	lea 0 <print_hex>,%a2	c0: R_68K_32	.rodata+0xc
      c4:	47f9 0000 0000 	lea 0 <print_hex>,%a3	c6: R_68K_32	mfp_uart_write_char
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
      ca:	2005           	movel %d5,%d0
      cc:	e4a8           	lsrl %d2,%d0
      ce:	720f           	moveq #15,%d1
      d0:	c081           	andl %d1,%d0
      d2:	1032 0800      	moveb %a2@(0000000000000000,%d0:l),%d0
      d6:	4880           	extw %d0
      d8:	3040           	moveaw %d0,%a0
      da:	2f08           	movel %a0,%sp@-
      dc:	4e93           	jsr %a3@
    for (int i = 7; i >=0; i--) {
      de:	5982           	subql #4,%d2
      e0:	588f           	addql #4,%sp
      e2:	70fc           	moveq #-4,%d0
      e4:	b082           	cmpl %d2,%d0
      e6:	66e2           	bnes ca <test_fail+0x36>
    print_hex(ptr);
    mfp_uart_write(" test pattern: ");
      e8:	4879 0000 0000 	pea 0 <print_hex>	ea: R_68K_32	.rodata.str1.1+0x18
      ee:	4e94           	jsr %a4@
    mfp_uart_write("0x");
      f0:	4879 0000 0000 	pea 0 <print_hex>	f2: R_68K_32	.rodata.str1.1
      f6:	4e94           	jsr %a4@
      f8:	508f           	addql #8,%sp
      fa:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
      fc:	2004           	movel %d4,%d0
      fe:	e4a8           	lsrl %d2,%d0
     100:	720f           	moveq #15,%d1
     102:	c081           	andl %d1,%d0
     104:	1032 0800      	moveb %a2@(0000000000000000,%d0:l),%d0
     108:	4880           	extw %d0
     10a:	3040           	moveaw %d0,%a0
     10c:	2f08           	movel %a0,%sp@-
     10e:	4e93           	jsr %a3@
    for (int i = 7; i >=0; i--) {
     110:	5982           	subql #4,%d2
     112:	588f           	addql #4,%sp
     114:	70fc           	moveq #-4,%d0
     116:	b082           	cmpl %d2,%d0
     118:	66e2           	bnes fc <test_fail+0x68>
    print_hex(expected);
    mfp_uart_write(" got: ");
     11a:	4879 0000 0000 	pea 0 <print_hex>	11c: R_68K_32	.rodata.str1.1+0x28
     120:	4e94           	jsr %a4@
    mfp_uart_write("0x");
     122:	4879 0000 0000 	pea 0 <print_hex>	124: R_68K_32	.rodata.str1.1
     128:	4e94           	jsr %a4@
     12a:	508f           	addql #8,%sp
     12c:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     12e:	2003           	movel %d3,%d0
     130:	e4a8           	lsrl %d2,%d0
     132:	720f           	moveq #15,%d1
     134:	c081           	andl %d1,%d0
     136:	1032 0800      	moveb %a2@(0000000000000000,%d0:l),%d0
     13a:	4880           	extw %d0
     13c:	3040           	moveaw %d0,%a0
     13e:	2f08           	movel %a0,%sp@-
     140:	4e93           	jsr %a3@
    for (int i = 7; i >=0; i--) {
     142:	5982           	subql #4,%d2
     144:	588f           	addql #4,%sp
     146:	70fc           	moveq #-4,%d0
     148:	b082           	cmpl %d2,%d0
     14a:	66e2           	bnes 12e <test_fail+0x9a>
    print_hex(got);
    mfp_uart_write("\r\n");
     14c:	2f7c 0000 0000 0020 	movel #0,%sp@(32)	14e: R_68K_32	.rodata.str1.1+0x2f
}
     154:	4cdf 1c3c      	moveml %sp@+,%d2-%d5/%a2-%a4
    mfp_uart_write("\r\n");
     158:	4ef9 0000 0000 	jmp 0 <print_hex>	15a: R_68K_32	mfp_uart_write

0000015e <test_ram>:

#define SHOW_TEST(amount) {\
}


flatten void test_ram() {
     15e:	48e7 3f3e      	moveml %d2-%d7/%a2-%fp,%sp@-
    mfp_uart_write("Testing RAM\r\n");
     162:	4879 0000 0000 	pea 0 <print_hex>	164: R_68K_32	.rodata.str1.1+0x32
     168:	4bf9 0000 0000 	lea 0 <print_hex>,%a5	16a: R_68K_32	mfp_uart_write
     16e:	4e95           	jsr %a5@
    volatile unsigned int* RAM = (unsigned int*)0x100000;
    int passed = 1;
    mfp_uart_write("Pattern Test: \r\n");
     170:	4879 0000 0000 	pea 0 <print_hex>	172: R_68K_32	.rodata.str1.1+0x40
     176:	4e95           	jsr %a5@
     178:	508f           	addql #8,%sp
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     17a:	287c 0010 0000 	moveal #1048576,%a4
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     180:	2a3c aaaa aaaa 	movel #-1431655766,%d5
     186:	283c a5a5 a5a5 	movel #-1515870811,%d4
     18c:	263c 5a5a 5a5a 	movel #1515870810,%d3
        TEST_RAM_PATTERN(0xAAAAAAAA);
     192:	28bc aaaa aaaa 	movel #-1431655766,%a4@
     198:	2c14           	movel %a4@,%d6
     19a:	0c86 aaaa aaaa 	cmpil #-1431655766,%d6
     1a0:	6600 045e      	bnew 600 <test_ram+0x4a2>
        TEST_RAM_PATTERN(0xA5A5A5A5);
     1a4:	28bc a5a5 a5a5 	movel #-1515870811,%a4@
     1aa:	2c14           	movel %a4@,%d6
     1ac:	0c86 a5a5 a5a5 	cmpil #-1515870811,%d6
     1b2:	6600 02a8      	bnew 45c <test_ram+0x2fe>
        TEST_RAM_PATTERN(0x5A5A5A5A);
     1b6:	28bc 5a5a 5a5a 	movel #1515870810,%a4@
     1bc:	2c14           	movel %a4@,%d6
     1be:	0c86 5a5a 5a5a 	cmpil #1515870810,%d6
     1c4:	6600 0366      	bnew 52c <test_ram+0x3ce>
        TEST_RAM_PATTERN(0x55555555);
     1c8:	28bc 5555 5555 	movel #1431655765,%a4@
     1ce:	2c14           	movel %a4@,%d6
     1d0:	0c86 5555 5555 	cmpil #1431655765,%d6
     1d6:	6600 01b0      	bnew 388 <test_ram+0x22a>
        TEST_RAM_PATTERN(0xFFFFFFFF);
     1da:	72ff           	moveq #-1,%d1
     1dc:	2881           	movel %d1,%a4@
     1de:	2c14           	movel %a4@,%d6
     1e0:	b286           	cmpl %d6,%d1
     1e2:	6600 00d6      	bnew 2ba <test_ram+0x15c>
        TEST_RAM_PATTERN(0x00000000);
     1e6:	7200           	moveq #0,%d1
     1e8:	2881           	movel %d1,%a4@
     1ea:	2c14           	movel %a4@,%d6
     1ec:	6600 04e6      	bnew 6d4 <test_ram+0x576>
        int addr = (unsigned int)RAM;
        if ((addr & 0x3FFF) == 0) {
     1f0:	200c           	movel %a4,%d0
     1f2:	0280 0000 3fff 	andil #16383,%d0
     1f8:	6758           	beqs 252 <test_ram+0xf4>
            print_dec((addr - 0x100000) >> 10);
            mfp_uart_write(" KiB\r\n");
        }
        *RAM = addr;
     1fa:	288c           	movel %a4,%a4@
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     1fc:	588c           	addql #4,%a4
     1fe:	b9fc 0020 0000 	cmpal #2097152,%a4
     204:	668c           	bnes 192 <test_ram+0x34>
    }
    mfp_uart_write("Address Test: \r\n");
     206:	4879 0000 0000 	pea 0 <print_hex>	208: R_68K_32	.rodata.str1.1+0x58
     20c:	4e95           	jsr %a5@
     20e:	588f           	addql #4,%sp
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     210:	7410           	moveq #16,%d2
     212:	4842           	swap %d2
     214:	49f9 0000 0000 	lea 0 <print_hex>,%a4	216: R_68K_32	.rodata+0xc
     21a:	47f9 0000 0000 	lea 0 <print_hex>,%a3	21c: R_68K_32	mfp_uart_write_char
        unsigned int addr = (unsigned int)RAM;
        TEST_RAM_PATTERN(addr);
     220:	2042           	moveal %d2,%a0
     222:	2082           	movel %d2,%a0@
     224:	2810           	movel %a0@,%d4
     226:	b484           	cmpl %d4,%d2
     228:	6600 05ac      	bnew 7d6 <test_ram+0x678>
        if ((addr & 0x3FFF) == 0) {
     22c:	2002           	movel %d2,%d0
     22e:	0280 0000 3fff 	andil #16383,%d0
     234:	6700 0548      	beqw 77e <test_ram+0x620>
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     238:	5882           	addql #4,%d2
     23a:	0c82 0020 0000 	cmpil #2097152,%d2
     240:	66de           	bnes 220 <test_ram+0xc2>
            print_dec((addr - 0x100000) >> 10);
            mfp_uart_write(" KiB\r\n");
        }
    }
    if (passed) {
        mfp_uart_write("RAM Passed\r\n");
     242:	4879 0000 0000 	pea 0 <print_hex>	244: R_68K_32	.rodata.str1.1+0x69
     248:	4e95           	jsr %a5@
    } else {
        mfp_uart_write("RAM Failed\r\n");
    }
}
     24a:	588f           	addql #4,%sp
     24c:	4cdf 7cfc      	moveml %sp@+,%d2-%d7/%a2-%fp
     250:	4e75           	rts
            print_dec((addr - 0x100000) >> 10);
     252:	2c0c           	movel %a4,%d6
     254:	0686 fff0 0000 	addil #-1048576,%d6
     25a:	720a           	moveq #10,%d1
     25c:	e2a6           	asrl %d1,%d6
    for (int i = 6; i > 0; i--) {
     25e:	4df9 0000 0000 	lea 0 <print_hex>,%fp	260: R_68K_32	.rodata+0xc
     264:	243c 0000 0000 	movel #0,%d2	266: R_68K_32	.rodata
     26a:	47f9 0000 0000 	lea 0 <print_hex>,%a3	26c: R_68K_32	.rodata+0xc
     270:	45f9 0000 0000 	lea 0 <print_hex>,%a2	272: R_68K_32	mfp_uart_write_char
        num = num % divisor;
     276:	3006           	movew %d6,%d0
     278:	0280 0000 ffff 	andil #65535,%d0
     27e:	80d6           	divuw %fp@,%d0
     280:	2c00           	movel %d0,%d6
     282:	4846           	swap %d6
        mfp_uart_write_char(DIGIT_MAP[quotient]);
     284:	0280 0000 ffff 	andil #65535,%d0
     28a:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     28e:	4880           	extw %d0
     290:	3040           	moveaw %d0,%a0
     292:	2f08           	movel %a0,%sp@-
     294:	4e92           	jsr %a2@
    for (int i = 6; i > 0; i--) {
     296:	558e           	subql #2,%fp
     298:	588f           	addql #4,%sp
     29a:	bdc2           	cmpal %d2,%fp
     29c:	66d8           	bnes 276 <test_ram+0x118>
            mfp_uart_write(" KiB\r\n");
     29e:	4879 0000 0000 	pea 0 <print_hex>	2a0: R_68K_32	.rodata.str1.1+0x51
     2a4:	4e95           	jsr %a5@
     2a6:	588f           	addql #4,%sp
        *RAM = addr;
     2a8:	288c           	movel %a4,%a4@
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     2aa:	588c           	addql #4,%a4
     2ac:	b9fc 0020 0000 	cmpal #2097152,%a4
     2b2:	6600 fede      	bnew 192 <test_ram+0x34>
     2b6:	6000 ff4e      	braw 206 <test_ram+0xa8>
    mfp_uart_write("Test failure. addr: ");
     2ba:	4879 0000 0000 	pea 0 <print_hex>	2bc: R_68K_32	.rodata.str1.1+0x3
     2c0:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     2c2:	4879 0000 0000 	pea 0 <print_hex>	2c4: R_68K_32	.rodata.str1.1
     2c8:	4e95           	jsr %a5@
     2ca:	508f           	addql #8,%sp
     2cc:	741c           	moveq #28,%d2
     2ce:	47f9 0000 0000 	lea 0 <print_hex>,%a3	2d0: R_68K_32	.rodata+0xc
     2d4:	45f9 0000 0000 	lea 0 <print_hex>,%a2	2d6: R_68K_32	mfp_uart_write_char
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     2da:	200c           	movel %a4,%d0
     2dc:	e4a8           	lsrl %d2,%d0
     2de:	720f           	moveq #15,%d1
     2e0:	c081           	andl %d1,%d0
     2e2:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     2e6:	4880           	extw %d0
     2e8:	3040           	moveaw %d0,%a0
     2ea:	2f08           	movel %a0,%sp@-
     2ec:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     2ee:	5982           	subql #4,%d2
     2f0:	588f           	addql #4,%sp
     2f2:	70fc           	moveq #-4,%d0
     2f4:	b082           	cmpl %d2,%d0
     2f6:	66e2           	bnes 2da <test_ram+0x17c>
    mfp_uart_write(" test pattern: ");
     2f8:	4879 0000 0000 	pea 0 <print_hex>	2fa: R_68K_32	.rodata.str1.1+0x18
     2fe:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     300:	4879 0000 0000 	pea 0 <print_hex>	302: R_68K_32	.rodata.str1.1
     306:	4e95           	jsr %a5@
     308:	508f           	addql #8,%sp
     30a:	7e18           	moveq #24,%d7
     30c:	7046           	moveq #70,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     30e:	74ff           	moveq #-1,%d2
     310:	4880           	extw %d0
     312:	3040           	moveaw %d0,%a0
     314:	2f08           	movel %a0,%sp@-
     316:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     318:	588f           	addql #4,%sp
     31a:	70fc           	moveq #-4,%d0
     31c:	b087           	cmpl %d7,%d0
     31e:	671e           	beqs 33e <test_ram+0x1e0>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     320:	2002           	movel %d2,%d0
     322:	eea8           	lsrl %d7,%d0
     324:	720f           	moveq #15,%d1
     326:	c081           	andl %d1,%d0
     328:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     32c:	5987           	subql #4,%d7
     32e:	4880           	extw %d0
     330:	3040           	moveaw %d0,%a0
     332:	2f08           	movel %a0,%sp@-
     334:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     336:	588f           	addql #4,%sp
     338:	70fc           	moveq #-4,%d0
     33a:	b087           	cmpl %d7,%d0
     33c:	66e2           	bnes 320 <test_ram+0x1c2>
    mfp_uart_write(" got: ");
     33e:	4879 0000 0000 	pea 0 <print_hex>	340: R_68K_32	.rodata.str1.1+0x28
     344:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     346:	4879 0000 0000 	pea 0 <print_hex>	348: R_68K_32	.rodata.str1.1
     34c:	4e95           	jsr %a5@
     34e:	508f           	addql #8,%sp
     350:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     352:	2006           	movel %d6,%d0
     354:	e4a8           	lsrl %d2,%d0
     356:	720f           	moveq #15,%d1
     358:	c081           	andl %d1,%d0
     35a:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     35e:	4880           	extw %d0
     360:	3040           	moveaw %d0,%a0
     362:	2f08           	movel %a0,%sp@-
     364:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     366:	5982           	subql #4,%d2
     368:	588f           	addql #4,%sp
     36a:	70fc           	moveq #-4,%d0
     36c:	b082           	cmpl %d2,%d0
     36e:	66e2           	bnes 352 <test_ram+0x1f4>
    mfp_uart_write("\r\n");
     370:	4879 0000 0000 	pea 0 <print_hex>	372: R_68K_32	.rodata.str1.1+0x2f
     376:	4e95           	jsr %a5@
}
     378:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0x00000000);
     37a:	7200           	moveq #0,%d1
     37c:	2881           	movel %d1,%a4@
     37e:	2c14           	movel %a4@,%d6
     380:	6700 fe6e      	beqw 1f0 <test_ram+0x92>
     384:	6000 034e      	braw 6d4 <test_ram+0x576>
    mfp_uart_write("Test failure. addr: ");
     388:	4879 0000 0000 	pea 0 <print_hex>	38a: R_68K_32	.rodata.str1.1+0x3
     38e:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     390:	4879 0000 0000 	pea 0 <print_hex>	392: R_68K_32	.rodata.str1.1
     396:	4e95           	jsr %a5@
     398:	508f           	addql #8,%sp
     39a:	741c           	moveq #28,%d2
     39c:	47f9 0000 0000 	lea 0 <print_hex>,%a3	39e: R_68K_32	.rodata+0xc
     3a2:	45f9 0000 0000 	lea 0 <print_hex>,%a2	3a4: R_68K_32	mfp_uart_write_char
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     3a8:	200c           	movel %a4,%d0
     3aa:	e4a8           	lsrl %d2,%d0
     3ac:	720f           	moveq #15,%d1
     3ae:	c081           	andl %d1,%d0
     3b0:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     3b4:	4880           	extw %d0
     3b6:	3040           	moveaw %d0,%a0
     3b8:	2f08           	movel %a0,%sp@-
     3ba:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     3bc:	5982           	subql #4,%d2
     3be:	588f           	addql #4,%sp
     3c0:	70fc           	moveq #-4,%d0
     3c2:	b082           	cmpl %d2,%d0
     3c4:	66e2           	bnes 3a8 <test_ram+0x24a>
    mfp_uart_write(" test pattern: ");
     3c6:	4879 0000 0000 	pea 0 <print_hex>	3c8: R_68K_32	.rodata.str1.1+0x18
     3cc:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     3ce:	4879 0000 0000 	pea 0 <print_hex>	3d0: R_68K_32	.rodata.str1.1
     3d4:	4e95           	jsr %a5@
     3d6:	508f           	addql #8,%sp
     3d8:	7e18           	moveq #24,%d7
     3da:	7035           	moveq #53,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     3dc:	243c 5555 5555 	movel #1431655765,%d2
     3e2:	4880           	extw %d0
     3e4:	3040           	moveaw %d0,%a0
     3e6:	2f08           	movel %a0,%sp@-
     3e8:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     3ea:	588f           	addql #4,%sp
     3ec:	70fc           	moveq #-4,%d0
     3ee:	b087           	cmpl %d7,%d0
     3f0:	671e           	beqs 410 <test_ram+0x2b2>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     3f2:	2002           	movel %d2,%d0
     3f4:	eea8           	lsrl %d7,%d0
     3f6:	720f           	moveq #15,%d1
     3f8:	c081           	andl %d1,%d0
     3fa:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     3fe:	5987           	subql #4,%d7
     400:	4880           	extw %d0
     402:	3040           	moveaw %d0,%a0
     404:	2f08           	movel %a0,%sp@-
     406:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     408:	588f           	addql #4,%sp
     40a:	70fc           	moveq #-4,%d0
     40c:	b087           	cmpl %d7,%d0
     40e:	66e2           	bnes 3f2 <test_ram+0x294>
    mfp_uart_write(" got: ");
     410:	4879 0000 0000 	pea 0 <print_hex>	412: R_68K_32	.rodata.str1.1+0x28
     416:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     418:	4879 0000 0000 	pea 0 <print_hex>	41a: R_68K_32	.rodata.str1.1
     41e:	4e95           	jsr %a5@
     420:	508f           	addql #8,%sp
     422:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     424:	2006           	movel %d6,%d0
     426:	e4a8           	lsrl %d2,%d0
     428:	720f           	moveq #15,%d1
     42a:	c081           	andl %d1,%d0
     42c:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     430:	4880           	extw %d0
     432:	3040           	moveaw %d0,%a0
     434:	2f08           	movel %a0,%sp@-
     436:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     438:	5982           	subql #4,%d2
     43a:	588f           	addql #4,%sp
     43c:	70fc           	moveq #-4,%d0
     43e:	b082           	cmpl %d2,%d0
     440:	66e2           	bnes 424 <test_ram+0x2c6>
    mfp_uart_write("\r\n");
     442:	4879 0000 0000 	pea 0 <print_hex>	444: R_68K_32	.rodata.str1.1+0x2f
     448:	4e95           	jsr %a5@
}
     44a:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0xFFFFFFFF);
     44c:	72ff           	moveq #-1,%d1
     44e:	2881           	movel %d1,%a4@
     450:	2c14           	movel %a4@,%d6
     452:	b286           	cmpl %d6,%d1
     454:	6700 fd90      	beqw 1e6 <test_ram+0x88>
     458:	6000 fe60      	braw 2ba <test_ram+0x15c>
    mfp_uart_write("Test failure. addr: ");
     45c:	4879 0000 0000 	pea 0 <print_hex>	45e: R_68K_32	.rodata.str1.1+0x3
     462:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     464:	4879 0000 0000 	pea 0 <print_hex>	466: R_68K_32	.rodata.str1.1
     46a:	4e95           	jsr %a5@
     46c:	508f           	addql #8,%sp
     46e:	741c           	moveq #28,%d2
     470:	47f9 0000 0000 	lea 0 <print_hex>,%a3	472: R_68K_32	.rodata+0xc
     476:	45f9 0000 0000 	lea 0 <print_hex>,%a2	478: R_68K_32	mfp_uart_write_char
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     47c:	200c           	movel %a4,%d0
     47e:	e4a8           	lsrl %d2,%d0
     480:	720f           	moveq #15,%d1
     482:	c081           	andl %d1,%d0
     484:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     488:	4880           	extw %d0
     48a:	3040           	moveaw %d0,%a0
     48c:	2f08           	movel %a0,%sp@-
     48e:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     490:	5982           	subql #4,%d2
     492:	588f           	addql #4,%sp
     494:	70fc           	moveq #-4,%d0
     496:	b082           	cmpl %d2,%d0
     498:	66e2           	bnes 47c <test_ram+0x31e>
    mfp_uart_write(" test pattern: ");
     49a:	4879 0000 0000 	pea 0 <print_hex>	49c: R_68K_32	.rodata.str1.1+0x18
     4a0:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     4a2:	4879 0000 0000 	pea 0 <print_hex>	4a4: R_68K_32	.rodata.str1.1
     4a8:	4e95           	jsr %a5@
     4aa:	508f           	addql #8,%sp
     4ac:	7418           	moveq #24,%d2
     4ae:	7041           	moveq #65,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     4b0:	4880           	extw %d0
     4b2:	3040           	moveaw %d0,%a0
     4b4:	2f08           	movel %a0,%sp@-
     4b6:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     4b8:	588f           	addql #4,%sp
     4ba:	70fc           	moveq #-4,%d0
     4bc:	b082           	cmpl %d2,%d0
     4be:	671e           	beqs 4de <test_ram+0x380>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     4c0:	2004           	movel %d4,%d0
     4c2:	e4a8           	lsrl %d2,%d0
     4c4:	720f           	moveq #15,%d1
     4c6:	c081           	andl %d1,%d0
     4c8:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     4cc:	5982           	subql #4,%d2
     4ce:	4880           	extw %d0
     4d0:	3040           	moveaw %d0,%a0
     4d2:	2f08           	movel %a0,%sp@-
     4d4:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     4d6:	588f           	addql #4,%sp
     4d8:	70fc           	moveq #-4,%d0
     4da:	b082           	cmpl %d2,%d0
     4dc:	66e2           	bnes 4c0 <test_ram+0x362>
    mfp_uart_write(" got: ");
     4de:	4879 0000 0000 	pea 0 <print_hex>	4e0: R_68K_32	.rodata.str1.1+0x28
     4e4:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     4e6:	4879 0000 0000 	pea 0 <print_hex>	4e8: R_68K_32	.rodata.str1.1
     4ec:	4e95           	jsr %a5@
     4ee:	508f           	addql #8,%sp
     4f0:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     4f2:	2006           	movel %d6,%d0
     4f4:	e4a8           	lsrl %d2,%d0
     4f6:	720f           	moveq #15,%d1
     4f8:	c081           	andl %d1,%d0
     4fa:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     4fe:	4880           	extw %d0
     500:	3040           	moveaw %d0,%a0
     502:	2f08           	movel %a0,%sp@-
     504:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     506:	5982           	subql #4,%d2
     508:	588f           	addql #4,%sp
     50a:	70fc           	moveq #-4,%d0
     50c:	b082           	cmpl %d2,%d0
     50e:	66e2           	bnes 4f2 <test_ram+0x394>
    mfp_uart_write("\r\n");
     510:	4879 0000 0000 	pea 0 <print_hex>	512: R_68K_32	.rodata.str1.1+0x2f
     516:	4e95           	jsr %a5@
}
     518:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0x5A5A5A5A);
     51a:	28bc 5a5a 5a5a 	movel #1515870810,%a4@
     520:	2c14           	movel %a4@,%d6
     522:	0c86 5a5a 5a5a 	cmpil #1515870810,%d6
     528:	6700 fc9e      	beqw 1c8 <test_ram+0x6a>
    mfp_uart_write("Test failure. addr: ");
     52c:	4879 0000 0000 	pea 0 <print_hex>	52e: R_68K_32	.rodata.str1.1+0x3
     532:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     534:	4879 0000 0000 	pea 0 <print_hex>	536: R_68K_32	.rodata.str1.1
     53a:	4e95           	jsr %a5@
     53c:	508f           	addql #8,%sp
     53e:	741c           	moveq #28,%d2
     540:	47f9 0000 0000 	lea 0 <print_hex>,%a3	542: R_68K_32	.rodata+0xc
     546:	45f9 0000 0000 	lea 0 <print_hex>,%a2	548: R_68K_32	mfp_uart_write_char
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     54c:	200c           	movel %a4,%d0
     54e:	e4a8           	lsrl %d2,%d0
     550:	720f           	moveq #15,%d1
     552:	c081           	andl %d1,%d0
     554:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     558:	4880           	extw %d0
     55a:	3040           	moveaw %d0,%a0
     55c:	2f08           	movel %a0,%sp@-
     55e:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     560:	5982           	subql #4,%d2
     562:	588f           	addql #4,%sp
     564:	70fc           	moveq #-4,%d0
     566:	b082           	cmpl %d2,%d0
     568:	66e2           	bnes 54c <test_ram+0x3ee>
    mfp_uart_write(" test pattern: ");
     56a:	4879 0000 0000 	pea 0 <print_hex>	56c: R_68K_32	.rodata.str1.1+0x18
     570:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     572:	4879 0000 0000 	pea 0 <print_hex>	574: R_68K_32	.rodata.str1.1
     578:	4e95           	jsr %a5@
     57a:	508f           	addql #8,%sp
     57c:	7418           	moveq #24,%d2
     57e:	7035           	moveq #53,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     580:	4880           	extw %d0
     582:	3040           	moveaw %d0,%a0
     584:	2f08           	movel %a0,%sp@-
     586:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     588:	588f           	addql #4,%sp
     58a:	70fc           	moveq #-4,%d0
     58c:	b082           	cmpl %d2,%d0
     58e:	671e           	beqs 5ae <test_ram+0x450>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     590:	2003           	movel %d3,%d0
     592:	e4a8           	lsrl %d2,%d0
     594:	720f           	moveq #15,%d1
     596:	c081           	andl %d1,%d0
     598:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     59c:	5982           	subql #4,%d2
     59e:	4880           	extw %d0
     5a0:	3040           	moveaw %d0,%a0
     5a2:	2f08           	movel %a0,%sp@-
     5a4:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     5a6:	588f           	addql #4,%sp
     5a8:	70fc           	moveq #-4,%d0
     5aa:	b082           	cmpl %d2,%d0
     5ac:	66e2           	bnes 590 <test_ram+0x432>
    mfp_uart_write(" got: ");
     5ae:	4879 0000 0000 	pea 0 <print_hex>	5b0: R_68K_32	.rodata.str1.1+0x28
     5b4:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     5b6:	4879 0000 0000 	pea 0 <print_hex>	5b8: R_68K_32	.rodata.str1.1
     5bc:	4e95           	jsr %a5@
     5be:	508f           	addql #8,%sp
     5c0:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     5c2:	2006           	movel %d6,%d0
     5c4:	e4a8           	lsrl %d2,%d0
     5c6:	720f           	moveq #15,%d1
     5c8:	c081           	andl %d1,%d0
     5ca:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     5ce:	4880           	extw %d0
     5d0:	3040           	moveaw %d0,%a0
     5d2:	2f08           	movel %a0,%sp@-
     5d4:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     5d6:	5982           	subql #4,%d2
     5d8:	588f           	addql #4,%sp
     5da:	70fc           	moveq #-4,%d0
     5dc:	b082           	cmpl %d2,%d0
     5de:	66e2           	bnes 5c2 <test_ram+0x464>
    mfp_uart_write("\r\n");
     5e0:	4879 0000 0000 	pea 0 <print_hex>	5e2: R_68K_32	.rodata.str1.1+0x2f
     5e6:	4e95           	jsr %a5@
}
     5e8:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0x55555555);
     5ea:	28bc 5555 5555 	movel #1431655765,%a4@
     5f0:	2c14           	movel %a4@,%d6
     5f2:	0c86 5555 5555 	cmpil #1431655765,%d6
     5f8:	6700 fbe0      	beqw 1da <test_ram+0x7c>
     5fc:	6000 fd8a      	braw 388 <test_ram+0x22a>
    mfp_uart_write("Test failure. addr: ");
     600:	4879 0000 0000 	pea 0 <print_hex>	602: R_68K_32	.rodata.str1.1+0x3
     606:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     608:	4879 0000 0000 	pea 0 <print_hex>	60a: R_68K_32	.rodata.str1.1
     60e:	4e95           	jsr %a5@
     610:	508f           	addql #8,%sp
     612:	741c           	moveq #28,%d2
     614:	47f9 0000 0000 	lea 0 <print_hex>,%a3	616: R_68K_32	.rodata+0xc
     61a:	45f9 0000 0000 	lea 0 <print_hex>,%a2	61c: R_68K_32	mfp_uart_write_char
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     620:	200c           	movel %a4,%d0
     622:	e4a8           	lsrl %d2,%d0
     624:	720f           	moveq #15,%d1
     626:	c081           	andl %d1,%d0
     628:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     62c:	4880           	extw %d0
     62e:	3040           	moveaw %d0,%a0
     630:	2f08           	movel %a0,%sp@-
     632:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     634:	5982           	subql #4,%d2
     636:	588f           	addql #4,%sp
     638:	70fc           	moveq #-4,%d0
     63a:	b082           	cmpl %d2,%d0
     63c:	66e2           	bnes 620 <test_ram+0x4c2>
    mfp_uart_write(" test pattern: ");
     63e:	4879 0000 0000 	pea 0 <print_hex>	640: R_68K_32	.rodata.str1.1+0x18
     644:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     646:	4879 0000 0000 	pea 0 <print_hex>	648: R_68K_32	.rodata.str1.1
     64c:	4e95           	jsr %a5@
     64e:	508f           	addql #8,%sp
     650:	7418           	moveq #24,%d2
     652:	7041           	moveq #65,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     654:	4880           	extw %d0
     656:	3040           	moveaw %d0,%a0
     658:	2f08           	movel %a0,%sp@-
     65a:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     65c:	588f           	addql #4,%sp
     65e:	70fc           	moveq #-4,%d0
     660:	b082           	cmpl %d2,%d0
     662:	671e           	beqs 682 <test_ram+0x524>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     664:	2005           	movel %d5,%d0
     666:	e4a8           	lsrl %d2,%d0
     668:	720f           	moveq #15,%d1
     66a:	c081           	andl %d1,%d0
     66c:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     670:	5982           	subql #4,%d2
     672:	4880           	extw %d0
     674:	3040           	moveaw %d0,%a0
     676:	2f08           	movel %a0,%sp@-
     678:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     67a:	588f           	addql #4,%sp
     67c:	70fc           	moveq #-4,%d0
     67e:	b082           	cmpl %d2,%d0
     680:	66e2           	bnes 664 <test_ram+0x506>
    mfp_uart_write(" got: ");
     682:	4879 0000 0000 	pea 0 <print_hex>	684: R_68K_32	.rodata.str1.1+0x28
     688:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     68a:	4879 0000 0000 	pea 0 <print_hex>	68c: R_68K_32	.rodata.str1.1
     690:	4e95           	jsr %a5@
     692:	508f           	addql #8,%sp
     694:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     696:	2006           	movel %d6,%d0
     698:	e4a8           	lsrl %d2,%d0
     69a:	720f           	moveq #15,%d1
     69c:	c081           	andl %d1,%d0
     69e:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     6a2:	4880           	extw %d0
     6a4:	3040           	moveaw %d0,%a0
     6a6:	2f08           	movel %a0,%sp@-
     6a8:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     6aa:	5982           	subql #4,%d2
     6ac:	588f           	addql #4,%sp
     6ae:	70fc           	moveq #-4,%d0
     6b0:	b082           	cmpl %d2,%d0
     6b2:	66e2           	bnes 696 <test_ram+0x538>
    mfp_uart_write("\r\n");
     6b4:	4879 0000 0000 	pea 0 <print_hex>	6b6: R_68K_32	.rodata.str1.1+0x2f
     6ba:	4e95           	jsr %a5@
}
     6bc:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0xA5A5A5A5);
     6be:	28bc a5a5 a5a5 	movel #-1515870811,%a4@
     6c4:	2c14           	movel %a4@,%d6
     6c6:	0c86 a5a5 a5a5 	cmpil #-1515870811,%d6
     6cc:	6700 fae8      	beqw 1b6 <test_ram+0x58>
     6d0:	6000 fd8a      	braw 45c <test_ram+0x2fe>
    mfp_uart_write("Test failure. addr: ");
     6d4:	4879 0000 0000 	pea 0 <print_hex>	6d6: R_68K_32	.rodata.str1.1+0x3
     6da:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     6dc:	4879 0000 0000 	pea 0 <print_hex>	6de: R_68K_32	.rodata.str1.1
     6e2:	4e95           	jsr %a5@
     6e4:	508f           	addql #8,%sp
     6e6:	741c           	moveq #28,%d2
     6e8:	47f9 0000 0000 	lea 0 <print_hex>,%a3	6ea: R_68K_32	.rodata+0xc
     6ee:	45f9 0000 0000 	lea 0 <print_hex>,%a2	6f0: R_68K_32	mfp_uart_write_char
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     6f4:	200c           	movel %a4,%d0
     6f6:	e4a8           	lsrl %d2,%d0
     6f8:	720f           	moveq #15,%d1
     6fa:	c081           	andl %d1,%d0
     6fc:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     700:	4880           	extw %d0
     702:	3040           	moveaw %d0,%a0
     704:	2f08           	movel %a0,%sp@-
     706:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     708:	5982           	subql #4,%d2
     70a:	588f           	addql #4,%sp
     70c:	70fc           	moveq #-4,%d0
     70e:	b082           	cmpl %d2,%d0
     710:	66e2           	bnes 6f4 <test_ram+0x596>
    mfp_uart_write(" test pattern: ");
     712:	4879 0000 0000 	pea 0 <print_hex>	714: R_68K_32	.rodata.str1.1+0x18
     718:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     71a:	4879 0000 0000 	pea 0 <print_hex>	71c: R_68K_32	.rodata.str1.1
     720:	4e95           	jsr %a5@
     722:	508f           	addql #8,%sp
     724:	7408           	moveq #8,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     726:	4878 0030      	pea 30 <print_hex+0x30>
     72a:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     72c:	5382           	subql #1,%d2
     72e:	588f           	addql #4,%sp
     730:	66f4           	bnes 726 <test_ram+0x5c8>
    mfp_uart_write(" got: ");
     732:	4879 0000 0000 	pea 0 <print_hex>	734: R_68K_32	.rodata.str1.1+0x28
     738:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     73a:	4879 0000 0000 	pea 0 <print_hex>	73c: R_68K_32	.rodata.str1.1
     740:	4e95           	jsr %a5@
     742:	508f           	addql #8,%sp
     744:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     746:	2006           	movel %d6,%d0
     748:	e4a8           	lsrl %d2,%d0
     74a:	720f           	moveq #15,%d1
     74c:	c081           	andl %d1,%d0
     74e:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     752:	4880           	extw %d0
     754:	3040           	moveaw %d0,%a0
     756:	2f08           	movel %a0,%sp@-
     758:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     75a:	5982           	subql #4,%d2
     75c:	588f           	addql #4,%sp
     75e:	70fc           	moveq #-4,%d0
     760:	b082           	cmpl %d2,%d0
     762:	66e2           	bnes 746 <test_ram+0x5e8>
    mfp_uart_write("\r\n");
     764:	4879 0000 0000 	pea 0 <print_hex>	766: R_68K_32	.rodata.str1.1+0x2f
     76a:	4e95           	jsr %a5@
}
     76c:	588f           	addql #4,%sp
        if ((addr & 0x3FFF) == 0) {
     76e:	200c           	movel %a4,%d0
     770:	0280 0000 3fff 	andil #16383,%d0
     776:	6600 fa82      	bnew 1fa <test_ram+0x9c>
     77a:	6000 fad6      	braw 252 <test_ram+0xf4>
            print_dec((addr - 0x100000) >> 10);
     77e:	2602           	movel %d2,%d3
     780:	0683 fff0 0000 	addil #-1048576,%d3
     786:	720a           	moveq #10,%d1
     788:	e2ab           	lsrl %d1,%d3
    for (int i = 6; i > 0; i--) {
     78a:	45f9 0000 0000 	lea 0 <print_hex>,%a2	78c: R_68K_32	.rodata+0xc
        num = num % divisor;
     790:	3003           	movew %d3,%d0
     792:	0280 0000 ffff 	andil #65535,%d0
     798:	80d2           	divuw %a2@,%d0
     79a:	2600           	movel %d0,%d3
     79c:	4843           	swap %d3
        mfp_uart_write_char(DIGIT_MAP[quotient]);
     79e:	0280 0000 ffff 	andil #65535,%d0
     7a4:	1034 0800      	moveb %a4@(0000000000000000,%d0:l),%d0
     7a8:	4880           	extw %d0
     7aa:	3040           	moveaw %d0,%a0
     7ac:	2f08           	movel %a0,%sp@-
     7ae:	4e93           	jsr %a3@
    for (int i = 6; i > 0; i--) {
     7b0:	558a           	subql #2,%a2
     7b2:	588f           	addql #4,%sp
     7b4:	b5fc 0000 0000 	cmpal #0,%a2	7b6: R_68K_32	.rodata
     7ba:	66d4           	bnes 790 <test_ram+0x632>
            mfp_uart_write(" KiB\r\n");
     7bc:	4879 0000 0000 	pea 0 <print_hex>	7be: R_68K_32	.rodata.str1.1+0x51
     7c2:	4e95           	jsr %a5@
     7c4:	588f           	addql #4,%sp
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     7c6:	5882           	addql #4,%d2
     7c8:	0c82 0020 0000 	cmpil #2097152,%d2
     7ce:	6600 fa50      	bnew 220 <test_ram+0xc2>
     7d2:	6000 fa6e      	braw 242 <test_ram+0xe4>
    mfp_uart_write("Test failure. addr: ");
     7d6:	4879 0000 0000 	pea 0 <print_hex>	7d8: R_68K_32	.rodata.str1.1+0x3
     7dc:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     7de:	4879 0000 0000 	pea 0 <print_hex>	7e0: R_68K_32	.rodata.str1.1
     7e4:	4e95           	jsr %a5@
     7e6:	508f           	addql #8,%sp
     7e8:	761c           	moveq #28,%d3
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     7ea:	2002           	movel %d2,%d0
     7ec:	e6a8           	lsrl %d3,%d0
     7ee:	720f           	moveq #15,%d1
     7f0:	c081           	andl %d1,%d0
     7f2:	1034 0800      	moveb %a4@(0000000000000000,%d0:l),%d0
     7f6:	4880           	extw %d0
     7f8:	3040           	moveaw %d0,%a0
     7fa:	2f08           	movel %a0,%sp@-
     7fc:	4e93           	jsr %a3@
    for (int i = 7; i >=0; i--) {
     7fe:	5983           	subql #4,%d3
     800:	588f           	addql #4,%sp
     802:	70fc           	moveq #-4,%d0
     804:	b083           	cmpl %d3,%d0
     806:	66e2           	bnes 7ea <test_ram+0x68c>
    mfp_uart_write(" test pattern: ");
     808:	4879 0000 0000 	pea 0 <print_hex>	80a: R_68K_32	.rodata.str1.1+0x18
     80e:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     810:	4879 0000 0000 	pea 0 <print_hex>	812: R_68K_32	.rodata.str1.1
     816:	4e95           	jsr %a5@
     818:	508f           	addql #8,%sp
     81a:	761c           	moveq #28,%d3
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     81c:	2002           	movel %d2,%d0
     81e:	e6a8           	lsrl %d3,%d0
     820:	720f           	moveq #15,%d1
     822:	c081           	andl %d1,%d0
     824:	1034 0800      	moveb %a4@(0000000000000000,%d0:l),%d0
     828:	4880           	extw %d0
     82a:	3040           	moveaw %d0,%a0
     82c:	2f08           	movel %a0,%sp@-
     82e:	4e93           	jsr %a3@
    for (int i = 7; i >=0; i--) {
     830:	5983           	subql #4,%d3
     832:	588f           	addql #4,%sp
     834:	70fc           	moveq #-4,%d0
     836:	b083           	cmpl %d3,%d0
     838:	66e2           	bnes 81c <test_ram+0x6be>
    mfp_uart_write(" got: ");
     83a:	4879 0000 0000 	pea 0 <print_hex>	83c: R_68K_32	.rodata.str1.1+0x28
     840:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     842:	4879 0000 0000 	pea 0 <print_hex>	844: R_68K_32	.rodata.str1.1
     848:	4e95           	jsr %a5@
     84a:	508f           	addql #8,%sp
     84c:	761c           	moveq #28,%d3
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     84e:	2004           	movel %d4,%d0
     850:	e6a8           	lsrl %d3,%d0
     852:	720f           	moveq #15,%d1
     854:	c081           	andl %d1,%d0
     856:	1034 0800      	moveb %a4@(0000000000000000,%d0:l),%d0
     85a:	4880           	extw %d0
     85c:	3040           	moveaw %d0,%a0
     85e:	2f08           	movel %a0,%sp@-
     860:	4e93           	jsr %a3@
    for (int i = 7; i >=0; i--) {
     862:	5983           	subql #4,%d3
     864:	588f           	addql #4,%sp
     866:	70fc           	moveq #-4,%d0
     868:	b083           	cmpl %d3,%d0
     86a:	66e2           	bnes 84e <test_ram+0x6f0>
    mfp_uart_write("\r\n");
     86c:	4879 0000 0000 	pea 0 <print_hex>	86e: R_68K_32	.rodata.str1.1+0x2f
     872:	4e95           	jsr %a5@
}
     874:	588f           	addql #4,%sp
        if ((addr & 0x3FFF) == 0) {
     876:	2002           	movel %d2,%d0
     878:	0280 0000 3fff 	andil #16383,%d0
     87e:	6600 f9b8      	bnew 238 <test_ram+0xda>
     882:	6000 fefa      	braw 77e <test_ram+0x620>

00000886 <rom_main>:

flatten void rom_main() {
     886:	48e7 3f3e      	moveml %d2-%d7/%a2-%fp,%sp@-
    mfp_init();
     88a:	4eb9 0000 0000 	jsr 0 <print_hex>	88c: R_68K_32	mfp_init
    mfp_init_uart(9600);
     890:	4878 2580      	pea 2580 <rom_main+0x1cfa>
     894:	4eb9 0000 0000 	jsr 0 <print_hex>	896: R_68K_32	mfp_init_uart
    mfp_uart_write("Retr68k ROM Pre-alpha (April 2021)\r\n");
     89a:	4879 0000 0000 	pea 0 <print_hex>	89c: R_68K_32	.rodata.str1.1+0x76
     8a0:	4bf9 0000 0000 	lea 0 <print_hex>,%a5	8a2: R_68K_32	mfp_uart_write
     8a6:	4e95           	jsr %a5@
    mfp_uart_write("Testing RAM\r\n");
     8a8:	4879 0000 0000 	pea 0 <print_hex>	8aa: R_68K_32	.rodata.str1.1+0x32
     8ae:	4e95           	jsr %a5@
    mfp_uart_write("Pattern Test: \r\n");
     8b0:	4879 0000 0000 	pea 0 <print_hex>	8b2: R_68K_32	.rodata.str1.1+0x40
     8b6:	4e95           	jsr %a5@
     8b8:	4fef 0010      	lea %sp@(16),%sp
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     8bc:	287c 0010 0000 	moveal #1048576,%a4
     8c2:	47f9 0000 0000 	lea 0 <print_hex>,%a3	8c4: R_68K_32	.rodata+0xc
     8c8:	45f9 0000 0000 	lea 0 <print_hex>,%a2	8ca: R_68K_32	mfp_uart_write_char
     8ce:	283c 0000 0000 	movel #0,%d4	8d0: R_68K_32	.rodata
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     8d4:	2c3c aaaa aaaa 	movel #-1431655766,%d6
     8da:	2a3c a5a5 a5a5 	movel #-1515870811,%d5
        TEST_RAM_PATTERN(0xAAAAAAAA);
     8e0:	28bc aaaa aaaa 	movel #-1431655766,%a4@
     8e6:	2e14           	movel %a4@,%d7
     8e8:	0c87 aaaa aaaa 	cmpil #-1431655766,%d7
     8ee:	6600 0512      	bnew e02 <rom_main+0x57c>
        TEST_RAM_PATTERN(0xA5A5A5A5);
     8f2:	28bc a5a5 a5a5 	movel #-1515870811,%a4@
     8f8:	2e14           	movel %a4@,%d7
     8fa:	0c87 a5a5 a5a5 	cmpil #-1515870811,%d7
     900:	6600 0370      	bnew c72 <rom_main+0x3ec>
        TEST_RAM_PATTERN(0x5A5A5A5A);
     904:	28bc 5a5a 5a5a 	movel #1515870810,%a4@
     90a:	2e14           	movel %a4@,%d7
     90c:	0c87 5a5a 5a5a 	cmpil #1515870810,%d7
     912:	6600 0422      	bnew d36 <rom_main+0x4b0>
        TEST_RAM_PATTERN(0x55555555);
     916:	28bc 5555 5555 	movel #1431655765,%a4@
     91c:	2e14           	movel %a4@,%d7
     91e:	0c87 5555 5555 	cmpil #1431655765,%d7
     924:	6600 0284      	bnew baa <rom_main+0x324>
        TEST_RAM_PATTERN(0xFFFFFFFF);
     928:	72ff           	moveq #-1,%d1
     92a:	2881           	movel %d1,%a4@
     92c:	2e14           	movel %a4@,%d7
     92e:	b287           	cmpl %d7,%d1
     930:	6600 01b6      	bnew ae8 <rom_main+0x262>
        TEST_RAM_PATTERN(0x00000000);
     934:	7200           	moveq #0,%d1
     936:	2881           	movel %d1,%a4@
     938:	2e14           	movel %a4@,%d7
     93a:	6600 058e      	bnew eca <rom_main+0x644>
        if ((addr & 0x3FFF) == 0) {
     93e:	200c           	movel %a4,%d0
     940:	0280 0000 3fff 	andil #16383,%d0
     946:	6700 014a      	beqw a92 <rom_main+0x20c>
        *RAM = addr;
     94a:	288c           	movel %a4,%a4@
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     94c:	588c           	addql #4,%a4
     94e:	b9fc 0020 0000 	cmpal #2097152,%a4
     954:	668a           	bnes 8e0 <rom_main+0x5a>
    mfp_uart_write("Address Test: \r\n");
     956:	4879 0000 0000 	pea 0 <print_hex>	958: R_68K_32	.rodata.str1.1+0x58
     95c:	4e95           	jsr %a5@
     95e:	588f           	addql #4,%sp
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     960:	7410           	moveq #16,%d2
     962:	4842           	swap %d2
        TEST_RAM_PATTERN(addr);
     964:	2042           	moveal %d2,%a0
     966:	2082           	movel %d2,%a0@
     968:	2a10           	movel %a0@,%d5
     96a:	b485           	cmpl %d5,%d2
     96c:	6600 064e      	bnew fbc <rom_main+0x736>
        if ((addr & 0x3FFF) == 0) {
     970:	2002           	movel %d2,%d0
     972:	0280 0000 3fff 	andil #16383,%d0
     978:	6700 05ee      	beqw f68 <rom_main+0x6e2>
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     97c:	5882           	addql #4,%d2
     97e:	0c82 0020 0000 	cmpil #2097152,%d2
     984:	66de           	bnes 964 <rom_main+0xde>
        mfp_uart_write("RAM Passed\r\n");
     986:	4879 0000 0000 	pea 0 <print_hex>	988: R_68K_32	.rodata.str1.1+0x69
     98c:	4e95           	jsr %a5@
     98e:	588f           	addql #4,%sp
    test_ram();
    unsigned int count = 0;
     990:	7600           	moveq #0,%d3
    while(1) {
        DEBUG_REG = count;
     992:	3c3c 04d2      	movew #1234,%d6
        print_dec(1234);
        mfp_uart_write_char(' ');
     996:	3a3c 03f4      	movew #1012,%d5
        DEBUG_REG = count;
     99a:	13c3 00df 00b0 	moveb %d3,df00b0 <rom_main+0xdef82a>
    for (int i = 6; i > 0; i--) {
     9a0:	49f9 0000 0000 	lea 0 <print_hex>,%a4	9a2: R_68K_32	.rodata+0xc
        DEBUG_REG = count;
     9a6:	2c4c           	moveal %a4,%fp
     9a8:	3e06           	movew %d6,%d7
        num = num % divisor;
     9aa:	3007           	movew %d7,%d0
     9ac:	0280 0000 ffff 	andil #65535,%d0
     9b2:	80d6           	divuw %fp@,%d0
     9b4:	2e00           	movel %d0,%d7
     9b6:	4847           	swap %d7
        mfp_uart_write_char(DIGIT_MAP[quotient]);
     9b8:	0280 0000 ffff 	andil #65535,%d0
     9be:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     9c2:	4880           	extw %d0
     9c4:	3040           	moveaw %d0,%a0
     9c6:	2f08           	movel %a0,%sp@-
     9c8:	4e92           	jsr %a2@
    for (int i = 6; i > 0; i--) {
     9ca:	240e           	movel %fp,%d2
     9cc:	558e           	subql #2,%fp
     9ce:	588f           	addql #4,%sp
     9d0:	bdc4           	cmpal %d4,%fp
     9d2:	66d6           	bnes 9aa <rom_main+0x124>
        mfp_uart_write_char(' ');
     9d4:	4878 0020      	pea 20 <print_hex+0x20>
     9d8:	4e92           	jsr %a2@
     9da:	588f           	addql #4,%sp
     9dc:	4df9 0000 0000 	lea 0 <print_hex>,%fp	9de: R_68K_32	.rodata+0xc
     9e2:	3e05           	movew %d5,%d7
        num = num % divisor;
     9e4:	3007           	movew %d7,%d0
     9e6:	0280 0000 ffff 	andil #65535,%d0
     9ec:	80d6           	divuw %fp@,%d0
     9ee:	2e00           	movel %d0,%d7
     9f0:	4847           	swap %d7
        mfp_uart_write_char(DIGIT_MAP[quotient]);
     9f2:	0280 0000 ffff 	andil #65535,%d0
     9f8:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     9fc:	4880           	extw %d0
     9fe:	3040           	moveaw %d0,%a0
     a00:	2f08           	movel %a0,%sp@-
     a02:	4e92           	jsr %a2@
    for (int i = 6; i > 0; i--) {
     a04:	200e           	movel %fp,%d0
     a06:	558e           	subql #2,%fp
     a08:	588f           	addql #4,%sp
     a0a:	b082           	cmpl %d2,%d0
     a0c:	66d6           	bnes 9e4 <rom_main+0x15e>
        print_dec(1012);
        mfp_uart_write_char(' ');
     a0e:	4878 0020      	pea 20 <print_hex+0x20>
     a12:	4e92           	jsr %a2@
     a14:	588f           	addql #4,%sp
     a16:	7e05           	moveq #5,%d7
        num = num % divisor;
     a18:	3007           	movew %d7,%d0
     a1a:	0280 0000 ffff 	andil #65535,%d0
     a20:	80d4           	divuw %a4@,%d0
     a22:	2e00           	movel %d0,%d7
     a24:	4847           	swap %d7
        mfp_uart_write_char(DIGIT_MAP[quotient]);
     a26:	0280 0000 ffff 	andil #65535,%d0
     a2c:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     a30:	4880           	extw %d0
     a32:	3040           	moveaw %d0,%a0
     a34:	2f08           	movel %a0,%sp@-
     a36:	4e92           	jsr %a2@
    for (int i = 6; i > 0; i--) {
     a38:	200c           	movel %a4,%d0
     a3a:	558c           	subql #2,%a4
     a3c:	588f           	addql #4,%sp
     a3e:	b082           	cmpl %d2,%d0
     a40:	66d6           	bnes a18 <rom_main+0x192>
        print_dec(5);
        mfp_uart_write_char(' ');
     a42:	4878 0020      	pea 20 <print_hex+0x20>
     a46:	4e92           	jsr %a2@
    mfp_uart_write("0x");
     a48:	4879 0000 0000 	pea 0 <print_hex>	a4a: R_68K_32	.rodata.str1.1
     a4e:	4e95           	jsr %a5@
     a50:	508f           	addql #8,%sp
     a52:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     a54:	2003           	movel %d3,%d0
     a56:	e4a8           	lsrl %d2,%d0
     a58:	720f           	moveq #15,%d1
     a5a:	c081           	andl %d1,%d0
     a5c:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     a60:	4880           	extw %d0
     a62:	3040           	moveaw %d0,%a0
     a64:	2f08           	movel %a0,%sp@-
     a66:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     a68:	5982           	subql #4,%d2
     a6a:	588f           	addql #4,%sp
     a6c:	70fc           	moveq #-4,%d0
     a6e:	b082           	cmpl %d2,%d0
     a70:	66e2           	bnes a54 <rom_main+0x1ce>

        print_hex(count);
        mfp_uart_write(" Hello World!\r\n");
     a72:	4879 0000 0000 	pea 0 <print_hex>	a74: R_68K_32	.rodata.str1.1+0x9b
     a78:	4e95           	jsr %a5@
        count++;
     a7a:	5283           	addql #1,%d3
        DEBUG_REG = count;
     a7c:	588f           	addql #4,%sp
     a7e:	13c3 00df 00b0 	moveb %d3,df00b0 <rom_main+0xdef82a>
    for (int i = 6; i > 0; i--) {
     a84:	49f9 0000 0000 	lea 0 <print_hex>,%a4	a86: R_68K_32	.rodata+0xc
        DEBUG_REG = count;
     a8a:	2c4c           	moveal %a4,%fp
     a8c:	3e06           	movew %d6,%d7
     a8e:	6000 ff1a      	braw 9aa <rom_main+0x124>
            print_dec((addr - 0x100000) >> 10);
     a92:	240c           	movel %a4,%d2
     a94:	0682 fff0 0000 	addil #-1048576,%d2
     a9a:	720a           	moveq #10,%d1
     a9c:	e2a2           	asrl %d1,%d2
    for (int i = 6; i > 0; i--) {
     a9e:	4df9 0000 0000 	lea 0 <print_hex>,%fp	aa0: R_68K_32	.rodata+0xc
        num = num % divisor;
     aa4:	3002           	movew %d2,%d0
     aa6:	0280 0000 ffff 	andil #65535,%d0
     aac:	80d6           	divuw %fp@,%d0
     aae:	2400           	movel %d0,%d2
     ab0:	4842           	swap %d2
        mfp_uart_write_char(DIGIT_MAP[quotient]);
     ab2:	0280 0000 ffff 	andil #65535,%d0
     ab8:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     abc:	4880           	extw %d0
     abe:	3040           	moveaw %d0,%a0
     ac0:	2f08           	movel %a0,%sp@-
     ac2:	4e92           	jsr %a2@
    for (int i = 6; i > 0; i--) {
     ac4:	558e           	subql #2,%fp
     ac6:	588f           	addql #4,%sp
     ac8:	bdc4           	cmpal %d4,%fp
     aca:	66d8           	bnes aa4 <rom_main+0x21e>
            mfp_uart_write(" KiB\r\n");
     acc:	4879 0000 0000 	pea 0 <print_hex>	ace: R_68K_32	.rodata.str1.1+0x51
     ad2:	4e95           	jsr %a5@
     ad4:	588f           	addql #4,%sp
        *RAM = addr;
     ad6:	288c           	movel %a4,%a4@
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     ad8:	588c           	addql #4,%a4
     ada:	b9fc 0020 0000 	cmpal #2097152,%a4
     ae0:	6600 fdfe      	bnew 8e0 <rom_main+0x5a>
     ae4:	6000 fe70      	braw 956 <rom_main+0xd0>
    mfp_uart_write("Test failure. addr: ");
     ae8:	4879 0000 0000 	pea 0 <print_hex>	aea: R_68K_32	.rodata.str1.1+0x3
     aee:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     af0:	4879 0000 0000 	pea 0 <print_hex>	af2: R_68K_32	.rodata.str1.1
     af6:	4e95           	jsr %a5@
     af8:	508f           	addql #8,%sp
     afa:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     afc:	200c           	movel %a4,%d0
     afe:	e4a8           	lsrl %d2,%d0
     b00:	720f           	moveq #15,%d1
     b02:	c081           	andl %d1,%d0
     b04:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     b08:	4880           	extw %d0
     b0a:	3040           	moveaw %d0,%a0
     b0c:	2f08           	movel %a0,%sp@-
     b0e:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     b10:	5982           	subql #4,%d2
     b12:	588f           	addql #4,%sp
     b14:	70fc           	moveq #-4,%d0
     b16:	b082           	cmpl %d2,%d0
     b18:	66e2           	bnes afc <rom_main+0x276>
    mfp_uart_write(" test pattern: ");
     b1a:	4879 0000 0000 	pea 0 <print_hex>	b1c: R_68K_32	.rodata.str1.1+0x18
     b20:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     b22:	4879 0000 0000 	pea 0 <print_hex>	b24: R_68K_32	.rodata.str1.1
     b28:	4e95           	jsr %a5@
     b2a:	508f           	addql #8,%sp
     b2c:	7618           	moveq #24,%d3
     b2e:	7046           	moveq #70,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     b30:	74ff           	moveq #-1,%d2
     b32:	4880           	extw %d0
     b34:	3040           	moveaw %d0,%a0
     b36:	2f08           	movel %a0,%sp@-
     b38:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     b3a:	588f           	addql #4,%sp
     b3c:	70fc           	moveq #-4,%d0
     b3e:	b083           	cmpl %d3,%d0
     b40:	671e           	beqs b60 <rom_main+0x2da>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     b42:	2002           	movel %d2,%d0
     b44:	e6a8           	lsrl %d3,%d0
     b46:	720f           	moveq #15,%d1
     b48:	c081           	andl %d1,%d0
     b4a:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     b4e:	5983           	subql #4,%d3
     b50:	4880           	extw %d0
     b52:	3040           	moveaw %d0,%a0
     b54:	2f08           	movel %a0,%sp@-
     b56:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     b58:	588f           	addql #4,%sp
     b5a:	70fc           	moveq #-4,%d0
     b5c:	b083           	cmpl %d3,%d0
     b5e:	66e2           	bnes b42 <rom_main+0x2bc>
    mfp_uart_write(" got: ");
     b60:	4879 0000 0000 	pea 0 <print_hex>	b62: R_68K_32	.rodata.str1.1+0x28
     b66:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     b68:	4879 0000 0000 	pea 0 <print_hex>	b6a: R_68K_32	.rodata.str1.1
     b6e:	4e95           	jsr %a5@
     b70:	508f           	addql #8,%sp
     b72:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     b74:	2007           	movel %d7,%d0
     b76:	e4a8           	lsrl %d2,%d0
     b78:	720f           	moveq #15,%d1
     b7a:	c081           	andl %d1,%d0
     b7c:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     b80:	4880           	extw %d0
     b82:	3040           	moveaw %d0,%a0
     b84:	2f08           	movel %a0,%sp@-
     b86:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     b88:	5982           	subql #4,%d2
     b8a:	588f           	addql #4,%sp
     b8c:	70fc           	moveq #-4,%d0
     b8e:	b082           	cmpl %d2,%d0
     b90:	66e2           	bnes b74 <rom_main+0x2ee>
    mfp_uart_write("\r\n");
     b92:	4879 0000 0000 	pea 0 <print_hex>	b94: R_68K_32	.rodata.str1.1+0x2f
     b98:	4e95           	jsr %a5@
}
     b9a:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0x00000000);
     b9c:	7200           	moveq #0,%d1
     b9e:	2881           	movel %d1,%a4@
     ba0:	2e14           	movel %a4@,%d7
     ba2:	6700 fd9a      	beqw 93e <rom_main+0xb8>
     ba6:	6000 0322      	braw eca <rom_main+0x644>
    mfp_uart_write("Test failure. addr: ");
     baa:	4879 0000 0000 	pea 0 <print_hex>	bac: R_68K_32	.rodata.str1.1+0x3
     bb0:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     bb2:	4879 0000 0000 	pea 0 <print_hex>	bb4: R_68K_32	.rodata.str1.1
     bb8:	4e95           	jsr %a5@
     bba:	508f           	addql #8,%sp
     bbc:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     bbe:	200c           	movel %a4,%d0
     bc0:	e4a8           	lsrl %d2,%d0
     bc2:	720f           	moveq #15,%d1
     bc4:	c081           	andl %d1,%d0
     bc6:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     bca:	4880           	extw %d0
     bcc:	3040           	moveaw %d0,%a0
     bce:	2f08           	movel %a0,%sp@-
     bd0:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     bd2:	5982           	subql #4,%d2
     bd4:	588f           	addql #4,%sp
     bd6:	70fc           	moveq #-4,%d0
     bd8:	b082           	cmpl %d2,%d0
     bda:	66e2           	bnes bbe <rom_main+0x338>
    mfp_uart_write(" test pattern: ");
     bdc:	4879 0000 0000 	pea 0 <print_hex>	bde: R_68K_32	.rodata.str1.1+0x18
     be2:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     be4:	4879 0000 0000 	pea 0 <print_hex>	be6: R_68K_32	.rodata.str1.1
     bea:	4e95           	jsr %a5@
     bec:	508f           	addql #8,%sp
     bee:	7618           	moveq #24,%d3
     bf0:	7035           	moveq #53,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     bf2:	243c 5555 5555 	movel #1431655765,%d2
     bf8:	4880           	extw %d0
     bfa:	3040           	moveaw %d0,%a0
     bfc:	2f08           	movel %a0,%sp@-
     bfe:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     c00:	588f           	addql #4,%sp
     c02:	70fc           	moveq #-4,%d0
     c04:	b083           	cmpl %d3,%d0
     c06:	671e           	beqs c26 <rom_main+0x3a0>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     c08:	2002           	movel %d2,%d0
     c0a:	e6a8           	lsrl %d3,%d0
     c0c:	720f           	moveq #15,%d1
     c0e:	c081           	andl %d1,%d0
     c10:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     c14:	5983           	subql #4,%d3
     c16:	4880           	extw %d0
     c18:	3040           	moveaw %d0,%a0
     c1a:	2f08           	movel %a0,%sp@-
     c1c:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     c1e:	588f           	addql #4,%sp
     c20:	70fc           	moveq #-4,%d0
     c22:	b083           	cmpl %d3,%d0
     c24:	66e2           	bnes c08 <rom_main+0x382>
    mfp_uart_write(" got: ");
     c26:	4879 0000 0000 	pea 0 <print_hex>	c28: R_68K_32	.rodata.str1.1+0x28
     c2c:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     c2e:	4879 0000 0000 	pea 0 <print_hex>	c30: R_68K_32	.rodata.str1.1
     c34:	4e95           	jsr %a5@
     c36:	508f           	addql #8,%sp
     c38:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     c3a:	2007           	movel %d7,%d0
     c3c:	e4a8           	lsrl %d2,%d0
     c3e:	720f           	moveq #15,%d1
     c40:	c081           	andl %d1,%d0
     c42:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     c46:	4880           	extw %d0
     c48:	3040           	moveaw %d0,%a0
     c4a:	2f08           	movel %a0,%sp@-
     c4c:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     c4e:	5982           	subql #4,%d2
     c50:	588f           	addql #4,%sp
     c52:	70fc           	moveq #-4,%d0
     c54:	b082           	cmpl %d2,%d0
     c56:	66e2           	bnes c3a <rom_main+0x3b4>
    mfp_uart_write("\r\n");
     c58:	4879 0000 0000 	pea 0 <print_hex>	c5a: R_68K_32	.rodata.str1.1+0x2f
     c5e:	4e95           	jsr %a5@
}
     c60:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0xFFFFFFFF);
     c62:	72ff           	moveq #-1,%d1
     c64:	2881           	movel %d1,%a4@
     c66:	2e14           	movel %a4@,%d7
     c68:	b287           	cmpl %d7,%d1
     c6a:	6700 fcc8      	beqw 934 <rom_main+0xae>
     c6e:	6000 fe78      	braw ae8 <rom_main+0x262>
    mfp_uart_write("Test failure. addr: ");
     c72:	4879 0000 0000 	pea 0 <print_hex>	c74: R_68K_32	.rodata.str1.1+0x3
     c78:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     c7a:	4879 0000 0000 	pea 0 <print_hex>	c7c: R_68K_32	.rodata.str1.1
     c80:	4e95           	jsr %a5@
     c82:	508f           	addql #8,%sp
     c84:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     c86:	200c           	movel %a4,%d0
     c88:	e4a8           	lsrl %d2,%d0
     c8a:	720f           	moveq #15,%d1
     c8c:	c081           	andl %d1,%d0
     c8e:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     c92:	4880           	extw %d0
     c94:	3040           	moveaw %d0,%a0
     c96:	2f08           	movel %a0,%sp@-
     c98:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     c9a:	5982           	subql #4,%d2
     c9c:	588f           	addql #4,%sp
     c9e:	70fc           	moveq #-4,%d0
     ca0:	b082           	cmpl %d2,%d0
     ca2:	66e2           	bnes c86 <rom_main+0x400>
    mfp_uart_write(" test pattern: ");
     ca4:	4879 0000 0000 	pea 0 <print_hex>	ca6: R_68K_32	.rodata.str1.1+0x18
     caa:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     cac:	4879 0000 0000 	pea 0 <print_hex>	cae: R_68K_32	.rodata.str1.1
     cb2:	4e95           	jsr %a5@
     cb4:	508f           	addql #8,%sp
     cb6:	7418           	moveq #24,%d2
     cb8:	7041           	moveq #65,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     cba:	4880           	extw %d0
     cbc:	3040           	moveaw %d0,%a0
     cbe:	2f08           	movel %a0,%sp@-
     cc0:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     cc2:	588f           	addql #4,%sp
     cc4:	70fc           	moveq #-4,%d0
     cc6:	b082           	cmpl %d2,%d0
     cc8:	671e           	beqs ce8 <rom_main+0x462>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     cca:	2005           	movel %d5,%d0
     ccc:	e4a8           	lsrl %d2,%d0
     cce:	720f           	moveq #15,%d1
     cd0:	c081           	andl %d1,%d0
     cd2:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     cd6:	5982           	subql #4,%d2
     cd8:	4880           	extw %d0
     cda:	3040           	moveaw %d0,%a0
     cdc:	2f08           	movel %a0,%sp@-
     cde:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     ce0:	588f           	addql #4,%sp
     ce2:	70fc           	moveq #-4,%d0
     ce4:	b082           	cmpl %d2,%d0
     ce6:	66e2           	bnes cca <rom_main+0x444>
    mfp_uart_write(" got: ");
     ce8:	4879 0000 0000 	pea 0 <print_hex>	cea: R_68K_32	.rodata.str1.1+0x28
     cee:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     cf0:	4879 0000 0000 	pea 0 <print_hex>	cf2: R_68K_32	.rodata.str1.1
     cf6:	4e95           	jsr %a5@
     cf8:	508f           	addql #8,%sp
     cfa:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     cfc:	2007           	movel %d7,%d0
     cfe:	e4a8           	lsrl %d2,%d0
     d00:	720f           	moveq #15,%d1
     d02:	c081           	andl %d1,%d0
     d04:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     d08:	4880           	extw %d0
     d0a:	3040           	moveaw %d0,%a0
     d0c:	2f08           	movel %a0,%sp@-
     d0e:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     d10:	5982           	subql #4,%d2
     d12:	588f           	addql #4,%sp
     d14:	70fc           	moveq #-4,%d0
     d16:	b082           	cmpl %d2,%d0
     d18:	66e2           	bnes cfc <rom_main+0x476>
    mfp_uart_write("\r\n");
     d1a:	4879 0000 0000 	pea 0 <print_hex>	d1c: R_68K_32	.rodata.str1.1+0x2f
     d20:	4e95           	jsr %a5@
}
     d22:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0x5A5A5A5A);
     d24:	28bc 5a5a 5a5a 	movel #1515870810,%a4@
     d2a:	2e14           	movel %a4@,%d7
     d2c:	0c87 5a5a 5a5a 	cmpil #1515870810,%d7
     d32:	6700 fbe2      	beqw 916 <rom_main+0x90>
    mfp_uart_write("Test failure. addr: ");
     d36:	4879 0000 0000 	pea 0 <print_hex>	d38: R_68K_32	.rodata.str1.1+0x3
     d3c:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     d3e:	4879 0000 0000 	pea 0 <print_hex>	d40: R_68K_32	.rodata.str1.1
     d44:	4e95           	jsr %a5@
     d46:	508f           	addql #8,%sp
     d48:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     d4a:	200c           	movel %a4,%d0
     d4c:	e4a8           	lsrl %d2,%d0
     d4e:	720f           	moveq #15,%d1
     d50:	c081           	andl %d1,%d0
     d52:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     d56:	4880           	extw %d0
     d58:	3040           	moveaw %d0,%a0
     d5a:	2f08           	movel %a0,%sp@-
     d5c:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     d5e:	5982           	subql #4,%d2
     d60:	588f           	addql #4,%sp
     d62:	70fc           	moveq #-4,%d0
     d64:	b082           	cmpl %d2,%d0
     d66:	66e2           	bnes d4a <rom_main+0x4c4>
    mfp_uart_write(" test pattern: ");
     d68:	4879 0000 0000 	pea 0 <print_hex>	d6a: R_68K_32	.rodata.str1.1+0x18
     d6e:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     d70:	4879 0000 0000 	pea 0 <print_hex>	d72: R_68K_32	.rodata.str1.1
     d76:	4e95           	jsr %a5@
     d78:	508f           	addql #8,%sp
     d7a:	7418           	moveq #24,%d2
     d7c:	7035           	moveq #53,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     d7e:	4880           	extw %d0
     d80:	3040           	moveaw %d0,%a0
     d82:	2f08           	movel %a0,%sp@-
     d84:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     d86:	588f           	addql #4,%sp
     d88:	70fc           	moveq #-4,%d0
     d8a:	b082           	cmpl %d2,%d0
     d8c:	6722           	beqs db0 <rom_main+0x52a>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     d8e:	203c 5a5a 5a5a 	movel #1515870810,%d0
     d94:	e4a8           	lsrl %d2,%d0
     d96:	720f           	moveq #15,%d1
     d98:	c081           	andl %d1,%d0
     d9a:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     d9e:	5982           	subql #4,%d2
     da0:	4880           	extw %d0
     da2:	3040           	moveaw %d0,%a0
     da4:	2f08           	movel %a0,%sp@-
     da6:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     da8:	588f           	addql #4,%sp
     daa:	70fc           	moveq #-4,%d0
     dac:	b082           	cmpl %d2,%d0
     dae:	66de           	bnes d8e <rom_main+0x508>
    mfp_uart_write(" got: ");
     db0:	4879 0000 0000 	pea 0 <print_hex>	db2: R_68K_32	.rodata.str1.1+0x28
     db6:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     db8:	4879 0000 0000 	pea 0 <print_hex>	dba: R_68K_32	.rodata.str1.1
     dbe:	4e95           	jsr %a5@
     dc0:	508f           	addql #8,%sp
     dc2:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     dc4:	2007           	movel %d7,%d0
     dc6:	e4a8           	lsrl %d2,%d0
     dc8:	720f           	moveq #15,%d1
     dca:	c081           	andl %d1,%d0
     dcc:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     dd0:	4880           	extw %d0
     dd2:	3040           	moveaw %d0,%a0
     dd4:	2f08           	movel %a0,%sp@-
     dd6:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     dd8:	5982           	subql #4,%d2
     dda:	588f           	addql #4,%sp
     ddc:	70fc           	moveq #-4,%d0
     dde:	b082           	cmpl %d2,%d0
     de0:	66e2           	bnes dc4 <rom_main+0x53e>
    mfp_uart_write("\r\n");
     de2:	4879 0000 0000 	pea 0 <print_hex>	de4: R_68K_32	.rodata.str1.1+0x2f
     de8:	4e95           	jsr %a5@
}
     dea:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0x55555555);
     dec:	28bc 5555 5555 	movel #1431655765,%a4@
     df2:	2e14           	movel %a4@,%d7
     df4:	0c87 5555 5555 	cmpil #1431655765,%d7
     dfa:	6700 fb2c      	beqw 928 <rom_main+0xa2>
     dfe:	6000 fdaa      	braw baa <rom_main+0x324>
    mfp_uart_write("Test failure. addr: ");
     e02:	4879 0000 0000 	pea 0 <print_hex>	e04: R_68K_32	.rodata.str1.1+0x3
     e08:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     e0a:	4879 0000 0000 	pea 0 <print_hex>	e0c: R_68K_32	.rodata.str1.1
     e10:	4e95           	jsr %a5@
     e12:	508f           	addql #8,%sp
     e14:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     e16:	200c           	movel %a4,%d0
     e18:	e4a8           	lsrl %d2,%d0
     e1a:	720f           	moveq #15,%d1
     e1c:	c081           	andl %d1,%d0
     e1e:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     e22:	4880           	extw %d0
     e24:	3040           	moveaw %d0,%a0
     e26:	2f08           	movel %a0,%sp@-
     e28:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     e2a:	5982           	subql #4,%d2
     e2c:	588f           	addql #4,%sp
     e2e:	70fc           	moveq #-4,%d0
     e30:	b082           	cmpl %d2,%d0
     e32:	66e2           	bnes e16 <rom_main+0x590>
    mfp_uart_write(" test pattern: ");
     e34:	4879 0000 0000 	pea 0 <print_hex>	e36: R_68K_32	.rodata.str1.1+0x18
     e3a:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     e3c:	4879 0000 0000 	pea 0 <print_hex>	e3e: R_68K_32	.rodata.str1.1
     e42:	4e95           	jsr %a5@
     e44:	508f           	addql #8,%sp
     e46:	7418           	moveq #24,%d2
     e48:	7041           	moveq #65,%d0
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     e4a:	4880           	extw %d0
     e4c:	3040           	moveaw %d0,%a0
     e4e:	2f08           	movel %a0,%sp@-
     e50:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     e52:	588f           	addql #4,%sp
     e54:	70fc           	moveq #-4,%d0
     e56:	b082           	cmpl %d2,%d0
     e58:	671e           	beqs e78 <rom_main+0x5f2>
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     e5a:	2006           	movel %d6,%d0
     e5c:	e4a8           	lsrl %d2,%d0
     e5e:	720f           	moveq #15,%d1
     e60:	c081           	andl %d1,%d0
     e62:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     e66:	5982           	subql #4,%d2
     e68:	4880           	extw %d0
     e6a:	3040           	moveaw %d0,%a0
     e6c:	2f08           	movel %a0,%sp@-
     e6e:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     e70:	588f           	addql #4,%sp
     e72:	70fc           	moveq #-4,%d0
     e74:	b082           	cmpl %d2,%d0
     e76:	66e2           	bnes e5a <rom_main+0x5d4>
    mfp_uart_write(" got: ");
     e78:	4879 0000 0000 	pea 0 <print_hex>	e7a: R_68K_32	.rodata.str1.1+0x28
     e7e:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     e80:	4879 0000 0000 	pea 0 <print_hex>	e82: R_68K_32	.rodata.str1.1
     e86:	4e95           	jsr %a5@
     e88:	508f           	addql #8,%sp
     e8a:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     e8c:	2007           	movel %d7,%d0
     e8e:	e4a8           	lsrl %d2,%d0
     e90:	720f           	moveq #15,%d1
     e92:	c081           	andl %d1,%d0
     e94:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     e98:	4880           	extw %d0
     e9a:	3040           	moveaw %d0,%a0
     e9c:	2f08           	movel %a0,%sp@-
     e9e:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     ea0:	5982           	subql #4,%d2
     ea2:	588f           	addql #4,%sp
     ea4:	70fc           	moveq #-4,%d0
     ea6:	b082           	cmpl %d2,%d0
     ea8:	66e2           	bnes e8c <rom_main+0x606>
    mfp_uart_write("\r\n");
     eaa:	4879 0000 0000 	pea 0 <print_hex>	eac: R_68K_32	.rodata.str1.1+0x2f
     eb0:	4e95           	jsr %a5@
}
     eb2:	588f           	addql #4,%sp
        TEST_RAM_PATTERN(0xA5A5A5A5);
     eb4:	28bc a5a5 a5a5 	movel #-1515870811,%a4@
     eba:	2e14           	movel %a4@,%d7
     ebc:	0c87 a5a5 a5a5 	cmpil #-1515870811,%d7
     ec2:	6700 fa40      	beqw 904 <rom_main+0x7e>
     ec6:	6000 fdaa      	braw c72 <rom_main+0x3ec>
    mfp_uart_write("Test failure. addr: ");
     eca:	4879 0000 0000 	pea 0 <print_hex>	ecc: R_68K_32	.rodata.str1.1+0x3
     ed0:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     ed2:	4879 0000 0000 	pea 0 <print_hex>	ed4: R_68K_32	.rodata.str1.1
     ed8:	4e95           	jsr %a5@
     eda:	508f           	addql #8,%sp
     edc:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     ede:	200c           	movel %a4,%d0
     ee0:	e4a8           	lsrl %d2,%d0
     ee2:	720f           	moveq #15,%d1
     ee4:	c081           	andl %d1,%d0
     ee6:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     eea:	4880           	extw %d0
     eec:	3040           	moveaw %d0,%a0
     eee:	2f08           	movel %a0,%sp@-
     ef0:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     ef2:	5982           	subql #4,%d2
     ef4:	588f           	addql #4,%sp
     ef6:	70fc           	moveq #-4,%d0
     ef8:	b082           	cmpl %d2,%d0
     efa:	66e2           	bnes ede <rom_main+0x658>
    mfp_uart_write(" test pattern: ");
     efc:	4879 0000 0000 	pea 0 <print_hex>	efe: R_68K_32	.rodata.str1.1+0x18
     f02:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     f04:	4879 0000 0000 	pea 0 <print_hex>	f06: R_68K_32	.rodata.str1.1
     f0a:	4e95           	jsr %a5@
     f0c:	508f           	addql #8,%sp
     f0e:	7408           	moveq #8,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     f10:	4878 0030      	pea 30 <print_hex+0x30>
     f14:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     f16:	5382           	subql #1,%d2
     f18:	588f           	addql #4,%sp
     f1a:	66f4           	bnes f10 <rom_main+0x68a>
    mfp_uart_write(" got: ");
     f1c:	4879 0000 0000 	pea 0 <print_hex>	f1e: R_68K_32	.rodata.str1.1+0x28
     f22:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     f24:	4879 0000 0000 	pea 0 <print_hex>	f26: R_68K_32	.rodata.str1.1
     f2a:	4e95           	jsr %a5@
     f2c:	508f           	addql #8,%sp
     f2e:	741c           	moveq #28,%d2
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     f30:	2007           	movel %d7,%d0
     f32:	e4a8           	lsrl %d2,%d0
     f34:	720f           	moveq #15,%d1
     f36:	c081           	andl %d1,%d0
     f38:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     f3c:	4880           	extw %d0
     f3e:	3040           	moveaw %d0,%a0
     f40:	2f08           	movel %a0,%sp@-
     f42:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     f44:	5982           	subql #4,%d2
     f46:	588f           	addql #4,%sp
     f48:	70fc           	moveq #-4,%d0
     f4a:	b082           	cmpl %d2,%d0
     f4c:	66e2           	bnes f30 <rom_main+0x6aa>
    mfp_uart_write("\r\n");
     f4e:	4879 0000 0000 	pea 0 <print_hex>	f50: R_68K_32	.rodata.str1.1+0x2f
     f54:	4e95           	jsr %a5@
}
     f56:	588f           	addql #4,%sp
        if ((addr & 0x3FFF) == 0) {
     f58:	200c           	movel %a4,%d0
     f5a:	0280 0000 3fff 	andil #16383,%d0
     f60:	6600 f9e8      	bnew 94a <rom_main+0xc4>
     f64:	6000 fb2c      	braw a92 <rom_main+0x20c>
            print_dec((addr - 0x100000) >> 10);
     f68:	2602           	movel %d2,%d3
     f6a:	0683 fff0 0000 	addil #-1048576,%d3
     f70:	720a           	moveq #10,%d1
     f72:	e2ab           	lsrl %d1,%d3
    for (int i = 6; i > 0; i--) {
     f74:	49f9 0000 0000 	lea 0 <print_hex>,%a4	f76: R_68K_32	.rodata+0xc
        num = num % divisor;
     f7a:	3003           	movew %d3,%d0
     f7c:	0280 0000 ffff 	andil #65535,%d0
     f82:	80d4           	divuw %a4@,%d0
     f84:	2600           	movel %d0,%d3
     f86:	4843           	swap %d3
        mfp_uart_write_char(DIGIT_MAP[quotient]);
     f88:	0280 0000 ffff 	andil #65535,%d0
     f8e:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     f92:	4880           	extw %d0
     f94:	3040           	moveaw %d0,%a0
     f96:	2f08           	movel %a0,%sp@-
     f98:	4e92           	jsr %a2@
    for (int i = 6; i > 0; i--) {
     f9a:	558c           	subql #2,%a4
     f9c:	588f           	addql #4,%sp
     f9e:	b9c4           	cmpal %d4,%a4
     fa0:	66d8           	bnes f7a <rom_main+0x6f4>
            mfp_uart_write(" KiB\r\n");
     fa2:	4879 0000 0000 	pea 0 <print_hex>	fa4: R_68K_32	.rodata.str1.1+0x51
     fa8:	4e95           	jsr %a5@
     faa:	588f           	addql #4,%sp
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
     fac:	5882           	addql #4,%d2
     fae:	0c82 0020 0000 	cmpil #2097152,%d2
     fb4:	6600 f9ae      	bnew 964 <rom_main+0xde>
     fb8:	6000 f9cc      	braw 986 <rom_main+0x100>
    mfp_uart_write("Test failure. addr: ");
     fbc:	4879 0000 0000 	pea 0 <print_hex>	fbe: R_68K_32	.rodata.str1.1+0x3
     fc2:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     fc4:	4879 0000 0000 	pea 0 <print_hex>	fc6: R_68K_32	.rodata.str1.1
     fca:	4e95           	jsr %a5@
     fcc:	508f           	addql #8,%sp
     fce:	761c           	moveq #28,%d3
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
     fd0:	2002           	movel %d2,%d0
     fd2:	e6a8           	lsrl %d3,%d0
     fd4:	720f           	moveq #15,%d1
     fd6:	c081           	andl %d1,%d0
     fd8:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
     fdc:	4880           	extw %d0
     fde:	3040           	moveaw %d0,%a0
     fe0:	2f08           	movel %a0,%sp@-
     fe2:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
     fe4:	5983           	subql #4,%d3
     fe6:	588f           	addql #4,%sp
     fe8:	70fc           	moveq #-4,%d0
     fea:	b083           	cmpl %d3,%d0
     fec:	66e2           	bnes fd0 <rom_main+0x74a>
    mfp_uart_write(" test pattern: ");
     fee:	4879 0000 0000 	pea 0 <print_hex>	ff0: R_68K_32	.rodata.str1.1+0x18
     ff4:	4e95           	jsr %a5@
    mfp_uart_write("0x");
     ff6:	4879 0000 0000 	pea 0 <print_hex>	ff8: R_68K_32	.rodata.str1.1
     ffc:	4e95           	jsr %a5@
     ffe:	508f           	addql #8,%sp
    1000:	761c           	moveq #28,%d3
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
    1002:	2002           	movel %d2,%d0
    1004:	e6a8           	lsrl %d3,%d0
    1006:	720f           	moveq #15,%d1
    1008:	c081           	andl %d1,%d0
    100a:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
    100e:	4880           	extw %d0
    1010:	3040           	moveaw %d0,%a0
    1012:	2f08           	movel %a0,%sp@-
    1014:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
    1016:	5983           	subql #4,%d3
    1018:	588f           	addql #4,%sp
    101a:	70fc           	moveq #-4,%d0
    101c:	b083           	cmpl %d3,%d0
    101e:	66e2           	bnes 1002 <rom_main+0x77c>
    mfp_uart_write(" got: ");
    1020:	4879 0000 0000 	pea 0 <print_hex>	1022: R_68K_32	.rodata.str1.1+0x28
    1026:	4e95           	jsr %a5@
    mfp_uart_write("0x");
    1028:	4879 0000 0000 	pea 0 <print_hex>	102a: R_68K_32	.rodata.str1.1
    102e:	4e95           	jsr %a5@
    1030:	508f           	addql #8,%sp
    1032:	761c           	moveq #28,%d3
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
    1034:	2005           	movel %d5,%d0
    1036:	e6a8           	lsrl %d3,%d0
    1038:	720f           	moveq #15,%d1
    103a:	c081           	andl %d1,%d0
    103c:	1033 0800      	moveb %a3@(0000000000000000,%d0:l),%d0
    1040:	4880           	extw %d0
    1042:	3040           	moveaw %d0,%a0
    1044:	2f08           	movel %a0,%sp@-
    1046:	4e92           	jsr %a2@
    for (int i = 7; i >=0; i--) {
    1048:	5983           	subql #4,%d3
    104a:	588f           	addql #4,%sp
    104c:	70fc           	moveq #-4,%d0
    104e:	b083           	cmpl %d3,%d0
    1050:	66e2           	bnes 1034 <rom_main+0x7ae>
    mfp_uart_write("\r\n");
    1052:	4879 0000 0000 	pea 0 <print_hex>	1054: R_68K_32	.rodata.str1.1+0x2f
    1058:	4e95           	jsr %a5@
}
    105a:	588f           	addql #4,%sp
        if ((addr & 0x3FFF) == 0) {
    105c:	2002           	movel %d2,%d0
    105e:	0280 0000 3fff 	andil #16383,%d0
    1064:	6600 f916      	bnew 97c <rom_main+0xf6>
    1068:	6000 fefe      	braw f68 <rom_main+0x6e2>
