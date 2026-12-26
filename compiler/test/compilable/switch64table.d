/*
REQUIRED_ARGS(linux64): -O -fPIC -vasm
TEST_OUTPUT(linux64):
---
dispatch:
$r:.*sub +R[A-Z0-9]+,R[A-Z0-9]+.*ja +L.*jmp +[ER][A-Z0-9]+.*$
---
*/

// https://github.com/dlang/dmd/issues/24788
extern(C) int dispatch(ulong x)
{
    enum base = 0x1_0000_0005UL;
    switch (x)
    {
        static foreach (i; 0 .. 32)
            case base + i: return i + 1;
        default: return 0;
    }
}
