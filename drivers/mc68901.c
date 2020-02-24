#include "mc68901.h"

#define bool _Bool
#define true 0x1
#define false 0x0
#define uint8_t unsigned char

// List of registers and their offsets aligned on 8 bits

#define GPDR  0x00 // General-Purpose I/O Register
#define AER   0x01 // Active Edge Register
#define DDR   0x02 // Data Direction Register
#define IERA  0x03 // Interrupt Enable Register A
#define IERB  0x04 // Interrupt Enable Register B
#define IPRA  0x05 // Interrupt Pending Register A
#define IPRB  0x06 // Interrupt Pending Register B
#define ISRA  0x07 // Interrupt In-Service Register A
#define ISRB  0x08 // Interrupt In-Service Register B
#define IMRA  0x09 // Interrupt Mask Register A
#define IMRB  0x0A // Interrupt Mask Register B
#define VR    0x0B // Vector Register
#define TACR  0x0C // Timer A Control Register
#define TBCR  0x0D // Timer B Control Register
#define TCDCR 0x0E // Timers C and D Control Register
#define TADR  0x0F // Timer A Data Register
#define TBDR  0x10 // Timer B Data Register
#define TCDR  0x11 // Timer C Data Register
#define TDDR  0x12 // Timer D Data Register
#define SCR   0x13 // Synchronous Character Register
#define UCR   0x14 // USART Control Register
#define RSR   0x15 // Receiver Status Register
#define TSR   0x16 // Transmitter Status Register
#define UDR   0x17 // USART Data Register

// On the 68000 it was common to align these to 16-bits and take the lower 
// order byte. so 1, 3, 5 etc instead of 0, 1, 2. This is configurable here
#define ALIGN_16
//#define ALIGN_8


// Peripheral base address
#define BASE_ADDR 0xDF0000

#define REG ((volatile uint8_t*)BASE_ADDR)

#define DEBUG_REG (((volatile uint8_t*)0xDF00B0)[0])

// Use to calculate baud rates
#define CLK_MHZ 4000000


static inline uint8_t read(uint8_t reg) {
#ifdef ALIGN_16 
    reg = reg * 2 + 1;
#endif
    return REG[reg];
}

static inline void write(uint8_t reg, uint8_t data) {
#ifdef ALIGN_16 
    reg = reg * 2 + 1;
#endif
    REG[reg] = data;
}

static bool transmit_ready() {
    uint8_t d =  read(TSR);
    //DEBUG_REG = d;
    return d & 0x80;
}

static void write_str(const char* str) {
    //Enable transmitter
    write(TSR, 0x1);
    while (*str != '\0') {
        while (!transmit_ready());
        write(UDR, *str);
        str++;
    }
    write(TSR, 0x0);
}

void mfp_test() {
    //Set vector to F0
    write(VR, 0xF0);
    //Enable usart related interrupts
    //write(IERA, 0x13);
    //write(IMRA, 0x13);
    // Set all inputs
    write(DDR,  0x00);
    // Set timers to 9600 (4MHz and 16 prescaler is ~26)
    write(TADR, 13);
    write(TBDR, 13);
    // 16 Prescaler
    write(TACR, 0x3);
    write(TBCR, 0x3);
    // Set 8, 1 stop bit, no parity, 1:1 clk
    write(UCR, 0x08);
    //COntinuously Write Hello World
    uint8_t count = 0;
    uint8_t count2 = 0;
    while (true) {
       write_str("Hello World!\r\n");
       count++;
       if (!count) {
         count2++;
         DEBUG_REG = count2;
       }
        
    }
}



