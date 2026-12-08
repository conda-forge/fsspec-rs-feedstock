#include <fsspec/fsspec.h>

int main(void) {
    return fsspec_abi_version() == FSSPEC_ABI_VERSION ? 0 : 1;
}
