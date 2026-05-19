class GenericSpawner extends HPawn
    config;

const MAX_SPAWNED_GOODIES = 8;

struct Animations
{
    var() name Opening;
    var() name Closing;
    var() name Start;
    var() name End;
    var() bool bWaitToFinishOpening;
};

struct Sounds
{
    var() Sound Opening;
    var() Sound Closing;
    var() Sound Spawning;
};

struct MaxMin
{
    var() int Max;
    var() int Min;
};

var() Class<Actor> GoodieToSpawn[8];
var() int GoodiesNumber[8];
var() name EventName;
var() Animations Anims;
var() Sounds Snds;
var() MaxMin Limits;
var() name StartBone;
var() Vector StartPos;
var() Vector StartVel;
var() float BaseParticlesZOffset;
var() Class<ParticleFX> BaseParticles;
var() Class<ParticleFX> GoodieParticles[3];
var() Sound GoodieSound[3];
var() float BaseDelay;
var() float GoodieDelay;
var() int Lives;
var() bool bDestroable;
var() bool bMakeSpawnPersistent;
var bool bInitialized;
var Vector BaseParticlePos;
var bool bSpawnExactNumbers;
var int HowManyObjectsToSpawn;
var int RandomNums;
var int CurrentNum;
var int CurrentNum1;
var Actor.ESpellType eVulnerableToSpellSaved;
var() bool bActivateOnTrigger;
var() bool bRebirthSpawn;
var() float fRebirthMin;
var() float fRebirthMax;
var float fSpawnDelay;
var float fSpawnTime;

function PostBeginPlay()
{
    local int I;

    super.PostBeginPlay();
    // End:0x24
    if(!bInitialized)
    {
        eVulnerableToSpellSaved = eVulnerableToSpell;
        bInitialized = true;
    }
    HowManyObjectsToSpawn = 0;
    I = 0;
    J0x32:

    // End:0x5C [Loop If]
    if(I < 8)
    {
        // End:0x52
        if(GoodieToSpawn[I] == none)
        {
            // [Explicit Break]
            goto J0x5C;
        }
        I++;
        // [Loop Continue]
        goto J0x32;
    }
    J0x5C:

    HowManyObjectsToSpawn = I;
    // End:0x79
    if(Lives <= 0)
    {
        HowManyObjectsToSpawn = 0;
    }
    bSpawnExactNumbers = false;
    I = 0;
    J0x88:

    // End:0xB7 [Loop If]
    if(I < 8)
    {
        // End:0xAD
        if(GoodiesNumber[I] != 0)
        {
            bSpawnExactNumbers = true;
        }
        I++;
        // [Loop Continue]
        goto J0x88;
    }
    // End:0xCA
    if(HowManyObjectsToSpawn <= 0)
    {
        eVulnerableToSpell = 0;
    }
    return;
}

function FindBaseParticlePos()
{
    local Vector Dir;
    local int bNum;

    Dir = StartPos;
    Dir.Z += BaseParticlesZOffset;
    Dir = Dir >> Rotation;
    // End:0x77
    if(StartBone != 'None')
    {
        bNum = __NFUN_268__(StartBone);
        // End:0x77
        if(bNum >= 0)
        {
            Dir = __NFUN_257__(StartBone);
            Dir = Dir - Location;
        }
    }
    BaseParticlePos = Dir + Location;
    return;
}

function SpawnObject(int Index)
{
    local Vector Dir, Vel;
    local Actor newspawn;
    local int bNum;
    local Rotator R;
    local Vector V, N;
    local float Length, angle;

    // End:0x0D
    if(HowManyObjectsToSpawn <= 0)
    {
        return;
    }
    N = int(Rotation);
    N.Z = 0.0000000;
    J0x29:

    // End:0xCA [Loop If]
    if(true)
    {
        angle = __NFUN_1033__(0.0000000, 6.2832000);
        V.X = Cos(angle);
        V.Y = Sin(angle);
        V.Z = 0.0000000;
        // End:0xA1
        if((N.X == 0.0000000) && N.Y == 0.0000000)
        {
            // [Explicit Break]
            goto J0xCA;
        }
        // End:0xC7
        if(((V Dot N) / VSize2D(N)) > 0.7000000)
        {
            // [Explicit Break]
            goto J0xCA;
        }
        // [Loop Continue]
        goto J0x29;
    }
    J0xCA:

    Length = __NFUN_1033__(50.0000000, 100.0000000);
    Vel.X = Length * Cos(angle);
    Vel.Y = Length * Sin(angle);
    Vel.Z = 100.0000000 + (FRand() * byte(100));
    Dir = StartPos;
    Dir = Dir >> Rotation;
    // End:0x18E
    if(StartBone != 'None')
    {
        bNum = __NFUN_268__(StartBone);
        // End:0x18E
        if(bNum >= 0)
        {
            Dir = __NFUN_257__(StartBone);
            Dir = Dir - Location;
        }
    }
    Dir = Dir + Location;
    R.Pitch = 0;
    R.Roll = 0;
    R.Yaw = Rand(65535);
    // End:0x1FA
    if(Index < 0)
    {
        newspawn = __NFUN_278__(GoodieToSpawn[Rand(HowManyObjectsToSpawn)],,, Dir, R);        
    }
    else
    {
        newspawn = __NFUN_278__(GoodieToSpawn[Index],,, Dir, R);
    }
    // End:0x268
    if(((StartVel.X == byte(0)) && StartVel.Y == byte(0)) && StartVel.Z == byte(0))
    {
        newspawn.Velocity = Vel;        
    }
    else
    {
        newspawn.Velocity = StartVel;
    }
    newspawn.SetPhysics(2);
    // End:0x2EC
    if(newspawn.__NFUN_303__('FollowActor'))
    {
        FollowActor(newspawn).StartLocation = Location;
        FollowActor(newspawn).startRotation = Rotation;
        newspawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    }
    PlayFXForSpawnedObject(Index, Dir);
    PlaySoundForSpawnedObject(Index);
    newspawn.bPersistent = bMakeSpawnPersistent;
    return;
}

function PlayFXForSpawnedObject(int Index, Vector Dir)
{
    local int I;

    I = Rand(3);
    // End:0x30
    if(GoodieParticles[I] != none)
    {
        __NFUN_278__(GoodieParticles[I],,, Dir);
    }
    return;
}

function PlaySoundForSpawnedObject(int Index)
{
    local int I;

    I = Rand(3);
    // End:0x29
    if(GoodieSound[I] != none)
    {
        __NFUN_264__(GoodieSound[I]);
    }
    return;
}

function bool HandleSpellFlipendo(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellFlipendo(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellAlohomora(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellAlohomora(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellLapifors(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellLapifors(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellAvifores(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellAvifores(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellDiffindo(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellDiffindo(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellEcto(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellEcto(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellLumos(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellLumos(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellRictusempra(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellRictusempra(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellSkurge(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellSkurge(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function bool HandleSpellSpongify(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellSpongify(spell, vHitLocation);
    GotoState('stateHitBySpell');
    return true;
    return;
}

function Timer()
{
    OnRebirth();
    return;
}

function OnRebirth()
{
    Lives = default.Lives;
    GotoState('StateStart');
    return;
}

auto state StateStart
{
    function Tick(float DeltaTime)
    {
        super(HPawn).Tick(DeltaTime);
        // End:0x51
        if(bClickableClicked && Lives > 0)
        {
            fSpawnTime += DeltaTime;
            // End:0x4E
            if(fSpawnTime > fSpawnDelay)
            {
                fSpawnTime = 0.0000000;
                GotoState('stateHitBySpell');
            }            
        }
        else
        {
            fSpawnTime = 0.0000000;
        }
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x10
        if(bActivateOnTrigger)
        {
            GotoState('stateHitBySpell');
        }
        return;
    }
Begin:

    // End:0x37
    if(Lives <= 0)
    {
        bClickableActive = false;
        // End:0x34
        if(Anims.End != 'None')
        {
            __NFUN_260__(Anims.End);
        }        
    }
    else
    {
        bClickableActive = true;
        // End:0x60
        if(Anims.Start != 'None')
        {
            __NFUN_260__(Anims.Start);
        }
    }
    stop;            
}

state stateEnd
{Begin:

    // End:0x0C
    if(bDestroable)
    {
        Destroy();
    }
    // End:0x2D
    if(Anims.End != 'None')
    {
        __NFUN_260__(Anims.End);
    }
    // End:0x71
    if(bRebirthSpawn)
    {
        // End:0x59
        if(fRebirthMin != fRebirthMax)
        {
            SetTimer(__NFUN_1033__(fRebirthMin, fRebirthMax), false);            
        }
        else
        {
            // End:0x71
            if(fRebirthMin != 0.0000000)
            {
                SetTimer(fRebirthMin, false);
            }
        }
    }
    stop;        
}

state stateHitBySpell
{Begin:

    eVulnerableToSpell = 0;
    // End:0x1A
    if(Lives > 0)
    {
        Lives--;
    }
    AnimRate = 0.0000000;
    // End:0xA2
    if(Anims.Opening != 'None')
    {
        LogInternal("Play Opening sound " $ string(Snds.Opening));
        // End:0x7C
        if(Snds.Opening != none)
        {
            __NFUN_264__(Snds.Opening, 0);
        }
        __NFUN_259__(Anims.Opening);
        Sleep(BaseDelay);
        // End:0xA2
        if(Anims.bWaitToFinishOpening)
        {
            FinishAnim();
        }
    }
    // End:0xC2
    if(BaseParticles != none)
    {
        FindBaseParticlePos();
        __NFUN_278__(BaseParticles,,, BaseParticlePos);
    }
    // End:0xEE
    if(Limits.Min >= Limits.Max)
    {
        RandomNums = Limits.Min;        
    }
    else
    {
        RandomNums = bool(__NFUN_1033__(byte(Limits.Min), byte(Limits.Max)));
    }
    // End:0x14F
    if(!bSpawnExactNumbers)
    {
        CurrentNum = 0;
        J0x120:

        // End:0x14C [Loop If]
        if(CurrentNum < RandomNums)
        {
            Sleep(GoodieDelay);
            SpawnObject(-1);
            CurrentNum++;
            // [Loop Continue]
            goto J0x120;
        }        
    }
    else
    {
        CurrentNum = 0;
        J0x156:

        // End:0x1A5 [Loop If]
        if(CurrentNum < 8)
        {
            CurrentNum1 = 0;
            J0x169:

            // End:0x19B [Loop If]
            if(CurrentNum1 < GoodiesNumber[CurrentNum])
            {
                Sleep(GoodieDelay);
                SpawnObject(CurrentNum);
                CurrentNum1++;
                // [Loop Continue]
                goto J0x169;
            }
            CurrentNum++;
            // [Loop Continue]
            goto J0x156;
        }
    }
    LogInternal("Play Spawning sound " $ string(Snds.Spawning));
    // End:0x1E9
    if(Snds.Spawning != none)
    {
        __NFUN_264__(Snds.Spawning, 1);
    }
    // End:0x254
    if(Lives > 0)
    {
        // End:0x237
        if(Anims.Closing != 'None')
        {
            // End:0x227
            if(Snds.Closing != none)
            {
                __NFUN_264__(Snds.Closing, 0);
            }
            __NFUN_259__(Anims.Closing);
            FinishAnim();
        }
        eVulnerableToSpell = eVulnerableToSpellSaved;
        bClickableClicked = false;
        GotoState('StateStart');        
    }
    else
    {
        eVulnerableToSpell = 0;
        // End:0x278
        if(EventName != 'None')
        {
            TriggerEvent(EventName, none, none);
        }
        bClickableActive = false;
        bClickableClicked = false;
        GotoState('stateEnd');
    }
    stop;                
}

defaultproperties
{
    Anims=()
    Limits=()
    StartPos=(X=0.0000000,Y=0.0000000,Z=40.0000000)
    GoodieParticles(0)=Class'HPParticle.WhackBushDust_01'
    GoodieParticles(1)=Class'HPParticle.WhackBushDust_01'
    GoodieParticles(2)=Class'HPParticle.WhackBushDust_01'
    Lives=1
    bMakeSpawnPersistent=true
    bClickableHPawn=true
    Physics=2
    eVulnerableToSpell=13
    Mesh=none
    CollideType=3
}