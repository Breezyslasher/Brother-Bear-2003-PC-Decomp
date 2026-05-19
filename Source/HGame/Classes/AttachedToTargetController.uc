class AttachedToTargetController extends Actor
    notplaceable;

enum enumAnimSet
{
    _ANIM_None,                     // 0
    _ANIM_Idle,                     // 1
    _ANIM_Left,                     // 2
    _ANIM_Right,                    // 3
    _ANIM_Up,                       // 4
    _ANIM_Down,                     // 5
    _ANIM_Roll,                     // 6
    _ANIM_Jump                      // 7
};

var Actor AttachedActor;
var bool bLeftRight;
var bool bUpDown;
var Actor Target;
var Actor PrevTickParent;
var Vector vOffset;
var bool bFollowZ;
var bool bNoOffsetMovement;
var bool bIgnoreFollowZ;
var float fStoreZ;
var bool bFloatWhenNoButtonDown;
var float fFloatSpeed;
var float fStrafeSpeed;
var float fCrashDeaccelerationRate;
var Vector vNextLocation;
var Vector vPrevLocation;
var name IdleAnim;
var name LeftAnim;
var name RightAnim;
var name UpAnim;
var name DownAnim;
var name RollAnim;
var bool bRolling;
var bool bJumping;
var name FinishedState;
var bool bControlCamera;
var BaseCamTarget PrevCamTarget;
var Actor PrevCamTargetAttachTo;
var float PrevCamMaxPitch;
var float PrevCamMinPitch;
var float PrevCamLookAtDistance;
var float PrevCamRotTightness;
var float PrevCamFoV;
var float CamMaxPitch;
var float CamMinPitch;
var float CamLookAtDistance;
var float CamRotTightness;
var float CamFoV;
var AttachedTarget PathTarget;
var float fStartTimeDelay;
var float SavedMinHitWall;
var Vector SavedAcceleration;
var bool bHitWall;
var Vector vDesiredOffset;
var bool bUseDesiredOffset;
var bool bWipeoutRotateYaw;
var bool bWipeout;
var int iWipeoutRotateYaw;
var float fWipeoutTime;
var float fWipeoutTimer;
var float fRotationRate;
var float fAttachedStrafeSpeed;
var AttachedToTargetController.enumAnimSet AnimType;
var EffectsManager EffectsMgr;

function Init(Actor A)
{
    AttachedActor = A;
    return;
}

function Start(bool bShowPawn, optional bool bJumpToStart, optional InterpolationPoint startIP)
{
    SpawnObjects();
    PathTarget.bHidden = !bShowPawn;
    // End:0x41
    if(startIP == none)
    {
        PathTarget.Start(bJumpToStart);        
    }
    else
    {
        PathTarget.StartAtPoint(startIP);
    }
    Target = PathTarget;
    AttachedActor.GotoState('StateAttachedToTarget');
    return;
}

function SpawnObjects()
{
    local Vector vTargetSpawnSpot, vEffectSpawnSpot;
    local Class<EffectsManager> vEffectClass;

    vTargetSpawnSpot = AttachedActor.Location + Vec(0.0000000, 0.0000000, 678.0000000);
    vEffectSpawnSpot = AttachedActor.Location + Vec(0.0000000, 0.0000000, 876.0000000);
    vEffectClass = Class'HGame.EffectsManager';
    // End:0x95
    if(EffectsMgr == none)
    {
        EffectsMgr = __NFUN_278__(vEffectClass,,, vEffectSpawnSpot);
        EffectsMgr.SetTheOwner(AttachedActor);
    }
    // End:0xCD
    if(PathTarget == none)
    {
        PathTarget = __NFUN_278__(Class'HGame.AttachedTarget',, 'PathPawn', vTargetSpawnSpot);
        PathTarget.SetAttachedActor(AttachedActor);
    }
    return;
}

event Destroyed()
{
    // End:0x17
    if(PathTarget != none)
    {
        PathTarget.Destroy();
    }
    super.Destroyed();
    return;
}

function OnArrivedAtPathPoint(InterpolationPoint IP)
{
    CapOffsetAndSpeed();
    CheckFollowZ(IP);
    SetForwardSwitches(IP);
    return;
}

function float GetPathMaxOffsetNonPenalty(bool bYAxis)
{
    // End:0x21
    if(bYAxis)
    {
        return PathTarget.GetMaxOffsetNonPenalty().Y;        
    }
    else
    {
        return PathTarget.GetMaxOffsetNonPenalty().Z;
    }
    return;
}

function float GetPathMinOffsetNonPenalty(bool bYAxis)
{
    // End:0x21
    if(bYAxis)
    {
        return PathTarget.GetMinOffsetNonPenalty().Y;        
    }
    else
    {
        return PathTarget.GetMinOffsetNonPenalty().Z;
    }
    return;
}

function float GetPathMaxOffset(bool bYAxis)
{
    // End:0x21
    if(bYAxis)
    {
        return PathTarget.GetMaxOffset().Y;        
    }
    else
    {
        return PathTarget.GetMaxOffset().Z;
    }
    return;
}

function float GetPathMinOffset(bool bYAxis)
{
    // End:0x21
    if(bYAxis)
    {
        return PathTarget.GetMinOffset().Y;        
    }
    else
    {
        return PathTarget.GetMinOffset().Z;
    }
    return;
}

function float GetOffset(bool bYAxis)
{
    // End:0x17
    if(bYAxis)
    {
        return vOffset.Y;        
    }
    else
    {
        return vOffset.Z;
    }
    return;
}

function SetOffset(bool bYAxis, float off)
{
    // End:0x1C
    if(bYAxis)
    {
        vOffset.Y = off;        
    }
    else
    {
        vOffset.Z = off;
    }
    return;
}

function float GetDesiredOffset(bool bYAxis)
{
    // End:0x17
    if(bYAxis)
    {
        return vDesiredOffset.Y;        
    }
    else
    {
        return vDesiredOffset.Z;
    }
    return;
}

function SetDesiredOffset(bool bYAxis, float off)
{
    // End:0x1C
    if(bYAxis)
    {
        vDesiredOffset.Y = off;        
    }
    else
    {
        vDesiredOffset.Z = off;
    }
    return;
}

function SetForwardSwitches(InterpolationPoint IP)
{
    local int Count, Size, k;
    local float fMinBound, fMaxBound, pathMaxOffset, pathMinOffset, Offset;

    local bool bYAxis;

    Count = 0;
    J0x07:

    // End:0x67 [Loop If]
    if(((IP.Switches_Forward[Count].PathName != ' ') && IP.Switches_Forward[Count].PathName != 'None') && Count < 8)
    {
        Count++;
        // [Loop Continue]
        goto J0x07;
    }
    // End:0x1AE
    if(Count > 1)
    {
        // End:0x86
        if(bLeftRight)
        {
            bYAxis = true;            
        }
        else
        {
            // End:0x9A
            if(bUpDown)
            {
                bYAxis = false;                
            }
            else
            {
                bYAxis = true;
            }
        }
        Offset = GetOffset(bYAxis);
        pathMaxOffset = GetPathMaxOffset(bYAxis);
        pathMinOffset = GetPathMinOffset(bYAxis);
        Size = bool(pathMaxOffset + pathMinOffset) / Count;
        k = 0;
        J0xF9:

        // End:0x1AE [Loop If]
        if(k < Count)
        {
            fMinBound = -pathMinOffset + byte(k * Size);
            fMaxBound = -pathMinOffset + byte((k + 1) * Size);
            // End:0x185
            if((Offset >= fMinBound) && Offset <= fMaxBound)
            {
                IP.Switches_Forward[k].Chance = 100.0000000;
                // [Explicit Continue]
                goto J0x1A4;
            }
            IP.Switches_Forward[k].Chance = 0.0000000;
            J0x1A4:

            k++;
            // [Loop Continue]
            goto J0xF9;
        }
    }
    return;
}

function CheckFollowZ(InterpolationPoint IP)
{
    local int I;
    local bool bPrevFollowZ;

    bPrevFollowZ = bFollowZ;
    // End:0x6B
    if(!bIgnoreFollowZ)
    {
        bFollowZ = false;
        I = 0;
        J0x27:

        // End:0x6B [Loop If]
        if(I < 8)
        {
            // End:0x61
            if(IP.Events[I] == 'FollowZ')
            {
                bFollowZ = true;
                bNoOffsetMovement = true;
            }
            I++;
            // [Loop Continue]
            goto J0x27;
        }
    }
    // End:0x82
    if(bPrevFollowZ != bFollowZ)
    {
        FollowZChanged();
    }
    return;
}

function FollowZChanged()
{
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
        return PathTarget.CurrentIP.DesiredSpeed;
    }
    return;
}

function SetIPSpeed(float DeltaTime)
{
    local float fDesiredSpeed, fPenaltyRatioY, fPenaltyRatioZ;
    local Vector vMaxPenalty, vMinPenalty;
    local bool YAxis, ZAxis;
    local float fCurrOffset, fFullOffset, fOffsetNonPenalty;

    YAxis = true;
    ZAxis = false;
    // End:0x448
    if(PathTarget.CurrentIP != none)
    {
        fDesiredSpeed = PathTarget.CurrentIP.DesiredSpeed;
        vMaxPenalty = PathTarget.CurrentIP.MaxPenalty;
        vMinPenalty = PathTarget.CurrentIP.MinPenalty;
        PathTarget.IPSpeed = CalculateCurrentSpeed(DeltaTime);
        // End:0x257
        if(bLeftRight)
        {
            fCurrOffset = GetOffset(YAxis);
            // End:0x189
            if(fCurrOffset >= byte(0))
            {
                fFullOffset = GetPathMaxOffset(YAxis);
                fOffsetNonPenalty = GetPathMaxOffsetNonPenalty(YAxis);
                // End:0x104
                if(fOffsetNonPenalty > byte(0))
                {
                    fCurrOffset -= fOffsetNonPenalty;
                    fFullOffset -= fOffsetNonPenalty;
                }
                // End:0x186
                if((fCurrOffset > byte(0)) && fFullOffset > byte(0))
                {
                    // End:0x15A
                    if(vMaxPenalty.Y < 1.0000000)
                    {
                        fPenaltyRatioY = 1.0000000 - (vMaxPenalty.Y * (fCurrOffset / fFullOffset));                        
                    }
                    else
                    {
                        fPenaltyRatioY = 1.0000000 + ((vMaxPenalty.Y - 1.0000000) * (fCurrOffset / fFullOffset));
                    }
                }                
            }
            else
            {
                fFullOffset = GetPathMinOffset(YAxis);
                fOffsetNonPenalty = GetPathMinOffsetNonPenalty(YAxis);
                // End:0x1D1
                if(fOffsetNonPenalty > byte(0))
                {
                    fCurrOffset += fOffsetNonPenalty;
                    fFullOffset -= fOffsetNonPenalty;
                }
                // End:0x257
                if((fCurrOffset < byte(0)) && fFullOffset > byte(0))
                {
                    // End:0x229
                    if(vMinPenalty.Y < 1.0000000)
                    {
                        fPenaltyRatioY = 1.0000000 - (vMinPenalty.Y * (-fCurrOffset / fFullOffset));                        
                    }
                    else
                    {
                        fPenaltyRatioY = 1.0000000 + ((vMinPenalty.Y - 1.0000000) * (-fCurrOffset / fFullOffset));
                    }
                }
            }
        }
        // End:0x419
        if(bUpDown)
        {
            fCurrOffset = GetOffset(ZAxis);
            // End:0x34B
            if(fCurrOffset >= byte(0))
            {
                fFullOffset = GetPathMaxOffset(ZAxis);
                fOffsetNonPenalty = GetPathMaxOffsetNonPenalty(ZAxis);
                // End:0x2C6
                if(fOffsetNonPenalty > byte(0))
                {
                    fCurrOffset -= fOffsetNonPenalty;
                    fFullOffset -= fOffsetNonPenalty;
                }
                // End:0x348
                if((fCurrOffset > byte(0)) && fFullOffset > byte(0))
                {
                    // End:0x31C
                    if(vMaxPenalty.Z < 1.0000000)
                    {
                        fPenaltyRatioZ = 1.0000000 - (vMaxPenalty.Z * (fCurrOffset / fFullOffset));                        
                    }
                    else
                    {
                        fPenaltyRatioZ = 1.0000000 + ((vMaxPenalty.Z - 1.0000000) * (fCurrOffset / fFullOffset));
                    }
                }                
            }
            else
            {
                fFullOffset = GetPathMinOffset(ZAxis);
                fOffsetNonPenalty = GetPathMinOffsetNonPenalty(ZAxis);
                // End:0x393
                if(fOffsetNonPenalty > byte(0))
                {
                    fCurrOffset += fOffsetNonPenalty;
                    fFullOffset -= fOffsetNonPenalty;
                }
                // End:0x419
                if((fCurrOffset < byte(0)) && fFullOffset > byte(0))
                {
                    // End:0x3EB
                    if(vMinPenalty.Z < 1.0000000)
                    {
                        fPenaltyRatioZ = 1.0000000 - (vMinPenalty.Z * (-fCurrOffset / fFullOffset));                        
                    }
                    else
                    {
                        fPenaltyRatioZ = 1.0000000 + ((vMinPenalty.Z - 1.0000000) * (-fCurrOffset / fFullOffset));
                    }
                }
            }
        }
        // End:0x448
        if((fPenaltyRatioY + fPenaltyRatioZ) > byte(0))
        {
            PathTarget.IPSpeed *= (fPenaltyRatioY + fPenaltyRatioZ);
        }
    }
    return;
}

function CapOffsetAndSpeed()
{
    local float FMin, FMax;
    local bool YAxis, ZAxis;

    YAxis = true;
    ZAxis = false;
    // End:0x149
    if((PathTarget != none) && PathTarget.CurrentIP != none)
    {
        FMin = GetPathMinOffset(YAxis);
        FMax = GetPathMaxOffset(YAxis);
        // End:0x7C
        if((GetOffset(YAxis)) > FMax)
        {
            SetOffset(YAxis, FMax);
        }
        // End:0xA7
        if((GetOffset(YAxis)) < -FMin)
        {
            SetOffset(YAxis, -FMin);
        }
        FMin = GetPathMinOffset(ZAxis);
        FMax = GetPathMaxOffset(ZAxis);
        // End:0xF2
        if((GetOffset(ZAxis)) > FMax)
        {
            SetOffset(ZAxis, FMax);
        }
        // End:0x11D
        if((GetOffset(ZAxis)) < -FMin)
        {
            SetOffset(ZAxis, -FMin);
        }
        // End:0x149
        if(PathTarget.IPSpeed <= 0.0000000)
        {
            PathTarget.IPSpeed = 1.0000000;
        }
    }
    return;
}

function OnGetOffPath()
{
    LogInternal(" OnGetOffPath ");
    FinishedInterpolation(none);
    PathTarget.GetOffPath();
    return;
}

function FinishedInterpolation(InterpolationPoint LastPoint)
{
    LogInternal((string(self) $ " FinishedInterpolation ") $ string(LastPoint));
    AttachedActor.SetPhysics(2);
    AttachedActor.GotoState(FinishedState);
    return;
}

function OnBeginState()
{
    PrevTickParent = AttachedActor.TickParent;
    AttachedActor.TickParent = Target;
    vPrevLocation = AttachedActor.Location;
    vNextLocation = AttachedActor.Location;
    bFollowZ = false;
    fStartTimeDelay = byte(Rand(2)) * 0.1000000;
    SavedMinHitWall = Pawn(AttachedActor).MinHitWall;
    Pawn(AttachedActor).MinHitWall = 99999.0000000;
    SavedAcceleration = AttachedActor.Acceleration;
    AttachedActor.Acceleration = vect(50.0000000, 50.0000000, 50.0000000);
    AnimType = 0;
    AttachedActor.Enable('Bump');
    AttachedActor.Enable('Touch');
    AttachedActor.Enable('AnimEnd');
    AttachedActor.bAlignBottomAlways = true;
    AttachedActor.bAlignBottom = true;
    // End:0x135
    if(bControlCamera)
    {
        BeginCamera();
    }
    fStoreZ = Target.Location.Z;
    return;
}

function OnEndState()
{
    AttachedActor.TickParent = PrevTickParent;
    Pawn(AttachedActor).MinHitWall = SavedMinHitWall;
    AttachedActor.Acceleration = SavedAcceleration;
    EffectsMgr.StopEffect();
    // End:0x5F
    if(bControlCamera)
    {
        EndCamera();
    }
    return;
}

function BeginCamera()
{
    return;
}

function EndCamera()
{
    return;
}

event OnPlayerTick(float DeltaTime)
{
    AttachTick(DeltaTime);
    return;
}

function OnTick(float DeltaTime)
{
    AttachTick(DeltaTime);
    return;
}

function OnLanded(Vector HitNormal)
{
    AttachedActor.SetPhysics(0);
    return;
}

function OnBump(Actor Other)
{
    LogInternal((string(self) $ " OnBump() Other ") $ string(Other));
    return;
}

function OnTouch(Actor Other)
{
    // End:0x73
    if(Other.__NFUN_303__('HProp'))
    {
        // End:0x73
        if(((HProp(Other).bPickupOnTouch == false) && !HProp(Other).__NFUN_303__('IcicleTranslucent')) && !HProp(Other).__NFUN_303__('IceWall'))
        {
            CollideWithObject(Other);
        }
    }
    return;
}

function OnAnimEnd()
{
    return;
}

event OnHitWall(Vector HitNormal, Actor HitWall)
{
    SetDesiredOffset(true, 0.0000000);
    SetDesiredOffset(false, 0.0000000);
    bUseDesiredOffset = true;
    bHitWall = true;
    return;
}

function bool IsLeftArrowDown()
{
    return BearHero(Level.PlayerHeroActor).IsLeftArrowDown();
    return;
}

function bool IsRightArrowDown()
{
    return BearHero(Level.PlayerHeroActor).IsRightArrowDown();
    return;
}

function bool IsUpArrowDown()
{
    return BearHero(Level.PlayerHeroActor).IsUpArrowDown();
    return;
}

function bool IsDownArrowDown()
{
    return BearHero(Level.PlayerHeroActor).IsDownArrowDown();
    return;
}

function float SideInput()
{
    return BearHero(Level.PlayerHeroActor).aBaseX;
    return;
}

function float ForwardInput()
{
    return BearHero(Level.PlayerHeroActor).aForward;
    return;
}

function AttachTick(float DeltaTime)
{
    ReadInput(DeltaTime);
    SetOffsetAndSpeed(DeltaTime);
    SetOrientation(DeltaTime);
    SetAnimation(DeltaTime);
    UpdateWipeoutRotation(DeltaTime);
    return;
}

function ReadInput(float DeltaTime)
{
    return;
}

function Timer()
{
    // End:0x5F
    if(bRolling)
    {
        bRolling = false;
        bUseDesiredOffset = false;
        SetTimer(0.0000000, false);
        SetAnimation(0.0000000);
        AttachedActor.__NFUN_260__(IdleAnim,, 0.1200000);
        AnimType = 1;
        // End:0x5F
        if(!bWipeoutRotateYaw)
        {
            bWipeout = false;
        }
    }
    super.Timer();
    return;
}

function UpdateWipeoutRotation(float DeltaTime)
{
    local float DifBetweenYaws;

    // End:0x42
    if(bWipeoutRotateYaw)
    {
        fWipeoutTimer += DeltaTime;
        // End:0x42
        if(fWipeoutTimer > fWipeoutTime)
        {
            bWipeout = false;
            bWipeoutRotateYaw = false;
            bUseDesiredOffset = false;
            DoneWithWipeout();
        }
    }
    return;
}

function DoneWithWipeout()
{
    bWipeoutRotateYaw = false;
    AttachedActor.DesiredRotation = Target.Rotation;
    return;
}

function SetOrientation(float DeltaTime)
{
    // End:0x21
    if(Target != none)
    {
        SetNewRotation(DeltaTime);
        SetNewPosition(DeltaTime);
    }
    return;
}

function SetAnimation(float DeltaTime)
{
    // End:0x169
    if(PathTarget != none)
    {
        // End:0x169
        if(!bRolling && !bJumping)
        {
            // End:0x97
            if(!bUseDesiredOffset)
            {
                // End:0x61
                if(bLeftRight)
                {
                    // End:0x49
                    if(IsLeftArrowDown())
                    {
                        SetLeftAnimation();                        
                    }
                    else
                    {
                        // End:0x5B
                        if(IsRightArrowDown())
                        {
                            SetRightAnimation();                            
                        }
                        else
                        {
                            SetIdleAnimation();
                        }
                    }
                }
                // End:0x94
                if(bUpDown)
                {
                    // End:0x7C
                    if(IsUpArrowDown())
                    {
                        SetUpAnimation();                        
                    }
                    else
                    {
                        // End:0x8E
                        if(IsDownArrowDown())
                        {
                            SetDownAnimation();                            
                        }
                        else
                        {
                            SetIdleAnimation();
                        }
                    }
                }                
            }
            else
            {
                // End:0x100
                if(bLeftRight)
                {
                    // End:0xFA
                    if((((GetDesiredOffset(true)) - (GetOffset(true))) > byte(2)) || ((GetDesiredOffset(true)) - (GetOffset(true))) < byte(-2))
                    {
                        // End:0xF1
                        if((GetDesiredOffset(true)) < (GetOffset(true)))
                        {
                            SetLeftAnimation();                            
                        }
                        else
                        {
                            SetRightAnimation();
                        }                        
                    }
                    else
                    {
                        SetIdleAnimation();
                    }
                }
                // End:0x169
                if(bUpDown)
                {
                    // End:0x163
                    if((((GetDesiredOffset(false)) - (GetOffset(false))) > byte(2)) || ((GetDesiredOffset(false)) - (GetOffset(false))) < byte(-2))
                    {
                        // End:0x15A
                        if((GetDesiredOffset(false)) < (GetOffset(false)))
                        {
                            SetUpAnimation();                            
                        }
                        else
                        {
                            SetDownAnimation();
                        }                        
                    }
                    else
                    {
                        SetIdleAnimation();
                    }
                }
            }
        }
    }
    return;
}

function SetLeftAnimation()
{
    // End:0x47
    if(bool(AnimType) != bool(2))
    {
        AttachedActor.__NFUN_260__(LeftAnim,, 0.1200000);
        AnimType = 2;
        // End:0x47
        if(!bFollowZ)
        {
            EffectsMgr.LeftEffect();
        }
    }
    // End:0x5F
    if(bFollowZ)
    {
        EffectsMgr.StopEffect();
    }
    return;
}

function SetRightAnimation()
{
    // End:0x47
    if(bool(AnimType) != bool(3))
    {
        AttachedActor.__NFUN_260__(RightAnim,, 0.1200000);
        AnimType = 3;
        // End:0x47
        if(!bFollowZ)
        {
            EffectsMgr.RightEffect();
        }
    }
    // End:0x5F
    if(bFollowZ)
    {
        EffectsMgr.StopEffect();
    }
    return;
}

function SetUpAnimation()
{
    // End:0x2D
    if(bool(AnimType) != bool(4))
    {
        AttachedActor.__NFUN_260__(UpAnim,, 0.1200000);
        AnimType = 4;
    }
    return;
}

function SetDownAnimation()
{
    // End:0x2D
    if(bool(AnimType) != bool(5))
    {
        AttachedActor.__NFUN_260__(UpAnim,, 0.1200000);
        AnimType = 5;
    }
    return;
}

function SetIdleAnimation()
{
    // End:0x47
    if(bool(AnimType) != bool(1))
    {
        AttachedActor.__NFUN_260__(IdleAnim,, 0.1200000);
        AnimType = 1;
        // End:0x47
        if(!bFollowZ)
        {
            EffectsMgr.IdleEffect();
        }
    }
    // End:0x5F
    if(bFollowZ)
    {
        EffectsMgr.StopEffect();
    }
    return;
}

function SetNewRotation(float DeltaTime)
{
    local float fReducedRotation;

    AttachedActor.DesiredRotation = Target.Rotation;
    // End:0xFB
    if(bWipeoutRotateYaw && !((AttachedActor.__NFUN_303__('SlidingCreatureRutt') || AttachedActor.__NFUN_303__('SlidingCreatureTuke')) || AttachedActor.__NFUN_303__('SlidingCreatureRabbit')) || AttachedActor.__NFUN_303__('SlidingCreatureChipmunk'))
    {
        // End:0xA9
        if(fWipeoutTimer <= (fWipeoutTime / byte(2)))
        {
            fReducedRotation = fRotationRate * DeltaTime;            
        }
        else
        {
            fReducedRotation = (((fRotationRate * (fWipeoutTime - fWipeoutTimer)) * byte(2)) * DeltaTime) / fWipeoutTime;
        }
        iWipeoutRotateYaw += bool(fReducedRotation);
        AttachedActor.DesiredRotation.Yaw = iWipeoutRotateYaw;
    }
    ModifyNewRotation(DeltaTime);
    AttachedActor.DesiredRotation.Yaw = AttachedActor.DesiredRotation.Yaw & 65535;
    AttachedActor.DesiredRotation.Roll = AttachedActor.DesiredRotation.Roll & 65535;
    AttachedActor.SetRotation(AttachedActor.DesiredRotation);
    return;
}

function ModifyNewRotation(float DeltaTime)
{
    return;
}

function SetNewPosition(float DeltaTime)
{
    local float DeltaZ;
    local Vector TLocation, vHitLocation, vHitNormal, vTraceEnd, vForward, vSide,
	    vUp;

    local Actor HitActor;

    TLocation.X = Target.Location.X;
    TLocation.Y = Target.Location.Y;
    // End:0x7F
    if(bFollowZ || bUpDown)
    {
        AttachedActor.SetPhysics(4);
        TLocation.Z = Target.Location.Z;        
    }
    else
    {
        // End:0xA4
        if(bool(AttachedActor.Physics) == bool(4))
        {
            AttachedActor.SetPhysics(2);
        }
        DeltaZ = fStoreZ - Target.Location.Z;
        // End:0xDB
        if(DeltaZ < byte(0))
        {
            DeltaZ = 0.0000000;
        }
        TLocation.Z = AttachedActor.Location.Z - DeltaZ;
        AttachedActor.GetAxes(Rotation, vForward, vSide, vUp);
        vTraceEnd = AttachedActor.Location - (byte(100) * vUp);
        HitActor = Trace(vHitLocation, vHitNormal, vTraceEnd, AttachedActor.Location);
        // End:0x1AB
        if((HitActor == Level) && !bJumping)
        {
            TLocation.Z = (vHitLocation.Z + AttachedActor.CollisionHeight) + byte(4);
        }
    }
    vNextLocation = TLocation;
    vPrevLocation = vNextLocation;
    // End:0x203
    if(bUpDown)
    {
        AttachedActor.Move((vNextLocation + (vOffset >> Target.Rotation)) - AttachedActor.Location);
    }
    AttachedActor.SetLocation(vNextLocation + (vOffset >> Target.Rotation));
    fStoreZ = Target.Location.Z;
    return;
}

event CollideWithObject(Actor collideObject)
{
    // End:0x15
    if(bLeftRight)
    {
        SetDesiredOffset(true, 0.0000000);
    }
    // End:0x2A
    if(bUpDown)
    {
        SetDesiredOffset(false, 0.0000000);
    }
    bUseDesiredOffset = true;
    StartWipeOut();
    return;
}

function StartWipeOut()
{
    local float AvgSpeed, NumOfRotations;

    // End:0xC6
    if(!bWipeout)
    {
        bWipeoutRotateYaw = false;
        fWipeoutTime = FRand() + 0.5000000;
        bWipeout = true;
        NumOfRotations = byte(Rand(1) + 1);
        // End:0x9C
        if(Rand(2) == 0)
        {
            bWipeoutRotateYaw = true;
            fWipeoutTimer = 0.0000000;
            AvgSpeed = (NumOfRotations * byte(65535)) / fWipeoutTime;
            fRotationRate = (AvgSpeed * byte(4)) / byte(3);
            iWipeoutRotateYaw = PathTarget.Rotation.Yaw;
        }
        // End:0xC6
        if((Rand(2) == 0) || bWipeoutRotateYaw == false)
        {
            Roll(fWipeoutTime - 0.2000000);
        }
    }
    return;
}

function Roll(float Time)
{
    bRolling = true;
    SetTimer(Time, false);
    AttachedActor.__NFUN_260__(RollAnim, 1.2000000, 0.1200000);
    AnimType = 6;
    return;
}

function float CalculateFakePhysics()
{
    return 0.0000000;
    return;
}

function SetOffsetAndSpeed(float DeltaTime)
{
    local float fDeltaX, fDeltaY, fDeltaZ, fRate;
    local bool YAxis, ZAxis, bUseDesiredOffsetX, bUseDesiredOffsetY, bUseDesiredOffsetZ;

    YAxis = true;
    ZAxis = false;
    // End:0x3E8
    if(!bFollowZ && !bJumping)
    {
        // End:0xB6
        if(!bUseDesiredOffset)
        {
            // End:0x5E
            if(bLeftRight)
            {
                fDeltaY = (((SideInput()) * DeltaTime) * fStrafeSpeed) + (CalculateFakePhysics());
            }
            // End:0xB3
            if(bUpDown)
            {
                fDeltaZ = ((ForwardInput()) * DeltaTime) * fStrafeSpeed;
                // End:0xB3
                if(bFloatWhenNoButtonDown)
                {
                    // End:0xB3
                    if((ForwardInput()) == 0.0000000)
                    {
                        fDeltaZ = (fFloatSpeed * DeltaTime) * fStrafeSpeed;
                    }
                }
            }            
        }
        else
        {
            fRate = (DeltaTime * fStrafeSpeed) * fAttachedStrafeSpeed;
            // End:0x104
            if((GetDesiredOffset(YAxis)) > (GetPathMaxOffset(YAxis)))
            {
                SetDesiredOffset(YAxis, GetPathMaxOffset(YAxis));
            }
            // End:0x13D
            if((GetDesiredOffset(YAxis)) < -GetPathMinOffset(YAxis))
            {
                SetDesiredOffset(YAxis, -GetPathMinOffset(YAxis));
            }
            // End:0x1C6
            if((GetOffset(YAxis)) != (GetDesiredOffset(YAxis)))
            {
                // End:0x19B
                if(fRate < 1.0000000)
                {
                    fDeltaY = ((GetDesiredOffset(YAxis)) - (GetOffset(YAxis))) * fRate;
                    bUseDesiredOffsetY = true;                    
                }
                else
                {
                    fDeltaY = (GetDesiredOffset(YAxis)) - (GetOffset(YAxis));
                    bUseDesiredOffsetY = false;
                }                
            }
            else
            {
                bUseDesiredOffsetY = false;
            }
            // End:0x203
            if((GetDesiredOffset(ZAxis)) > (GetPathMaxOffset(ZAxis)))
            {
                SetDesiredOffset(ZAxis, GetPathMaxOffset(ZAxis));
            }
            // End:0x23C
            if((GetDesiredOffset(ZAxis)) < -GetPathMinOffset(ZAxis))
            {
                SetDesiredOffset(ZAxis, -GetPathMinOffset(ZAxis));
            }
            // End:0x2C5
            if((GetOffset(ZAxis)) != (GetDesiredOffset(ZAxis)))
            {
                // End:0x29A
                if(fRate < 1.0000000)
                {
                    fDeltaZ = ((GetDesiredOffset(ZAxis)) - (GetOffset(ZAxis))) * fRate;
                    bUseDesiredOffsetZ = true;                    
                }
                else
                {
                    fDeltaZ = (GetDesiredOffset(ZAxis)) - (GetOffset(ZAxis));
                    bUseDesiredOffsetZ = false;
                }                
            }
            else
            {
                bUseDesiredOffsetZ = false;
            }
            // End:0x34A
            if(vOffset.X != vDesiredOffset.X)
            {
                // End:0x323
                if(fRate < 1.0000000)
                {
                    fDeltaX = (vDesiredOffset.X - vOffset.X) * fRate;
                    bUseDesiredOffsetX = true;                    
                }
                else
                {
                    fDeltaX = vDesiredOffset.X - vOffset.X;
                    bUseDesiredOffsetX = false;
                }                
            }
            else
            {
                bUseDesiredOffsetX = false;
            }
            bUseDesiredOffset = (bUseDesiredOffsetY || bUseDesiredOffsetZ) || bUseDesiredOffsetX;
            // End:0x38E
            if(bHitWall)
            {
                bHitWall = false;
                bUseDesiredOffset = false;
            }
        }
        vOffset.X = vOffset.X + fDeltaX;
        SetOffset(YAxis, (GetOffset(YAxis)) + fDeltaY);
        SetOffset(ZAxis, (GetOffset(ZAxis)) + fDeltaZ);
    }
    SetIPSpeed(DeltaTime);
    CapOffsetAndSpeed();
    return;
}

function bool IsFacing(Actor aTarget)
{
    local Vector vFromTargetDir;

    vFromTargetDir = Normal(AttachedActor.Location - aTarget.Location);
    return IsFacingDir(vFromTargetDir);
    return;
}

function bool IsFacingDir(Vector vFromTargetDir)
{
    local float fDotProduct;
    local Vector vForward, vSide, vUp;

    AttachedActor.GetAxes(AttachedActor.Rotation, vForward, vSide, vUp);
    return Facing(vForward, vFromTargetDir);
    return;
}

function bool Facing(Vector A, Vector B)
{
    return (A Dot B) < 0.0000000;
    return;
}

function KillHero(bool bImmediateDeath)
{
    return;
}

defaultproperties
{
    fFloatSpeed=100.0000000
    fStrafeSpeed=0.0500000
    fCrashDeaccelerationRate=1.0000000
    IdleAnim="iceslideIdle"
    LeftAnim="iceslideLeft"
    RightAnim="iceslideRight"
    UpAnim="swim"
    DownAnim="swim"
    RollAnim="iceSlideRoll"
    FinishedState="PlayerWalking"
    CamMaxPitch=-7100.0000000
    CamMinPitch=-7100.0000000
    CamLookAtDistance=300.0000000
    CamRotTightness=5.0000000
    CamFoV=90.0000000
    fAttachedStrafeSpeed=100.0000000
    bHidden=true
}