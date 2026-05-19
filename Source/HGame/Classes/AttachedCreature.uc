class AttachedCreature extends Creatures
    config;

var AttachedToTargetController MyAttachedController;
var() Class<ParticleFX> EffectParticleClass[3];
var() name EffectAttachToBoneName[3];
var() name PointStartCutName;
var() name PointEndCutName;
var() float SpeedRate;
var() float StartingOffset;
var() bool bJumpToStart;
var() bool bWipeoutAtEnd;
var() bool bDisappearAfterWipeout;
var() bool bStopAfterWipeout;
var() float fTimeBeforeDisappear;
var() float fTimeBeforeStart;
var() float fWipeoutRotationRate;
var() name IdleAnim;
var() name LeftAnim;
var() name RightAnim;
var() name RollAnim;
var() name UpAnim;
var() name DownAnim;
var() name JumpLeftAnim;
var() name JumpRightAnim;
var() name JumpLoopAnim;
var() name JumpLandAnim;
var() name SpinCrashAnim;
var InterpolationPoint IPStart;
var InterpolationPoint IPEnd;

function PostBeginPlay()
{
    local InterpolationPoint IP;

    super(HPawn).PostBeginPlay();
    // End:0x7D
    foreach AllActors(Class'Engine.InterpolationPoint', IP)
    {
        // End:0x3D
        if(IP.CutName ~= string(PointStartCutName))
        {
            IPStart = IP;            
        }
        else
        {
            // End:0x61
            if(IP.CutName ~= string(PointEndCutName))
            {
                IPEnd = IP;
            }
        }
        // End:0x7C
        if((IPStart != none) && IPEnd != none)
        {
            // End:0x7D
            break;
        }        
    }    
    // End:0xA5
    if(bJumpToStart && IPStart != none)
    {
        SetLocation(IPStart.Location);
    }
    LogInternal((((string(self) $ " IPStart ") $ string(IPStart)) $ " IPEnd ") $ string(IPEnd));
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0xBA
    if(EventInstigator.__NFUN_303__('AttachedTarget'))
    {
        // End:0xB7
        if(AttachedTarget(EventInstigator).AttachedActor.__NFUN_303__('Kenai'))
        {
            LogInternal((((((string(self) $ " Trigger calling Start Other ") $ string(Other)) $ " EventInstigator ") $ string(EventInstigator)) $ " delay time ") $ string(fTimeBeforeStart));
            // End:0xB0
            if(fTimeBeforeStart > byte(0))
            {
                SetTimer(fTimeBeforeStart, false);                
            }
            else
            {
                Start(false);
            }
        }        
    }
    else
    {
        // End:0x168
        if(Other.__NFUN_303__('Kenai'))
        {
            LogInternal((((((string(self) $ " Trigger calling Start Other ") $ string(Other)) $ " EventInstigator is not an AttachedTarget ") $ string(EventInstigator)) $ " delay time ") $ string(fTimeBeforeStart));
            // End:0x161
            if(fTimeBeforeStart > byte(0))
            {
                SetTimer(fTimeBeforeStart, false);                
            }
            else
            {
                Start(false);
            }
        }
    }
    return;
}

function Timer()
{
    LogInternal(string(self) $ " Timer calling Start ");
    Start(false);
    SetTimer(0.0000000, false);
    super(Actor).Timer();
    return;
}

function Start(bool bShowPawn)
{
    // End:0x47
    if(MyAttachedController == none)
    {
        MyAttachedController = __NFUN_278__(Class'HGame.AttachedToTargetController',,, Location + Vec(0.0000000, 0.0000000, 550.0000000));
        MyAttachedController.Init(self);
    }
    MyAttachedController.Start(bShowPawn, true, IPStart);
    return;
}

function FinishedInterpolation(InterpolationPoint IP)
{
    // End:0x1F
    if(MyAttachedController != none)
    {
        MyAttachedController.FinishedInterpolation(IP);
    }
    return;
}

function ArrivedAtPathPoint(InterpolationPoint IP)
{
    // End:0x1F
    if(MyAttachedController != none)
    {
        MyAttachedController.OnArrivedAtPathPoint(IP);
    }
    return;
}

event Destroyed()
{
    LogInternal(string(self) $ " Destroy ");
    // End:0x28
    if(MyAttachedController != none)
    {
        MyAttachedController.Destroy();
    }
    super(HPawn).Destroyed();
    return;
}

function GetOffPath()
{
    // End:0x1A
    if(MyAttachedController != none)
    {
        MyAttachedController.OnGetOffPath();
    }
    return;
}

auto state StateWaiting
{Begin:

    bHidden = true;
    stop;            
}

state StateWaitingToDisappear
{Begin:

    SetPhysics(2);
    __NFUN_260__('Idle');
    GetOffPath();
    stop;                
}

state StateAttachedToTarget
{
    function BeginState()
    {
        bHidden = false;
        MyAttachedController.OnBeginState();
        SetPhysics(2);
        return;
    }

    function EndState()
    {
        MyAttachedController.OnEndState();
        return;
    }

    function Tick(float DeltaTime)
    {
        super(HChar).Tick(DeltaTime);
        MyAttachedController.OnTick(DeltaTime);
        return;
    }

    function Landed(Vector HitNormal)
    {
        super(HChar).Landed(HitNormal);
        MyAttachedController.OnLanded(HitNormal);
        return;
    }

    function Falling()
    {
        super(Pawn).Falling();
        return;
    }

    function Bump(Actor Other)
    {
        super(HChar).Bump(Other);
        MyAttachedController.OnBump(Other);
        return;
    }

    function Touch(Actor Other)
    {
        super(Actor).Touch(Other);
        MyAttachedController.OnTouch(Other);
        return;
    }

    function AnimEnd()
    {
        super(Actor).AnimEnd();
        MyAttachedController.OnAnimEnd();
        return;
    }

    event HitWall(Vector HitNormal, Actor HitWall)
    {
        super(Actor).HitWall(HitNormal, HitWall);
        MyAttachedController.OnHitWall(HitNormal, HitWall);
        return;
    }

    function JumpOffPawn()
    {
        LogInternal(string(self) $ " JumpOffPawn");
        return;
    }
Begin:

    Sleep(MyAttachedController.fStartTimeDelay);
    stop;        
}

defaultproperties
{
    EffectParticleClass(0)=Class'HPParticle.WaterTurbulence_BowWave'
    EffectParticleClass(1)=Class'HPParticle.WaterTurbulence_Rapids'
    EffectParticleClass(2)=Class'HPParticle.WaterTurbulence_Rapids'
    EffectAttachToBoneName(0)="Body_Root"
    EffectAttachToBoneName(1)="Body_FLFoot"
    EffectAttachToBoneName(2)="Body_FRFoot"
    SpeedRate=1.0000000
    bJumpToStart=true
    bWipeoutAtEnd=true
    bStopAfterWipeout=true
    fTimeBeforeDisappear=10.0000000
    fWipeoutRotationRate=2000.0000000
    IdleAnim="iceslideIdle"
    LeftAnim="iceslideLeft"
    RightAnim="iceslideRight"
    RollAnim="iceSlideRoll"
    UpAnim="iceslideIdle"
    DownAnim="iceslideIdle"
    JumpLeftAnim="iceSlideJump_2"
    JumpRightAnim="iceSlideJump_1"
    JumpLoopAnim="iceslidejump"
    JumpLandAnim="iceslideLand"
    Mesh=SkeletalMesh'HPModels.skTukeMesh'
    AmbientGlow=65
    bBlockActors=false
    bBlockPlayers=false
}