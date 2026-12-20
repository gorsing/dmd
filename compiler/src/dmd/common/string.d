/**
 * Contains various string related functions.
 *
 * Copyright: Copyright (C) 1999-2026 by The D Language Foundation, All Rights Reserved
 * Authors:   Walter Bright, https://www.digitalmars.com
 * License:   $(LINK2 https://www.boost.org/LICENSE_1_0.txt, Boost License 1.0)
 * Source:    $(LINK2 https://github.com/dlang/dmd/blob/master/compiler/src/dmd/common/string.d, common/_string.d)
 * Documentation:  https://dlang.org/phobos/dmd_common_string.html
 * Coverage:    https://codecov.io/gh/dlang/dmd/src/master/compiler/src/dmd/common/string.d
 */

module dmd.common.string;

@safe pure nothrow @nogc:

extern (C) private pure @system @nogc nothrow
{
    pragma(mangle, "malloc") void* pureMalloc(size_t);
}

version (unittest)
{
    extern (C) private pure @system @nogc nothrow
    {
        pragma(mangle, "free") void pureFree(void*);
    }
}

/**
 * Strips one leading line terminator of the given string.
 *
 * The following are what the Unicode standard considers as line terminators:
 *
 * | Name                | D Escape Sequence | Unicode Code Point |
 * |---------------------|-------------------|--------------------|
 * | Line feed           | `\n`              | `U+000A`           |
 * | Line tabulation     | `\v`              | `U+000B`           |
 * | Form feed           | `\f`              | `U+000C`           |
 * | Carriage return     | `\r`              | `U+000D`           |
 * | Next line           |                   | `U+0085`           |
 * | Line separator      |                   | `U+2028`           |
 * | Paragraph separator |                   | `U+2029`           |
 *
 * This function will also strip `\r\n`.
 */
string stripLeadingLineTerminator(string str) pure nothrow @nogc @safe
{
    enum nextLine = "\xC2\x85";
    enum lineSeparator = "\xE2\x80\xA8";
    enum paragraphSeparator = "\xE2\x80\xA9";

    static assert(lineSeparator.length == paragraphSeparator.length);

    if (str.length == 0)
        return str;

    switch (str[0])
    {
        case '\r':
        {
            if (str.length >= 2 && str[1] == '\n')
                return str[2 .. $];
            goto case;
        }
        case '\v', '\f', '\n': return str[1 .. $];

        case nextLine[0]:
        {
            if (str.length >= 2 && str[0 .. 2] == nextLine)
                return str[2 .. $];
            return str;
        }

        case lineSeparator[0]:
        {
            if (str.length >= lineSeparator.length)
            {
                const prefix = str[0 .. lineSeparator.length];

                if (prefix == lineSeparator || prefix == paragraphSeparator)
                    return str[lineSeparator.length .. $];
            }

            return str;
        }

        default: return str;
    }
}

unittest
{
    assert("".stripLeadingLineTerminator == "");
    assert("foo".stripLeadingLineTerminator == "foo");
    assert("\xC2foo".stripLeadingLineTerminator == "\xC2foo");
    assert("\xE2foo".stripLeadingLineTerminator == "\xE2foo");
    assert("\nfoo".stripLeadingLineTerminator == "foo");
    assert("\vfoo".stripLeadingLineTerminator == "foo");
    assert("\ffoo".stripLeadingLineTerminator == "foo");
    assert("\rfoo".stripLeadingLineTerminator == "foo");
    assert("\u0085foo".stripLeadingLineTerminator == "foo");
    assert("\u2028foo".stripLeadingLineTerminator == "foo");
    assert("\u2029foo".stripLeadingLineTerminator == "foo");
    assert("\n\rfoo".stripLeadingLineTerminator == "\rfoo");
    assert("\r\nfoo".stripLeadingLineTerminator == "foo");
    assert("\xC2".stripLeadingLineTerminator == "\xC2");
    assert("\xE2".stripLeadingLineTerminator == "\xE2");
    assert("\xE2\x80".stripLeadingLineTerminator == "\xE2\x80");

    static assert("".stripLeadingLineTerminator == "");
    static assert("\r\nfoo".stripLeadingLineTerminator == "foo");
    static assert("\u2028foo".stripLeadingLineTerminator == "foo");
    static assert("\xC2".stripLeadingLineTerminator == "\xC2");
    static assert("\xE2\x80".stripLeadingLineTerminator == "\xE2\x80");
}

/**
 * Checks whether `str` starts with `prefix`, comparing bytes.
 *
 * The comparison is bytewise, i.e. no UTF-8 decoding is performed,
 * and no memory is allocated. An empty `prefix` always matches.
 *
 * Params:
 *     str = the string to check
 *     prefix = the prefix to look for
 * Returns:
 *     `true` if `str` starts with `prefix`
 */
bool startsWith(scope const(char)[] str, scope const(char)[] prefix)
{
    if (str.length < prefix.length)
        return false;
    return str[0 .. prefix.length] == prefix;
}

unittest
{
    assert(startsWith("", ""));
    assert(startsWith("abc", ""));
    assert(startsWith("abc", "a"));
    assert(startsWith("abc", "ab"));
    assert(startsWith("abc", "abc"));
    assert(!startsWith("abc", "abcd"));
    assert(!startsWith("abc", "abd"));
    assert(!startsWith("", "a"));

    assert(startsWith("\xC3\xA9", "\xC3"));
    assert(startsWith("\xC3\xA9", "\xC3\xA9"));
    assert(!startsWith("\xC3\xA9", "\xC3\xA8"));

    static assert(startsWith("", ""));
    static assert(startsWith("abc", ""));
    static assert(startsWith("abc", "ab"));
    static assert(!startsWith("abc", "abcx"));
    static assert(!startsWith("abc", "abd"));
    static assert(startsWith("\xC3\xA9", "\xC3"));
}

private struct FTuple(T...)
{
    T expand;
}

/// Returns: a (length, ptr) tuple for passing a D string to `printf`-style functions with the format string `%.*s`
@trusted
auto fTuple(const(char)[] str)
{
    return FTuple!(int, const(char)*)(cast(int) str.length, str.ptr);
}

///
@trusted
unittest
{
    const(char)[] str = "cutoff"[0..4];
    const tuple = str.fTuple;
    assert(tuple.expand[0] == 4);
    assert(tuple.expand[1] == str.ptr);

    const(char)[] emptyStr;
    const empty = emptyStr.fTuple;
    assert(empty.expand[0] == 0);
    assert(empty.expand[1] == null);
}

private struct FindSplit
{
@nogc nothrow pure @safe:
    const(char)[][3] elem;

    ref const(char)[] opIndex(size_t i) scope return { return elem[i]; }
    bool opCast() const scope { return elem[1].length > 0; }
}

/**
Find a substring in a string and split the string into before and after parts.
Params:
  str = string to look into
  needle = substring to find in str (must not be empty)
Returns:
   a `FindSplit` object that casts to `true` iff `needle` was found inside `str`.
   In that case, `split[1]` is the needle, and `split[0]`/`split[2]` are before/after the needle.
*/
FindSplit findSplit(return scope const(char)[] str, scope const(char)[] needle) @safe
{
    if (needle.length > str.length)
        return FindSplit([str, null, null]);

    foreach (i; 0 .. str.length - needle.length + 1)
    {
        if (str[i .. i+needle.length] == needle[])
            return FindSplit([ str[0 .. i], str[i .. i+needle.length], str[i+needle.length .. $] ]);
    }
    return FindSplit([str, null, null]);
}

unittest
{
    auto s = findSplit("a b c", "c");
    assert(s[0] == "a b ");
    assert(s[1] == "c");
    assert(s[2] == "");
    auto s1 = findSplit("a b c", "b");
    assert(s1[0] == "a ");
    assert(s1[1] == "b");
    assert(s1[2] == " c");
    assert(!findSplit("a b c", "d"));
    assert(!findSplit("", "d"));
}

/**
Find a string inbetween two substrings
Params:
  str = string to look into
  l = substring to find on the left
  r = substring to find on the right
Returns:
   substring of `str` inbetween `l` and `r`
*/
const(char)[] findBetween(const(char)[] str, const(char)[] l, const(char)[] r) @safe
{
    if (auto s0 = str.findSplit(l))
        if (auto s1 = s0[2].findSplit(r))
            return s1[0];
    return null;
}

unittest
{
    assert(findBetween("a b c", "a ", " c") == "b");
    assert(findBetween("a b c", "a ", " d") == null);
}

/// Slices a `\0`-terminated C-string, excluding the terminator
@trusted
inout(char)[] toDString(inout(char)* s)
{
    import core.stdc.string : strlen;
    return s ? s[0 .. strlen(s)] : null;
}

@trusted
unittest
{
    const(char)* p = null;
    assert(p.toDString is null);
    assert("".ptr.toDString == "");
    assert("hello".ptr.toDString == "hello");
    assert("hello\0world".ptr.toDString == "hello");
}

/**
Compare two slices for equality, in a case-insensitive way

Comparison is based on `char` and does not do decoding.
As a result, it's only really accurate for plain ASCII strings.

Params:
s1 = string to compare
s2 = string to compare

Returns:
`true` if `s1 == s2` regardless of case
*/
@trusted
extern(D) static bool iequals(const(char)[] s1, const(char)[] s2)
{
    import core.stdc.ctype : toupper;

    if (s1.length != s2.length)
        return false;

    foreach (idx, c1; s1)
    {
        // Since we did a length check, it is safe to bypass bounds checking
        const c2 = s2.ptr[idx];
        if (c1 != c2)
            if (toupper(c1) != toupper(c2))
                return false;
    }
    return true;
}

unittest
{
    assert(iequals("", ""));
    assert(iequals("Hello World", "hELLo wORLd"));
    assert(!iequals("hello", "world"));
    assert(!iequals("hello", "hell"));
}

/**
 * A string comparison functions that returns the same result as strcmp
 *
 * Note: Strings are compared based on their ASCII values, no UTF-8 decoding.
 *
 * Some C functions (e.g. `qsort`) require a `int` result for comparison.
 * See_Also: Druntime's `core.internal.string`
 */
int dstrcmp()( scope const char[] s1, scope const char[] s2 ) @trusted
{
    immutable len = s1.length <= s2.length ? s1.length : s2.length;
    if (__ctfe)
    {
        foreach (const u; 0 .. len)
        {
            if (s1[u] != s2[u])
                return s1[u] > s2[u] ? 1 : -1;
        }
    }
    else
    {
        import core.stdc.string : memcmp;

        const ret = memcmp( s1.ptr, s2.ptr, len );
        if ( ret )
            return ret;
    }
    return s1.length < s2.length ? -1 : (s1.length > s2.length);
}

//
unittest
{
    assert(dstrcmp("Fraise", "Fraise")      == 0);
    assert(dstrcmp("Baguette", "Croissant") < 0);
    assert(dstrcmp("Croissant", "Baguette") > 0);

    static assert(dstrcmp("Baguette", "Croissant") < 0);

    // UTF-8 decoding for the CT variant
    assert(dstrcmp("안녕하세요!", "안녕하세요!") == 0);
    static assert(dstrcmp("안녕하세요!", "안녕하세요!") == 0);
}

/**
 * Convert a D string to a NUL-terminated C string by allocating memory
 * with C `malloc`, copying it, and appending a terminating 0.
 *
 * The returned slice has the same length as `s`; the byte at
 * `result.ptr[result.length]` is the terminator. Free `result.ptr`
 * with `free` when it is no longer needed.
 *
 * Params:
 *     s = string to copy
 * Returns:
 *     NUL-terminated copy of `s`, excluding the terminator from its length
 */
@trusted
char[] toCString(scope const(char)[] s)
{
    import core.stdc.string : memcpy;

    const length = s.length;
    auto p = cast(char*) pureMalloc(length + 1);
    p || assert(0, "toCString: out of memory");
    if (length)
        memcpy(p, s.ptr, length);
    p[length] = 0;
    return p[0 .. length];
}

@trusted
unittest
{
    auto s = "hello".toCString();
    assert(s == "hello");
    assert(s.ptr[s.length] == '\0');
    pureFree(s.ptr);

    auto empty = "".toCString();
    assert(empty.length == 0);
    assert(empty.ptr !is null);
    assert(empty.ptr[0] == '\0');
    pureFree(empty.ptr);

    const(char)[] nullSlice;
    auto fromNull = nullSlice.toCString();
    assert(fromNull.length == 0);
    assert(fromNull.ptr !is null);
    assert(fromNull.ptr[0] == '\0');
    pureFree(fromNull.ptr);

    auto withNul = "a\0b".toCString();
    assert(withNul.length == 3);
    assert(withNul[0 .. 3] == "a\0b");
    assert(withNul.ptr[3] == '\0');
    pureFree(withNul.ptr);
}
