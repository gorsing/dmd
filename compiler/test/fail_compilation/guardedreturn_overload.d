/*
TEST_OUTPUT:
---
fail_compilation/guardedreturn_overload.d(26): Error: `guardedreturn_overload.f` called with argument types `(int)` matches multiple overloads exactly:
fail_compilation/guardedreturn_overload.d(20):     `guardedreturn_overload.f!int.f(int x)`
and:
fail_compilation/guardedreturn_overload.d(21):     `guardedreturn_overload.f!int.f(int x)`
---
*/

enum supportsGuardedNarrowing = __traits(compiles, {
    ubyte checked(int x)
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    }
});

void f(T)(T x) if (supportsGuardedNarrowing && is(T == int)) {}
void f(T)(T x) if (is(T == int)) {}

// Guarded narrowing makes the first overload viable, so the call is ambiguous.
void test()
{
    f(0);
}
