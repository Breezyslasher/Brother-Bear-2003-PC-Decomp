class BearsCam extends BaseCam
    config;

var bool bUseBearPitch;
var bool bUseBearYaw;
var bool bCamFollowRotation;
var bool bUseScreenEdgeMove;
var bool bMovingScreenEdge;
var bool bStopMovingScreenEdge;
var int iTargetXOffset;
var float fBaseX;
var float fMinLookAtDistance;
var float fMaxLookAtDistance;
var float fZoomScale;
var float fScreenEdgeMoveSpeed;
var float fScreenEdgeRotTightness;
var int iExtraYaw;

function SetMinPitch(float fPitch)
{
    fCurrentMinPitch = fPitch;
    CapDestinationPitch();
    return;
}

function SetMaxPitch(float fPitch)
{
    fCurrentMaxPitch = fPitch;
    CapDestinationPitch();
    return;
}

function SetDistance(float fInput, optional bool bSmoothTrans)
{
    // End:0x2B
    if(fInput > byte(0))
    {
        super.SetDistance(fInput, bSmoothTrans);
        fMaxLookAtDistance = fInput;        
    }
    else
    {
        fMinLookAtDistance = -fInput;
        playerHero.ClientMessage("Minimum zoom distance " $ string(fMinLookAtDistance));
    }
    return;
}

function SetMoveSpeed(float fInput)
{
    // End:0x1A
    if(fInput > byte(0))
    {
        super.SetMoveSpeed(fInput);        
    }
    else
    {
        fZoomScale = -fInput;
        playerHero.ClientMessage("Zoom speed " $ string(fZoomScale));
    }
    return;
}

function SetMoveTightness(float fInput)
{
    // End:0x1A
    if(fInput > byte(0))
    {
        super.SetMoveTightness(fInput);        
    }
    else
    {
        fScreenEdgeMoveSpeed = -fInput;
        playerHero.ClientMessage("Screen edge move speed " $ string(fScreenEdgeMoveSpeed));
    }
    return;
}

function SetRotTightness(float fInput)
{
    // End:0x1A
    if(fInput > byte(0))
    {
        super.SetRotTightness(fInput);        
    }
    else
    {
        fScreenEdgeRotTightness = -fInput;
        playerHero.ClientMessage("Screen edge rotation tightness " $ string(fScreenEdgeRotTightness));
    }
    return;
}

function SetExtraYaw(int Yaw)
{
    iExtraYaw = Yaw;
    return;
}

function SetModeByString(string Str)
{
    switch(Str)
    {
        // End:0x81
        case "BearPitch":
            bUseBearPitch = true;
            playerHero.ClientMessage((((("cam_mode " $ Str) $ " UseBearYaw:") $ string(bUseBearYaw)) $ " UseBearPitch:") $ string(bUseBearPitch));
            ResetDefaults();
            CapDestinationPitch();
            // End:0x4C0
            break;
        // End:0x109
        case "BearYaw":
            bUseBearYaw = true;
            SetXOffset(byte(iTargetXOffset));
            CamTarget.SetRelative(true);
            playerHero.ClientMessage((((("cam_mode " $ Str) $ " UseBearYaw:") $ string(bUseBearYaw)) $ " UseBearPitch:") $ string(bUseBearPitch));
            // End:0x4C0
            break;
        // End:0x172
        case "CamFollowRotation":
            bCamFollowRotation = !bCamFollowRotation;
            playerHero.ClientMessage((("cam_mode " $ Str) $ " CamFollowRotation:") $ string(bCamFollowRotation));
            // End:0x4C0
            break;
        // End:0x1EA
        case "HPPitch":
            bUseBearPitch = false;
            playerHero.ClientMessage((((("cam_mode " $ Str) $ " UseBearYaw:") $ string(bUseBearYaw)) $ " UseBearPitch:") $ string(bUseBearPitch));
            ResetDefaults();
            CapDestinationPitch();
            // End:0x4C0
            break;
        // End:0x26F
        case "HPYaw":
            bUseBearYaw = false;
            SetXOffset(0.0000000);
            CamTarget.SetRelative(true);
            playerHero.ClientMessage((((("cam_mode " $ Str) $ " UseBearYaw:") $ string(bUseBearYaw)) $ " UseBearPitch:") $ string(bUseBearPitch));
            // End:0x4C0
            break;
        // End:0x2D6
        case "MouseMoveScreen":
            bUseScreenEdgeMove = !bUseScreenEdgeMove;
            playerHero.ClientMessage((("cam_mode " $ Str) $ " Mouse move screen ") $ string(bUseScreenEdgeMove));
            // End:0x4C0
            break;
        // End:0x307
        case "Use2DCursor":
            BearClickablePageDirector(playerHero.ClickablePageDir).Use2DCursor(true);
            // End:0x4C0
            break;
        // End:0x338
        case "Use3DCursor":
            BearClickablePageDirector(playerHero.ClickablePageDir).Use2DCursor(false);
            // End:0x4C0
            break;
        // End:0x372
        case "chase":
            SetOffset(Vec(0.0000000, 0.0000000, 0.0000000));
            SetDistance(300.0000000);
            SetExtraYaw(0);
            // End:0x4C0
            break;
        // End:0x3BF
        case "side":
            SetOffset(Vec(150.0000000, 0.0000000, 0.0000000));
            SetDistance(200.0000000);
            SetExtraYaw(bool((byte(-90) * 65536.0000000) / 360.0000000));
            // End:0x4C0
            break;
        // End:0x411
        case "leftshoulder":
            SetOffset(Vec(75.0000000, 0.0000000, 0.0000000));
            SetDistance(250.0000000);
            SetExtraYaw(bool((byte(30) * 65536.0000000) / 360.0000000));
            // End:0x4C0
            break;
        // End:0x467
        case "rightshoulder":
            SetOffset(Vec(75.0000000, 0.0000000, 0.0000000));
            SetDistance(250.0000000);
            SetExtraYaw(bool((byte(-30) * 65536.0000000) / 360.0000000));
            // End:0x4C0
            break;
        // End:0x4B2
        case "front":
            SetOffset(Vec(0.0000000, 0.0000000, 0.0000000));
            SetDistance(300.0000000);
            SetExtraYaw(bool((byte(180) * 65536.0000000) / 360.0000000));
            // End:0x4C0
            break;
        // End:0xFFFF
        default:
            super.SetModeByString(Str);
            break;
    }
    return;
}

function InitRotation(Rotator Rot)
{
    Rot.Pitch = bool(fCurrentMaxPitch);
    rDestRotation.Yaw = Rot.Yaw & 65535;
    rDestRotation.Pitch = Rot.Pitch;
    rDestRotation.Roll = Rot.Roll & 65535;
    vForward = Normal(int(DesiredRotation));
    rCurrRotation = rDestRotation;
    DesiredRotation = rDestRotation;
    CapDestinationPitch();
    SetRotation(DesiredRotation);
    SetXOffset(byte(iTargetXOffset));
    CamTarget.SetRelative(true);
    return;
}

function MouseWheelZoom(float fMove, float DeltaTime)
{
    return;
}

function CapDestinationPitch()
{
    // End:0x29
    if(byte(rDestRotation.Pitch) > fCurrentMaxPitch)
    {
        rDestRotation.Pitch = bool(fCurrentMaxPitch);        
    }
    else
    {
        // End:0x4F
        if(byte(rDestRotation.Pitch) < fCurrentMinPitch)
        {
            rDestRotation.Pitch = bool(fCurrentMinPitch);
        }
    }
    return;
}

function ApplyMouseYToDestPitch(float fTimeDelta, optional bool bApplyToBossOffset)
{
    // End:0x12
    if(bUseBearPitch)
    {
        ResetDefaults();        
    }
    else
    {
        ResetDefaults();
        super.ApplyMouseYToDestPitch(fTimeDelta, bApplyToBossOffset);
    }
    return;
}

function ApplyMouseXToDestYaw(float fTimeDelta, optional bool bApplyToBossOffset)
{
    local ClickablePageDirector Clicker;

    // End:0xEE
    if(bUseBearYaw)
    {
        // End:0xEB
        if((VSize2D(playerHero.Acceleration) != byte(0)) || bCamFollowRotation)
        {
            fMouseDeltaX = fBaseX * fTimeDelta;
            fMouseDeltaX = LimitMouseDeltaX(fMouseDeltaX);
            // End:0x7E
            if(!bApplyToBossOffset)
            {
                rDestRotation.Yaw += bool(fMouseDeltaX * CurrentSet.fRotSpeed);                
            }
            else
            {
                rBossRotationOffset.Yaw += bool(fMouseDeltaX * CurrentSet.fRotSpeed);
                // End:0xC3
                if(rBossRotationOffset.Yaw > MaxBossAimRot)
                {
                    rBossRotationOffset.Yaw = MaxBossAimRot;                    
                }
                else
                {
                    // End:0xEB
                    if(rBossRotationOffset.Yaw < -MaxBossAimRot)
                    {
                        rBossRotationOffset.Yaw = -MaxBossAimRot;
                    }
                }
            }
        }        
    }
    else
    {
        super.ApplyMouseXToDestYaw(fTimeDelta, bApplyToBossOffset);
    }
    // End:0x1C5
    if((VSize2D(playerHero.Acceleration) == byte(0)) && bUseScreenEdgeMove)
    {
        // End:0x169
        if(playerHero.ClickablePageDir.CursorIsNearLeftEdge())
        {
            bMovingScreenEdge = true;
            rDestRotation.Yaw += bool(fScreenEdgeMoveSpeed * CurrentSet.fRotSpeed);            
        }
        else
        {
            // End:0x1AD
            if(playerHero.ClickablePageDir.CursorIsNearRightEdge())
            {
                bMovingScreenEdge = true;
                rDestRotation.Yaw -= bool(fScreenEdgeMoveSpeed * CurrentSet.fRotSpeed);                
            }
            else
            {
                bStopMovingScreenEdge = bMovingScreenEdge;
                bMovingScreenEdge = false;
            }
        }        
    }
    else
    {
        bStopMovingScreenEdge = bMovingScreenEdge;
        bMovingScreenEdge = false;
    }
    return;
}

function SetRotationYaw(int Yaw)
{
    rDestRotation.Yaw = (Yaw + iExtraYaw) & 65535;
    return;
}

function UpdateRotation(float fTimeDelta)
{
    local float fTravelScalar;
    local int yawInc;
    local Rotator rotInc;
    local float fSavedRotTightness;

    // End:0x14F
    if(bUseBearYaw)
    {
        rDestRotation += (rRotationStep * fTimeDelta);
        // End:0x46
        if(bSyncRotationWithTarget)
        {
            rCurrRotation = Rotator(CamTarget.Location - Location);            
        }
        else
        {
            fSavedRotTightness = CurrentSet.fRotTightness;
            // End:0x7A
            if(bMovingScreenEdge || bStopMovingScreenEdge)
            {
                CurrentSet.fRotTightness = fScreenEdgeRotTightness;
            }
            // End:0xAF
            if(CurrentSet.fRotTightness > 0.0000000)
            {
                fTravelScalar = FMin(1.0000000, CurrentSet.fRotTightness * fTimeDelta);                
            }
            else
            {
                fTravelScalar = 1.0000000;
            }
            CurrentSet.fRotTightness = fSavedRotTightness;
            rotInc = rDestRotation - rCurrRotation;
            rotInc.Yaw = GetShortestSignedAngle(rCurrRotation.Yaw, rDestRotation.Yaw);
            rCurrRotation += (rotInc * fTravelScalar);
            rCurrRotation.Yaw = rCurrRotation.Yaw & 65535;
        }
        vForward = Normal(int(rCurrRotation));
        SetFinalRotation(rCurrRotation);        
    }
    else
    {
        super.UpdateRotation(fTimeDelta);
    }
    return;
}

function UpdatePosition(float fTimeDelta, optional bool bSkipWorldCheck, optional Vector vEaseToScalar)
{
    local Vector vEase;

    // End:0x41
    if(BearHero(playerHero).FootRegion.Zone.bWaterZone == false)
    {
        super.UpdatePosition(fTimeDelta, bSkipWorldCheck, vEaseToScalar);        
    }
    else
    {
        vEase = vEaseToScalar;
        vEase.Z = 0.0500000;
        super.UpdatePosition(fTimeDelta, bSkipWorldCheck, vEase);
    }
    return;
}

function float pow(float X, float power)
{
    local float R;
    local int p;

    // End:0x15
    if(power < 1.0000000)
    {
        return 1.0000000;
    }
    R = X;
    p = bool(power);
    J0x2C:

    // End:0x53 [Loop If]
    if(p > 1)
    {
        R = R * X;
        p--;
        // [Loop Continue]
        goto J0x2C;
    }
    return R;
    return;
}

function int GetShortestSignedAngle(int A, int B)
{
    local int angle;

    A = A & 65535;
    B = B & 65535;
    angle = B - A;
    // End:0x56
    if(angle > (65535 / 2))
    {
        return angle - 65535;
    }
    // End:0x78
    if(angle < -65535 / 2)
    {
        return 65535 + angle;
    }
    return angle;
    return;
}

function ResetDefaults()
{
    // End:0x22
    if(bUseBearPitch)
    {
        fCurrentMinPitch = -7100.0000000;
        fCurrentMaxPitch = -7100.0000000;        
    }
    else
    {
        fCurrentMinPitch = -14000.0000000;
        fCurrentMaxPitch = 14000.0000000;
    }
    return;
}

function bool CameraCanSeeYou(Vector Pos)
{
    local Vector Normal;
    local float dotpr;

    Normal = int(Rotation);
    dotpr = ((Normal.X * (Pos.X - Location.X)) + (Normal.Y * (Pos.Y - Location.Y))) + (Normal.Z * (Pos.Z - Location.Z));
    // End:0x8B
    if(dotpr > byte(150))
    {
        return true;
    }
    return false;
    return;
}

defaultproperties
{
    bUseBearPitch=true
    bUseBearYaw=true
    bCamFollowRotation=true
    iTargetXOffset=50
    fMinLookAtDistance=50.0000000
    fMaxLookAtDistance=300.0000000
    fZoomScale=1.0000000
    fScreenEdgeMoveSpeed=30.0000000
    fScreenEdgeRotTightness=6.0000000
    fCurrentMinPitch=-7100.0000000
    fCurrentMaxPitch=-7100.0000000
    CamSetStandard=()
}