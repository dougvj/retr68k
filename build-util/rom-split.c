#include <stdio.h>
#include <stdlib.h>
int main(int argc, const char** argv) {
    if (argc != 4) {
        printf("Usage: rom-split <input> <output_high> <output_low>\n");
        exit(1);
    }
    const char* input = argv[1];
    const char* output_high = argv[2];
    const char* output_low = argv[3];
    FILE* fd_i = fopen(input, "rb");
    FILE* fd_o_high = fopen(output_high, "wb");
    FILE* fd_o_low = fopen(output_low, "wb");
    int c, b;

    for(c = 0, b = getc(fd_i); b != EOF; b = getc(fd_i), c++) {
#ifdef SPLIT_BIG_ENDIAN
        putc(b, c % 2 == 0 ? fd_o_high : fd_o_low);
#elif  SPLIT_LITTLE_ENDIAN
        putc(b, c % 2 == 0 ? fd_o_low : fd_o_high);
#else
#error SPLIT_BIG_ENDIAN or SPLIT_LITTLE_ENDIAN must be defined
#endif
    }
    if (c % 2 != 0) {
        fprintf(stderr, "Warning: ROM image is not even, this is unexpected\n");
    }
    fprintf(stderr, "Split ROM image '%s' of size %uK to '%s' and '%s' of size %uK\n", 
            input, c/1024, output_high, output_low, c/2/1024);
    fclose(fd_i);
    fclose(fd_o_high);
    fclose(fd_o_low);
}
