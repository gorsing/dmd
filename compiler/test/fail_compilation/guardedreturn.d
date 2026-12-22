/*
TEST_OUTPUT:
---
fail_compilation/guardedreturn.d(31): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(38): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(45): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(54): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(64): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(71): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(79): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(85): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(92): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(101): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(107): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(116): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(124): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(131): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(138): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(146): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(152): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(159): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(166): Error: return value `x()` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(173): Error: return value `x` of type `shared(int)` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(181): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
---
*/

ubyte tooHigh(int x)
{
    if (x >= 0 && x <= 256)
        return x;
    return 0;
}

ubyte missingLowerBound(int x)
{
    if (x < 256)
        return x;
    return 0;
}

ubyte wrongVariable(int x, int y)
{
    if (x >= 0 && y <= 255)
        return x;
    return 0;
}

ubyte modified(int x)
{
    if (x >= 0 && x <= 255)
    {
        x = 256;
        return x;
    }
    return 0;
}

bool change(ref int x);

ubyte callInCondition(int x)
{
    if (x >= 0 && x <= 255 && change(x))
        return x;
    return 0;
}

ubyte disjunction(int x)
{
    if (x >= 0 || x <= 255)
        return x;
    return 0;
}

ubyte outsideGuard(int x)
{
    if (x >= 0 && x <= 255)
        return 0;
    return x;
}

ubyte wrongSignedness(uint x)
{
    if (cast(int) x < 256)
        return x;
    return 0;
}

ubyte aliased(ref int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

ubyte lowerUnderflow(int x)
{
    if (x < -1 || x > 255)
        return 0;
    else
        return x;
}

ubyte truncatedBound(uint x)
{
    if (cast(ubyte) x < 10)
        return x;
    return 0;
}

ubyte bypass(int x)
{
    goto L;
    if (x >= 0 && x <= 255)
    {
        L: return x;
    }
    return 0;
}

ubyte lossyChain(int x)
{
    if (x >= 0 && cast(long)cast(ubyte)x < 10L)
        return x;
    return 0;
}

ubyte signedChain(uint x)
{
    if (cast(long)cast(int)x < 256L)
        return x;
    return 0;
}

ubyte floatingChain(int x)
{
    if (x >= 0 && cast(long)cast(float)x < 10L)
        return x;
    return 0;
}

ubyte noLeak(int x)
{
    if (0 <= x && x <= 255)
        return x;
    return x;
}

ubyte partialGuard(int x, bool ok)
{
    if (ok && 0 <= x && x <= 255)
        return x;
    return 0;
}

ubyte guardedOut(out int x)
{
    if (0 <= x && x <= 255)
        return x;
    return 0;
}

ubyte guardedLazy(lazy int x)
{
    if (0 <= x && x <= 255)
        return x;
    return 0;
}

ubyte guardedShared(shared int x)
{
    if (0 <= x && x <= 255)
        return x;
    return 0;
}

ubyte guardedStatic()
{
    static int x;
    if (0 <= x && x <= 255)
        return x;
    return 0;
}
