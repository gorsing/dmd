// PERMUTE_ARGS: -O -inline

int failures;

void check(bool ok)
{
    if (!ok)
        ++failures;
}

ubyte guardedByte(int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

byte guardedSigned(long x)
{
    if (x >= -128L && x <= 127L)
        return x;
    return 0;
}

ushort guardedUshort(uint x)
{
    if (x >= 0U && x <= 65535U)
        return x;
    return 0;
}

uint guardedUint(long x)
{
    if (x >= 0L && x <= 4294967295L)
        return x;
    return 0;
}

int guardedInt(ulong x)
{
    if (x <= 2147483647UL)
        return x;
    return 0;
}

ubyte guardedStrict(int x)
{
    if (x > -1 && x < 256)
        return x;
    return 0;
}

byte guardedElse(long x)
{
    if (x < -128 || x > 127)
        return 0;
    else
        return x;
}

ubyte guardedLoop(int x)
{
    for (;;)
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    }
}

ubyte guardedForeach(int[] a)
{
    foreach (int v; a)
        if (v >= 0 && v <= 255)
            return v;
    return 0;
}

ubyte guardedTryFinally(int x)
{
    try
    {
        if (x >= 0 && x <= 255)
            return x;
    }
    finally
    {
        x = 300;
    }
    return 0;
}

ubyte guardedScopeExit(int x)
{
    scope (exit)
        x = 300;
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

ubyte guardedTemplate(T)(T x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

int main()
{
    check(guardedByte(-1) == 0);
    check(guardedByte(0) == 0);
    check(guardedByte(127) == 127);
    check(guardedByte(255) == 255);
    check(guardedByte(256) == 0);

    check(guardedSigned(-129) == 0);
    check(guardedSigned(-128) == -128);
    check(guardedSigned(127) == 127);
    check(guardedSigned(128) == 0);

    check(guardedUshort(0) == 0);
    check(guardedUshort(65535) == 65535);
    check(guardedUshort(65536) == 0);

    check(guardedUint(-1) == 0);
    check(guardedUint(0) == 0);
    check(guardedUint(4294967295L) == 4294967295);
    check(guardedUint(4294967296L) == 0);

    check(guardedInt(0) == 0);
    check(guardedInt(2147483647UL) == 2147483647);
    check(guardedInt(2147483648UL) == 0);

    check(guardedStrict(-1) == 0);
    check(guardedStrict(0) == 0);
    check(guardedStrict(255) == 255);
    check(guardedStrict(256) == 0);

    check(guardedElse(-129) == 0);
    check(guardedElse(-128) == -128);
    check(guardedElse(127) == 127);
    check(guardedElse(128) == 0);

    check(guardedLoop(255) == 255);
    check(guardedLoop(256) == 0);

    int[3] values = [5, 256, 7];
    check(guardedForeach(values[]) == 5);
    check(guardedForeach(values[1 .. 2]) == 0);
    check(guardedForeach(values[1 .. $]) == 7);

    check(guardedTryFinally(200) == 200);
    check(guardedTryFinally(300) == 0);
    check(guardedScopeExit(200) == 200);

    check(guardedTemplate(200) == 200);
    check(guardedTemplate(200L) == 200);

    return failures != 0;
}
