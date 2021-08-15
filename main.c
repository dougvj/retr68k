char test1[] = "testing allocation of string";
const char test2[] = "testing const allocation of string";
char bss_test[255];
#include "drivers/mc68901.h"
#include "drivers/debug.h"
#include "config.h"


static const char DIGIT_MAP[] = {
    '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 
    'E', 'F'
};

#define GET_NIBBLE(num, which) ((num >> (which * 4)) & 0xF)

flatten void print_hex(unsigned int num) {
    mfp_uart_write("0x");
    for (int i = 7; i >=0; i--) {
        mfp_uart_write_char(DIGIT_MAP[GET_NIBBLE(num, i)]);
    }
}

static const unsigned short POW_OF_10[] = {
    0,1,10,100,1000,10000
};

flatten void print_dec(unsigned short num) {
    for (int i = 6; i > 0; i--) {
        unsigned short divisor = POW_OF_10[i];
        unsigned short quotient = num / divisor;
        num = num % divisor;
        mfp_uart_write_char(DIGIT_MAP[quotient]);
    }
}




flatten void test_fail(unsigned int ptr, unsigned int expected, unsigned int got) {
    mfp_uart_write("Test failure. addr: ");
    print_hex(ptr);
    mfp_uart_write(" test pattern: ");
    print_hex(expected);
    mfp_uart_write(" got: ");
    print_hex(got);
    mfp_uart_write("\r\n");
}

#define TEST_RAM_PATTERN(pattern) { \
    *RAM = pattern; \
    unsigned int got = *RAM;\
    if (got != pattern) {\
        test_fail((unsigned int)RAM, pattern, got);\
    }\
}

#define SHOW_TEST(amount) {\
}


flatten void test_ram() {
    mfp_uart_write("Testing RAM\r\n");
    volatile unsigned int* RAM = (unsigned int*)0x100000;
    int passed = 1;
    mfp_uart_write("Pattern Test: \r\n");
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
        TEST_RAM_PATTERN(0xAAAAAAAA);
        TEST_RAM_PATTERN(0xA5A5A5A5);
        TEST_RAM_PATTERN(0x5A5A5A5A);
        TEST_RAM_PATTERN(0x55555555);
        TEST_RAM_PATTERN(0xFFFFFFFF);
        TEST_RAM_PATTERN(0x00000000);
        int addr = (unsigned int)RAM;
        if ((addr & 0x3FFF) == 0) {
            print_dec((addr - 0x100000) >> 10);
            mfp_uart_write(" KiB\r\n");
        }
        *RAM = addr;
    }
    mfp_uart_write("Address Test: \r\n");
    for(RAM = (unsigned int*)0x100000; RAM < (unsigned int*)0x200000; RAM++) {
        unsigned int addr = (unsigned int)RAM;
        TEST_RAM_PATTERN(addr);
        if ((addr & 0x3FFF) == 0) {
            print_dec((addr - 0x100000) >> 10);
            mfp_uart_write(" KiB\r\n");
        }
    }
    if (passed) {
        mfp_uart_write("RAM Passed\r\n");
    } else {
        mfp_uart_write("RAM Failed\r\n");
    }
}

flatten void rom_main() {
    mfp_init();
    mfp_init_uart(9600);
    mfp_uart_write("Retr68k ROM Pre-alpha (April 2021)\r\n");
    test_ram();
    unsigned int count = 0;
    while(1) {
        DEBUG_REG = count;
        print_dec(1234);
        mfp_uart_write_char(' ');
        print_dec(1012);
        mfp_uart_write_char(' ');
        print_dec(5);
        mfp_uart_write_char(' ');

        print_hex(count);
        mfp_uart_write(" Hello World!\r\n");
        count++;
    }
}
