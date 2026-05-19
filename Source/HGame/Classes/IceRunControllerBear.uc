class IceRunControllerBear extends IceRunController
    notplaceable;

var BearHero bear;
var IceRunCamTarget CamTarget;
var name SavedJumpSuperAnim;
var name SavedJumpLoopAnim;
var name SavedJumpStartAnim;
var name SavedJumpEndAnim;
var name IceRunJumpSuperAnim;
var name IceRunJumpLoopAnim;
var name IceRunJumpStartAnim;
var name IceRunJumpEndAnim;
var float fLastJumpKeyTime;
var float fMaxLastJumpKeyTime;
var bool OutOfBounds;
var bool OnBelly;
var bool OnBellyAtStartOfJump;
var bool bPlayingFrictionSound;
var Sound IceSlideSounds[2];
var Sound SnowSlideSounds[4];
var Sound IceImpactSounds[3];
var Sound FlyThruAirSounds[2];
var bool bBigJump;
var Sound BigJumpSounds[3];
var bool bSmallJump;
var Sound SmallJumpSounds[3];
var Sound LogImpactSounds[3];
var Sound RockImpactSounds[3];
var Sound IceSlideWipeOutSounds[2];
var Sound IceRunRollSounds[3];
var string KenaiOuchSounds[7];
var string KodaOuchSounds[3];
var bool bTurboActive;
var float fCurrentSpeed;
var float fMinSpeed;
var float fDeaccelerationRate;
var float fAccelerationRate;
var float fTurboAccelerationRate;
var float fForcedDeaccelerationRate;
var float fCrashTurboDeaccelRate;
var float fTurboTime;
var float fTurboDuration;
var float fHeadLookMinDuration;
var float fHeadLookVarDuration;
var float fHeadLookTime;
var float fTimeBetweenHeadLookChances;
var float fChanceOfHeadLook;
var float fTimeToNextHeadLookChance;
var float fMaxLookDistance;
var float fJumpZ;
var float fSplineSpeedMod;
var float fLastYaw;
var float fFakePhysicsMod;

function Init(Actor A)
{
    super(AttachedToTargetController).Init(A);
    bear = BearHero(A);
    return;
}

function OnBeginState()
{
    SavedJumpSuperAnim = bear.JumpSuperAnim;
    SavedJumpLoopAnim = bear.JumpLoopAnim;
    SavedJumpStartAnim = bear.JumpStartAnim;
    SavedJumpEndAnim = bear.JumpEndAnim;
    bear.JumpSuperAnim = IceRunJumpSuperAnim;
    bear.JumpLoopAnim = IceRunJumpLoopAnim;
    bear.JumpStartAnim = IceRunJumpStartAnim;
    bear.JumpEndAnim = IceRunJumpEndAnim;
    fLastJumpKeyTime = fMaxLastJumpKeyTime;
    OnBelly = false;
    OutOfBounds = false;
    IceSlideSounds[0] = Sound'HPSounds.Events.IRun_ice_slide1';
    IceSlideSounds[1] = Sound'HPSounds.Events.IRun_ice_slide2';
    SnowSlideSounds[0] = Sound'HPSounds.Events.IRun_snow_slide1';
    SnowSlideSounds[1] = Sound'HPSounds.Events.IRun_snow_slide2';
    SnowSlideSounds[2] = Sound'HPSounds.Events.IRun_snow_slide3';
    SnowSlideSounds[3] = Sound'HPSounds.Events.IRun_snow_slide4';
    IceImpactSounds[0] = Sound'HPSounds.Events.IRun_ice_impact1';
    IceImpactSounds[1] = Sound'HPSounds.Events.IRun_ice_impact2';
    IceImpactSounds[2] = Sound'HPSounds.Events.IRun_ice_impact3';
    BigJumpSounds[0] = Sound'HPSounds.Events.IRun_Landing_from_bigjump1';
    BigJumpSounds[1] = Sound'HPSounds.Events.IRun_Landing_from_bigjump2';
    BigJumpSounds[2] = Sound'HPSounds.Events.IRun_Landing_from_bigjump3';
    SmallJumpSounds[0] = Sound'HPSounds.Events.IRun_Landing_from_small_jump1';
    SmallJumpSounds[1] = Sound'HPSounds.Events.IRun_Landing_from_small_jump2';
    SmallJumpSounds[2] = Sound'HPSounds.Events.IRun_Landing_from_small_jump3';
    LogImpactSounds[0] = Sound'HPSounds.Events.IRun_log_impact1';
    LogImpactSounds[1] = Sound'HPSounds.Events.IRun_log_impact2';
    LogImpactSounds[2] = Sound'HPSounds.Events.IRun_log_impact3';
    RockImpactSounds[0] = Sound'HPSounds.Events.IRun_Rock_impact1';
    RockImpactSounds[1] = Sound'HPSounds.Events.IRun_Rock_impact2';
    RockImpactSounds[2] = Sound'HPSounds.Events.IRun_Rock_impact3';
    IceSlideWipeOutSounds[0] = Sound'HPSounds.Events.IRun_Spinout1';
    IceSlideWipeOutSounds[1] = Sound'HPSounds.Events.IRun_Spinout2';
    IceRunRollSounds[0] = Sound'HPSounds.Events.IRun_Summersault1';
    IceRunRollSounds[1] = Sound'HPSounds.Events.IRun_Summersault2';
    IceRunRollSounds[2] = Sound'HPSounds.Events.IRun_Summersault3';
    bear.Region.Zone.ZoneGravity.Z *= byte(2);
    fJumpZ = bear.JumpZ;
    bear.JumpZ *= byte(3);
    AttachedActor.SetPhysics(0);
    super.OnBeginState();
    return;
}

function OnEndState()
{
    bear.JumpSuperAnim = SavedJumpSuperAnim;
    bear.JumpLoopAnim = SavedJumpLoopAnim;
    bear.JumpStartAnim = SavedJumpStartAnim;
    bear.JumpEndAnim = SavedJumpEndAnim;
    bear.JumpZ = fJumpZ;
    bear.__NFUN_568__(Sound'HPSounds.Events.IRun_ice_constant_friction', 0);
    bPlayingFrictionSound = false;
    bear.__NFUN_568__(Sound'HPSounds.Events.IRun_turbo_boost_loop', 0);
    bear.__NFUN_568__(none, 5);
    super(AttachedToTargetController).OnEndState();
    return;
}

function Start(bool bShowPawn, optional bool bJumpToStart, optional InterpolationPoint startIP)
{
    local Koda KodaBear;

    KodaBear = Koda(bear.TrailingChar[0]);
    // End:0x46
    if(KodaBear != none)
    {
        KodaBear.StartIceRun(bShowPawn);
        SetRandomStartPositions(KodaBear);
    }
    LogInternal(string(self) $ "***Start IceRunControllerBear");
    super(AttachedToTargetController).Start(bShowPawn, bJumpToStart, startIP);
    return;
}

function ReadInput(float DeltaTime)
{
    super(AttachedToTargetController).ReadInput(DeltaTime);
    fLastJumpKeyTime += DeltaTime;
    // End:0x31
    if(fLastJumpKeyTime > fMaxLastJumpKeyTime)
    {
        fLastJumpKeyTime = fMaxLastJumpKeyTime;
    }
    // End:0x136
    if((bear.IsLeadChar() && bear.bPressedJump) && !bJumping)
    {
        // End:0x11A
        if(!bFollowZ)
        {
            bear.__NFUN_568__(Sound'HPSounds.Events.IRun_ice_constant_friction', 0);
            bPlayingFrictionSound = false;
            bear.__NFUN_568__(Sound'HPSounds.Events.IRun_turbo_boost_loop', 0);
            bear.SetPhysics(1);
            // End:0xBD
            if(OnBelly == true)
            {
                FlipToFromBelly();
            }
            bSmallJump = true;
            bear.DoJump();
            bJumping = true;
            AnimType = 7;
            EffectsMgr.StopEffect();
            bear.bPressedJump = false;
            // End:0x11A
            if(!OnBelly)
            {
                JumpLandAnim = 'iceslideLand';
            }
        }
        fLastJumpKeyTime = 0.0000000;
        bear.bPressedJump = false;
    }
    // End:0x1BF
    if(((bear.IsLeadChar() && bool(bear.bActionButton) == 1) && bear.GetPowerUpAmount() > 0) && !bTurboActive)
    {
        bear.AddPowerUpAmount(-1);
        bear.StartPowerUp();
        bTurboActive = true;
        fTurboTime = fTurboDuration;
        TurboAnimationOn();
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x2E
    if(bTurboActive)
    {
        cm("eventinstigated");
        bTurboActive = false;
        TurboAnimationOff();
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
    local Koda KodaBear;
    local IceRunControllerKoda KodaController;
    local Rotator HeadLookRotator;

    KodaBear = Koda(bear.TrailingChar[0]);
    KodaController = IceRunControllerKoda(KodaBear.MyAttachedController);
    // End:0x115
    if(fChanceOfHeadLook > byte(Rand(100)))
    {
        // End:0xC9
        if(KodaController.fDist < fMaxLookDistance)
        {
            fHeadLookTime = fHeadLookMinDuration + byte(Rand(bool(fHeadLookVarDuration)));
            // End:0xA9
            if(bear.TrailingChar[0] != none)
            {
                bear.MakeHeadWatchActor(bear.TrailingChar[0]);                
            }
            else
            {
                bear.MakeHeadWatchActor(bear.LeadChar);
            }            
        }
        else
        {
            fHeadLookTime = 1.0000000;
            // End:0xF1
            if(Rand(2) > 0)
            {
                HeadLookRotator.Yaw = -36863;                
            }
            else
            {
                HeadLookRotator.Yaw = 36863;
            }
            bear.MakeHeadLookInDirectionOfRotator(HeadLookRotator);
        }
    }
    return;
}

function float CalculateCurrentSpeed(float DeltaTime)
{
    local float fDesiredSpeed, fAccel, fDeaccel;

    fDesiredSpeed = PathTarget.CurrentIP.DesiredSpeed * fSplineSpeedMod;
    fAccel = fAccelerationRate;
    fDeaccel = fDeaccelerationRate;
    // End:0x49
    if(bJumping)
    {
        return fCurrentSpeed;
    }
    // End:0x7E
    if(bTurboActive && bear.IsLeadChar())
    {
        fDesiredSpeed *= byte(2);
        fAccel = fTurboAccelerationRate;        
    }
    else
    {
        // End:0xB5
        if(bear.IsLeadChar() && IsDownArrowDown())
        {
            fDesiredSpeed *= 0.3000000;
            fDeaccel = fForcedDeaccelerationRate;            
        }
        else
        {
            // End:0xE0
            if(bear.IsLeadChar() && !IsUpArrowDown())
            {
                fDesiredSpeed *= 0.6500000;
            }
        }
    }
    // End:0x140
    if(bWipeout)
    {
        // End:0x123
        if(bTurboActive && bear.IsLeadChar())
        {
            fCurrentSpeed -= ((DeltaTime * fCrashTurboDeaccelRate) * fDesiredSpeed);            
        }
        else
        {
            fCurrentSpeed -= ((DeltaTime * fCrashDeaccelerationRate) * fDesiredSpeed);
        }        
    }
    else
    {
        // End:0x186
        if(fCurrentSpeed > fDesiredSpeed)
        {
            fCurrentSpeed -= ((DeltaTime * fDeaccel) * fDesiredSpeed);
            // End:0x183
            if(fCurrentSpeed < fDesiredSpeed)
            {
                fCurrentSpeed = fDesiredSpeed;
            }            
        }
        else
        {
            // End:0x1C9
            if(fCurrentSpeed < fDesiredSpeed)
            {
                fCurrentSpeed += ((DeltaTime * fAccel) * fDesiredSpeed);
                // End:0x1C9
                if(fCurrentSpeed > fDesiredSpeed)
                {
                    fCurrentSpeed = fDesiredSpeed;
                }
            }
        }
    }
    // End:0x241
    if((bTurboActive && bear.IsLeadChar()) && fCurrentSpeed < ((byte(2) * fMinSpeed) * PathTarget.CurrentIP.DesiredSpeed))
    {
        fCurrentSpeed = (fMinSpeed * PathTarget.CurrentIP.DesiredSpeed) * byte(2);        
    }
    else
    {
        // End:0x28D
        if(fCurrentSpeed < (fMinSpeed * PathTarget.CurrentIP.DesiredSpeed))
        {
            fCurrentSpeed = fMinSpeed * PathTarget.CurrentIP.DesiredSpeed;
        }
    }
    return fCurrentSpeed;
    return;
}

function SetIPSpeed(float DeltaTime)
{
    local float fDesiredSpeed, fPenaltyRatioY;
    local Vector vMaxPenalty, vMinPenalty;
    local bool YAxis;
    local float fCurrOffset, fFullOffset, fOffsetNonPenalty;

    YAxis = true;
    // End:0x2A5
    if(PathTarget.CurrentIP != none)
    {
        fDesiredSpeed = PathTarget.CurrentIP.DesiredSpeed;
        vMaxPenalty = PathTarget.CurrentIP.MaxPenalty;
        vMinPenalty = PathTarget.CurrentIP.MinPenalty;
        PathTarget.IPSpeed = CalculateCurrentSpeed(DeltaTime);
        // End:0x24F
        if(bLeftRight)
        {
            fCurrOffset = GetOffset(YAxis);
            // End:0x181
            if(fCurrOffset >= byte(0))
            {
                fFullOffset = GetPathMaxOffset(YAxis);
                fOffsetNonPenalty = GetPathMaxOffsetNonPenalty(YAxis);
                // End:0xFC
                if(fOffsetNonPenalty > byte(0))
                {
                    fCurrOffset -= fOffsetNonPenalty;
                    fFullOffset -= fOffsetNonPenalty;
                }
                // End:0x17E
                if((fCurrOffset > byte(0)) && fFullOffset > byte(0))
                {
                    // End:0x152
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
                // End:0x1C9
                if(fOffsetNonPenalty > byte(0))
                {
                    fCurrOffset += fOffsetNonPenalty;
                    fFullOffset -= fOffsetNonPenalty;
                }
                // End:0x24F
                if((fCurrOffset < byte(0)) && fFullOffset > byte(0))
                {
                    // End:0x221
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
        // End:0x29D
        if(fPenaltyRatioY > byte(0))
        {
            PathTarget.IPSpeed *= fPenaltyRatioY;
            // End:0x29A
            if(OutOfBounds == false)
            {
                bear.__NFUN_264__(IceSlideSounds[Rand(2)]);
                OutOfBounds = true;
            }            
        }
        else
        {
            OutOfBounds = false;
        }
    }
    return;
}

function OnLanded(Vector HitNormal)
{
    fLastYaw = byte(Target.Rotation.Yaw);
    // End:0x3F
    if(bSmallJump == true)
    {
        AttachedActor.__NFUN_264__(SmallJumpSounds[Rand(3)]);        
    }
    else
    {
        // End:0x70
        if(bBigJump == true)
        {
            AttachedActor.__NFUN_264__(BigJumpSounds[Rand(3)]);
            bear.__NFUN_568__(, 3);
        }
    }
    bSmallJump = false;
    bBigJump = false;
    super.OnLanded(HitNormal);
    return;
}

function float CalculateFakePhysics()
{
    local float fDeltaYaw, fSidewaysForce;

    fDeltaYaw = fLastYaw - byte(Target.Rotation.Yaw);
    // End:0x3E
    if(fDeltaYaw > byte(30000))
    {
        fDeltaYaw -= byte(65535);
    }
    // End:0x5B
    if(fDeltaYaw < byte(-30000))
    {
        fDeltaYaw += byte(65535);
    }
    fSidewaysForce = (fDeltaYaw * fCurrentSpeed) * fFakePhysicsMod;
    fLastYaw = byte(Target.Rotation.Yaw);
    return fSidewaysForce;
    return;
}

function SetForwardSwitches(InterpolationPoint IP)
{
    local int Count, k;
    local bool bJumpPressed;

    Count = 0;
    J0x07:

    // End:0x67 [Loop If]
    if(((IP.Switches_Forward[Count].PathName != ' ') && IP.Switches_Forward[Count].PathName != 'None') && Count < 8)
    {
        Count++;
        // [Loop Continue]
        goto J0x07;
    }
    // End:0x176
    if(Count > 1)
    {
        // End:0x176
        if(bear.IsLeadChar() && bFollowZ)
        {
            // End:0x105
            if(fLastJumpKeyTime < fMaxLastJumpKeyTime)
            {
                IP.Switches_Forward[Count - 1].Chance = 100.0000000;
                k = 0;
                J0xC7:

                // End:0x102 [Loop If]
                if(k < (Count - 1))
                {
                    IP.Switches_Forward[k].Chance = 0.0000000;
                    k++;
                    // [Loop Continue]
                    goto J0xC7;
                }                
            }
            else
            {
                k = 0;
                J0x10C:

                // End:0x144 [Loop If]
                if(k < Count)
                {
                    IP.Switches_Forward[k].Chance = 0.0000000;
                    k++;
                    // [Loop Continue]
                    goto J0x10C;
                }
                k = Rand(Count - 2);
                IP.Switches_Forward[k].Chance = 100.0000000;
            }
            return;
        }
    }
    super(AttachedToTargetController).SetForwardSwitches(IP);
    return;
}

function SpawnObjects()
{
    local Vector vTargetSpawnSpot, vEffectSpawnSpot;
    local Class<EffectsManager> vEffectClass;

    // End:0x20
    if(bear.IsLeadChar())
    {
        vEffectClass = Class'HGame.IceRunEffectKenai';        
    }
    else
    {
        vEffectClass = Class'HGame.IceRunEffectKoda';
    }
    vTargetSpawnSpot = bear.Location + Vec(0.0000000, 0.0000000, 222.0000000);
    vEffectSpawnSpot = bear.Location + Vec(0.0000000, 0.0000000, 444.0000000);
    // End:0xA1
    if(EffectsMgr == none)
    {
        EffectsMgr = __NFUN_278__(vEffectClass,,, vEffectSpawnSpot);
    }
    // End:0xD9
    if(PathTarget == none)
    {
        PathTarget = __NFUN_278__(Class'HGame.AttachedTargetBear',, 'PathPawn', vTargetSpawnSpot);
        PathTarget.SetAttachedActor(bear);
    }
    return;
}

function BeginCamera()
{
    // End:0x2D
    if(CamTarget == none)
    {
        CamTarget = __NFUN_278__(Class'HGame.IceRunCamTarget');
        CamTarget.SetAttachedTo(bear);
    }
    PrevCamTarget = bear.Cam.CamTarget;
    PrevCamTargetAttachTo = bear.Cam.CamTarget.aAttachedTo;
    PrevCamMaxPitch = BearsCam(bear.Cam).fCurrentMaxPitch;
    PrevCamMinPitch = BearsCam(bear.Cam).fCurrentMinPitch;
    PrevCamLookAtDistance = bear.Cam.CurrentSet.fLookAtDistance;
    PrevCamRotTightness = bear.Cam.CurrentSet.fRotTightness;
    PrevCamFoV = bear.FovAngle;
    bear.Cam.CamTarget = CamTarget;
    bear.Cam.CamTarget.SetOffset(Vec(0.0000000, 0.0000000, 0.0000000));
    bear.Cam.SetMaxPitch(CamMaxPitch);
    bear.Cam.SetMinPitch(CamMinPitch);
    bear.Cam.SetDistance(CamLookAtDistance);
    bear.Cam.SetRotTightness(CamRotTightness);
    bear.Cam.SetFOV(CamFoV, 1.0000000, true);
    return;
}

function EndCamera()
{
    bear.Cam.CamTarget = PrevCamTarget;
    bear.Cam.CamTarget.SetAttachedTo(PrevCamTargetAttachTo);
    bear.Cam.CamTarget.SetOffset(bear.Cam.CurrentSet.vLookAtOffset);
    bear.Cam.SetMaxPitch(PrevCamMaxPitch);
    bear.Cam.SetMinPitch(PrevCamMinPitch);
    bear.Cam.SetDistance(PrevCamLookAtDistance);
    bear.Cam.SetRotTightness(PrevCamRotTightness);
    bear.Cam.SetFOV(PrevCamFoV, 1.0000000, true);
    return;
}

event OnPlayerTick(float DeltaTime)
{
    super(AttachedToTargetController).OnPlayerTick(DeltaTime);
    bear.Cam.rDestRotation.Yaw = Target.Rotation.Yaw & 65535;
    BearsCam(bear.Cam).fBaseX = 0.0000000;
    HeadLook(DeltaTime);
    bear.fSaveZVelocity = bear.Velocity.Z;
    return;
}

function OnTick(float DeltaTime)
{
    // End:0x14
    if(bear.IsLeadChar())
    {
        return;
    }
    bear.fSaveZVelocity = bear.Velocity.Z - byte(100);
    super(AttachedToTargetController).OnTick(DeltaTime);
    return;
}

function SetRandomStartPositions(Koda KodaBear)
{
    // End:0x123
    if(KodaBear != none)
    {
        // End:0x97
        if(bLeftRight)
        {
            // End:0x3B
            if(FRand() < 0.5000000)
            {
                SetOffset(true, 75.0000000);
                SetDesiredOffset(true, 75.0000000);                
            }
            else
            {
                SetOffset(true, -75.0000000);
                SetDesiredOffset(true, -75.0000000);
            }
            KodaBear.MyAttachedController.SetDesiredOffset(true, -GetOffset(true));
            KodaBear.MyAttachedController.SetOffset(true, -GetOffset(true));
        }
        // End:0x123
        if(bUpDown)
        {
            // End:0xC7
            if(FRand() < 0.5000000)
            {
                SetOffset(false, 75.0000000);
                SetDesiredOffset(false, 75.0000000);                
            }
            else
            {
                SetOffset(false, -75.0000000);
                SetDesiredOffset(false, -75.0000000);
            }
            KodaBear.MyAttachedController.SetDesiredOffset(false, -GetOffset(false));
            KodaBear.MyAttachedController.SetOffset(false, -GetOffset(false));
        }
    }
    return;
}

function FollowZChanged()
{
    // End:0xD7
    if(bear.IsLeadChar())
    {
        // End:0x99
        if(bFollowZ == true)
        {
            OnBellyAtStartOfJump = OnBelly;
            // End:0x45
            if(OnBelly)
            {
                FlipToFromBelly();
                JumpLandAnim = 'IceSlideHardLand';
            }
            bear.__NFUN_264__(FlyThruAirSounds[Rand(2)], 3);
            bear.PlayBearIceSlideEmoteSound();
            bear.__NFUN_568__(none, 0);
            bPlayingFrictionSound = false;
            bear.__NFUN_568__(Sound'HPSounds.Events.IRun_turbo_boost_loop', 0);            
        }
        else
        {
            // End:0xB6
            if(bTurboActive != true)
            {
                // End:0xB6
                if(!OnBellyAtStartOfJump)
                {
                    FlipToFromBelly();
                }
            }
            // End:0xCC
            if(!OnBelly)
            {
                JumpLandAnim = 'IceSlideHardLand';
            }
            bBigJump = true;
        }        
    }
    else
    {
        // End:0xF2
        if(bFollowZ == true)
        {
            bear.PlayBearIceSlideEmoteSound();
        }
    }
    super.FollowZChanged();
    return;
}

function TurboAnimationOn()
{
    // End:0x12
    if(OnBelly == true)
    {
        FlipToFromBelly();
    }
    IdleAnim = 'iceSlideSpeed';
    LeftAnim = 'iceSlideSpeedL';
    RightAnim = 'iceSlideSpeedR';
    // End:0x74
    if(((bool(AnimType) == bool(1)) || bool(AnimType) == bool(3)) || bool(AnimType) == bool(2))
    {
        AnimType = 5;
        SetAnimation(0.0000000);
    }
    bear.PlayTurboEmoteSound();
    bear.__NFUN_264__(Sound'HPSounds.Events.IRun_turbo_boost_loop', 0, 2.0000000,,,,, true);
    return;
}

function TurboAnimationOff()
{
    IdleAnim = 'iceslideIdle';
    LeftAnim = 'iceslideLeft';
    RightAnim = 'iceslideRight';
    bear.__NFUN_568__(Sound'HPSounds.Events.IRun_turbo_boost_loop', 0);
    // End:0x75
    if(((bool(AnimType) == bool(1)) || bool(AnimType) == bool(3)) || bool(AnimType) == bool(2))
    {
        AnimType = 5;
        SetAnimation(0.0000000);
    }
    return;
}

function FlipToFromBelly()
{
    // End:0xC8
    if(OnBelly == false)
    {
        SetTimer(6.0000000, false);
        IdleAnim = 'iceSlideBellyIdle';
        LeftAnim = 'iceSlideBellyLeft';
        RightAnim = 'iceSlideBellyRight';
        JumpLeftAnim = 'iceSlidejump_3';
        JumpRightAnim = 'iceSlidejump_3';
        JumpLandAnim = 'iceSlideBellyIdle';
        RollAnim = 'iceSlideBellyIdle';
        JumpLoopAnim = 'iceSlideBellyJump';
        bear.JumpLoopAnim = 'iceSlideBellyJump';
        bear.JumpStartAnim = 'iceSlidejump_3';
        bear.JumpSuperAnim = 'iceSlideBellyJump';
        bear.JumpEndAnim = 'iceSlideBellyIdle';
        OnBelly = true;        
    }
    else
    {
        IdleAnim = 'iceslideIdle';
        LeftAnim = 'iceslideLeft';
        RightAnim = 'iceslideRight';
        JumpLeftAnim = 'iceSlideJump_2';
        JumpRightAnim = 'iceSlideJump_1';
        JumpLandAnim = 'iceslideLand';
        RollAnim = 'iceSlideRoll';
        JumpLoopAnim = 'iceslidejump';
        bear.JumpLoopAnim = 'iceslidejump';
        bear.JumpSuperAnim = 'iceslidejump';
        bear.JumpStartAnim = 'iceSlideJump_1';
        bear.JumpEndAnim = 'iceslideLand';
        OnBelly = false;
    }
    return;
}

function SetLeftAnimation()
{
    // End:0x24
    if(bool(AnimType) != bool(2))
    {
        bear.__NFUN_264__(SnowSlideSounds[Rand(4)]);
    }
    super(AttachedToTargetController).SetLeftAnimation();
    return;
}

function SetRightAnimation()
{
    // End:0x24
    if(bool(AnimType) != bool(3))
    {
        bear.__NFUN_264__(SnowSlideSounds[Rand(4)]);
    }
    super(AttachedToTargetController).SetRightAnimation();
    return;
}

function SetIdleAnimation()
{
    // End:0x3F
    if(bool(AnimType) != bool(1))
    {
        // End:0x3F
        if(bPlayingFrictionSound == false)
        {
            bear.__NFUN_264__(Sound'HPSounds.Events.IRun_ice_constant_friction', 0, 2.0000000,,,,, true);
            bPlayingFrictionSound = true;
        }
    }
    super(AttachedToTargetController).SetIdleAnimation();
    return;
}

event CollideWithObject(Actor collideObject)
{
    local Actor HitActor;
    local Vector HitLocation, HitNormal;

    // End:0xBD
    if(!bWipeout && AttachedActor == Level.PlayerHeroActor)
    {
        AttachedActor.TakeDamage(20, none, vect(0.0000000, 0.0000000, 0.0000000), vect(0.0000000, 0.0000000, 0.0000000), 'ObjectCollision');
        // End:0x68
        if(OnBelly == true)
        {
            FlipToFromBelly();
        }
        bear.__NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ KenaiOuchSounds[Rand(7)], Class'Engine.Sound')), 3);
        Koda(bear.TrailingChar[0]).PlayKenaiHitIceRunObstacleDialog();
    }
    // End:0x114
    if(!bWipeout && AttachedActor.__NFUN_303__('Koda'))
    {
        bear.__NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ KodaOuchSounds[Rand(3)], Class'Engine.Sound')), 3);
    }
    super(AttachedToTargetController).CollideWithObject(collideObject);
    // End:0x164
    if(collideObject.__NFUN_303__('LogSnowy') || collideObject.__NFUN_303__('TreeStump1Snowy'))
    {
        bear.__NFUN_264__(LogImpactSounds[Rand(3)], 1);        
    }
    else
    {
        // End:0x1EB
        if((((collideObject.__NFUN_303__('RockIcy') || collideObject.__NFUN_303__('RockSingleSnowy')) || collideObject.__NFUN_303__('RockSingleSnowyBig')) || collideObject.__NFUN_303__('RockSmallSnowy')) || collideObject.__NFUN_303__('RockClusterSnowy'))
        {
            bear.__NFUN_264__(RockImpactSounds[Rand(3)], 1);            
        }
        else
        {
            bear.__NFUN_264__(IceImpactSounds[Rand(3)], 1);
        }
    }
    return;
}

function Roll(float Time)
{
    // End:0x49
    if(bear.IsLeadChar())
    {
        bRolling = true;
        SetTimer(Time, false);
        AttachedActor.__NFUN_260__(RollAnim, 1.7000000, 0.1200000);
        AnimType = 6;        
    }
    else
    {
        super(AttachedToTargetController).Roll(Time);
    }
    return;
}

function Timer()
{
    // End:0x0F
    if(OnBelly)
    {
        FlipToFromBelly();
    }
    super(AttachedToTargetController).Timer();
    return;
}

function StartWipeOut()
{
    super(AttachedToTargetController).StartWipeOut();
    // End:0x2D
    if(bRolling == true)
    {
        bear.__NFUN_264__(IceRunRollSounds[Rand(3)], 5);        
    }
    else
    {
        bear.__NFUN_264__(IceSlideWipeOutSounds[Rand(2)], 5);
    }
    return;
}

function KillHero(bool bImmediateDeath)
{
    // End:0x7B
    if(bear.IsLeadChar())
    {
        Kenai(bear).SetHealth(Kenai(bear).managerStatus.GetHealthPotentialCount());
        HPConsole(Kenai(bear).Player.Console).ChangeLevel("icerun.unr", true);
    }
    return;
}

defaultproperties
{
    IceRunJumpSuperAnim="iceslidejump"
    IceRunJumpLoopAnim="iceslidejump"
    IceRunJumpStartAnim="iceSlideJump_1"
    IceRunJumpEndAnim="iceslideLand"
    fLastJumpKeyTime=2.0000000
    fMaxLastJumpKeyTime=1.0000000
    FlyThruAirSounds(0)=Sound'HPSounds.Events.IRun_fly_thru_air1'
    FlyThruAirSounds(1)=Sound'HPSounds.Events.IRun_fly_thru_air2'
    KenaiOuchSounds(0)="pc_ken_KenaiEmotes_8"
    KenaiOuchSounds(1)="pc_ken_KenaiEmotes_7"
    KenaiOuchSounds(2)="pc_ken_KenaiEmotes_23"
    KenaiOuchSounds(3)="pc_ken_KenaiEmotes_20"
    KenaiOuchSounds(4)="pc_ken_KenaiEmotes_22"
    KenaiOuchSounds(5)="pc_ken_KenaiEmotes_24"
    KenaiOuchSounds(6)="pc_ken_KenaiEmotes_25"
    KodaOuchSounds(0)="Kod_KodaEmotes_16"
    KodaOuchSounds(1)="Kod_KodaEmotes_17"
    KodaOuchSounds(2)="Kod_KodaEmotes_18"
    fCurrentSpeed=1.0000000
    fMinSpeed=0.2500000
    fDeaccelerationRate=0.3500000
    fAccelerationRate=0.3500000
    fTurboAccelerationRate=0.7000000
    fForcedDeaccelerationRate=0.5000000
    fCrashTurboDeaccelRate=0.9500000
    fTurboDuration=2.0000000
    fHeadLookMinDuration=1.0000000
    fHeadLookVarDuration=3.0000000
    fTimeBetweenHeadLookChances=2.0000000
    fChanceOfHeadLook=20.0000000
    fMaxLookDistance=300.0000000
    fSplineSpeedMod=1.0000000
    fFakePhysicsMod=0.0000210
    fStrafeSpeed=0.1000000
    fCrashDeaccelerationRate=0.6500000
    bControlCamera=true
    fAttachedStrafeSpeed=10.0000000
    Tag="IceRunControllerBear"
}