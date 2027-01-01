/*
TEST_OUTPUT:
---
fail_compilation/guardedreturn.d(59): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(59):        guard does not restrict `x` to the range of `ubyte`
fail_compilation/guardedreturn.d(66): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(66):        guard does not restrict `x` to the range of `ubyte`
fail_compilation/guardedreturn.d(73): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(82): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(92): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(99): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(107): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(113): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(120): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(129): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(129):        guard does not restrict `x` to the range of `ubyte`
fail_compilation/guardedreturn.d(135): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(144): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(152): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(159): Error: return value `x` of type `uint` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(166): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(174): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(180): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(187): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(194): Error: return value `x()` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(201): Error: return value `x` of type `shared(int)` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(209): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(216): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(223): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(230): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(238): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(238):        guard does not restrict `x` to the range of `ubyte`
fail_compilation/guardedreturn.d(247): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(247):        guard does not restrict `x` to the range of `ubyte`
fail_compilation/guardedreturn.d(254): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(261): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(269): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(279): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(294): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(304): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(319): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(327): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(336): Error: cannot implicitly convert expression `x` of type `int` to `ubyte`
fail_compilation/guardedreturn.d(343): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(350): Error: template instance `guardedreturn.guardedAutoRef!int` error instantiating
fail_compilation/guardedreturn.d(359): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(369): Error: return value `v` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(385): Error: return value `v` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(393): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(403): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(414): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
fail_compilation/guardedreturn.d(429): Error: return value `x` of type `int` does not match return type `ubyte`, and cannot be implicitly converted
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

ubyte guardedTryCatchEliminated(int x)
{
    if (x >= 0 && x <= 255)
    {
        try
        {
            return x;
        }
        catch (Exception)
        {
        }
    }
    return 0;
}
