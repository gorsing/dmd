// PERMUTE_ARGS: -O -inline

// Test value-range propagation.
// https://issues.dlang.org/show_bug.cgi?id=3147
// https://issues.dlang.org/show_bug.cgi?id=6000
// https://issues.dlang.org/show_bug.cgi?id=5225
// https://issues.dlang.org/show_bug.cgi?id=24855

void add()
{
    byte x, y;
    short a = x + y;
}

void leftShift()
{
    byte x, y;
    short z = x << 1;
}

void leftShiftFail()
{
    {
        ubyte x, y;
        ushort z;
        static assert(!__traits(compiles, z = x << y));
        // 1 << 31 surely overflows the range of 'ushort'.
    }
    {
        ulong a, b;
        int res;
        static assert(!__traits(compiles, res = a << (b % 65U)));
    }
}

void rightShiftFail()
{
    {
        short x;
        byte y, z;
        static assert(!__traits(compiles, z = x >> y));
        // [this passes in 2.053.]
    }
    {
        ulong a, b;
        int res;
        static assert(!__traits(compiles, res = a >> (b % 65U)));
    }
}

void rightShift()
{
    ushort x;
    ubyte y = x >> 16;
}

void unsignedRightShiftFail()
{
    int x;
    ubyte y;
    static assert(!__traits(compiles, y = x >>> 2));
    // [this passes in 2.053.]
}

void subtract()
{
    ubyte x, y;
    short z = x - y;
}

void multiply()
{
    byte x, y;
    short z = x * y;
}

void subMulFail()
{
    ubyte x, y;
    ubyte z;
    static assert(!__traits(compiles, z = x - y));
    static assert(!__traits(compiles, z = x * y));
    // [these pass in 2.053.]
}

void multiplyNeg1()
{
    byte b;
    b = -1 + (b * -1);
    static assert(!__traits(compiles, b = -1 + b * ulong.max));
}

void divide()
{
    short w;
    byte y = w / 300;
}

void divideFail()
{
    short w;
    byte y;
    static assert(!__traits(compiles, y = w / -1));
    static assert(!__traits(compiles, y = y / w));

    short z;
    static assert(!__traits(compiles, z = w / z + 1));
}

void plus1Fail()
{
    byte u, v;
    static assert(!__traits(compiles, v = u + 1));
    // [these pass in 2.053.]
}

void modulus()
{
    int x;
    byte u = x % 128;
}

void modulus_bug6000a()
{
    ulong t;
    uint u = t % 16;
}

void modulus_bug6000b()
{
    long n = 10520;
    ubyte b;
    static assert(!__traits(compiles, b = n % 10));
}

void modulus2()
{
    short s;
    byte b = byte.max;
    byte c = s % b;
}

void modulus3()
{
    int i;
    short s = short.max;
    short t = i % s;
}

void modulus4()
{
    uint i;
    ushort s;
    short t;
    static assert(!__traits(compiles, t = i % s));
}

void modulus5()
{
    short a;
    byte foo = (a - short.max - 1) % 127;
}

void modulusFail()
{
    int i;
    short s;
    byte b;
    static assert(!__traits(compiles, b = i % s));
    static assert(!__traits(compiles, b = i % 257));
    // [these pass in 2.053.]
}

void bitwise()
{
    ubyte a, b, c;
    uint d;
    c = a & b;
    c = a | b;
    c = a ^ b;
    c = d & 0xff;
    // [these pass in 2.053.]
}

void bitAnd()
{
    byte c;
    int d;
    c = (0x3ff_ffffU << (0&c)) & (0x4000_0000U << (0&c));
    // the result of the above is always 0 :).
}

void bitAndTest()
{
    {
        ushort a, b;
        byte res = ((a % 7) - 6) & ((b % 7) - 6);
    }
    {
        // rhs[-128..127] outside range of lhs[0..255]
        //   -> calls byte.implicitConvTo(ubyte) => MATCH.convert
        byte a, b;
        ubyte res;

        res = cast(byte)(a + 5) & b;
        res = cast(byte)(a - 5) & b;
        res = cast(byte)(a / 5) & b;
        res = cast(byte)(a * 5) & b;
        res = cast(byte)(a % 5) & b;
    }
}

void bitOrFail()
{
    {
        ubyte c;
        static assert(!__traits(compiles, c = c | 0x100));
        // [this passes in 2.053.]
    }
    {
        byte a, b;
        ubyte res;

        static assert(!__traits(compiles, res = (a + 5) | b)); // [-128..255]
        static assert(!__traits(compiles, res = (a - 5) | b)); // [-133..127]
        static assert(!__traits(compiles, res = (a / 5) | b)); // [-128..127]
        static assert(!__traits(compiles, res = (a * 5) | b)); // [-640..639]
        static assert(!__traits(compiles, res = (a % 5) | b)); // [-128..127]
    }
}

void bitAndOr()
{
    ubyte c;
    c = (c | 0x1000) & ~0x1000;
}

void bitOrTest()
{
    {
        // Tests condition for different signs between min & max
        // ((imin.negative ^ imax.negative) == 1 && (rhs.imin.negative ^ rhs.imax.negative) == 1
        ushort a, b;
        byte res = ((a % 127) - 126) | ((b % 6) - 5);
    }
    {
        // rhs[-128..127] outside range of lhs[0..255]
        //   -> calls byte.implicitConvTo(ubyte) => MATCH.convert
        byte a, b, c;
        ubyte res;

        res = cast(byte)(a + 5) | b;
        res = cast(byte)(a - 5) | b;
        res = cast(byte)(a / 5) | b;
        res = cast(byte)(a * 5) | b;
        res = cast(byte)(a % 5) | b;
    }
}

void bitAndFail()
{
    {
        int d;
        short s;
        byte c;
        static assert(!__traits(compiles, c = d & s));
        static assert(!__traits(compiles, c = d & 256));
        // [these pass in 2.053.]
    }
    {
        byte a, b;
        ubyte res;

        static assert(!__traits(compiles, res = (a + 5) & b)); // [-128..132]
        static assert(!__traits(compiles, res = (a - 5) & b)); // [-256..127]
        static assert(!__traits(compiles, res = (a / 5) & b)); // [-128..127]
        static assert(!__traits(compiles, res = (a * 5) & b)); // [-640..635]
        static assert(!__traits(compiles, res = (a % 5) & b)); // [-128..127]
    }
}

void bitXor()
{
    {
        ushort s;
        ubyte c;
        c = (0xffff << (s & 0)) ^ 0xff00;
    }
    {
        // rhs[-128..127] outside range of lhs[0..255]
        //   -> calls byte.implicitConvTo(ubyte) => MATCH.convert
        byte a, b, c;
        ubyte res;

        res = cast(byte)(a + 5) ^ b;
        res = cast(byte)(a - 5) ^ b;
        res = cast(byte)(a / 5) ^ b;
        res = cast(byte)(a * 5) ^ b;
        res = cast(byte)(a % 5) ^ b;
    }
}

void bitXorFail()
{
    {
        byte a, b;
        ubyte res;

        static assert(!__traits(compiles, res = (a + 5) ^ b)); // [-256..255]
        static assert(!__traits(compiles, res = (a - 5) ^ b)); // [-256..255]
        static assert(!__traits(compiles, res = (a / 5) ^ b)); // [-128..127]
        static assert(!__traits(compiles, res = (a * 5) ^ b)); // [-640..1023]
        static assert(!__traits(compiles, res = (a % 5) ^ b)); // [-128..127]
    }
}

void bitComplement()
{
    int i;
    ubyte b = ~(i | ~0xff);
}

void bitComplementFail()
{
    ubyte b;
    static assert(!__traits(compiles, b = ~(b | 1)));
    // [this passes in 2.053.]
}

void negation()
{
    int x;
    byte b = -(x & 0x7);
}

void negationFail()
{
    int x;
    byte b;
    static assert(!__traits(compiles, b = -(x & 255)));
    // [this passes in 2.053.]
}

short bug5225(short a) {
    return a>>1;
}

short bug1977_comment5(byte i) {
  byte t = 1;
  short o = t - i;
  return o;
}

void testDchar()
{
    dchar d;
    uint i;
    /+
    static assert(!__traits(compiles, d = i));
    static assert(!__traits(compiles, d = i & 0x1fffff));
    +/
    d = i % 0x110000;
}

void bug1977_comment11()
{
    uint a;
    byte b = a & 1;
    // [this passes in 2.053.]
}

void bug1977_comment20()
{
    long a;
    int b = a % 1000;
}

/******************************************/
// https://issues.dlang.org/show_bug.cgi?id=9617

void test9617()
{
    void f1(int) {}
    void f2(short) {}
    void f3(byte) {}

    // Why these calls are accepted?
    static assert(!__traits(compiles, f1(ulong.max)));
    static assert(!__traits(compiles, f2(ulong.max)));
    static assert(!__traits(compiles, f3(ulong.max)));

    // But, if argument is not constant value, compilation fails.
    ulong x;
    static assert(!__traits(compiles, f1(x)));  // is not callable using argument types (ulong)
    static assert(!__traits(compiles, f2(x)));  // is not callable using argument types (ulong)
    static assert(!__traits(compiles, f3(x)));  // is not callable using argument types (ulong)

    void f4(uint) {}
    void f5(ushort) {}
    void f6(ubyte) {}

    // If parameter type is unsigned, it is collectly rejected
    static assert(!__traits(compiles, f4(ulong.max)));  // is not callable using argument types (ulong)
    static assert(!__traits(compiles, f5(ulong.max)));  // is not callable using argument types (ulong)
    static assert(!__traits(compiles, f6(ulong.max)));  // is not callable using argument types (ulong)
}

//import std.typetuple;
template TypeTuple(T...) { alias TypeTuple = T; }
template staticIota(size_t end)
{
    static if (0 < end)
        alias staticIota = TypeTuple!(staticIota!(end - 1), end - 1);
    else
        alias staticIota = TypeTuple!();
}
void test9617a()
{
    alias Repr = TypeTuple!(
        byte,   "127",      // T and literal representation of T.max
        ubyte,  "255",
        short,  "32767",
        ushort, "65535",
        int,    "2147483647",
        uint,   "4294967295",
        long,   "9223372036854775807",
        ulong,  "18446744073709551615"  // "" or "L" -> "signed integral overflow"
    );
    alias Indices = staticIota!(Repr.length / 2);

    foreach (t; Indices)
    {
        alias T = Repr[t * 2];
        void func(T)(T) {}
        alias func!T f;

        foreach (r; Indices)
        {
            alias S = Repr[r * 2];
            S src = S.max;

            enum x = Repr[r * 2 + 1];
            foreach (repr; TypeTuple!(S.stringof~".max", x~"", x~"U", x~"L", x~"LU"))
            {
                static if (S.sizeof != T.sizeof)
                static if (is(typeof(mixin(repr)) R))
                {
                    // "Compilable" test should be equal, even if
                    // the given argument is either constant or runtime variable.
                    enum ct = __traits(compiles, f( mixin(repr) ));
                    enum rt = __traits(compiles, f( src ));

                    static assert(ct == rt);
                    //import std.string;
                    //enum msg = format("%6s.max to %-6s variable/constant = %d/%d, constant_repr = (%s) %s",
                    //                    S.stringof, T.stringof, rt, ct, R.stringof, repr);
                    //static if (ct != rt) pragma(msg, msg);
                }
            }
        }
    }
}

void test10018(ubyte value)
{
    const int c = value;
    ubyte b = c;
    static assert(!__traits(compiles, b = c - 1));
    static assert(!__traits(compiles, b = c + 1));
    immutable int i = value;
    b = i;
    static assert(!__traits(compiles, b = i - 1));
    static assert(!__traits(compiles, b = i + 1));
}

void test13001(bool unknown)
{
    foreach (const i; 0..unknown?2:3)
    {
        ubyte b = i;
        static assert(!__traits(compiles, b = i - 1));
        b = i + 253;
        static assert(!__traits(compiles, b = i + 254));
    }
}

void testForeachArrayIndex()
{
    int[3] arr;
    foreach (const i, x; arr)
    {
        ubyte b = i + 253;
        static assert(!__traits(compiles, b = i + 254));
    }
}

void test10310()
{
    int y;
    ubyte x = ((y & 252) ^ 2) + 1;
}

// https://issues.dlang.org/show_bug.cgi?id=15289
void test15289a()
{
    int [] arr = [1, 2, 3, 4];
    uint foo = 50 / arr.length;
}

void test15289b()
{
    int [] arr = [1, 2, 3, 4];
    uint foo = 50 % arr.length;
}

void testShiftRightOnNegative()
{
    int neg = -1;
    uint[] arr = [1, 2, 3];
    ubyte b;
    // Shift with negative value returns value in range [0, ulong.max]
    static assert(!__traits(compiles, b = arr.length >> neg));
    static assert(!__traits(compiles, b = arr.length << neg));
}

ubyte guardedByte(int x) @safe
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

byte guardedSigned(long x)
{
    if (-129L < x && 128L > x)
    {
        return x;
    }
    return 0;
}

ushort guardedUnsigned(ulong x)
{
    if (x >= 65536UL)
        return 0;
    else
        return x;
}

byte guardedElse(int x)
{
    if (x < -128 || x > 127)
        return 0;
    else
        return x;
}

ubyte guardedLocal(int input)
{
    immutable x = input;
    if (!(x < 0 || 256 <= x))
        return x;
    return 0;
}

static assert(guardedByte(-1) == 0 && guardedByte(255) == 255 && guardedByte(256) == 0);
static assert(guardedSigned(-128) == -128 && guardedSigned(128) == 0);
static assert(guardedUnsigned(65535) == 65535 && guardedUnsigned(65536) == 0);
static assert(guardedElse(-129) == 0 && guardedElse(127) == 127);
static assert(guardedLocal(254) == 254 && guardedLocal(256) == 0);

ubyte guardedPromotion(short x)
{
    if (0 <= x && x < 256)
        return x;
    return 0;
}

static assert(guardedPromotion(255) == 255 && guardedPromotion(-1) == 0);

ubyte guardedLongBound(short x)
{
    if (0 <= x && x < 256L)
        return x;
    return 0;
}

static assert(guardedLongBound(-1) == 0 && guardedLongBound(255) == 255 &&
              guardedLongBound(256) == 0);

ubyte guardedMultiple(int x, int y)
{
    if (0 <= x && x <= 127)
        return x;
    if (y < 128 || y > 255)
        return 0;
    else
        return y;
}

static assert(guardedMultiple(127, 256) == 127);
static assert(guardedMultiple(-1, 255) == 255);
static assert(guardedMultiple(-1, 256) == 0);

auto guardedInference(int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return ubyte(0);
}

static assert(is(typeof(guardedInference(0)) == int));

static if (__traits(compiles, {
    ubyte guardedTrait(int x)
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    }
}))
    enum guardedTraitCompiles = true;
else
    enum guardedTraitCompiles = false;

static assert(guardedTraitCompiles);

template GuardedConversion(S, T)
{
    alias C = typeof(S.init + S.init);
    enum C lower = S.min < 0 ? cast(C)T.min : cast(C)0;
    enum C upper = cast(C)T.max;

    T guardedConversion(S x)
    {
        if (x >= lower && x <= upper)
            return x;
        return 0;
    }
}

alias guardedShortToByte = GuardedConversion!(short, byte).guardedConversion;
alias guardedShortToUbyte = GuardedConversion!(short, ubyte).guardedConversion;
alias guardedUshortToByte = GuardedConversion!(ushort, byte).guardedConversion;
alias guardedUshortToUbyte = GuardedConversion!(ushort, ubyte).guardedConversion;
alias guardedIntToByte = GuardedConversion!(int, byte).guardedConversion;
alias guardedIntToUbyte = GuardedConversion!(int, ubyte).guardedConversion;
alias guardedIntToShort = GuardedConversion!(int, short).guardedConversion;
alias guardedIntToUshort = GuardedConversion!(int, ushort).guardedConversion;
alias guardedUintToByte = GuardedConversion!(uint, byte).guardedConversion;
alias guardedUintToUbyte = GuardedConversion!(uint, ubyte).guardedConversion;
alias guardedUintToShort = GuardedConversion!(uint, short).guardedConversion;
alias guardedUintToUshort = GuardedConversion!(uint, ushort).guardedConversion;
alias guardedLongToByte = GuardedConversion!(long, byte).guardedConversion;
alias guardedLongToUbyte = GuardedConversion!(long, ubyte).guardedConversion;
alias guardedLongToShort = GuardedConversion!(long, short).guardedConversion;
alias guardedLongToUshort = GuardedConversion!(long, ushort).guardedConversion;
alias guardedLongToInt = GuardedConversion!(long, int).guardedConversion;
alias guardedLongToUint = GuardedConversion!(long, uint).guardedConversion;
alias guardedUlongToByte = GuardedConversion!(ulong, byte).guardedConversion;
alias guardedUlongToUbyte = GuardedConversion!(ulong, ubyte).guardedConversion;
alias guardedUlongToShort = GuardedConversion!(ulong, short).guardedConversion;
alias guardedUlongToUshort = GuardedConversion!(ulong, ushort).guardedConversion;
alias guardedUlongToInt = GuardedConversion!(ulong, int).guardedConversion;
alias guardedUlongToUint = GuardedConversion!(ulong, uint).guardedConversion;

static assert(guardedIntToShort(-32768) == -32768 && guardedIntToShort(32767) == 32767 &&
              guardedIntToShort(32768) == 0);
static assert(guardedUlongToUint(4294967295UL) == 4294967295 &&
              guardedUlongToUint(4294967296UL) == 0);
static assert(guardedLongToInt(-2147483648L) == -2147483648 &&
              guardedLongToInt(2147483647L) == 2147483647 &&
              guardedLongToInt(2147483648L) == 0);
static assert(guardedLongToUint(4294967295L) == 4294967295 &&
              guardedLongToUint(-1) == 0);
static assert(guardedUintToShort(32767U) == 32767 && guardedUintToShort(32768U) == 0);
static assert(guardedUshortToByte(127) == 127 && guardedUshortToByte(128) == 0);

ubyte guardedStrict(int x)
{
    if (x > -1 && x < 256)
        return x;
    return 0;
}

byte guardedStrictSigned(long x)
{
    if (x > -129L && x < 128L)
        return x;
    return 0;
}

uint guardedStrictUint(ulong x)
{
    if (x < 4294967296UL)
        return x;
    return 0;
}

int guardedStrictInt(ulong x)
{
    if (x < 2147483648UL)
        return x;
    return 0;
}

static assert(guardedStrict(-1) == 0 && guardedStrict(0) == 0 &&
              guardedStrict(255) == 255 && guardedStrict(256) == 0);
static assert(guardedStrictSigned(-129) == 0 && guardedStrictSigned(-128) == -128 &&
              guardedStrictSigned(127) == 127 && guardedStrictSigned(128) == 0);
static assert(guardedStrictUint(4294967295UL) == 4294967295 &&
              guardedStrictUint(4294967296UL) == 0);
static assert(guardedStrictInt(2147483647UL) == 2147483647 &&
              guardedStrictInt(2147483648UL) == 0);

ubyte guardedConstParam(const int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

ubyte guardedImmutableParam(immutable int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

ubyte guardedInoutParam(inout int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

ubyte guardedInParam(in int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

const(ubyte) guardedConstTarget(int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

immutable(ubyte) guardedImmutableTarget(int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

shared(ubyte) guardedSharedTarget(int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

inout(ubyte) guardedInoutTarget(inout int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

ubyte guardedConstLocal(int input)
{
    const x = input;
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

auto ref ubyte guardedAutoRefReturn(int x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

ubyte guardedForeachArray(int[] a)
{
    foreach (int v; a)
        if (v >= 0 && v <= 255)
            return v;
    return 0;
}

static assert(guardedForeachArray([5, 256]) == 5);

ubyte guardedForeachRange()
{
    foreach (int v; 100 .. 110)
        if (v >= 0 && v <= 255)
            return v;
    return 0;
}

static assert(guardedForeachRange() == 100);

struct GuardedRange
{
    int[] data;

    int front() { return data[0]; }
    bool empty() { return data.length == 0; }
    void popFront() { data = data[1 .. $]; }
}

ubyte guardedForeachProtocol(GuardedRange r)
{
    foreach (int v; r)
        if (v >= 0 && v <= 255)
            return v;
    return 0;
}

ubyte guardedNested(int input)
{
    ubyte inner(int x)
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    }
    return inner(input);
}

static assert(guardedNested(255) == 255);

ubyte guardedTemplate(T)(T x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

static assert(guardedTemplate(200) == 200);
static assert(guardedTemplate(200L) == 200);

ubyte guardedAutoRefRvalue(T)(auto ref T x)
{
    if (x >= 0 && x <= 255)
        return x;
    return 0;
}

static assert(guardedAutoRefRvalue(200) == 200);

void guardedLambdas()
{
    auto fp = function ubyte(int x)
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    };
    auto dg = delegate ubyte(int x)
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    };
}

ubyte guardedBraces(int x)
{
    if (x >= 0 && x <= 255)
    {
        return x;
    }
    return 0;
}

ubyte guardedStaticIf(int x)
{
    if (x >= 0 && x <= 255)
    {
        static if (true)
            return x;
    }
    return 0;
}

ubyte guardedPragma(int x)
{
    if (x >= 0 && x <= 255)
    {
        pragma(inline, true);
        return x;
    }
    return 0;
}

ubyte guardedStaticAssert(int x)
{
    if (x >= 0 && x <= 255)
    {
        static assert(true);
        return x;
    }
    return 0;
}

enum GuardedLimit : int { max = 255 }
enum GuardedULimit : uint { max = 255 }

ubyte guardedEnumBound(int x)
{
    if (x >= 0 && x <= GuardedLimit.max)
        return x;
    return 0;
}

ubyte guardedUnsignedEnumBound(uint x)
{
    if (x <= GuardedULimit.max)
        return x;
    return 0;
}

static assert(guardedEnumBound(255) == 255 && guardedEnumBound(256) == 0);
static assert(guardedUnsignedEnumBound(255) == 255 && guardedUnsignedEnumBound(256) == 0);

ubyte guardedDiscardedStatements(int x)
{
    if (x >= 0 && x <= 255)
    {
        static if (false) {}
        version (none) {}
        debug {}
        static if (false) {}
        return x;
        static if (false) {}
    }
    return 0;
}

ubyte guardedDiscardedElse(int x)
{
    if (x < 0 || x > 255)
        return 0;
    else
    {
        static if (false) {}
        return x;
    }
}

static assert(guardedDiscardedStatements(255) == 255 &&
              guardedDiscardedStatements(-1) == 0 &&
              guardedDiscardedStatements(256) == 0);
static assert(guardedDiscardedElse(255) == 255 && guardedDiscardedElse(256) == 0);

ubyte guardedTryCatchOuter(int x)
{
    try
    {
        if (x >= 0 && x <= 255)
            return x;
    }
    catch (Exception)
    {
    }
    return 0;
}

ubyte guardedTryFinallyOuter(int x)
{
    try
    {
        if (x >= 0 && x <= 255)
            return x;
    }
    finally
    {
    }
    return 0;
}

ubyte guardedInLoop(int x)
{
    for (;;)
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    }
}

ubyte guardedInSwitch(int x)
{
    switch (x)
    {
        default:
            if (x >= 0 && x <= 255)
                return x;
    }
    return 0;
}

ubyte guardedInWhile(int x)
{
    while (true)
    {
        if (x >= 0 && x <= 255)
            return x;
        return 0;
    }
}
