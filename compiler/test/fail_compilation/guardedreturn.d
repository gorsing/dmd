/*
TEST_OUTPUT:
---
fail_compilation/guardedreturn.d(22): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(29): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(36): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(45): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(55): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(62): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(70): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(76): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(83): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(92): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(98): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(107): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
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
