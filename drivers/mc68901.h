#ifndef MC68901_H
#define MC68901_H
#include "config.h"

void mfp_init();
void mfp_init_uart(int baud);
void mfp_uart_read(char* str, int num);
char mfp_uart_read_char();
void mfp_uart_write(const char* str);
void mfp_uart_write_char(const char chr);

#endif
