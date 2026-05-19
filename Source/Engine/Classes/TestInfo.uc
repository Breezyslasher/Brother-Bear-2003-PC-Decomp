class TestInfo extends Info
    notplaceable;

const Pie = 3.14;
const Str = "Tim";
const Lotus = vect(1,2,3);

struct STest
{
    var bool b1;
    var int I;
    var bool b2;
    var bool b3;
};

var() bool bTrue1;
var() bool bFalse1;
var() bool bTrue2;
var() bool bFalse2;
var bool bBool1;
var bool bBool2;
var() int xnum;
var float ppp;
var string sxx;
var int MyArray[2];
var Vector v1;
var Vector v2;
var string TestRepStr;
var STest ST;

function TestQ()
{
    local Vector V;

    V.X = 2.0000000;
    V.Y = 3.0000000;
    V.Z = 4.0000000;
    assert(V == vect(2.0000000, 3.0000000, 4.0000000));
    assert(V.Z == byte(4));
    assert(V.Y == byte(3));
    assert(V.X == byte(2));
    return;
}

static function Test()
{
    Class'Engine.TestInfo'.default.v1 = vect(1.0000000, 2.0000000, 3.0000000);
    return;
}

function PostBeginPlay()
{
    local Object o;
    local Actor TempActor;

    LogInternal("!!BEGIN");
    default.v1 = vect(5.0000000, 4.0000000, 3.0000000);
    assert(default.v1 == vect(5.0000000, 4.0000000, 3.0000000));
    Test();
    assert(default.v1 == vect(1.0000000, 2.0000000, 3.0000000));
    BroadcastMessage(string(Tag));
    BroadcastMessage(string(Tag));
    BroadcastMessage("test " $ string(Tag));
    assert(__NFUN_303__('Actor'));
    assert(__NFUN_303__('TestInfo'));
    assert(__NFUN_303__('Info'));
    assert(!__NFUN_303__('LevelInfo'));
    assert(!__NFUN_303__('Texture'));
    LogInternal("!!END");
    return;
}

function TestStructBools()
{
    assert(ST.b1 == false);
    assert(ST.b2 == false);
    assert(ST.b3 == false);
    ST.b1 = true;
    assert(ST.b1 == true);
    assert(ST.b2 == false);
    assert(ST.b3 == false);
    ST.b2 = true;
    assert(ST.b1 == true);
    assert(ST.b2 == true);
    assert(ST.b3 == false);
    ST.b3 = true;
    assert(ST.b1 == true);
    assert(ST.b2 == true);
    assert(ST.b3 == true);
    ST.b1 = false;
    ST.b2 = false;
    ST.b3 = false;
    return;
}

function BeginPlay()
{
    local TestObj to;
    local Object oo;

    to = new Class'Engine.TestObj';
    to = new Class'Engine.TestObj';
    to = new (self) Class'Engine.TestObj';
    to = new (self, 'None') Class'Engine.TestObj';
    to = new (self, 'None', 0) Class'Engine.TestObj';
    to.Test();
    TestStructBools();
    return;
}

function TestX(bool bResource)
{
    local int N;

    N = float(bResource);
    MyArray[float(bResource)] = 0;
    MyArray[float(bResource)]++;
    return;
}

function bool RecurseTest()
{
    bBool1 = true;
    return false;
    return;
}

function TestLimitor(Class C)
{
    local Class<Actor> NewClass;

    NewClass = Class<Actor>(C);
    return;
}

static function int OtherStatic(int I)
{
    assert(I == 246);
    assert(default.xnum == 777);
    return 555;
    return;
}

static function int TestStatic(int I)
{
    assert(I == 123);
    assert(default.xnum == 777);
    assert((OtherStatic(I * 2)) == 555);
    return;
}

function TestContinueFor()
{
    local int I;

    LogInternal("TestContinue");
    I = 0;
    J0x17:

    // End:0x75 [Loop If]
    if(I < 20)
    {
        LogInternal("iteration " $ string(I));
        // End:0x64
        if(((I == 7) || I == 9) || I == 19)
        {
            // [Explicit Continue]
            goto J0x6B;
        }
        LogInternal("...");
        J0x6B:

        I++;
        // [Loop Continue]
        goto J0x17;
    }
    LogInternal("DoneContinue");
    return;
}

function TestContinueWhile()
{
    local int I;

    LogInternal("TestContinue");
    J0x10:

    // End:0x5B [Loop If]
    if(++I <= 20)
    {
        LogInternal("iteration " $ string(I));
        // End:0x51
        if((I == 7) || I == 9)
        {            
        }
        else
        {
            LogInternal("...");
        }
        // [Loop Continue]
        goto J0x10;
    }
    LogInternal("DoneContinue");
    return;
}

function TestContinueDoUntil()
{
    local int I;

    LogInternal("TestContinue");
    J0x10:

    I++;
    LogInternal("iteration " $ string(I));
    // End:0x58
    if(((I == 7) || I == 9) || I > 18)
    {        
    }
    else
    {
        LogInternal("...");
    }
    // End:0x10
    if(!(I > 20))
        goto J0x10;
    LogInternal("DoneContinue");
    return;
}

function TestContinueForEach()
{
    local Actor A;

    LogInternal("TestContinue");
    // End:0x4E
    foreach AllActors(Class'Engine.Actor', A)
    {
        LogInternal("actor " $ string(A));
        // End:0x46
        if(Light(A) == none)
        {
            continue;            
        }
        LogInternal("...");        
    }    
    LogInternal("DoneContinue");
    return;
}

function SubTestOptionalOut(optional out int A, optional out int B, optional out int C)
{
    A *= byte(2);
    B = B * 2;
    C += C;
    return;
}

function TestOptionalOut()
{
    local int A, B, C;

    A = 1;
    B = 2;
    C = 3;
    SubTestOptionalOut(A, B, C);
    assert(A == 2);
    assert(B == 4);
    assert(C == 6);
    SubTestOptionalOut(A, B);
    assert(A == 4);
    assert(B == 8);
    assert(C == 6);
    SubTestOptionalOut(, B, C);
    assert(A == 4);
    assert(B == 16);
    assert(C == 12);
    SubTestOptionalOut();
    assert(A == 4);
    assert(B == 16);
    assert(C == 12);
    SubTestOptionalOut(A, B, C);
    assert(A == 8);
    assert(B == 32);
    assert(C == 24);
    LogInternal("TestOptionalOut ok!");
    return;
}

function TestNullContext(Actor A)
{
    bHidden = A.bHidden;
    A.bHidden = bHidden;
    return;
}

function TestSwitch()
{
    local string S;
    local int I;
    local bool B;

    S = "Tim";
    I = 2;
    switch(I)
    {
        // End:0x25
        case 0:
            assert(false);
            // End:0x3F
            break;
        // End:0x35
        case 2:
            B = true;
            // End:0x3F
            break;
        // End:0xFFFF
        default:
            assert(false);
            // End:0x3F
            break;
            break;
    }
    assert(B);
    switch(S)
    {
        // End:0x5B
        case "":
            assert(false);
            // End:0x7A
            break;
        // End:0x6C
        case "xyzzy":
            assert(false);
            // End:0x7A
            break;
        // End:0xFFFF
        default:
            B = false;
            // End:0x7A
            break;
            break;
    }
    assert(!B);
    LogInternal("testswitch succeeded");
    return;
}

function Tick(float DeltaTime)
{
    local Class C;
    local Class<TestInfo> TC;
    local Actor A;

    LogInternal("time=" $ string(Level.TimeSeconds));
    TestOptionalOut();
    TestNullContext(self);
    TestNullContext(none);
    TestSwitch();
    v1 = vect(1.0000000, 2.0000000, 3.0000000);
    v2 = vect(2.0000000, 4.0000000, 6.0000000);
    assert(v1 != v2);
    assert(!v1 == v2);
    assert(v1 == vect(1.0000000, 2.0000000, 3.0000000));
    assert(v2 == vect(2.0000000, 4.0000000, 6.0000000));
    assert(vect(1.0000000, 2.0000000, 5.0000000) != v1);
    assert((v1 * byte(2)) == v2);
    assert(v1 == (v2 / byte(2)));
    assert(3.1400000 == 3.1400000);
    assert(3.1400000 != byte(2));
    assert("Tim" == "Tim");
    assert("Tim" != "Bob");
    assert(vect(1.0000000, 2.0000000, 3.0000000) == vect(1.0000000, 2.0000000, 3.0000000));
    assert(GetPropertyText("sxx") == "Tim");
    assert(GetPropertyText("ppp") != "123");
    assert(GetPropertyText("bogus") == "");
    xnum = 345;
    assert(GetPropertyText("xnum") == "345");
    SetPropertyText("xnum", "999");
    assert(xnum == 999);
    assert(xnum != 666);
    assert(bTrue1 == true);
    assert(bFalse1 == false);
    assert(bTrue2 == true);
    assert(bFalse2 == false);
    assert(default.bTrue1 == true);
    assert(default.bFalse1 == false);
    assert(default.bTrue2 == true);
    assert(default.bFalse2 == false);
    assert(Class'Engine.TestInfo'.default.bTrue1 == true);
    assert(Class'Engine.TestInfo'.default.bFalse1 == false);
    assert(Class'Engine.TestInfo'.default.bTrue2 == true);
    assert(Class'Engine.TestInfo'.default.bFalse2 == false);
    TC = Class;
    assert(TC.default.bTrue1 == true);
    assert(TC.default.bFalse1 == false);
    assert(TC.default.bTrue2 == true);
    assert(TC.default.bFalse2 == false);
    C = Class;
    assert(Class<TestInfo>(C).default.bTrue1 == true);
    assert(Class<TestInfo>(C).default.bFalse1 == false);
    assert(Class<TestInfo>(C).default.bTrue2 == true);
    assert(Class<TestInfo>(C).default.bFalse2 == false);
    assert(default.xnum == 777);
    TestStatic(123);
    TC.static.TestStatic(123);
    Class<TestInfo>(C).static.TestStatic(123);
    bBool2 = RecurseTest();
    assert(bBool2 == false);
    TestStructBools();
    TestQ();
    LogInternal("All tests passed");
    return;
}

function F()
{
    return;
}

function Temp()
{
    local int I;
    local PlayerPawn PlayerOwner;
    local name LeftList[20];

    I = 0;
    J0x07:

    // End:0x40 [Loop If]
    if(I < 20)
    {
        PlayerOwner.WeaponPriority[I] = LeftList[I + 1];
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    Temp();
    return;
}

state AA
{    stop;
}

state BB
{    stop;
}

state CCAA extends AA
{    stop;
}

state DDAA extends AA
{    stop;
}

state EEDDAA extends DDAA
{    stop;
}

defaultproperties
{
    bTrue1=true
    bTrue2=true
    xnum=777
    ppp=3.1400000
    sxx="Tim"
    bHidden=false
    bAlwaysRelevant=true
    RemoteRole=2
}