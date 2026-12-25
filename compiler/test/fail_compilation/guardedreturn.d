/*
TEST_OUTPUT:
---
fail_compilation/guardedreturn.d(54): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(61): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(68): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(77): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(87): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(94): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(102): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(108): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(115): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(124): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(130): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(139): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(147): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(154): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(161): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(169): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(175): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(182): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(189): Error: return value `x()` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(196): Error: return value `x` of type `shared(int)` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(204): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(211): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(218): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(225): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(233): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(242): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(249): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(256): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(264): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(274): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(289): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(299): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(314): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(327): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(334): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(343): Error: cannot implicitly convert expression `x` of type `int` to `ubyte`
fail_compilation/guardedreturn.d(350): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(357): Error: template instance `guardedreturn.guardedAutoRef!int` error instantiating
fail_compilation/guardedreturn.d(366): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(376): Error: return value `v` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(392): Error: return value `v` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(400): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(410): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(421): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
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

ubyte guardedEquality(int x)
{
    if (x == 13)
        return x;
    return 0;
}

ubyte guardedExtraOperand(int x, int y)
{
    if (x >= 0 && x <= 255 && y > 0)
        return x;
    return 0;
}

ubyte guardedNotEqualOperand(int x)
{
    if (x >= 0 && x <= 255 && x != 256)
        return x;
    return 0;
}

ubyte guardedNestedIf(int x)
{
    if (x >= 0)
        if (x <= 255)
            return x;
    return 0;
}

ubyte guardedPartialElseIf(int x)
{
    if (x < 0)
        return 0;
    else if (x <= 255)
        return x;
    return 0;
}

ubyte guardedNotAnd(int x)
{
    if (!(x >= 0 && x <= 255))
        return x;
    return 0;
}

ubyte guardedAssert(int x)
{
    assert(x >= 0 && x <= 255);
    return x;
}

ubyte guardedEmptyStatement(int x)
{
    if (x >= 0 && x <= 255)
    {
        ;
        return x;
    }
    return 0;
}

ubyte guardedStaticForeach(int x)
{
    if (x >= 0 && x <= 255)
    {
        static foreach (i; 0 .. 1)
            return x;
    }
    return 0;
}

struct GuardedWithTarget
{
    int member;
}

ubyte guardedWith(int x, GuardedWithTarget s)
{
    if (x >= 0 && x <= 255)
    {
        with (s)
            return x;
    }
    return 0;
}

ubyte guardedTryFinally(int x)
{
    if (x >= 0 && x <= 255)
    {
        try
            return x;
        finally
        {
        }
    }
    return 0;
}

ubyte guardedScopeExit(int x)
{
    if (x >= 0 && x <= 255)
    {
        scope (exit)
        {
        }
        return x;
    }
    return 0;
}

enum GuardedLimit : int
{
    max = 255
}

ubyte guardedEnumBound(int x)
{
    if (x >= 0 && x <= GuardedLimit.max)
        return x;
    return 0;
}

ubyte guardedDcharBound(int x)
{
    if (x >= 0 && x <= '\U000000FF')
        return x;
    return 0;
}

ubyte guardedGlobalByte;

ref ubyte guardedRefReturn(ref int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return guardedGlobalByte;
}

ubyte guardedAutoRef(T)(auto ref T x)
{
    if (0 <= x && x <= 255)
        return x;
    return 0;
}

void guardedAutoRefCall()
{
    int x;
    guardedAutoRef(x);
}

ubyte guardedCapturedOuter(int input)
{
    int x = input;
    ubyte inner()
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    }
    return inner();
}

ubyte guardedForeachRef(int[] a)
{
    foreach (ref int v; a)
        if (v >= 0 && v <= 255)
            return v;
    return 0;
}

struct GuardedOpApply
{
    int opApply(int delegate(int) dg)
    {
        return dg(1);
    }
}

ubyte guardedOpApply(GuardedOpApply s)
{
    foreach (int v; s)
        if (v >= 0 && v <= 255)
            return v;
    return 0;
}

ubyte guardedLabel(int x)
{
    if (x >= 0 && x <= 255)
    {
        L: return x;
    }
    return 0;
}

ubyte guardedDeclaration(int x)
{
    if (x >= 0 && x <= 255)
    {
        int y = 0;
        return x;
    }
    return 0;
}

ubyte guardedTryCatchRetained(int x)
{
    if (x >= 0 && x <= 255)
    {
        try
        {
            return x;
        }
        catch (Error)
        {
        }
    }
    return 0;
}
