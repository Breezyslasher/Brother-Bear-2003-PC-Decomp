class SalmonRunControllerCreature extends SalmonRunController
    notplaceable;

var SalmonRunCreature creature;
var bool bTouchingKenai;
var bool bKenaiInFront;
var bool bWaitToDisappear;
var float fDisappearTimer;
var SalmonRunController KenaiSalmonRunController;
var float fSpeedAdjustment;
var float fOffsetGoal;

function Init(Actor A)
{
    super(AttachedToTargetController).Init(A);
    creature = SalmonRunCreature(A);
    IdleAnim = creature.IdleAnim;
    LeftAnim = creature.LeftAnim;
    RightAnim = creature.RightAnim;
    UpAnim = creature.UpAnim;
    DownAnim = creature.DownAnim;
    RollAnim = creature.RollAnim;
    KenaiSalmonRunController = Kenai(Level.PlayerHeroActor).MySalmonRunController;
    return;
}

function Start(bool bShowPawn, optional bool bJumpToStart, optional InterpolationPoint startIP)
{
    SetOffset(false, creature.StartingOffset);
    fOffsetGoal = creature.StartingOffset;
    super(AttachedToTargetController).Start(bShowPawn, bJumpToStart, startIP);
    return;
}

function SpawnObjects()
{
    local Vector vTargetSpawnSpot, vEffectSpawnSpot;
    local Class<EffectsManager> vEffectClass;

    vTargetSpawnSpot = creature.Location + Vec(0.0000000, 0.0000000, 678.0000000);
    vEffectSpawnSpot = creature.Location + Vec(0.0000000, 0.0000000, 876.0000000);
    vEffectClass = Class'HGame.EffectsManager';
    // End:0x15F
    if(EffectsMgr == none)
    {
        EffectsMgr = __NFUN_278__(vEffectClass,,, vEffectSpawnSpot);
        EffectsMgr.SetTheOwner(creature);
        EffectsMgr.ParticleClass[0] = creature.EffectParticleClass[0];
        EffectsMgr.ParticleClass[1] = creature.EffectParticleClass[1];
        EffectsMgr.ParticleClass[2] = creature.EffectParticleClass[2];
        EffectsMgr.AttachToBoneName[0] = creature.EffectAttachToBoneName[0];
        EffectsMgr.AttachToBoneName[1] = creature.EffectAttachToBoneName[1];
        EffectsMgr.AttachToBoneName[2] = creature.EffectAttachToBoneName[2];
    }
    // End:0x197
    if(PathTarget == none)
    {
        PathTarget = __NFUN_278__(Class'HGame.AttachedTargetCreature',, 'PathPawn', vTargetSpawnSpot);
        PathTarget.SetAttachedActor(creature);
    }
    return;
}

function OnArrivedAtPathPoint(InterpolationPoint IP)
{
    // End:0x26
    if(creature.IPEnd != IP)
    {
        super(AttachedToTargetController).OnArrivedAtPathPoint(IP);        
    }
    else
    {
        // End:0x43
        if(creature.bWipeoutAtEnd)
        {
            CollideWithObject(creature);
        }
    }
    return;
}

event CollideWithObject(Actor collideObject)
{
    // End:0x41
    if(collideObject == creature)
    {
        // End:0x2A
        if(Rand(2) == 0)
        {
            SetDesiredOffset(false, GetPathMaxOffset(false));            
        }
        else
        {
            SetDesiredOffset(false, GetPathMinOffset(false));
        }
        StartDisappear();        
    }
    else
    {
        // End:0x71
        if(collideObject.__NFUN_303__('BearHero'))
        {
            AvoidTouching(BearHero(collideObject).MyAttachedController);            
        }
        else
        {
            // End:0x9E
            if(collideObject.__NFUN_303__('SalmonRunCreature'))
            {
                AvoidTouching(SalmonRunCreature(collideObject).MyAttachedController);
            }
        }
    }
    return;
}

function AvoidTouching(AttachedToTargetController OtherController)
{
    // End:0x76
    if(OtherController != none)
    {
        // End:0x50
        if((GetOffset(false)) < OtherController.GetOffset(false))
        {
            fOffsetGoal = (GetOffset(false)) - OtherController.AttachedActor.CollisionRadius;            
        }
        else
        {
            fOffsetGoal = (GetOffset(false)) + OtherController.AttachedActor.CollisionRadius;
        }
    }
    return;
}

function StartWipeOut()
{
    fWipeoutTime = FRand() + 2.5000000;
    bWipeoutRotateYaw = true;
    fWipeoutTimer = 0.0000000;
    fRotationRate = byte(Rand(3) + 1) * creature.fWipeoutRotationRate;
    iWipeoutRotateYaw = PathTarget.Rotation.Yaw;
    return;
}

function StartDisappear()
{
    fDisappearTimer = 0.0000000;
    bWaitToDisappear = true;
    return;
}

function UpdateWipeoutRotation(float DeltaTime)
{
    super(AttachedToTargetController).UpdateWipeoutRotation(DeltaTime);
    UpdateDisappearTimer(DeltaTime);
    return;
}

function UpdateDisappearTimer(float DeltaTime)
{
    // End:0xEB
    if(bWaitToDisappear)
    {
        fDisappearTimer += DeltaTime;
        LogInternal((((string(self) $ " fDisappearTimer ") $ string(fDisappearTimer)) $ " fWipeoutTimer ") $ string(fWipeoutTimer));
        // End:0xEB
        if(fDisappearTimer > fWipeoutTime)
        {
            // End:0x9C
            if(creature.bStopAfterWipeout)
            {
                bWaitToDisappear = false;
                EffectsMgr.StopEffect();
                creature.GotoState('StateWaitingToDisappear');                
            }
            else
            {
                // End:0xEB
                if(creature.bDisappearAfterWipeout)
                {
                    LogInternal(" UpdateDisappearTime Destroy " $ string(creature));
                    bWaitToDisappear = false;
                    creature.Destroy();
                }
            }
        }
    }
    return;
}

function SetIPSpeed(float DeltaTime)
{
    super(AttachedToTargetController).SetIPSpeed(DeltaTime);
    PathTarget.IPSpeed *= creature.SpeedRate;
    return;
}

function OnTick(float DeltaTime)
{
    super(AttachedToTargetController).OnTick(DeltaTime);
    return;
}

function OnTouch(Actor Other)
{
    // End:0x21
    if(!Other.__NFUN_303__('Trigger'))
    {
        CollideWithObject(Other);
    }
    super(AttachedToTargetController).OnTouch(Other);
    return;
}

function OnBump(Actor Other)
{
    // End:0x21
    if(!Other.__NFUN_303__('Trigger'))
    {
        CollideWithObject(Other);
    }
    super(AttachedToTargetController).OnBump(Other);
    return;
}

function SetOffsetAndSpeed(float DeltaTime)
{
    // End:0x49
    if(!bFollowZ && !bHitWall)
    {
        // End:0x3D
        if((GetOffset(false)) == fOffsetGoal)
        {
            fOffsetGoal = creature.StartingOffset;
        }
        SetDesiredOffset(false, fOffsetGoal);
    }
    bUseDesiredOffset = true;
    super(AttachedToTargetController).SetOffsetAndSpeed(DeltaTime);
    PathTarget.IPSpeed = PathTarget.IPSpeed * fSpeedAdjustment;
    return;
}

defaultproperties
{
    IdleAnim="swim"
    LeftAnim="swim"
    RightAnim="swim"
    RollAnim="swim"
    FinishedState="StateWaiting"
    bUseDesiredOffset=true
}