// REQUIRED_ARGS: -debug -version=GuardedReturn

ubyte guardedDebug(int x)
{
    if (x >= 0 && x <= 255)
    {
        debug return x;
    }
    return 0;
}

ubyte guardedVersion(int x)
{
    if (x >= 0 && x <= 255)
    {
        version (GuardedReturn)
            return x;
    }
    return 0;
}

static assert(guardedDebug(-1) == 0 && guardedDebug(255) == 255 && guardedDebug(256) == 0);
static assert(guardedVersion(-1) == 0 && guardedVersion(255) == 255 && guardedVersion(256) == 0);
