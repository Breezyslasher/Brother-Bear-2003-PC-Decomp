class BaseCam extends HPawn
    config;

const NUM_USER_SETTINGS = 4;
const USE_DEBUG_MODE = true;
const MIN_MOUSE_DELTA_X = -200.0f;
const MAX_MOUSE_DELTA_X = 200.0f;
const MIN_MOUSE_DELTA_Y = -100.0f;
const MAX_MOUSE_DELTA_Y = 100.0f;
const PITCH_MOVING_IN_THRESHOLD = 0.0f;
const PITCH_MOVING_IN_SPREAD = 10000.0f;
const DISTANCE_SCALAR_MIN = 0.15;

enum ECamMode
{
    CM_Startup,                     // 0
    CM_Idle,                        // 1
    CM_Transition,                  // 2
    CM_Standard,                    // 3
    CM_Quidditch,                   // 4
    CM_HippoCam,                    // 5
    CM_FlyingCar,                   // 6
    CM_Dueling,                     // 7
    CM_CutScene,                    // 8
    CM_Boss,                        // 9
    CM_Follow,                      // 10
    CM_TransitionToHero,            // 11
    CM_TransitionToFollow,          // 12
    CM_Free                         // 13
};

struct CamSettings
{
    var Vector vLookAtOffset;
    var float fLookAtDistance;
    var float fRotTightness;
    var float fRotSpeed;
    var float fMoveTightness;
    var float fMoveSpeed;
};

var Actor aTargetActor;
var float fMouseDeltaX;
var float fMouseDeltaY;
var BaseCam.ECamMode CameraMode;
var BaseCam.ECamMode CameraModeTransition;
var bool bSyncRotationWithTarget;
var bool bSyncPositionWithTarget;
var bool bIgnoreTarget;
var BaseCamTarget CamTarget;
var Vector vForward;
var Rotator rRotationStep;
var Rotator rDestRotation;
var Vector vDestPosition;
var Rotator rCurrRotation;
var Vector vCurrPosition;
var float fDestLookAtDistance;
var float fCurrLookAtDistance;
var float fMoveBackTightness;
var float fCurrentMinPitch;
var float fCurrentMaxPitch;
var float fCurrentMinPitchSave;
var float fCurrentMaxPitchSave;
var CamSettings CurrentSet;
var Rotator rBossRotationOffset;
var Rotator rExtraRotation;
var CamSettings CamSetStandard;
var CamSettings CamSetQuidditch;
var CamSettings CamSetHippo;
var CamSettings CamSetFlyingCar;
var CamSettings CamSetCutScene;
var CamSettings CamSetDueling;
var CamSettings CamSetFree;
var CamSettings CamSetBoss;
var CamSettings CamSetFollow;
var CamSettings UserSettings[4];
var Rotator rSavedRotation;
var Vector vSavedPosition;
var float fPitchMovingInThreshold;
var float fPitchMovingInSpread;
var float fDistanceScalar;
var float fDistanceScalarMin;
var() int MaxBossAimRot;
var BaseCam.ECamMode LastCamMode;
var string cue;
var Actor FollowCamActor;
var float fDelayTime;
var() float FollowCamMouseXScalar;
var() float FollowCamMouseYScalar;

function float ConvertRotToDeg(int iRot)
{
    return (byte(iRot & 65535) / byte(65536)) * byte(360);
    return;
}

function float ConvertDegToRot(float fDeg)
{
    return (fDeg / byte(360)) * byte(65536);
    return;
}

function SetYaw(float fYaw)
{
    rDestRotation.Yaw = bool(fYaw);
    return;
}

function SetPitch(float fPitch)
{
    rDestRotation.Pitch = bool(fPitch);
    return;
}

function SetRoll(float fRoll)
{
    rDestRotation.Roll = bool(fRoll);
    return;
}

function SetMinPitch(float fPitch)
{
    fCurrentMinPitch = fPitch;
    return;
}

function SetMaxPitch(float fPitch)
{
    fCurrentMaxPitch = fPitch;
    return;
}

function SetRotStep(Rotator step)
{
    rRotationStep = step;
    return;
}

function SetRotStepYaw(float fYaw)
{
    rRotationStep.Yaw = bool(fYaw);
    return;
}

function SetRotStepPitch(float fPitch)
{
    rRotationStep.Pitch = bool(fPitch);
    return;
}

function SetRotStepRoll(float fRoll)
{
    rRotationStep.Roll = bool(fRoll);
    return;
}

function SetMoveBackTightness(float fTight)
{
    fMoveBackTightness = fTight;
    return;
}

function SetRotTightness(float fTight)
{
    CurrentSet.fRotTightness = fTight;
    return;
}

function SetRotSpeed(float fSpeed)
{
    CurrentSet.fRotSpeed = fSpeed;
    return;
}

function SetMoveTightness(float fTight)
{
    CurrentSet.fMoveTightness = fTight;
    return;
}

function SetMoveSpeed(float fSpeed)
{
    CurrentSet.fMoveSpeed = fSpeed;
    return;
}

function SetDistance(float fDist, optional bool bSmoothTrans)
{
    CurrentSet.fLookAtDistance = fDist;
    // End:0x26
    if(!bSmoothTrans)
    {
        fCurrLookAtDistance = fDist;
    }
    return;
}

function SetTargetActor(name Target)
{
    CamTarget.SetAttachedToByName(Target);
    return;
}

function SetOffset(Vector V)
{
    CamTarget.SetOffset(V);
    return;
}

function SetXOffset(float X)
{
    CamTarget.SetXOffset(X);
    return;
}

function SetYOffset(float Y)
{
    CamTarget.SetYOffset(Y);
    return;
}

function SetZOffset(float Z)
{
    CamTarget.SetZOffset(Z);
    return;
}

function SetOffsetRelative(bool bRelative)
{
    CamTarget.SetRelative(bRelative);
    return;
}

function SetSyncPosWithTarget(bool bSyncPos)
{
    bSyncPositionWithTarget = bSyncPos;
    return;
}

function SetSyncRotWithTarget(bool bSyncRot)
{
    bSyncRotationWithTarget = bSyncRot;
    return;
}

function SetModeByString(string Str)
{
    SetCameraMode(GetModeFromString(Str));
    return;
}

function SetFOV(float fFOV, optional float fTime, optional bool bEaseTo)
{
    local FOVController FOVControl;

    FOVControl = __NFUN_278__(Class'HGame.FOVController');
    FOVControl.Init(fFOV, fTime, bEaseTo);
    return;
}

function SetPosition(Vector Pos)
{
    // End:0x9A
    if(bSyncPositionWithTarget)
    {
        CurrentSet.fLookAtDistance = VSize(CamTarget.Location - Location);
        rDestRotation = Rotation;
        rCurrRotation = Rotation;
        vDestPosition = Location;
        vCurrPosition = Location;
        CurrentSet.fLookAtDistance = VSize(CamTarget.Location - Pos);
        rDestRotation = Rotator(Normal(CamTarget.Location - Pos));        
    }
    else
    {
        vDestPosition = Pos;
    }
    return;
}

function BaseCam.ECamMode GetModeFromString(string Str)
{
    switch(Str)
    {
        // End:0x16
        case "Startup":
            return 0;
        // End:0x22
        case "Idle":
            return 1;
        // End:0x34
        case "Transition":
            return 2;
        // End:0x4C
        case "TransitionToHero":
            return 11;
        // End:0x66
        case "TransitionToFollow":
            return 12;
        // End:0x76
        case "Standard":
            return 3;
        // End:0x87
        case "FlyingCar":
            return 6;
        // End:0x98
        case "Quidditch":
            return 4;
        // End:0xA7
        case "Dueling":
            return 7;
        // End:0xB7
        case "CutScene":
            return 8;
        // End:0xC3
        case "Boss":
            return 9;
        // End:0xD1
        case "Follow":
            return 10;
        // End:0xDD
        case "Free":
            return 13;
        // End:0xFFFF
        default:
            return 3;
            break;
    }
    return;
}

function SetCameraMode(BaseCam.ECamMode eMode)
{
    switch(eMode)
    {
        // End:0x2C
        case 0:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateStartup');
            // End:0x232
            break;
        // End:0x51
        case 1:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('stateIdle');
            // End:0x232
            break;
        // End:0x6C
        case 2:
            LastCamMode = CameraMode;
            TransitionToCameraMode(3);
            // End:0x232
            break;
        // End:0x87
        case 11:
            LastCamMode = CameraMode;
            TransitionToCameraModeToHero(3);
            // End:0x232
            break;
        // End:0xA2
        case 12:
            LastCamMode = CameraMode;
            TransitionToCameraModeToFollow(10);
            // End:0x232
            break;
        // End:0xC7
        case 3:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateStandardCam');
            // End:0x232
            break;
        // End:0xEC
        case 6:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateFlyingCarCam');
            // End:0x232
            break;
        // End:0x111
        case 4:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateQuidditchCam');
            // End:0x232
            break;
        // End:0x136
        case 5:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateHippoCam');
            // End:0x232
            break;
        // End:0x15B
        case 7:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateDuelingCam');
            // End:0x232
            break;
        // End:0x180
        case 8:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateCutSceneCam');
            // End:0x232
            break;
        // End:0x1A5
        case 9:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateBossCam');
            // End:0x232
            break;
        // End:0x1CA
        case 10:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateFollowCam');
            // End:0x232
            break;
        // End:0x1EF
        case 13:
            LastCamMode = CameraMode;
            CameraMode = eMode;
            GotoState('StateFreeCam');
            // End:0x232
            break;
        // End:0xFFFF
        default:
            LogInternal("Camera: Trying to set a camera mode that is not supported!!!");
            break;
    }
    // End:0x277
    if(true)
    {
        playerHero.ClientMessage((("CameraMode is: " $ string(CameraMode)) $ " with Target:") $ string(CamTarget));
    }
    return;
}

function TransitionToCameraMode(BaseCam.ECamMode eMode)
{
    CameraModeTransition = eMode;
    GotoState('StateTransition');
    return;
}

function TransitionToCameraModeToHero(BaseCam.ECamMode eMode)
{
    CameraModeTransition = eMode;
    GotoState('StateTransitionToHero');
    return;
}

function TransitionToCameraModeToFollow(BaseCam.ECamMode eMode)
{
    CameraModeTransition = eMode;
    GotoState('StateTransitionToFollow');
    return;
}

function ShowSettings()
{
    playerHero.ClientMessage("The current camera settings are:");
    playerHero.ClientMessage("-------------------------------------------");
    playerHero.ClientMessage("LookAtOffset:        " $ string(CurrentSet.vLookAtOffset));
    playerHero.ClientMessage("LookAtDistance:    " $ string(CurrentSet.fLookAtDistance));
    playerHero.ClientMessage("RotTightness:        " $ string(CurrentSet.fRotTightness));
    playerHero.ClientMessage("RotSpeed:             " $ string(CurrentSet.fRotSpeed));
    playerHero.ClientMessage("MoveTightness:     " $ string(CurrentSet.fMoveTightness));
    playerHero.ClientMessage("MoveSpeed:          " $ string(CurrentSet.fMoveSpeed));
    playerHero.ClientMessage("-------------------------------------------");
    playerHero.ClientMessage("Current mode:       " $ string(CameraMode));
    playerHero.ClientMessage("Current pos:          " $ string(vCurrPosition));
    playerHero.ClientMessage("Destination pos:      " $ string(vDestPosition));
    playerHero.ClientMessage(((((("Current rot:           " $ string(rCurrRotation.Yaw)) $ " , ") $ string(rCurrRotation.Pitch)) $ " , ") $ string(rCurrRotation.Roll)) $ " ");
    playerHero.ClientMessage(((((("Destination rot:      " $ string(rDestRotation.Yaw)) $ " , ") $ string(rDestRotation.Pitch)) $ " , ") $ string(rDestRotation.Roll)) $ " ");
    playerHero.ClientMessage("fCurrLookAtDistance: " $ string(fCurrLookAtDistance));
    playerHero.ClientMessage("fDestLookAtDistance: " $ string(fDestLookAtDistance));
    playerHero.ClientMessage("SyncRotationWithTarget: " $ string(bSyncRotationWithTarget));
    playerHero.ClientMessage("SyncPositionWithTarget: " $ string(bSyncPositionWithTarget));
    playerHero.ClientMessage("-------------------------------------------");
    playerHero.ClientMessage("CamTarget loc:                   " $ string(CamTarget.Location));
    playerHero.ClientMessage("CamTarget rot:                   " $ string(CamTarget.Rotation));
    playerHero.ClientMessage("CamTarget AttachedTo:       " $ string(CamTarget.aAttachedTo));
    playerHero.ClientMessage("CamTarget Attached loc:     " $ string(CamTarget.aAttachedTo.Location));
    playerHero.ClientMessage("CamTarget attached offset:  " $ string(CamTarget.vOffset));
    playerHero.ClientMessage("CamTarget relative:            " $ string(CamTarget.bRelative));
    return;
}

function LoadUserSettings(int I)
{
    // End:0x5A
    if(I > (4 - 1))
    {
        // End:0x58
        if(true)
        {
            playerHero.ClientMessage("the max user settings index you can have is:" $ string(4 - 1));
        }
        return;
    }
    CurrentSet = UserSettings[I];
    // End:0xA7
    if(true)
    {
        playerHero.ClientMessage("Loaded user settings from slot " $ string(I));
    }
    return;
}

function SaveUserSettings(int I)
{
    // End:0x5A
    if(I > (4 - 1))
    {
        // End:0x58
        if(true)
        {
            playerHero.ClientMessage("the max user settings index you can have is:" $ string(4 - 1));
        }
        return;
    }
    UserSettings[I] = CurrentSet;
    // End:0xA6
    if(true)
    {
        playerHero.ClientMessage("Saved user settings into slot " $ string(I));
    }
    return;
}

function PreBeginPlay()
{
    SetCollision(false, false, false);
    bCollideWorld = false;
    fPitchMovingInThreshold = 0.0000000;
    fPitchMovingInSpread = 10000.0000000;
    fDistanceScalarMin = 0.1500000;
    return;
}

function PostBeginPlay()
{
    super.PostBeginPlay();
    playerHero = Hero(Level.PlayerHeroActor);
    aTargetActor = playerHero;
    // End:0x75
    if(aTargetActor == none)
    {
        LogInternal("CAMERA CAN NOT FIND HERO!!!!!!!! in baseCam::PostBeginPlay()");
    }
    // End:0x8E
    if(CamTarget == none)
    {
        CamTarget = __NFUN_278__(Class'HGame.BaseCamTarget');
    }
    SetOwner(CamTarget);
    CamTarget.Cam = self;
    // End:0x12E
    if(CamTarget == none)
    {
        playerHero.ClientMessage("baseCam could not create the hiddenPawn CamTarget!");
        LogInternal("CutSceneCam could not create the hiddenPawn CamTarget!");
    }
    return;
}

function InitRotation(Rotator Rot)
{
    rDestRotation.Yaw = Rot.Yaw & 65535;
    rDestRotation.Pitch = Rot.Pitch & 65535;
    rDestRotation.Roll = Rot.Roll & 65535;
    vForward = Normal(int(DesiredRotation));
    rCurrRotation = rDestRotation;
    DesiredRotation = rDestRotation;
    SetRotation(DesiredRotation);
    return;
}

function InitPosition(Vector Pos)
{
    vDestPosition = Pos;
    CheckCollisionWithWorld();
    vCurrPosition = vDestPosition;
    SetLocation(vDestPosition);
    return;
}

function InitSettings(CamSettings CamSet, bool bSyncWithTargetPos, bool bSyncWithTargetRot)
{
    CurrentSet = CamSet;
    fDistanceScalar = 1.0000000;
    rRotationStep = rot(0, 0, 0);
    rSavedRotation = Rotation;
    bSyncRotationWithTarget = bSyncWithTargetRot;
    bSyncPositionWithTarget = bSyncWithTargetPos;
    fDistanceScalarMin = 0.1500000;
    fCurrLookAtDistance = CurrentSet.fLookAtDistance;
    return;
}

function InitTarget(Actor A)
{
    CamTarget.SetAttachedTo(A);
    CamTarget.SetOffset(CurrentSet.vLookAtOffset);
    return;
}

function InitPositionAndRotation(bool bSnapToNewPosAndRot)
{
    // End:0x5A
    if(bSnapToNewPosAndRot)
    {
        InitRotation(CamTarget.Rotation);
        InitPosition(CamTarget.Location + (Vec(-CurrentSet.fLookAtDistance, 0.0000000, 0.0000000) >> rDestRotation));        
    }
    else
    {
        SetDestRotation(CamTarget.Rotation);
        vDestPosition = CamTarget.Location + (Vec(-CurrentSet.fLookAtDistance, 0.0000000, 0.0000000) >> rDestRotation);
        CheckCollisionWithWorld();
    }
    rDestRotation.Roll = 0;
    rCurrRotation.Roll = 0;
    return;
}

function UpdateDistance(float fTimeDelta)
{
    // End:0x68
    if(byte(rCurrRotation.Pitch) > fPitchMovingInThreshold)
    {
        fDistanceScalar = 1.0000000 - (byte(rCurrRotation.Pitch) / fPitchMovingInSpread);
        // End:0x4E
        if(fDistanceScalar < fDistanceScalarMin)
        {
            fDistanceScalar = fDistanceScalarMin;
        }
        fDestLookAtDistance = CurrentSet.fLookAtDistance * fDistanceScalar;        
    }
    else
    {
        fDestLookAtDistance = CurrentSet.fLookAtDistance;
    }
    // End:0xC0
    if((fMoveBackTightness > 0.0000000) && fCurrLookAtDistance != fDestLookAtDistance)
    {
        fCurrLookAtDistance += ((fDestLookAtDistance - fCurrLookAtDistance) * FMin(1.0000000, fMoveBackTightness * fTimeDelta));
    }
    return;
}

function UpdateRotationUsingVectors(float fTimeDelta)
{
    local float fTravelScalar;
    local Vector vDestRotation, vCurrRotation;

    vDestRotation = Normal(int(rDestRotation));
    vCurrRotation = vForward;
    // End:0x4B
    if(bSyncRotationWithTarget)
    {
        vDestRotation = CamTarget.Location - Location;
        vCurrRotation = vDestRotation;        
    }
    else
    {
        // End:0x80
        if(CurrentSet.fRotTightness > 0.0000000)
        {
            fTravelScalar = FMin(1.0000000, CurrentSet.fRotTightness * fTimeDelta);            
        }
        else
        {
            fTravelScalar = 1.0000000;
        }
        vCurrRotation += ((vDestRotation - vCurrRotation) * fTravelScalar);
    }
    vCurrRotation = Normal(vCurrRotation);
    rCurrRotation = Rotator(vCurrRotation);
    vForward = vCurrRotation;
    SetFinalRotation(Rotator(vCurrRotation));
    return;
}

function ApplyMouseXToDestYaw(float fTimeDelta, optional bool bApplyToBossOffset)
{
    fMouseDeltaX = playerHero.SmoothMouseX * fTimeDelta;
    fMouseDeltaX = LimitMouseDeltaX(fMouseDeltaX);
    // End:0x58
    if(!bApplyToBossOffset)
    {
        rDestRotation.Yaw += bool(fMouseDeltaX * CurrentSet.fRotSpeed);        
    }
    else
    {
        rBossRotationOffset.Yaw += bool(fMouseDeltaX * CurrentSet.fRotSpeed);
        // End:0x9D
        if(rBossRotationOffset.Yaw > MaxBossAimRot)
        {
            rBossRotationOffset.Yaw = MaxBossAimRot;            
        }
        else
        {
            // End:0xC5
            if(rBossRotationOffset.Yaw < -MaxBossAimRot)
            {
                rBossRotationOffset.Yaw = -MaxBossAimRot;
            }
        }
    }
    return;
}

function float LimitMouseDeltaX(float X)
{
    // End:0x1D
    if(X > 200.0000000)
    {
        X = 200.0000000;        
    }
    else
    {
        // End:0x37
        if(X < -200.0000000)
        {
            X = -200.0000000;
        }
    }
    return X;
    return;
}

function ApplyMouseYToDestPitch(float fTimeDelta, optional bool bApplyToBossOffset)
{
    fMouseDeltaY = playerHero.SmoothMouseY * fTimeDelta;
    // End:0x3A
    if(playerHero.bInvertMouse)
    {
        fMouseDeltaY = -fMouseDeltaY;
    }
    fMouseDeltaY = LimitMouseDeltaY(fMouseDeltaY);
    // End:0xC6
    if(!bApplyToBossOffset)
    {
        rDestRotation.Pitch += bool(fMouseDeltaY * CurrentSet.fRotSpeed);
        // End:0x9D
        if(byte(rDestRotation.Pitch) > fCurrentMaxPitch)
        {
            rDestRotation.Pitch = bool(fCurrentMaxPitch);            
        }
        else
        {
            // End:0xC3
            if(byte(rDestRotation.Pitch) < fCurrentMinPitch)
            {
                rDestRotation.Pitch = bool(fCurrentMinPitch);
            }
        }        
    }
    else
    {
        rBossRotationOffset.Pitch += bool(fMouseDeltaY * CurrentSet.fRotSpeed);
        // End:0x10B
        if(rBossRotationOffset.Pitch > MaxBossAimRot)
        {
            rBossRotationOffset.Pitch = MaxBossAimRot;            
        }
        else
        {
            // End:0x133
            if(rBossRotationOffset.Pitch < -MaxBossAimRot)
            {
                rBossRotationOffset.Pitch = -MaxBossAimRot;
            }
        }
    }
    return;
}

function float LimitMouseDeltaY(float Y)
{
    // End:0x1D
    if(Y > 100.0000000)
    {
        Y = 100.0000000;        
    }
    else
    {
        // End:0x37
        if(Y < -100.0000000)
        {
            Y = -100.0000000;
        }
    }
    return Y;
    return;
}

function SetDestRotation(Rotator NewRot)
{
    rDestRotation = NewRot;
    return;
}

function UpdateRotation(float fTimeDelta)
{
    local float fTravelScalar;

    rDestRotation += (rRotationStep * fTimeDelta);
    // End:0x3D
    if(bSyncRotationWithTarget)
    {
        rCurrRotation = Rotator(CamTarget.Location - Location);        
    }
    else
    {
        // End:0x72
        if(CurrentSet.fRotTightness > 0.0000000)
        {
            fTravelScalar = FMin(1.0000000, CurrentSet.fRotTightness * fTimeDelta);            
        }
        else
        {
            fTravelScalar = 1.0000000;
        }
        rCurrRotation += ((rDestRotation - rCurrRotation) * fTravelScalar);
    }
    vForward = Normal(int(rCurrRotation));
    SetFinalRotation(rCurrRotation);
    return;
}

function SetFinalRotation(Rotator R)
{
    R += rExtraRotation;
    rExtraRotation = rot(0, 0, 0);
    DesiredRotation = R;
    SetRotation(R);
    return;
}

function UpdatePosition(float fTimeDelta, optional bool bSkipWorldCheck, optional Vector vEaseToScalar)
{
    local Vector vTravelScalar, V, f;
    local float S, t;

    // End:0x4E
    if(!bSkipWorldCheck)
    {
        // End:0x4B
        if(!CheckCollisionWithWorld())
        {
            vDestPosition = CamTarget.Location + (Vec(-fCurrLookAtDistance, 0.0000000, 0.0000000) >> rCurrRotation);
        }        
    }
    else
    {
        // End:0x8C
        if(bSyncPositionWithTarget)
        {
            vDestPosition = CamTarget.Location + (Vec(-fCurrLookAtDistance, 0.0000000, 0.0000000) >> rCurrRotation);
        }
    }
    V = vDestPosition - vCurrPosition;
    // End:0x1EC
    if(((vEaseToScalar.X > byte(0)) || vEaseToScalar.Y > byte(0)) || vEaseToScalar.Z > byte(0))
    {
        S = VSize(V);
        // End:0x1CE
        if(S > byte(0))
        {
            f = (vEaseToScalar * Sqrt(S)) * byte(50);
            vTravelScalar = vect(1.0000000, 1.0000000, 1.0000000);
            // End:0x155
            if(f.X > byte(0))
            {
                vTravelScalar.X = FMin(1.0000000, (f.X * fTimeDelta) / S);
            }
            // End:0x190
            if(f.Y > byte(0))
            {
                vTravelScalar.Y = FMin(1.0000000, (f.Y * fTimeDelta) / S);
            }
            // End:0x1CB
            if(f.Z > byte(0))
            {
                vTravelScalar.Z = FMin(1.0000000, (f.Z * fTimeDelta) / S);
            }            
        }
        else
        {
            vTravelScalar = Vec(1.0000000, 1.0000000, 1.0000000);
        }        
    }
    else
    {
        // End:0x23C
        if(CurrentSet.fMoveTightness > 0.0000000)
        {
            t = FMin(1.0000000, CurrentSet.fMoveTightness * fTimeDelta);
            vTravelScalar = Vec(t, t, t);            
        }
        else
        {
            vTravelScalar = Vec(1.0000000, 1.0000000, 1.0000000);
        }
    }
    // End:0x2A5
    if(((vTravelScalar.X == 1.0000000) && vTravelScalar.Y == 1.0000000) && vTravelScalar.Z == 1.0000000)
    {
        vCurrPosition = vDestPosition;        
    }
    else
    {
        vCurrPosition.X += (V.X * vTravelScalar.X);
        vCurrPosition.Y += (V.Y * vTravelScalar.Y);
        vCurrPosition.Z += (V.Z * vTravelScalar.Z);
    }
    SetLocation(vCurrPosition);
    return;
}

function UpdatePositionForTransitionToHero(float fTimeDelta, optional bool bSkipWorldCheck)
{
    local float fTravelScalar;

    // End:0x5F
    if(!bSkipWorldCheck)
    {
        // End:0x5C
        if(!CheckCollisionWithWorld())
        {
            vDestPosition = (aTargetActor.Location + CamSetStandard.vLookAtOffset) + (Vec(-CurrentSet.fLookAtDistance, 0.0000000, 0.0000000) >> rDestRotation);
        }        
    }
    else
    {
        // End:0x9D
        if(bSyncPositionWithTarget)
        {
            vDestPosition = aTargetActor.Location + (Vec(-fCurrLookAtDistance, 0.0000000, 0.0000000) >> rCurrRotation);
        }
    }
    // End:0xD2
    if(CurrentSet.fMoveTightness > 0.0000000)
    {
        fTravelScalar = FMin(1.0000000, CurrentSet.fMoveTightness * fTimeDelta);        
    }
    else
    {
        fTravelScalar = 1.0000000;
    }
    vCurrPosition += ((vDestPosition - vCurrPosition) * fTravelScalar);
    SetLocation(vCurrPosition);
    return;
}

function UpdatePositionForTransitionToFollow(float fTimeDelta, optional bool bSkipWorldCheck)
{
    local float fTravelScalar;

    // End:0x5F
    if(!bSkipWorldCheck)
    {
        // End:0x5C
        if(!CheckCollisionWithWorld())
        {
            vDestPosition = (FollowCamActor.Location + CamSetFollow.vLookAtOffset) + (Vec(-CamSetFollow.fLookAtDistance, 0.0000000, 0.0000000) >> rDestRotation);
        }        
    }
    else
    {
        // End:0x9D
        if(bSyncPositionWithTarget)
        {
            vDestPosition = FollowCamActor.Location + (Vec(-fCurrLookAtDistance, 0.0000000, 0.0000000) >> rCurrRotation);
        }
    }
    // End:0xD2
    if(CurrentSet.fMoveTightness > 0.0000000)
    {
        fTravelScalar = FMin(1.0000000, CurrentSet.fMoveTightness * fTimeDelta);        
    }
    else
    {
        fTravelScalar = 1.0000000;
    }
    vCurrPosition += ((vDestPosition - vCurrPosition) * fTravelScalar);
    SetLocation(vCurrPosition);
    return;
}

function bool CheckCollisionWithWorld()
{
    local Vector HitLocation, HitNormal;
    local Actor HitActor;
    local Vector LookAtPoint, LookFromPoint, vCusionFromWorld;

    vDestPosition = CamTarget.Location + (Vec(-CurrentSet.fLookAtDistance, 0.0000000, 0.0000000) >> rCurrRotation);
    LookAtPoint = CamTarget.Location;
    // End:0x14B
    if((CamTarget.aAttachedTo != none) && ((CamTarget.vOffset.X != byte(0)) || CamTarget.vOffset.Y != byte(0)) || CamTarget.vOffset.Z != byte(0))
    {
        HitActor = Trace(HitLocation, HitNormal, CamTarget.Location, CamTarget.aAttachedTo.Location, false);
        // End:0x14B
        if((HitActor != none) && HitActor.__NFUN_303__('LevelInfo'))
        {
            LookAtPoint = (HitLocation + (Normal(CamTarget.aAttachedTo.Location - HitLocation) * 5.0000000)) + HitNormal;
        }
    }
    vCusionFromWorld = Normal(LookAtPoint - vDestPosition) * 10.0000000;
    LookFromPoint = vDestPosition - vCusionFromWorld;
    // End:0x21F
    foreach TraceActors(Class'Engine.Actor', HitActor, HitLocation, HitNormal, LookFromPoint, LookAtPoint)
    {
        // End:0x1AF
        if(HitActor == playerHero)
        {
            continue;            
        }
        // End:0x1C2
        if(HitLocation == LookAtPoint)
        {
            continue;            
        }
        // End:0x21E
        if(HitActor.__NFUN_303__('LevelInfo') || HitActor.bBlockCamera)
        {
            vDestPosition = HitLocation + vCusionFromWorld;
            fDestLookAtDistance = VSize(vDestPosition - LookAtPoint);
            fCurrLookAtDistance = fDestLookAtDistance;            
            return true;
        }        
    }    
    return false;
    return;
}

function bool CheckCollisionWithWorldNew()
{
    local Actor HitActor;
    local Vector HitLocation, HitNormal, LookAtPoint, LookFromPoint, vCusionFromWorld;

    vDestPosition = CamTarget.Location + (Vec(-CurrentSet.fLookAtDistance, 0.0000000, 0.0000000) >> rCurrRotation);
    LookAtPoint = CamTarget.Location;
    // End:0x139
    if((CamTarget.aAttachedTo != none) && ((CamTarget.vOffset.X != byte(0)) || CamTarget.vOffset.Y != byte(0)) || CamTarget.vOffset.Z != byte(0))
    {
        HitActor = Trace(HitLocation, HitNormal, CamTarget.Location, Location, false);
        // End:0x139
        if((HitActor != none) && HitActor.__NFUN_303__('LevelInfo'))
        {
            LookAtPoint = (HitLocation + (Normal(CamTarget.aAttachedTo.Location - HitLocation) * 5.0000000)) + HitNormal;
        }
    }
    vCusionFromWorld = Normal(LookAtPoint - vDestPosition) * 10.0000000;
    LookFromPoint = vDestPosition - vCusionFromWorld;
    // End:0x218
    foreach TraceActors(Class'Engine.Actor', HitActor, HitLocation, HitNormal, LookFromPoint, LookAtPoint)
    {
        // End:0x19D
        if(HitActor == playerHero)
        {
            continue;            
        }
        // End:0x1B0
        if(HitLocation == LookAtPoint)
        {
            continue;            
        }
        // End:0x217
        if(HitActor.__NFUN_303__('LevelInfo') || HitActor.bBlockCamera)
        {
            vDestPosition = HitLocation + vCusionFromWorld;
            fDestLookAtDistance = VSize(vDestPosition - LookAtPoint);
            fCurrLookAtDistance = fDestLookAtDistance;
            SetNewCameraRotation(vDestPosition);            
            return true;
        }        
    }    
    return false;
    return;
}

function SetNewCameraRotation(Vector CamLoc)
{
    local Vector goodCamLoc, badCamLoc, goodTargetloc, badTargetLoc;
    local Rotator Rot;
    local float t;

    goodTargetloc = CamTarget.Location;
    goodCamLoc = goodTargetloc + (Vec(-CurrentSet.fLookAtDistance, 0.0000000, 0.0000000) >> rCurrRotation);
    badCamLoc = CamLoc;
    t = VSize(goodTargetloc - goodCamLoc) / VSize(goodTargetloc - badCamLoc);
    badTargetLoc = CamTarget.aAttachedTo.Location + ((goodTargetloc - Location) * (byte(1) / t));
    Rot = Rotator(badTargetLoc - badCamLoc);
    SetRotation(Rot);
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, sString;
    local int I;
    local bool B;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x56
    if(sActualCommand ~= "Capture")
    {
        playerHero.ClientMessage("Camera Captured");
        SetCameraMode(8);
        return true;        
    }
    else
    {
        // End:0x108
        if(sActualCommand ~= "Release")
        {
            playerHero.ClientMessage("Camera Released");
            CamTarget.CutCommand("Release", "", false);
            // End:0xFD
            if(((playerHero.ClickablePageDir != none) && playerHero.ClickablePageDir.bActive) && playerHero.ClickablePageDir.bStoryBook)
            {
                SetCameraMode(8);                
            }
            else
            {
                SetCameraMode(3);
            }            
        }
        else
        {
            // End:0x22F
            if(sActualCommand ~= "GoHome")
            {
                LogInternal((("*** GoHome CALLED!!!!  loc = " $ string(Location)) $ " rot = ") $ string(Rotation));
                bSyncPositionWithTarget = true;
                SetPosition(Location);
                SetCameraMode(2);
                sCutNotifyCue = cue;
                // End:0x22A
                if(bFastFlag)
                {
                    InitSettings(CamSetStandard, false, true);
                    InitRotation(playerHero.Rotation);
                    InitPosition((playerHero.Location + CamSetStandard.vLookAtOffset) + (Vec(-CurrentSet.fLookAtDistance, 0.0000000, 0.0000000) >> rDestRotation));
                    CamTarget.SetAttachedTo(playerHero);
                    CamTarget.SetOffset(CamSetStandard.vLookAtOffset);
                    SetCameraMode(CameraModeTransition);
                    DoCutCueNotify();
                }
                return true;                
            }
            else
            {
                // End:0x2A6
                if(sActualCommand ~= "FlyTo")
                {
                    LogInternal("*** FlyTo CALLED!!!! ");
                    bSyncPositionWithTarget = false;
                    // End:0x274
                    if(!bIgnoreTarget)
                    {
                        bSyncRotationWithTarget = true;
                    }
                    B = super.CutCommand(Command, cue, bFastFlag);
                    UpdateRotation(0.0000000);
                    return B;                    
                }
                else
                {
                    // End:0x2D2
                    if(sActualCommand ~= "Target")
                    {
                        return CutCommand_ProcessTarget(Command, cue, bFastFlag);                        
                    }
                    else
                    {
                        // End:0x31A
                        if(sActualCommand ~= "IgnoreTargetOn")
                        {
                            bIgnoreTarget = true;
                            bSyncPositionWithTarget = false;
                            bSyncRotationWithTarget = false;
                            sCutNotifyCue = cue;
                            DoCutCueNotify();
                            return true;                            
                        }
                        else
                        {
                            // End:0x353
                            if(sActualCommand ~= "IgnoreTargetOff")
                            {
                                bIgnoreTarget = false;
                                sCutNotifyCue = cue;
                                DoCutCueNotify();
                                return true;                                
                            }
                            else
                            {
                                // End:0x38F
                                if(sActualCommand ~= "Locked")
                                {
                                    bSyncPositionWithTarget = true;
                                    bSyncRotationWithTarget = true;
                                    return CutCommand_ProcessLocked(Command, cue, bFastFlag);                                    
                                }
                                else
                                {
                                    // End:0x3C7
                                    if(sActualCommand ~= "UnLock")
                                    {
                                        bSyncPositionWithTarget = false;
                                        bSyncRotationWithTarget = true;
                                        sCutNotifyCue = cue;
                                        DoCutCueNotify();
                                        return true;                                        
                                    }
                                    else
                                    {
                                        // End:0x3F0
                                        if(sActualCommand ~= "FOV")
                                        {
                                            return CutCommand_ProcessFOV(Command, cue, bFastFlag);                                            
                                        }
                                        else
                                        {
                                            // End:0x41B
                                            if(sActualCommand ~= "Shake")
                                            {
                                                return CutCommand_ProcessShake(Command, cue, bFastFlag);                                                
                                            }
                                            else
                                            {
                                                // End:0x446
                                                if(sActualCommand ~= "Flash")
                                                {
                                                    return CutCommand_ProcessFlash(Command, cue, bFastFlag);                                                    
                                                }
                                                else
                                                {
                                                    // End:0x474
                                                    if(sActualCommand ~= "FadeOut")
                                                    {
                                                        return CutCommand_ProcessFade(true, Command, cue, bFastFlag);                                                        
                                                    }
                                                    else
                                                    {
                                                        // End:0x49E
                                                        if(sActualCommand ~= "FadeIn")
                                                        {
                                                            return CutCommand_ProcessFade(false, Command, cue, bFastFlag);
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return super.CutCommand(Command, cue, bFastFlag);
    return;
}

function bool CutCommand_ProcessFOV(string Command, optional string cue, optional bool bFastFlag)
{
    local FOVController FOVControl;
    local TimedCue tcue;
    local string sString;
    local bool bEaseTo;
    local float fAngle, fTime;
    local int I;

    fAngle = 90.0000000;
    fTime = 0.0000000;
    I = 2;
    J0x1E:

    // End:0xC8 [Loop If]
    if(I < 8)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x61
        if(sString ~= "EaseTo")
        {
            bEaseTo = true;            
        }
        else
        {
            // End:0x8A
            if(Left(sString, 6) ~= "Angle=")
            {
                fAngle = float(Mid(sString, 6));                
            }
            else
            {
                // End:0xAF
                if(Left(sString, 5) ~= "Time=")
                {
                    fTime = float(Mid(sString, 5));
                }
            }
        }
        // End:0xBE
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xC8;
        }
        I++;
        // [Loop Continue]
        goto J0x1E;
    }
    J0xC8:

    // End:0xDC
    if(bFastFlag)
    {
        fTime = 0.0000000;
    }
    FOVControl = __NFUN_278__(Class'HGame.FOVController');
    FOVControl.Init(fAngle, fTime, bEaseTo);
    tcue = __NFUN_278__(Class'Engine.TimedCue');
    tcue.CutNotifyActor = self;
    tcue.SetupTimer(fTime, cue);
    return true;
    return;
}

function bool CutCommand_ProcessFlash(string Command, optional string cue, optional bool bFastFlag)
{
    local FadeViewController FadeController;
    local TimedCue tcue;
    local string sString;
    local bool bUseDefault;
    local float A, R, G, B, fTime;

    local int I;

    A = 255.0000000;
    bUseDefault = true;
    fTime = 0.2500000;
    I = 2;
    J0x26:

    // End:0x141 [Loop If]
    if(I < 8)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x79
        if(Left(sString, 2) ~= "A=")
        {
            A = float(Mid(sString, 2));
            bUseDefault = false;
            // [Explicit Continue]
            goto J0x137;
        }
        // End:0xA6
        if(Left(sString, 2) ~= "R=")
        {
            R = float(Mid(sString, 2));
            bUseDefault = false;
            // [Explicit Continue]
            goto J0x137;
        }
        // End:0xD3
        if(Left(sString, 2) ~= "G=")
        {
            G = float(Mid(sString, 2));
            bUseDefault = false;
            // [Explicit Continue]
            goto J0x137;
        }
        // End:0x100
        if(Left(sString, 2) ~= "B=")
        {
            B = float(Mid(sString, 2));
            bUseDefault = false;
            // [Explicit Continue]
            goto J0x137;
        }
        // End:0x128
        if(Left(sString, 5) ~= "Time=")
        {
            fTime = float(Mid(sString, 5));
            // [Explicit Continue]
            goto J0x137;
        }
        // End:0x137
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x141;
        }
        J0x137:

        I++;
        // [Loop Continue]
        goto J0x26;
    }
    J0x141:

    A = FClamp(A / byte(255), 0.0000000, 1.0000000);
    R = FClamp(R / byte(255), 0.0000000, 1.0000000);
    G = FClamp(G / byte(255), 0.0000000, 1.0000000);
    B = FClamp(B / byte(255), 0.0000000, 1.0000000);
    FadeController = __NFUN_278__(Class'HGame.FadeViewController');
    // End:0x1E9
    if(bUseDefault)
    {
        R = 1.0000000;
        G = 1.0000000;
        B = 1.0000000;
    }
    // End:0x228
    if(bFastFlag)
    {
        FadeController.Init(A, R, G, B, 0.0000000, true);
        CutCue(cue);
        return true;
    }
    FadeController.Init(A, R, G, B, fTime, true);
    tcue = __NFUN_278__(Class'Engine.TimedCue');
    tcue.CutNotifyActor = self;
    tcue.SetupTimer(fTime, cue);
    return true;
    return;
}

function bool CutCommand_ProcessShake(string Command, optional string cue, optional bool bFastFlag)
{
    local TimedCue tcue;
    local string sString;
    local float fMagnitude, fTime;
    local int I;

    fMagnitude = 100.0000000;
    fTime = 0.5000000;
    I = 2;
    J0x1E:

    // End:0xB2 [Loop If]
    if(I < 8)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x71
        if(Left(sString, 10) ~= "Magnitude=")
        {
            fMagnitude = float(Mid(sString, 10));
            // [Explicit Continue]
            goto J0xA8;
        }
        // End:0x99
        if(Left(sString, 5) ~= "Time=")
        {
            fTime = float(Mid(sString, 5));
            // [Explicit Continue]
            goto J0xA8;
        }
        // End:0xA8
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xB2;
        }
        J0xA8:

        I++;
        // [Loop Continue]
        goto J0x1E;
    }
    J0xB2:

    // End:0xC9
    if(bFastFlag)
    {
        CutCue(cue);        
    }
    else
    {
        tcue = __NFUN_278__(Class'Engine.TimedCue');
        tcue.CutNotifyActor = self;
        tcue.SetupTimer(fTime, cue);
    }
    playerHero.ShakeView(fTime, fMagnitude, fMagnitude);
    return true;
    return;
}

function DoSimpleFade(bool bFadeIn)
{
    local FadeViewController FadeController;

    return;
    FadeController = __NFUN_278__(Class'HGame.FadeViewController');
    // End:0x45
    if(bFadeIn)
    {
        FadeController.Init(0.0000000, 0.0000000, 0.0000000, 0.0000000, 1.0000000, false);        
    }
    else
    {
        FadeController.Init(1.0000000, 0.0000000, 0.0000000, 0.0000000, 1.0000000, false);
    }
    return;
}

function bool CutCommand_ProcessFade(bool bFadeOut, string Command, optional string cue, optional bool bFastFlag)
{
    local FadeViewController FadeController;
    local TimedCue tcue;
    local string sString;
    local float A, R, G, B, fTime;

    local int I;

    // End:0x14
    if(bFadeOut)
    {
        A = 255.0000000;
    }
    fTime = 1.0000000;
    I = 2;
    J0x27:

    // End:0x14E [Loop If]
    if(I < 8)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x7D
        if((Left(sString, 2) ~= "A=") && bFadeOut)
        {
            A = float(Mid(sString, 2));
            // [Explicit Continue]
            goto J0x144;
        }
        // End:0xAD
        if((Left(sString, 2) ~= "R=") && bFadeOut)
        {
            R = float(Mid(sString, 2));
            // [Explicit Continue]
            goto J0x144;
        }
        // End:0xDD
        if((Left(sString, 2) ~= "G=") && bFadeOut)
        {
            G = float(Mid(sString, 2));
            // [Explicit Continue]
            goto J0x144;
        }
        // End:0x10D
        if((Left(sString, 2) ~= "B=") && bFadeOut)
        {
            B = float(Mid(sString, 2));
            // [Explicit Continue]
            goto J0x144;
        }
        // End:0x135
        if(Left(sString, 5) ~= "Time=")
        {
            fTime = float(Mid(sString, 5));
            // [Explicit Continue]
            goto J0x144;
        }
        // End:0x144
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x14E;
        }
        J0x144:

        I++;
        // [Loop Continue]
        goto J0x27;
    }
    J0x14E:

    A = FClamp(A / byte(255), 0.0000000, 1.0000000);
    R = FClamp(R / byte(255), 0.0000000, 1.0000000);
    G = FClamp(G / byte(255), 0.0000000, 1.0000000);
    B = FClamp(B / byte(255), 0.0000000, 1.0000000);
    FadeController = __NFUN_278__(Class'HGame.FadeViewController');
    // End:0x20B
    if(bFastFlag)
    {
        FadeController.Init(A, R, G, B, 0.0000000, false);
        CutCue(cue);
        return true;
    }
    FadeController.Init(A, R, G, B, fTime, false);
    tcue = __NFUN_278__(Class'Engine.TimedCue');
    tcue.CutNotifyActor = self;
    tcue.SetupTimer(fTime, cue);
    return true;
    return;
}

function bool CutCommand_ProcessLocked(string Command, optional string cue, optional bool bFastFlag)
{
    local string sString;
    local int I;
    local bool B;

    CurrentSet.fLookAtDistance = VSize(CamTarget.Location - Location);
    rDestRotation = Rotation;
    rCurrRotation = Rotation;
    vDestPosition = Location;
    vCurrPosition = Location;
    I = 2;
    J0x56:

    // End:0x26C [Loop If]
    if(I < 15)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0xA8
        if(Left(sString, 9) ~= "distance=")
        {
            SetDistance(float(Mid(sString, 9)));
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0xD5
        if(Left(sString, 4) ~= "yaw=")
        {
            SetYaw(ConvertDegToRot(float(Mid(sString, 4))));
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0x104
        if(Left(sString, 6) ~= "pitch=")
        {
            SetPitch(ConvertDegToRot(float(Mid(sString, 6))));
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0x132
        if(Left(sString, 5) ~= "roll=")
        {
            SetRoll(ConvertDegToRot(float(Mid(sString, 5))));
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0x171
        if(Left(sString, 8) ~= "yawStep=")
        {
            rRotationStep.Yaw = bool(ConvertDegToRot(float(Mid(sString, 8))));
            bSyncRotationWithTarget = false;
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0x1B2
        if(Left(sString, 10) ~= "pitchStep=")
        {
            rRotationStep.Pitch = bool(ConvertDegToRot(float(Mid(sString, 10))));
            bSyncRotationWithTarget = false;
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0x1F2
        if(Left(sString, 9) ~= "rollStep=")
        {
            rRotationStep.Roll = bool(ConvertDegToRot(float(Mid(sString, 9))));
            bSyncRotationWithTarget = false;
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0x222
        if(Left(sString, 13) ~= "rotTightness=")
        {
            SetRotTightness(float(Mid(sString, 13)));
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0x253
        if(Left(sString, 14) ~= "moveTightness=")
        {
            SetMoveTightness(float(Mid(sString, 14)));
            // [Explicit Continue]
            goto J0x262;
        }
        // End:0x262
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x26C;
        }
        J0x262:

        I++;
        // [Loop Continue]
        goto J0x56;
    }
    J0x26C:

    sCutNotifyCue = cue;
    DoCutCueNotify();
    return true;
    return;
}

function bool CutCommand_ProcessTarget(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, sString;
    local int I;
    local bool B, bPassToTarget;

    bPassToTarget = true;
    sString = ParseDelimitedString(Command, " ", 2, false);
    // End:0x43
    if(sString ~= "flyto")
    {
        CamTarget.aAttachedTo = none;        
    }
    else
    {
        // End:0x6A
        if(sString ~= "teleport")
        {
            CamTarget.aAttachedTo = none;            
        }
        else
        {
            I = 2;
            J0x72:

            // End:0x28E [Loop If]
            if(I < 20)
            {
                sString = ParseDelimitedString(Command, " ", I, false);
                // End:0x11C
                if(Left(sString, 11) ~= "attachedto=")
                {
                    bPassToTarget = false;
                    // End:0x119
                    if(!CamTarget.SetAttachedToByCutName(Mid(sString, 11)))
                    {
                        playerHero.ClientMessage("!*!*!* COULD NOT ATTACH TARGET TO: " $ Mid(sString, 11));
                        return false;
                    }
                    // [Explicit Continue]
                    goto J0x284;
                }
                // End:0x170
                if(Left(sString, 2) ~= "x=")
                {
                    CamTarget.vOffset.X = float(Mid(sString, 2));
                    SetZOffset(CamTarget.vOffset.X);
                    bPassToTarget = false;
                    // [Explicit Continue]
                    goto J0x284;
                }
                // End:0x1C4
                if(Left(sString, 2) ~= "y=")
                {
                    CamTarget.vOffset.Y = float(Mid(sString, 2));
                    SetZOffset(CamTarget.vOffset.Y);
                    bPassToTarget = false;
                    // [Explicit Continue]
                    goto J0x284;
                }
                // End:0x218
                if(Left(sString, 2) ~= "z=")
                {
                    CamTarget.vOffset.Z = float(Mid(sString, 2));
                    SetZOffset(CamTarget.vOffset.Z);
                    bPassToTarget = false;
                    // [Explicit Continue]
                    goto J0x284;
                }
                // End:0x248
                if(sString ~= "relative")
                {
                    CamTarget.bRelative = true;
                    bPassToTarget = false;
                    // [Explicit Continue]
                    goto J0x284;
                }
                // End:0x275
                if(sString ~= "fixed")
                {
                    CamTarget.bRelative = false;
                    bPassToTarget = false;
                    // [Explicit Continue]
                    goto J0x284;
                }
                // End:0x284
                if(sString == "")
                {
                    // [Explicit Break]
                    goto J0x28E;
                }
                J0x284:

                I++;
                // [Loop Continue]
                goto J0x72;
            }
        }
    }
    J0x28E:

    // End:0x303
    if(bPassToTarget)
    {
        CamTarget.CutNotifyActor = CutNotifyActor;
        B = CamTarget.CutCommand(ParseDelimitedString(Command, " ", 2, true), cue, bFastFlag);
        // End:0x2FC
        if(!B)
        {
            CutErrorString = CamTarget.CutErrorString;
        }
        return B;
    }
    sCutNotifyCue = cue;
    DoCutCueNotify();
    return true;
    return;
}

function CutBypass()
{
    cm("******** baseCam CutBypass.");
    super(Actor).CutBypass();
    CamTarget.CutBypass();
    return;
}

function GlobalCutBypass()
{
    cm("******** baseCam GlobalCutBypass.");
    super.GlobalCutBypass();
    CamTarget.GlobalCutBypass();
    return;
}

function bool CameraCanSeeYou(Vector Pos)
{
    local Vector Normal;
    local float dotpr;

    Normal = int(Rotation);
    dotpr = ((Normal.X * (Pos.X - Location.X)) + (Normal.Y * (Pos.Y - Location.Y))) + (Normal.Z * (Pos.Z - Location.Z));
    // End:0x8A
    if(dotpr > byte(0))
    {
        return true;
    }
    return false;
    return;
}

auto state StateStartup
{
    function BeginState()
    {
        return;
    }
Begin:

    InitSettings(CamSetStandard, true, false);
    InitTarget(aTargetActor);
    InitPositionAndRotation(true);
    SetCameraMode(3);
    stop;                
}

state stateIdle
{    stop;
}

state StateTransition
{
    function BeginState()
    {
        local Vector vTargetDestPos;

        // End:0x46
        if(CamTarget.bRelative)
        {
            vTargetDestPos = aTargetActor.Location + (CamSetStandard.vLookAtOffset >> aTargetActor.Rotation);            
        }
        else
        {
            vTargetDestPos = aTargetActor.Location + CamSetStandard.vLookAtOffset;
        }
        CamTarget.SetAttachedTo(none);
        CamTarget.DoFlyTo(vTargetDestPos, 3, 1.0000000);
        InitSettings(CamSetStandard, false, true);
        InitRotation(aTargetActor.Rotation);
        CurrentSet.fMoveTightness = 0.1000000;
        vDestPosition = vTargetDestPos + (Vec(-CurrentSet.fLookAtDistance, 0.0000000, 0.0000000) >> rDestRotation);
        playerHero.ClientMessage(((" 1 DestRot = " $ string(rDestRotation)) $ " CurRot = ") $ string(rCurrRotation));
        return;
    }

    function CutBypass()
    {
        playerHero.ClientMessage(((((" Transition DestRot = " $ string(rDestRotation)) $ " CurRot = ") $ string(rCurrRotation)) $ "TargetLoc = ") $ string(CamTarget.Location));
        CamTarget.SetAttachedTo(aTargetActor);
        CamTarget.SetOffset(CamSetStandard.vLookAtOffset);
        DoCutCueNotify();
        SetCameraMode(CameraModeTransition);
        super(Actor).CutBypass();
        return;
    }

    function Tick(float fTimeDelta)
    {
        local float posDiff, yawDiff;

        CurrentSet.fMoveTightness += (fTimeDelta * 4.0000000);
        UpdateRotation(fTimeDelta);
        UpdatePosition(fTimeDelta, true);
        posDiff = VSize(vCurrPosition - vDestPosition);
        yawDiff = Abs(byte(rDestRotation.Yaw & 65535) - byte(rCurrRotation.Yaw & 65535));
        // End:0x95
        if((posDiff <= 0.0100000) && yawDiff < byte(100))
        {
            CutBypass();
        }
        return;
    }
    stop;
}

state StateTransitionToHero
{
    function BeginState()
    {
        InitSettings(CamSetStandard, true, false);
        InitTarget(aTargetActor);
        return;
    }

    function CutBypass()
    {
        CamTarget.SetAttachedTo(aTargetActor);
        SetCameraMode(CameraModeTransition);
        super(Actor).CutBypass();
        return;
    }

    function Tick(float fTimeDelta)
    {
        aTargetActor.DesiredRotation.Yaw = Rotation.Yaw;
        rDestRotation.Pitch = 0;
        UpdateDistance(fTimeDelta);
        UpdateRotation(fTimeDelta);
        UpdatePosition(fTimeDelta, false, Vec(2.0000000, 2.0000000, 2.0000000));
        // End:0x76
        if(vCurrPosition == vDestPosition)
        {
            CutBypass();
        }
        return;
    }
    stop;
}

state StateTransitionToFollow
{
    function BeginState()
    {
        InitSettings(CamSetFollow, true, false);
        InitTarget(FollowCamActor);
        FollowActor(FollowCamActor).SetCamFollowVariables(self);
        return;
    }

    function CutBypass()
    {
        CamTarget.SetAttachedTo(FollowCamActor);
        CamTarget.SetOffset(CamSetFollow.vLookAtOffset);
        SetCameraMode(CameraModeTransition);
        super(Actor).CutBypass();
        return;
    }

    function Tick(float fTimeDelta)
    {
        aTargetActor.DesiredRotation.Yaw = Rotation.Yaw;
        rDestRotation.Pitch = 0;
        // End:0x59
        if(!FollowActor(FollowCamActor).bJump)
        {
            ApplyMouseXToDestYaw(fTimeDelta);
            ApplyMouseYToDestPitch(fTimeDelta);
        }
        UpdateDistance(fTimeDelta);
        UpdateRotation(fTimeDelta);
        UpdatePosition(fTimeDelta, false, vect(1.0000000, 1.0000000, 1.0000000));
        // End:0xB6
        if(vCurrPosition == vDestPosition)
        {
            FollowActor(FollowCamActor).OnEvent('None');
            CutBypass();
        }
        return;
    }
    stop;
}

state StateStandardCam
{
    ignores LongFall, Died, WarnTarget, KilledBy, TakeDamage;

    function BeginState()
    {
        // End:0x36
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> StandardCam");
        }
        InitSettings(CamSetStandard, true, false);
        InitTarget(aTargetActor);
        InitPositionAndRotation(true);
        return;
    }

    function EndState()
    {
        rSavedRotation = rCurrRotation;
        return;
    }

    function Tick(float fTimeDelta)
    {
        ApplyMouseXToDestYaw(fTimeDelta);
        ApplyMouseYToDestPitch(fTimeDelta);
        UpdateDistance(fTimeDelta);
        UpdateRotation(fTimeDelta);
        UpdatePosition(fTimeDelta);
        return;
    }
Begin:

    stop;            
}

state StateQuidditchCam
{
    function BeginState()
    {
        // End:0x37
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> QuidditchCam");
        }
        LogInternal(((string(Name) $ " Entered ") $ string(GetStateName())) $ " State");
        InitSettings(CamSetQuidditch, true, false);
        InitTarget(aTargetActor);
        InitPositionAndRotation(true);
        return;
    }

    function Tick(float fTimeDelta)
    {
        local Vector lookDir;
        local Rotator rSavedCurrRotation;

        rSavedCurrRotation = rCurrRotation;
        rCurrRotation = Rotator(CamTarget.Location - vCurrPosition);
        UpdatePosition(fTimeDelta, true);
        rCurrRotation = rSavedCurrRotation;
        lookDir = (0.5000000 * (aTargetActor.Location - vCurrPosition)) + (0.5000000 * (CamTarget.Location - vCurrPosition));
        rDestRotation = Rotator(lookDir);
        UpdateRotationUsingVectors(fTimeDelta);
        return;
    }
    stop;
}

state StateHippoCam extends StateQuidditchCam
{
    function BeginState()
    {
        // End:0x33
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> HippoCam");
        }
        LogInternal(((string(Name) $ " Entered ") $ string(GetStateName())) $ " State");
        InitSettings(CamSetHippo, true, false);
        InitTarget(aTargetActor);
        InitPositionAndRotation(true);
        return;
    }

    function Tick(float fTimeDelta)
    {
        local Vector lookDir;
        local Rotator rSavedCurrRotation;

        rSavedCurrRotation = rCurrRotation;
        rCurrRotation = Rotator(CamTarget.Location - vCurrPosition);
        UpdatePosition(fTimeDelta, true);
        rCurrRotation = rSavedCurrRotation;
        lookDir = (0.5000000 * (aTargetActor.Location - vCurrPosition)) + (0.5000000 * (CamTarget.Location - vCurrPosition));
        rDestRotation = Rotator(lookDir);
        UpdateRotationUsingVectors(fTimeDelta);
        UpdatePosition(fTimeDelta);
        return;
    }
    stop;
}

state StateFlyingCarCam
{
    function BeginState()
    {
        // End:0x37
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> FlyingCarCam");
        }
        InitSettings(CamSetFlyingCar, true, false);
        InitTarget(aTargetActor);
        InitPositionAndRotation(true);
        return;
    }

    function Tick(float fTimeDelta)
    {
        local Rotator Rot;

        Rot.Yaw = aTargetActor.Rotation.Yaw & 65535;
        Rot.Pitch = aTargetActor.Rotation.Pitch & 65535;
        SetDestRotation(Rot);
        UpdateRotationUsingVectors(fTimeDelta);
        UpdatePosition(fTimeDelta);
        return;
    }
    stop;
}

state StateDuelingCam
{
    ignores LongFall, Died, WarnTarget, KilledBy, TakeDamage;

    function BeginState()
    {
        local Rotator Rot;

        // End:0x36
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> StandardCam");
        }
        InitSettings(CamSetDueling, true, false);
        InitTarget(aTargetActor);
        InitPositionAndRotation(true);
        return;
    }

    function Tick(float fTimeDelta)
    {
        UpdateDistance(fTimeDelta);
        UpdateRotation(fTimeDelta);
        UpdatePosition(fTimeDelta);
        return;
    }
Begin:

    stop;            
}

state StateFollowCam
{
    function BeginState()
    {
        // End:0x34
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> FollowCam");
        }
        InitSettings(CamSetFollow, true, false);
        InitTarget(FollowCamActor);
        fCurrentMinPitchSave = fCurrentMinPitch;
        fCurrentMaxPitchSave = fCurrentMaxPitch;
        fCurrentMinPitch = -9000.0000000;
        fCurrentMaxPitch = 1000.0000000;
        return;
    }

    function EndState()
    {
        rSavedRotation = rCurrRotation;
        fCurrentMinPitch = fCurrentMinPitchSave;
        fCurrentMaxPitch = fCurrentMaxPitchSave;
        return;
    }

    function Tick(float fTimeDelta)
    {
        // End:0x2F
        if(!FollowActor(FollowCamActor).bJump)
        {
            ApplyMouseXToDestYaw(fTimeDelta);
            ApplyMouseYToDestPitch(fTimeDelta);
        }
        UpdateDistance(fTimeDelta);
        UpdateRotation(fTimeDelta);
        UpdatePosition(fTimeDelta, false);
        return;
    }

    function float LimitMouseDeltaX(float X)
    {
        // End:0x2B
        if(X > (200.0000000 * FollowCamMouseXScalar))
        {
            X = 200.0000000 * FollowCamMouseXScalar;            
        }
        else
        {
            // End:0x53
            if(X < (-200.0000000 * FollowCamMouseXScalar))
            {
                X = -200.0000000 * FollowCamMouseXScalar;
            }
        }
        return X;
        return;
    }

    function float LimitMouseDeltaY(float Y)
    {
        // End:0x2B
        if(Y > (100.0000000 * FollowCamMouseYScalar))
        {
            Y = 100.0000000 * FollowCamMouseYScalar;            
        }
        else
        {
            // End:0x53
            if(Y < (-100.0000000 * FollowCamMouseYScalar))
            {
                Y = -100.0000000 * FollowCamMouseYScalar;
            }
        }
        return Y;
        return;
    }
Begin:

    stop;            
}

state StateCutSceneCam
{
    function BeginState()
    {
        // End:0x3B
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> StateCutSceneCam");
        }
        fDistanceScalar = 1.0000000;
        rRotationStep = rot(0, 0, 0);
        CamTarget.SetLocation(CamTarget.aAttachedTo.Location + CamTarget.vOffset);
        CamTarget.aAttachedTo = none;
        CurrentSet = CamSetCutScene;
        CamTarget.SetOffset(CurrentSet.vLookAtOffset);
        rDestRotation.Roll = 0;
        rCurrRotation.Roll = 0;
        bSyncPositionWithTarget = false;
        bSyncRotationWithTarget = true;
        return;
    }

    function Tick(float fTimeDelta)
    {
        super(HPawn).Tick(fTimeDelta);
        UpdateRotation(fTimeDelta);
        // End:0x2A
        if(bSyncPositionWithTarget)
        {
            UpdatePosition(fTimeDelta);
        }
        return;
    }
    stop;
}

state StateBossCam
{
    function BeginState()
    {
        // End:0x32
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> BossCam");
        }
        InitSettings(CamSetBoss, true, false);
        InitTarget(playerHero);
        InitPositionAndRotation(false);
        return;
    }

    function Tick(float fTimeDelta)
    {
        local Vector V;

        ApplyMouseXToDestYaw(fTimeDelta, true);
        ApplyMouseYToDestPitch(fTimeDelta, true);
        // End:0x57
        if(baseBoss(playerHero.BossTarget) != none)
        {
            V = baseBoss(playerHero.BossTarget).GetCamTargetLoc();            
        }
        else
        {
            V = playerHero.BossTarget.Location;
        }
        rDestRotation = Rotator(Normal(V - Location));
        rDestRotation += rBossRotationOffset;
        UpdateRotationUsingVectors(fTimeDelta);
        UpdatePosition(fTimeDelta);
        return;
    }
    stop;
}

state StateFreeCam
{
    ignores LongFall, Died, WarnTarget, KilledBy, TakeDamage;

    function BeginState()
    {
        // End:0x32
        if(true)
        {
            playerHero.ClientMessage("Camera: BeginState -> FreeCam");
        }
        CurrentSet = CamSetFree;
        fDistanceScalar = 1.0000000;
        rRotationStep = rot(0, 0, 0);
        rSavedRotation = Rotation;
        bSyncPositionWithTarget = false;
        bSyncRotationWithTarget = false;
        return;
    }

    function Tick(float fTimeDelta)
    {
        fMouseDeltaX = playerHero.SmoothMouseX * fTimeDelta;
        fMouseDeltaY = playerHero.SmoothMouseY * fTimeDelta;
        // End:0x53
        if(fMouseDeltaX > 200.0000000)
        {
            fMouseDeltaX = 200.0000000;            
        }
        else
        {
            // End:0x6D
            if(fMouseDeltaX < -200.0000000)
            {
                fMouseDeltaX = -200.0000000;
            }
        }
        // End:0x8A
        if(fMouseDeltaY > 100.0000000)
        {
            fMouseDeltaY = 100.0000000;            
        }
        else
        {
            // End:0xA4
            if(fMouseDeltaY < -100.0000000)
            {
                fMouseDeltaY = -100.0000000;
            }
        }
        // End:0xFF
        if(baseConsole(playerHero.Player.Console).bForwardKeyDown)
        {
            vDestPosition += (((vect(1.0000000, 0.0000000, 0.0000000) >> Rotation) * CurrentSet.fMoveSpeed) * fTimeDelta);            
        }
        else
        {
            // End:0x157
            if(baseConsole(playerHero.Player.Console).bBackKeyDown)
            {
                vDestPosition += (((vect(-1.0000000, 0.0000000, 0.0000000) >> Rotation) * CurrentSet.fMoveSpeed) * fTimeDelta);
            }
        }
        // End:0x1B2
        if(baseConsole(playerHero.Player.Console).bRightKeyDown)
        {
            vDestPosition += (((vect(0.0000000, 1.0000000, 0.0000000) >> Rotation) * CurrentSet.fMoveSpeed) * fTimeDelta);            
        }
        else
        {
            // End:0x20A
            if(baseConsole(playerHero.Player.Console).bLeftKeyDown)
            {
                vDestPosition += (((vect(0.0000000, -1.0000000, 0.0000000) >> Rotation) * CurrentSet.fMoveSpeed) * fTimeDelta);
            }
        }
        // End:0x265
        if(baseConsole(playerHero.Player.Console).bUpKeyDown)
        {
            vDestPosition += (((vect(0.0000000, 0.0000000, 1.0000000) >> Rotation) * CurrentSet.fMoveSpeed) * fTimeDelta);            
        }
        else
        {
            // End:0x2BD
            if(baseConsole(playerHero.Player.Console).bDownKeyDown)
            {
                vDestPosition += (((vect(0.0000000, 0.0000000, -1.0000000) >> Rotation) * CurrentSet.fMoveSpeed) * fTimeDelta);
            }
        }
        vCurrPosition += ((vDestPosition - vCurrPosition) * FMin(1.0000000, CurrentSet.fMoveTightness * fTimeDelta));
        SetLocation(vCurrPosition);
        // End:0x33C
        if(baseConsole(playerHero.Player.Console).bRotateRightKeyDown)
        {
            rDestRotation.Yaw += bool(CurrentSet.fRotSpeed * fTimeDelta);            
        }
        else
        {
            // End:0x383
            if(baseConsole(playerHero.Player.Console).bRotateLeftKeyDown)
            {
                rDestRotation.Yaw -= bool(CurrentSet.fRotSpeed * fTimeDelta);
            }
        }
        // End:0x3CD
        if(baseConsole(playerHero.Player.Console).bRotateUpKeyDown)
        {
            rDestRotation.Pitch += bool(CurrentSet.fRotSpeed * fTimeDelta);            
        }
        else
        {
            // End:0x414
            if(baseConsole(playerHero.Player.Console).bRotateDownKeyDown)
            {
                rDestRotation.Pitch -= bool(CurrentSet.fRotSpeed * fTimeDelta);
            }
        }
        rDestRotation.Yaw += bool(fMouseDeltaX * CurrentSet.fRotSpeed);
        rDestRotation.Pitch += bool(fMouseDeltaY * CurrentSet.fRotSpeed);
        rCurrRotation += ((rDestRotation - rCurrRotation) * FMin(1.0000000, CurrentSet.fRotTightness * fTimeDelta));
        DesiredRotation = rCurrRotation;
        SetRotation(DesiredRotation);
        return;
    }
Begin:

    stop;            
}

defaultproperties
{
    bSyncPositionWithTarget=true
    fMoveBackTightness=4.0000000
    fCurrentMinPitch=-14000.0000000
    fCurrentMaxPitch=14000.0000000
    CamSetStandard=()
    CamSetQuidditch=()
    CamSetHippo=()
    CamSetFlyingCar=()
    CamSetCutScene=()
    CamSetDueling=()
    CamSetFree=()
    CamSetBoss=()
    CamSetFollow=()
    fDistanceScalar=1.0000000
    MaxBossAimRot=6000
    FollowCamMouseXScalar=0.2500000
    FollowCamMouseYScalar=1.0000000
    bIgnoreZonePainDamage=true
    bHidden=true
    bCanMoveInSpecialPause=true
    bBlockActors=false
    bBlockPlayers=false
    bRotateToDesired=false
    CutName="baseCam"
}