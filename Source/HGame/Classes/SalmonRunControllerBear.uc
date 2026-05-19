class SalmonRunControllerBear extends SalmonRunController
    notplaceable;

const BUBBLE_STREAM = 0;
const BUBBLE_EXPLOSION = 1;

enum enumSalmonAnimSet
{
    _ANIM_SwipeUp,                  // 0
    _ANIM_SwipeDown,                // 1
    _ANIM_SwipeNeutral,             // 2
    _ANIM_SwipeNone                 // 3
};

var BearHero bear;
var float fMaxBearPitch;
var float fMinBearPitch;
var SalmonRunControllerBear.enumSalmonAnimSet SalmonAnimType;
var name SwipeSalmonAnim;
var name SwipeSalmonUpAnim;
var name SwipeSalmonDownAnim;
var int DesiredPitch;
var float fRotationSpeed;
var float fHeadLookMinDuration;
var float fHeadLookVarDuration;
var float fHeadLookTime;
var float fTimeBetweenHeadLookChances;
var float fChanceOfHeadLook;
var float fTimeToNextHeadLookChance;
var float fMaxLookDistance;
var string SalmonRunWipeoutSounds[6];
var Sound SpeedRushSounds[2];
var bool bGoingFast;
var float fGoingFastThreshold;
var Sound LogImpactSounds[3];
var Sound RockImpactSounds[3];
var Sound OtherBearImpactSounds[3];

function Init(Actor A)
{
    super(AttachedToTargetController).Init(A);
    bear = BearHero(A);
    return;
}

function SpawnObjects()
{
    local Vector vTargetSpawnSpot, vEffectSpawnSpot;
    local Class<EffectsManager> vEffectClass;

    vTargetSpawnSpot = AttachedActor.Location + Vec(0.0000000, 0.0000000, 222.0000000);
    vEffectSpawnSpot = AttachedActor.Location + Vec(0.0000000, 0.0000000, 444.0000000);
    vEffectClass = Class'HGame.SalmonRunEffectKenai';
    // End:0x81
    if(EffectsMgr == none)
    {
        EffectsMgr = __NFUN_278__(vEffectClass,,, vEffectSpawnSpot);
    }
    // End:0xBE
    if(PathTarget == none)
    {
        PathTarget = __NFUN_278__(Class'HGame.AttachedTargetBear',, 'PathPawn', vTargetSpawnSpot);
        AttachedTargetBear(PathTarget).SetAttachedActor(bear);
    }
    return;
}

function OnBeginState()
{
    super(AttachedToTargetController).OnBeginState();
    bear.Enable('AnimEnd');
    // End:0x5F
    if(bear.IsLeadChar())
    {
        bear.TrailingChar[0].bHidden = true;
        bear.TrailingChar[0].GotoState('stateIdle');
    }
    SalmonAnimType = 3;
    SalmonRunWipeoutSounds[0] = "pc_ken_kenaiEmotes_7";
    SalmonRunWipeoutSounds[1] = "pc_ken_kenaiEmotes_23";
    SalmonRunWipeoutSounds[2] = "pc_ken_kenaiEmotes_20";
    SalmonRunWipeoutSounds[3] = "pc_ken_kenaiEmotes_22";
    SalmonRunWipeoutSounds[4] = "pc_ken_kenaiEmotes_24";
    SalmonRunWipeoutSounds[5] = "pc_ken_kenaiEmotes_25";
    LogImpactSounds[0] = Sound'HPSounds.Events.IRun_log_impact1';
    LogImpactSounds[1] = Sound'HPSounds.Events.IRun_log_impact2';
    LogImpactSounds[2] = Sound'HPSounds.Events.IRun_log_impact3';
    RockImpactSounds[0] = Sound'HPSounds.Events.IRun_Rock_impact1';
    RockImpactSounds[1] = Sound'HPSounds.Events.IRun_Rock_impact2';
    RockImpactSounds[2] = Sound'HPSounds.Events.IRun_Rock_impact3';
    return;
}

function OnEndState()
{
    LogInternal("ON END STATE setting DesiredRotation.Pitch");
    AttachedActor.DesiredRotation.Pitch = 0;
    super(AttachedToTargetController).OnEndState();
    // End:0x77
    if(bear.IsLeadChar())
    {
        bear.TrailingChar[0].bHidden = false;
    }
    return;
}

function BeginCamera()
{
    PrevCamTargetAttachTo = bear.Cam.CamTarget.aAttachedTo;
    PrevCamMaxPitch = BearsCam(bear.Cam).fCurrentMaxPitch;
    PrevCamMinPitch = BearsCam(bear.Cam).fCurrentMinPitch;
    PrevCamLookAtDistance = bear.Cam.CurrentSet.fLookAtDistance;
    PrevCamRotTightness = bear.Cam.CurrentSet.fRotTightness;
    bear.Cam.CamTarget.SetAttachedTo(Target);
    bear.Cam.SetMaxPitch(CamMaxPitch);
    bear.Cam.SetMinPitch(CamMinPitch);
    bear.Cam.SetRotTightness(CamRotTightness);
    return;
}

function EndCamera()
{
    bear.Cam.CamTarget.SetAttachedTo(PrevCamTargetAttachTo);
    bear.Cam.SetOffset(bear.Cam.CurrentSet.vLookAtOffset);
    bear.Cam.SetMaxPitch(PrevCamMaxPitch);
    bear.Cam.SetMinPitch(PrevCamMinPitch);
    bear.Cam.SetDistance(PrevCamLookAtDistance);
    bear.Cam.SetRotTightness(PrevCamRotTightness);
    return;
}

event OnPlayerTick(float DeltaTime)
{
    super(AttachedToTargetController).OnPlayerTick(DeltaTime);
    BearsCam(bear.Cam).SetRotationYaw(bear.Cam.CamTarget.Rotation.Yaw);
    BearsCam(bear.Cam).fBaseX = 0.0000000;
    return;
}

function bool CanPickUpSalmon(Salmon S)
{
    return IsFacing(S);
    return;
}

function TouchedSalmon(Salmon S)
{
    local int I, Count, bSwipeUp, iSwipeDown, iSwipeNeutral;

    local float fDiff;

    fDiff = S.Location.Z - bear.Location.Z;
    // End:0x62
    if(S.Location.Z > bear.Location.Z)
    {
        SwipeSalmonUp();        
    }
    else
    {
        // End:0x9B
        if(S.Location.Z < (bear.Location.Z - byte(100)))
        {
            SwipeSalmonDown();            
        }
        else
        {
            SwipeSalmonNeutral();
        }
    }
    return;
}

function OnAnimEnd()
{
    // End:0x54
    if(((AttachedActor.AnimSequence == SwipeSalmonAnim) || AttachedActor.AnimSequence == SwipeSalmonUpAnim) || AttachedActor.AnimSequence == SwipeSalmonDownAnim)
    {
        SalmonAnimType = 3;
    }
    super(AttachedToTargetController).OnAnimEnd();
    return;
}

function OnLanded(Vector HitNormal)
{
    AttachedActor.SetPhysics(1);
    return;
}

function OnBump(Actor Other)
{
    LogInternal((string(self) $ " OnBump() Other ") $ string(Other));
    // End:0x5C
    if(Other.__NFUN_303__('HProp'))
    {
        // End:0x59
        if(HProp(Other).bPickupOnTouch == false)
        {
            CollideWithObject(Other);
        }        
    }
    else
    {
        // End:0x7D
        if(!Other.__NFUN_303__('Trigger'))
        {
            CollideWithObject(Other);
        }
    }
    return;
}

function OnTouch(Actor Other)
{
    LogInternal((string(self) $ " OnTouch() Other ") $ string(Other));
    // End:0x5D
    if(Other.__NFUN_303__('HProp'))
    {
        // End:0x5A
        if(HProp(Other).bPickupOnTouch == false)
        {
            CollideWithObject(Other);
        }        
    }
    else
    {
        // End:0x7E
        if(!Other.__NFUN_303__('Trigger'))
        {
            CollideWithObject(Other);
        }
    }
    return;
}

event OnHitWall(Vector HitNormal, Actor HitWall)
{
    local Vector upDir;

    // End:0x158
    if(!bWipeout)
    {
        LogInternal(string(self) $ "OnHitWall() ");
        upDir = Vec(0.0000000, 0.0000000, 1.0000000) >> PathTarget.Rotation;
        LogInternal((("OnHitWall() upDir " $ string(upDir)) $ " HitNormal ") $ string(HitNormal));
        // End:0xF0
        if(Facing(HitNormal, upDir))
        {
            LogInternal("OnHitWall() SetDesiredOffset Min " $ string(GetPathMinOffset(false)));
            // End:0xDF
            if((GetOffset(false)) > byte(0))
            {
                SetDesiredOffset(false, 0.0000000);                
            }
            else
            {
                SetDesiredOffset(false, GetPathMinOffset(false));
            }            
        }
        else
        {
            LogInternal("OnHitWall() SetDesiredOffset Max " $ string(GetPathMaxOffset(false)));
            // End:0x13C
            if((GetOffset(false)) < byte(0))
            {
                SetDesiredOffset(false, 0.0000000);                
            }
            else
            {
                SetDesiredOffset(false, GetPathMaxOffset(false));
            }
        }
        bUseDesiredOffset = true;
        StartWipeOut();
    }
    return;
}

event CollideWithObject(Actor collideObject)
{
    // End:0xC8
    if(!bWipeout)
    {
        SetDesiredOffset(false, 0.0000000);
        bUseDesiredOffset = true;
        LoseAFish();
        StartWipeOut();
        // End:0x5A
        if(collideObject.__NFUN_303__('LogWaterlogged'))
        {
            bear.__NFUN_264__(LogImpactSounds[Rand(3)], 1);            
        }
        else
        {
            // End:0x9C
            if(collideObject.__NFUN_303__('RockGroup') || collideObject.__NFUN_303__('RockRiverPancake'))
            {
                bear.__NFUN_264__(RockImpactSounds[Rand(3)], 1);
            }
        }
        // End:0xC8
        if(collideObject.__NFUN_303__('SalmonRunCreatureOtherBear'))
        {
            bear.__NFUN_264__(OtherBearImpactSounds[Rand(3)], 1);
        }
    }
    return;
}

function StartWipeOut()
{
    // End:0x41
    if(!bWipeout)
    {
        bear.__NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ SalmonRunWipeoutSounds[Rand(6)], Class'Engine.Sound')), 5);
    }
    super(AttachedToTargetController).StartWipeOut();
    return;
}

function DoneWithWipeout()
{
    return;
}

function LoseAFish()
{
    local int iFishCount;
    local Salmon S;
    local Vector spawnSpot;

    iFishCount = bear.GetSalmonAmount();
    // End:0x72
    if(iFishCount > 0)
    {
        spawnSpot = EffectsMgr.Location;
        S = Salmon(FancySpawn(Class'HGame.SalmonYellow',,, spawnSpot,, true));
        // End:0x72
        if(S != none)
        {
            S.FreeFish(bear);
        }
    }
    return;
}

function HeadLook(float DeltaTime)
{
    // End:0x3D
    if(fHeadLookTime == byte(0))
    {
        fTimeToNextHeadLookChance -= DeltaTime;
        // End:0x3A
        if(fTimeToNextHeadLookChance < byte(0))
        {
            fTimeToNextHeadLookChance = fTimeBetweenHeadLookChances;
            DoHeadLook(DeltaTime);
        }        
    }
    else
    {
        UpdateHeadLook(DeltaTime);
    }
    return;
}

function UpdateHeadLook(float DeltaTime)
{
    fHeadLookTime -= DeltaTime;
    // End:0x32
    if(fHeadLookTime <= byte(0))
    {
        bear.StopHeadLook();
        fHeadLookTime = 0.0000000;
    }
    return;
}

function DoHeadLook(float DeltaTime)
{
    local Salmon CurrentSalmon;
    local float fDist;

    // End:0xA5
    if(fChanceOfHeadLook > byte(Rand(100)))
    {
        // End:0xA4
        foreach AllActors(Class'HGame.Salmon', CurrentSalmon)
        {
            // End:0xA0
            if(((CurrentSalmon != none) && IsFacing(CurrentSalmon)) && !CurrentSalmon.bBeingCarriedInMouth)
            {
                fDist = VSize2D(PathTarget.Location - CurrentSalmon.Location);
                // End:0x89
                if(fDist < fMaxLookDistance)
                {
                }
                bear.MakeHeadWatchActor(CurrentSalmon);
                // End:0xA3
                continue;
            }
            // End:0xA4
            break;            
        }        
    }
    return;
}

function float CalculateCurrentSpeed(float DeltaTime)
{
    // End:0x2B
    if(bWipeout)
    {
        return fCrashDeaccelerationRate * PathTarget.CurrentIP.DesiredSpeed;        
    }
    else
    {
        // End:0x79
        if(PathTarget.CurrentIP.DesiredSpeed > fGoingFastThreshold)
        {
            // End:0x76
            if(bGoingFast == false)
            {
                bGoingFast = true;
                bear.__NFUN_264__(SpeedRushSounds[Rand(2)]);
            }            
        }
        else
        {
            bGoingFast = false;
        }
        return PathTarget.CurrentIP.DesiredSpeed;
    }
    return;
}

function SwipeSalmonUp()
{
    // End:0x59
    if(bool(SalmonAnimType) != bool(0))
    {
        AttachedActor.__NFUN_259__(SwipeSalmonUpAnim, 1.5000000, 0.1200000);
        SalmonAnimType = 0;
        AnimType = 0;
        EffectsMgr.PlayEffect(0);
        EffectsMgr.PlayEffect(1);
    }
    return;
}

function SwipeSalmonDown()
{
    // End:0x59
    if(bool(SalmonAnimType) != bool(1))
    {
        AttachedActor.__NFUN_259__(SwipeSalmonDownAnim, 1.5000000, 0.1200000);
        SalmonAnimType = 1;
        AnimType = 0;
        EffectsMgr.PlayEffect(0);
        EffectsMgr.PlayEffect(1);
    }
    return;
}

function SwipeSalmonNeutral()
{
    // End:0x59
    if(bool(SalmonAnimType) != bool(2))
    {
        AttachedActor.__NFUN_259__(SwipeSalmonAnim, 1.5000000, 0.1200000);
        SalmonAnimType = 2;
        AnimType = 0;
        EffectsMgr.PlayEffect(0);
        EffectsMgr.PlayEffect(1);
    }
    return;
}

function SetDownAnimation()
{
    // End:0x55
    if((bool(AnimType) != bool(5)) && bool(SalmonAnimType) == bool(3))
    {
        AttachedActor.__NFUN_260__(UpAnim,, 0.1200000);
        AnimType = 5;
        SalmonAnimType = 3;
        EffectsMgr.PlayEffect(0);
    }
    return;
}

function SetUpAnimation()
{
    // End:0x55
    if((bool(AnimType) != bool(4)) && bool(SalmonAnimType) == bool(3))
    {
        AttachedActor.__NFUN_260__(UpAnim,, 0.1200000);
        AnimType = 4;
        SalmonAnimType = 3;
        EffectsMgr.PlayEffect(0);
    }
    return;
}

function SetIdleAnimation()
{
    // End:0x55
    if((bool(AnimType) != bool(1)) && bool(SalmonAnimType) == bool(3))
    {
        AttachedActor.__NFUN_260__(IdleAnim,, 0.1200000);
        AnimType = 1;
        SalmonAnimType = 3;
        EffectsMgr.PlayEffect(0);
    }
    return;
}

function ModifyNewRotation(float DeltaTime)
{
    local float fRatio, fDiff, fTargetPitch, fCurrPitch;

    fTargetPitch = byte(AttachedActor.DesiredRotation.Pitch);
    fCurrPitch = byte(AttachedActor.Rotation.Pitch);
    DesiredPitch = bool(fTargetPitch);
    // End:0x68
    if((IsUpArrowDown()) || bool(SalmonAnimType) == bool(0))
    {
        DesiredPitch = bool(fMaxBearPitch);        
    }
    else
    {
        // End:0x8D
        if((IsDownArrowDown()) || bool(SalmonAnimType) == bool(1))
        {
            DesiredPitch = bool(fMinBearPitch);
        }
    }
    // End:0xAA
    if(fCurrPitch > byte(32768))
    {
        fCurrPitch -= byte(65535);
    }
    // End:0xC7
    if(fCurrPitch < byte(32768))
    {
        fCurrPitch += byte(65535);
    }
    fDiff = byte(DesiredPitch) - fCurrPitch;
    fRatio = DeltaTime * fRotationSpeed;
    // End:0x106
    if(fRatio > 1.0000000)
    {
        fRatio = 1.0000000;
    }
    AttachedActor.DesiredRotation.Pitch = bool(byte(AttachedActor.Rotation.Pitch) + (fDiff * fRatio));
    return;
}

function KillHero(bool bImmediateDeath)
{
    // End:0x4B
    if(bear.IsLeadChar())
    {
        HPConsole(Kenai(bear).Player.Console).ConsoleCommand("RestartLevel");
    }
    return;
}

defaultproperties
{
    fMaxBearPitch=7000.0000000
    fMinBearPitch=-7000.0000000
    SwipeSalmonAnim="swimEat"
    SwipeSalmonUpAnim="swimEat"
    SwipeSalmonDownAnim="swimEat"
    fRotationSpeed=1.0000000
    fHeadLookMinDuration=1.0000000
    fHeadLookVarDuration=2.0000000
    fTimeBetweenHeadLookChances=2000.0000000
    fMaxLookDistance=10.0000000
    SpeedRushSounds(0)=Sound'HPSounds.Events.SRun_Speed_Rush1'
    SpeedRushSounds(1)=Sound'HPSounds.Events.SRun_Speed_Rush2'
    fGoingFastThreshold=660.0000000
    OtherBearImpactSounds(0)=Sound'HPSounds.Events.SRun_bear_bear_impact1'
    OtherBearImpactSounds(1)=Sound'HPSounds.Events.SRun_bear_bear_impact2'
    OtherBearImpactSounds(2)=Sound'HPSounds.Events.SRun_bear_bear_impact3'
    bFloatWhenNoButtonDown=true
    fFloatSpeed=300.0000000
    fStrafeSpeed=0.0180000
    fCrashDeaccelerationRate=0.4000000
    IdleAnim="swimstroke"
    LeftAnim="swimUpDown"
    RightAnim="swimUpDown"
    UpAnim="swimUpDown"
    DownAnim="swimUpDown"
    bControlCamera=true
    CamMaxPitch=0.0000000
    CamMinPitch=0.0000000
    CamLookAtDistance=200.0000000
    CamRotTightness=1.0000000
    Tag="SalmonRunControllerBear"
}