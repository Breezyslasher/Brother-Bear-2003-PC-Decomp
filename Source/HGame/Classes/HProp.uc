class HProp extends HPawn
    config;

const START_CAM_ZOOM_DIST = 160.0;

enum EPickupFlyTo
{
    FT_None,                        // 0
    FT_Camera,                      // 1
    FT_HudPosition,                 // 2
    FT_DropOffInWorld               // 3
};

var Sound soundPickup;
var Sound soundPickup2;
var Sound soundDropOff;
var bool bPickupOnTouch;
var bool bDestroyOnPickup;
var name AfterPickupStateName;
var name EventToSendOnPickup;
var int nPickupIncrement;
var HProp.EPickupFlyTo PickupFlyTo;
var float fTotalFlyTime;
var float fCurrFlyTime;
var Vector vectHudLocation;
var float fCurrCameraZoomDist;
var bool bReadyForFlyEffect;
var Vector vectDropOffLoc;
var bool bDestroyAfterDropOff;
var float fMinFlyToHudScale;
var float fMaxFlyToHudScale;
var(StatusManager) Class<StatusGroup> classStatusGroup;
var(StatusManager) Class<StatusItem> classStatusItem;
var bool bBounceIntoPlaceTiming;
var float fBounceIntoPlaceTimeout;
var bool bBounceIntoPlace;
var Sound soundBounce;
var() bool bBob;
var Vector origLocation;
var bool bOrigLocSet;
var() Vector vBobSpeed;
var() bool bBobRandom;
var() float fBobRandomScale;
var() Vector vMaxBobDistance;
var bool bDoNotBob;
var() bool bRotate;
var() Rotator rRotationRate;
var() bool bRotationRandom;
var() float fRotationRandomScale;
var() bool bUsesActivateEvents;
var bool bIsActive;

function OnEvent(name EventName)
{
    super.OnEvent(EventName);
    // End:0x51
    if(EventName == 'ActiveState')
    {
        // End:0x51
        if((bUsesActivateEvents == true) && bIsActive == false)
        {
            cm("Activating prop");
            Activate();
        }
    }
    // End:0x99
    if(EventName == 'InactiveState')
    {
        // End:0x99
        if((bUsesActivateEvents == true) && bIsActive == true)
        {
            cm("Deactivating prop");
            Deactivate();
        }
    }
    return;
}

function PreGamePlayActivate()
{
    local float RandNum, RandNum2;

    bIsActive = true;
    // End:0x2E
    if(bBounceIntoPlace)
    {
        bBounce = true;
        bCollideWorld = true;
        SetPhysics(2);
        bBounceIntoPlaceTiming = false;
    }
    // End:0xA3
    if(bBob)
    {
        soundBounce = none;
        bBounceIntoPlace = false;
        bBounce = false;
        // End:0xA3
        if(bBobRandom)
        {
            // End:0x76
            if(Rand(2) != 0)
            {
                RandNum = byte(Rand(10)) * fBobRandomScale;                
            }
            else
            {
                RandNum = byte(Rand(10)) * -fBobRandomScale;
            }
            vBobSpeed = vBobSpeed + (vBobSpeed * RandNum);
        }
    }
    // End:0x123
    if(bRotate)
    {
        SetPhysics(5);
        bFixedRotationDir = true;
        bRotateToDesired = false;
        // End:0x118
        if(bRotationRandom)
        {
            // End:0xE9
            if(Rand(2) != 0)
            {
                RandNum = byte(Rand(10)) * fRotationRandomScale;                
            }
            else
            {
                RandNum = byte(Rand(10)) * -fRotationRandomScale;
            }
            rRotationRate = rRotationRate + (rRotationRate * RandNum);
        }
        RotationRate = rRotationRate;
    }
    return;
}

function PostGamePlayActivate()
{
    return;
}

function Activate()
{
    PreGamePlayActivate();
    PostGamePlayActivate();
    return;
}

function PreGamePlayDeactivate()
{
    bIsActive = false;
    return;
}

function PostGamePlayDeactivate()
{
    return;
}

function Deactivate()
{
    PreGamePlayDeactivate();
    PostGamePlayDeactivate();
    return;
}

function PreBeginPlay()
{
    super.PreBeginPlay();
    // End:0x1B
    if(bUsesActivateEvents == false)
    {
        PreGamePlayActivate();        
    }
    else
    {
        PreGamePlayDeactivate();
    }
    return;
}

function Tick(float DeltaTime)
{
    super.Tick(DeltaTime);
    // End:0x85
    if(((bUsesActivateEvents == true) && bIsActive == true) || bUsesActivateEvents == false)
    {
        // End:0x51
        if(!bOrigLocSet)
        {
            origLocation = Location;
            bOrigLocSet = true;
        }
        // End:0x69
        if(Mover(Base) != none)
        {
            bDoNotBob = true;
        }
        // End:0x85
        if(!bDoNotBob && bBob)
        {
            DoBob();
        }
    }
    return;
}

function DoBob()
{
    local Vector vBobOffset, vNewLoc;

    // End:0x60
    if((vBobSpeed.X > 0.0000000) && vMaxBobDistance.X > 0.0000000)
    {
        vBobOffset.X = vMaxBobDistance.X * Round(vBobSpeed.X * Level.TimeSeconds);        
    }
    else
    {
        vBobOffset.X = 0.0000000;
    }
    // End:0xD0
    if((vBobSpeed.Y > 0.0000000) && vMaxBobDistance.Y > 0.0000000)
    {
        vBobOffset.Y = vMaxBobDistance.Y * Round(vBobSpeed.Y * Level.TimeSeconds);        
    }
    else
    {
        vBobOffset.Y = 0.0000000;
    }
    // End:0x140
    if((vBobSpeed.Z > 0.0000000) && vMaxBobDistance.Z > 0.0000000)
    {
        vBobOffset.Z = vMaxBobDistance.Z * Round(vBobSpeed.Z * Level.TimeSeconds);        
    }
    else
    {
        vBobOffset.Z = 0.0000000;
    }
    vNewLoc = origLocation + vBobOffset;
    PrePivot = vBobOffset;
    return;
}

function bool CanPickupNow(Actor Other)
{
    return ((((bPickupOnTouch == true) && Other.__NFUN_303__('Hero')) && GetStateName() != 'PickupProp') && !playerHero.IsEngagedWithVendor()) && !playerHero.IsMixingPotion();
    return;
}

event Touch(Actor Other)
{
    // End:0x14
    if(CanPickupNow(Other))
    {
        DoPickupProp();
    }
    return;
}

function FaceCamera()
{
    local Rotator R;

    R = playerHero.Cam.Rotation;
    R.Yaw += (65536 / 4);
    R.Roll = R.Pitch;
    R.Pitch = 0;
    DesiredRotation = R;
    SetRotation(R);
    return;
}

function ZoomToCamera()
{
    local Vector V;

    V.X = fCurrCameraZoomDist;
    SetLocation(playerHero.Cam.Location + (V >> playerHero.Cam.Rotation));
    return;
}

function FlyToNewPosition(float fMovePercent)
{
    local Vector vectMove;
    local bool bMovedSmooth;

    // End:0x17
    if(fMovePercent < byte(1))
    {
        fMovePercent = 1.0000000;
    }
    // End:0x41
    if(bool(PickupFlyTo) == bool(2))
    {
        vectMove = (vectHudLocation - Location) / fMovePercent;        
    }
    else
    {
        // End:0x6B
        if(bool(PickupFlyTo) == bool(3))
        {
            vectMove = (vectDropOffLoc - Location) / fMovePercent;            
        }
        else
        {
            playerHero.ClientMessage("ERROR:  Unrecognized PickupFlyTo value");
        }
    }
    MoveSmooth(vectMove);
    DrawScale *= 0.9500000;
    // End:0xD0
    if(DrawScale < fMinFlyToHudScale)
    {
        DrawScale = fMinFlyToHudScale;
    }
    return;
}

function RenderHud(Canvas Canvas)
{
    Canvas.__NFUN_467__(self, false, true);
    return;
}

function DoPickupProp()
{
    GotoState('PickupProp');
    return;
}

function DoDropOffProp(Vector vSetDropOff, bool bDestroyWhenDone)
{
    vectDropOffLoc = vSetDropOff;
    bDestroyAfterDropOff = bDestroyWhenDone;
    GotoState('DropOffProp');
    return;
}

event HitWall(Vector HitNormal, Actor Wall)
{
    // End:0x4C
    if(IsInState('PickupProp') || IsInState('DropOffProp'))
    {
        bHidden = true;
        bCollideWorld = false;
        SetCollision(false, false, false);
        HPHUD(playerHero.myHUD).RegisterPickupProp(self);
    }
    return;
}

function StatusManagerPickUp()
{
    playerHero.managerStatus_PickupItem(self);
    return;
}

function SetFlyProps()
{
    SetPhysics(4);
    bBounce = false;
    bCollideWorld = true;
    SetCollision(false, false, false);
    return;
}

function TickPickupOrDropOff(float Delta)
{
    local Vector Dest;

    // End:0x0D
    if(!bReadyForFlyEffect)
    {
        return;
    }
    switch(PickupFlyTo)
    {
        // End:0x19
        case 2:
        // End:0x4B
        case 3:
            fCurrFlyTime -= Delta;
            // End:0x48
            if(fCurrFlyTime > byte(0))
            {
                FlyToNewPosition(fCurrFlyTime / Delta);
            }
            // End:0xB8
            break;
        // End:0x7F
        case 1:
            fCurrCameraZoomDist -= (Delta * byte(400));
            // End:0x7C
            if(fCurrCameraZoomDist > byte(0))
            {
                ZoomToCamera();
                FaceCamera();
            }
            // End:0xB8
            break;
        // End:0xFFFF
        default:
            playerHero.ClientMessage("ERROR:  Pickup type not recognized");
            // End:0xB8
            break;
            break;
    }
    return;
}

auto state PropStart
{
    function BeginState()
    {
        // End:0x15
        if(bUsesActivateEvents == false)
        {
            PostGamePlayActivate();            
        }
        else
        {
            PostGamePlayDeactivate();
        }
        return;
    }
    stop;
}

state DropOffProp
{
    event Tick(float Delta)
    {
        TickPickupOrDropOff(Delta);
        return;
    }

    event BeginState()
    {
        PickupFlyTo = 3;
        bReadyForFlyEffect = false;
        return;
    }
Begin:

    DrawScale = fMaxFlyToHudScale;
    // End:0x1E
    if(soundDropOff != none)
    {
        __NFUN_264__(soundDropOff);
    }
    SetFlyProps();
    fCurrFlyTime = fTotalFlyTime;
    playerHero.managerStatus.DropOffItem(self);
    bReadyForFlyEffect = true;
    J0x50:

    // End:0x67 [Loop If]
    if(fCurrFlyTime > byte(0))
    {
        Sleep(0.1000000);
        // [Loop Continue]
        goto J0x50;
    }
    HPHUD(playerHero.myHUD).UnregisterPickupProp(self);
    // End:0x9C
    if(bDestroyAfterDropOff == true)
    {
        bHidden = true;
        Destroy();
    }
    stop;            
}

state PickupProp
{
    event Tick(float Delta)
    {
        TickPickupOrDropOff(Delta);
        return;
    }

    event BeginState()
    {
        bReadyForFlyEffect = false;
        return;
    }
Begin:

    DrawScale = fMaxFlyToHudScale;
    // End:0x43
    if((soundPickup != none) && soundPickup2 != none)
    {
        // End:0x38
        if(Rand(2) == 0)
        {
            __NFUN_264__(soundPickup);            
        }
        else
        {
            __NFUN_264__(soundPickup2);
        }        
    }
    else
    {
        // End:0x59
        if(soundPickup != none)
        {
            __NFUN_264__(soundPickup);            
        }
        else
        {
            // End:0x6C
            if(soundPickup2 != none)
            {
                __NFUN_264__(soundPickup2);
            }
        }
    }
    SetFlyProps();
    // End:0xCC
    if(bool(PickupFlyTo) == bool(2))
    {
        fCurrFlyTime = fTotalFlyTime;
        bReadyForFlyEffect = true;
        J0x93:

        // End:0xC9 [Loop If]
        if(fCurrFlyTime > byte(0))
        {
            vectHudLocation = playerHero.managerStatus.GetHudLocation(self);
            Sleep(0.0010000);
            // [Loop Continue]
            goto J0x93;
        }        
    }
    else
    {
        // End:0x10A
        if(bool(PickupFlyTo) == bool(1))
        {
            FaceCamera();
            fCurrCameraZoomDist = 160.0000000;
            bReadyForFlyEffect = true;
            J0xF3:

            // End:0x10A [Loop If]
            if(fCurrCameraZoomDist > byte(0))
            {
                Sleep(0.2000000);
                // [Loop Continue]
                goto J0xF3;
            }
        }
    }
    StatusManagerPickUp();
    // End:0x12C
    if(EventToSendOnPickup != 'None')
    {
        TriggerEvent(EventToSendOnPickup, self, self);
    }
    HPHUD(playerHero.myHUD).UnregisterPickupProp(self);
    // End:0x161
    if(bDestroyOnPickup)
    {
        bHidden = true;
        Destroy();        
    }
    else
    {
        GotoState(AfterPickupStateName);
    }
    stop;            
}

state BounceIntoPlace
{
    function BeginState()
    {
        bBounceIntoPlaceTiming = false;
        fBounceIntoPlaceTimeout = 5.0000000;
        return;
    }

    function Tick(float DeltaTime)
    {
        local Rotator NewRotation;

        super(HPawn).Tick(DeltaTime);
        NewRotation = Rotation;
        NewRotation.Yaw += bool(byte(30000) * DeltaTime);
        NewRotation.Yaw = NewRotation.Yaw & 65535;
        SetRotation(NewRotation);
        // End:0x69
        if(bBounceIntoPlaceTiming)
        {
            fBounceIntoPlaceTimeout -= DeltaTime;
        }
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        Velocity *= 0.5000000;
        Velocity = MirrorVectorByNormal(Velocity, HitNormal);
        bBounceIntoPlaceTiming = true;
        // End:0x7B
        if(bBounceIntoPlaceTiming && fBounceIntoPlaceTimeout >= byte(0))
        {
            // End:0x7B
            if((Abs(Velocity.Z) > byte(10)) && soundBounce != none)
            {
                __NFUN_264__(soundBounce,, Abs(Velocity.Z) / byte(100));
            }
        }
        return;
    }
Loop:

    Sleep(1.0000000);
    goto 'Loop';
    stop;    
}

defaultproperties
{
    bDestroyOnPickup=true
    AfterPickupStateName="PickupProp"
    nPickupIncrement=1
    fTotalFlyTime=0.2500000
    fMinFlyToHudScale=0.5000000
    fMaxFlyToHudScale=1.0000000
    vBobSpeed=(X=2.0000000,Y=0.5000000,Z=1.0000000)
    bBobRandom=true
    fBobRandomScale=0.0100000
    vMaxBobDistance=(X=5.0000000,Y=5.0000000,Z=10.0000000)
    bRotationRandom=true
    fRotationRandomScale=0.0100000
    bStasis=true
    bGestureFaceHorizOnly=false
    AmbientGlow=75
    bCollideWorld=false
    bBlockCamera=true
}