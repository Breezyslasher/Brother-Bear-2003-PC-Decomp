class DebrisGenerator extends HPawn
    config;

const NUM_ENTRIES = 8;
const DEFAULT_VELOCITY = 250;

struct DebrisParams
{
    var() Mesh aMesh;
    var() Class<ParticleFX> bParticles;
    var() Sound cSound;
    var() float DrawScale;
    var() bool hasParticles;
    var() float LifeBase;
    var() float LifeRand;
    var() int MaxParticles;
    var() int Velocity;
};

var() DebrisParams HitDebris;
var() DebrisParams BaseDebris[8];
var() bool JustOnce;
var() int NumDebris;
var() float ScaleForSlow;
var() float WaitingTime;
var float ScaleDown;
var int NumMeshs;

function PostBeginPlay()
{
    local int I;

    super.PostBeginPlay();
    // End:0x39
    if(!playerHero.Level.bHighDetailMode || __NFUN_329__())
    {
        ScaleDown = ScaleForSlow;        
    }
    else
    {
        ScaleDown = 1.0000000;
    }
    NumMeshs = 0;
    I = 0;
    J0x52:

    // End:0x8C [Loop If]
    if(I < 8)
    {
        // End:0x82
        if(BaseDebris[I].aMesh == none)
        {
            NumMeshs = I;
            // [Explicit Break]
            goto J0x8C;
        }
        I++;
        // [Loop Continue]
        goto J0x52;
    }
    J0x8C:

    I = 0;
    J0x93:

    // End:0xD2 [Loop If]
    if(I < 8)
    {
        // End:0xC8
        if(BaseDebris[I].Velocity == 0)
        {
            BaseDebris[I].Velocity = 250;
        }
        I++;
        // [Loop Continue]
        goto J0x93;
    }
    I = 0;
    J0xD9:

    // End:0x11C [Loop If]
    if(I < 8)
    {
        // End:0x112
        if(BaseDebris[I].DrawScale == byte(0))
        {
            BaseDebris[I].DrawScale = 1.0000000;
        }
        I++;
        // [Loop Continue]
        goto J0xD9;
    }
    return;
}

function Mesh GetRandomMesh(int Index)
{
    local Mesh lMesh;

    lMesh = BaseDebris[Index].aMesh;
    return lMesh;
    return;
}

function GenerateDebris()
{
    local Vector V;
    local Rotator R;

    V = Location;
    V.Z += (-CollisionHeight + CollisionRadius);
    R = Rotator(vect(0.0000000, 0.0000000, 1.0000000));
    Disintegrate(V, R);
    return;
}

function Disintegrate(Vector start_locn, Rotator dirn)
{
    local Rotator randRotVelocity;
    local int I, Index, nums;
    local Vector vectGap;
    local Debris A;
    local ParticleFX p;

    nums = bool(byte(NumDebris) * ScaleDown);
    vectGap.Z = (CollisionHeight * byte(2)) / byte(nums);
    vectGap = vectGap >> dirn;
    start_locn += (vectGap / byte(2));
    // End:0x19E
    if(HitDebris.bParticles != none)
    {
        p = __NFUN_278__(HitDebris.bParticles,,, start_locn, rot(0, 0, 0));
        // End:0x19E
        if(p != none)
        {
            p.DrawScale *= HitDebris.DrawScale;
            // End:0xFA
            if(HitDebris.LifeBase > byte(0))
            {
                p.Lifetime.Base = HitDebris.LifeBase;
                p.Lifetime.Base *= ScaleDown;
            }
            // End:0x143
            if(HitDebris.LifeRand > byte(0))
            {
                p.Lifetime.Rand = HitDebris.LifeRand;
                p.Lifetime.Rand *= ScaleDown;
            }
            // End:0x16C
            if(HitDebris.MaxParticles > 0)
            {
                p.ParticlesMax = HitDebris.MaxParticles;
            }
            // End:0x19E
            if(HitDebris.cSound != none)
            {
                __NFUN_264__(HitDebris.cSound,,,, 100000.0000000, __NFUN_1033__(0.9000000, 1.1000000));
            }
        }
    }
    // End:0x1AB
    if(NumMeshs == 0)
    {
        return;
    }
    I = 0;
    J0x1B2:

    // End:0x35E [Loop If]
    if(I < nums)
    {
        Index = Rand(NumMeshs);
        A = __NFUN_278__(Class'HGame.Debris',,, start_locn, RotRand());
        // End:0x348
        if(A != none)
        {
            A.Mesh = GetRandomMesh(Index);
            A.DrawScale *= BaseDebris[Index].DrawScale;
            A.Particles = BaseDebris[Index].bParticles;
            A.MySound = BaseDebris[Index].cSound;
            A.newDrawScale = BaseDebris[Index].DrawScale;
            A.hasParticles = BaseDebris[Index].hasParticles;
            A.LifeBase = BaseDebris[Index].LifeBase;
            A.LifeRand = BaseDebris[Index].LifeRand;
            A.MaxParticles = BaseDebris[Index].MaxParticles;
            A.VelocityMultiplier = BaseDebris[Index].Velocity;
            A.ScaleDown = ScaleDown;
            A.InitializeDebris();
        }
        start_locn += vectGap;
        ++I;
        // [Loop Continue]
        goto J0x1B2;
    }
    // End:0x36A
    if(JustOnce)
    {
        Destroy();
    }
    return;
}

state() TriggerOpenTimed
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        GotoState('TriggerOpenTimed', 'Start');
        return;
    }
Start:

    Disable('Trigger');
    GenerateDebris();
    Sleep(WaitingTime);
    Enable('Trigger');
    stop;            
}

defaultproperties
{
    NumDebris=20
    ScaleForSlow=0.4000000
    WaitingTime=5.0000000
    bHidden=true
    InitialState="TriggerOpenTimed"
}