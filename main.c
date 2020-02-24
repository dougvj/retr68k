char test1[] = "testing allocation of string";
const char test2[] = "testing const allocation of string";
char bss_test[255];
#include "drivers/mc68901.h"

void rom_main() {
    mfp_test();
}
