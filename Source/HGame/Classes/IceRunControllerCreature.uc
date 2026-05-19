class IceRunControllerCreature extends IceRunController
    notplaceable;

var SlidingCreature creature;
var bool bTouchingKenai;
var bool bKenaiInFront;
var bool bWaitToDisappear;
var float fDisappearTimer;
var IceRunController KenaiIceRunController;
var float fSpeedAdjustment;
var float fOffsetGoal;
var bool bKodaSawMe;

function Init(Actor A)
{
    super(AttachedToTargetController).Init(A);
    creature = SlidingCreature(A);
    IdleAnim = creature.IdleAnim;
    LeftAnim = creature.LeftAnim;
    RightAnim = creature.RightAnim;
    JumpLeftAnim = creature.JumpLeftAnim;
    JumpRightAnim = creature.JumpRightAnim;
    JumpLoopAnim = creature.JumpLoopAnim;
    JumpLandAnim = creature.JumpLandAnim;
    KenaiIceRunController = Kenai(Level.PlayerHeroActor).MyIceRunController;
    return;
}

function Start(bool bShowPawn, optional bool bJumpToStart, optional InterpolationPoint startIP)
{
    SetOffset(true, creature.StartingOffset);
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
    // End:0x8E
    if(creature.IPEnd != IP)
    {
        // End:0x80
        if(creature.IPEnd == IP.Next)
        {
            // End:0x53
            if(Rand(2) == 0)
            {
                fOffsetGoal = GetPathMaxOffset(true);                
            }
            else
            {
                fOffsetGoal = GetPathMinOffset(true);
            }
            bUseDesiredOffset = true;
            // End:0x80
            if(creature.bWipeoutAtEnd)
            {
                StartWipeOut();
            }
        }
        super(AttachedToTargetController).OnArrivedAtPathPoint(IP);        
    }
    else
    {
        StartDisappear();
    }
    return;
}

event CollideWithObject(Actor collideObject)
{
    LogInternal((string(self) $ " CollideWithObject ") $ string(collideObject));
    // End:0x62
    if(collideObject == creature)
    {
        // End:0x4C
        if(Rand(2) == 0)
        {
            fOffsetGoal = GetPathMaxOffset(true);            
        }
        else
        {
            fOffsetGoal = GetPathMinOffset(true);
        }
        StartDisappear();        
    }
    else
    {
        // End:0xBA
        if(collideObject.__NFUN_303__('BearHero'))
        {
            AvoidTouching(BearHero(collideObject).MyAttachedController);
            // End:0xB7
            if(creature.__NFUN_303__('SlidingCreatureMoose'))
            {
                SlidingCreatureMoose(creature).PlayCollideWithBearDialog();
            }            
        }
        else
        {
            // End:0xEA
            if(collideObject.__NFUN_303__('SlidingCreature'))
            {
                AvoidTouching(SlidingCreature(collideObject).MyAttachedController);                
            }
            else
            {
                // End:0x104
                if(Rand(2) == 0)
                {
                    fOffsetGoal = GetPathMaxOffset(true);                    
                }
                else
                {
                    fOffsetGoal = GetPathMinOffset(true);
                }
                bUseDesiredOffset = true;
                StartWipeOut();
            }
        }
    }
    return;
}

function StartWipeOut()
{
    fWipeoutTime = FRand() + 1.0000000;
    bWipeoutRotateYaw = true;
    fWipeoutTimer = 0.0000000;
    fRotationRate = byte(Rand(3) + 1) * creature.fWipeoutRotationRate;
    iWipeoutRotateYaw = PathTarget.Rotation.Yaw;
    LogInternal(string(self) $ " StartWipeout ");
    // End:0xEA
    if(((AttachedActor.__NFUN_303__('SlidingCreatureRutt') || AttachedActor.__NFUN_303__('SlidingCreatureTuke')) || AttachedActor.__NFUN_303__('SlidingCreatureRabbit')) || AttachedActor.__NFUN_303__('SlidingCreatureChipmunk'))
    {
        AttachedActor.__NFUN_259__(AttachedCreature(AttachedActor).SpinCrashAnim,, 0.1200000);
    }
    return;
}

function StartDisappear()
{
    fDisappearTimer = 0.0000000;
    bWaitToDisappear = true;
    // End:0x3B
    if(creature.__NFUN_303__('SlidingCreatureMoose'))
    {
        SlidingCreatureMoose(creature).PlayDissappearingDialog();
    }
    return;
}

function DoneWithWipeout()
{
    bWipeoutRotateYaw = false;
    AttachedActor.DesiredRotation = Target.Rotation;
    bUseDesiredOffset = true;
    // End:0xA8
    if(((AttachedActor.__NFUN_303__('SlidingCreatureRutt') || AttachedActor.__NFUN_303__('SlidingCreatureTuke')) || AttachedActor.__NFUN_303__('SlidingCreatureRabbit')) || AttachedActor.__NFUN_303__('SlidingCreatureChipmunk'))
    {
        AttachedActor.__NFUN_259__(AttachedCreature(AttachedActor).IdleAnim,, 0.1200000);
    }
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
    // End:0x173
    if(bWaitToDisappear)
    {
        fDisappearTimer += DeltaTime;
        // End:0x173
        if(fDisappearTimer > fWipeoutTime)
        {
            // End:0x94
            if(creature.bStopAfterWipeout)
            {
                bWaitToDisappear = false;
                EffectsMgr.StopEffect();
                creature.SpeedRate = 0.0010000;
                LogInternal(" UpdateDisappearTime bStopAfterWipeout " $ string(creature));
            }
            // End:0x173
            if(creature.bDisappearAfterWipeout)
            {
                // End:0x11B
                if(!KenaiCanSeeMe())
                {
                    LogInternal(" bDisappearAfterWipeout Kenai can't see me Destroy " $ string(creature));
                    creature.SpeedRate = 0.0010000;
                    bWaitToDisappear = false;
                    creature.Destroy();                    
                }
                else
                {
                    LogInternal(" bDisappearAfterWipeout Kenai CAN see me " $ string(creature));
                    EffectsMgr.StopEffect();
                    creature.SpeedRate = 0.0010000;
                }
            }
        }
    }
    return;
}

function KodaHasLineOfSight()
{
    local Actor HitActor;
    local Vector HitLocation, HitNormal;

    // End:0xB2
    if(creature.__NFUN_303__('SlidingCreatureMoose'))
    {
        // End:0xB2
        if(bKodaSawMe == false)
        {
            HitActor = Trace(HitLocation, HitNormal, creature.Location, Kenai(Level.PlayerHeroActor).TrailingChar[0].Location, true);
            // End:0xB2
            if(HitActor.__NFUN_303__('SlidingCreatureMoose'))
            {
                Koda(Kenai(Level.PlayerHeroActor).TrailingChar[0]).PlayKodaSawMooseDialog();
                bKodaSawMe = true;
            }
        }
    }
    return;
}

function bool KenaiCanSeeMe()
{
    local int iPointDistance;
    local float fAlphaDiff;
    local bool bFoundDistance;
    local int iMaxPoints;
    local bool bInFrontOfKenai;

    bInFrontOfKenai = false;
    iMaxPoints = 5;
    fSpeedAdjustment = 1.0000000;
    bFoundDistance = KenaiIceRunController.PathTarget.PointDistanceToPathPawn(PathTarget, iMaxPoints, iPointDistance, fAlphaDiff);
    LogInternal((((((string(self) $ " KenaiCanSeeMe bFoundDistance ") $ string(bFoundDistance)) $ " iPointDistance ") $ string(iPointDistance)) $ " fAlphaDiff ") $ string(fAlphaDiff));
    // End:0xFE
    if(bFoundDistance)
    {
        // End:0xD8
        if(iPointDistance == 0)
        {
            bInFrontOfKenai = fAlphaDiff > byte(0);            
        }
        else
        {
            bInFrontOfKenai = iPointDistance > 0;
        }
        // End:0xFB
        if(iPointDistance > 20)
        {
            bInFrontOfKenai = false;
        }        
    }
    else
    {
        // End:0x142
        if(KenaiIceRunController.PathTarget.SamePath(PathTarget))
        {
            bInFrontOfKenai = KenaiIceRunController.PathTarget.FacesPawn(PathTarget);
        }
    }
    return bInFrontOfKenai;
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
    // End:0x18
    if(creature.bStayNearKenai)
    {
        TryToStayNearKenai();
    }
    KodaHasLineOfSight();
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
    return;
}

function OnBump(Actor Other)
{
    // End:0x21
    if(!Other.__NFUN_303__('Trigger'))
    {
        CollideWithObject(Other);
    }
    return;
}

function TryToStayNearKenai()
{
    local float fDist;
    local int iPointDistance;
    local float fAlphaDiff;
    local bool bFoundDistance;
    local int iMaxPoints;

    iMaxPoints = 5;
    fSpeedAdjustment = 1.0000000;
    bFoundDistance = PathTarget.PointDistanceToPathPawn(KenaiIceRunController.PathTarget, iMaxPoints, iPointDistance, fAlphaDiff);
    // End:0x16C
    if(bFoundDistance)
    {
        // End:0x6D
        if(iPointDistance == 0)
        {
            bKenaiInFront = fAlphaDiff > byte(0);            
        }
        else
        {
            bKenaiInFront = iPointDistance > 0;
        }
        // End:0x103
        if(bKenaiInFront)
        {
            fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
            // End:0xF5
            if(fDist > creature.fBehindDistance)
            {
                fSpeedAdjustment = 1.0000000 + (fDist / creature.fBehindDistance);                
            }
            else
            {
                fSpeedAdjustment = 1.1000000;
            }            
        }
        else
        {
            fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
            // End:0x169
            if(fDist > creature.fFrontDistance)
            {
                fSpeedAdjustment = creature.fFrontDistance / fDist;
            }
        }        
    }
    else
    {
        // End:0x2A2
        if(PathTarget.SamePath(KenaiIceRunController.PathTarget))
        {
            bKenaiInFront = PathTarget.FacesPawn(KenaiIceRunController.PathTarget);
            // End:0x239
            if(!bKenaiInFront)
            {
                fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
                // End:0x22B
                if(fDist > creature.fBehindDistance)
                {
                    fSpeedAdjustment = 1.0000000 + (fDist / creature.fBehindDistance);                    
                }
                else
                {
                    fSpeedAdjustment = 1.1000000;
                }                
            }
            else
            {
                fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
                // End:0x29F
                if(fDist > creature.fFrontDistance)
                {
                    fSpeedAdjustment = creature.fFrontDistance / fDist;
                }
            }            
        }
        else
        {
            bKenaiInFront = false;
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
        if((GetOffset(true)) < OtherController.GetOffset(true))
        {
            fOffsetGoal = (GetOffset(true)) - OtherController.AttachedActor.CollisionRadius;            
        }
        else
        {
            fOffsetGoal = (GetOffset(true)) + OtherController.AttachedActor.CollisionRadius;
        }
    }
    return;
}

function SetOffsetAndSpeed(float DeltaTime)
{
    // End:0x56
    if((!bFollowZ && !bHitWall) && !bWipeoutRotateYaw)
    {
        // End:0x4A
        if((GetOffset(true)) == fOffsetGoal)
        {
            fOffsetGoal = creature.StartingOffset;
        }
        SetDesiredOffset(true, fOffsetGoal);
    }
    bUseDesiredOffset = true;
    super(AttachedToTargetController).SetOffsetAndSpeed(DeltaTime);
    PathTarget.IPSpeed = PathTarget.IPSpeed * fSpeedAdjustment;
    return;
}

defaultproperties
{
    fSpeedAdjustment=1.0000000
    fStrafeSpeed=1.0000000
    FinishedState="StateWaiting"
    bUseDesiredOffset=true
    fAttachedStrafeSpeed=2.0000000
}