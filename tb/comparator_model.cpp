#include <svdpi.h>

extern "C" unsigned char c_compare_data(unsigned int inp1, unsigned int inp2, unsigned char valid) {
    if (!valid) return 0;
    return (inp1 == inp2) ? 1 : 0;
}
