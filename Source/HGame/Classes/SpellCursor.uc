class SpellCursor extends ParticleFX
    config;

const MIN_GESTURE_SIZE = 50.0f;
const MAX_GESTURE_SIZE = 100.0f;

var Hero playerHero;
var Actor aPossibleTarget;
var Actor aCurrentTarget;
var Vector vLOS_Dir;
var Vector vLOS_Start;
var Vector vLOS_End;
var Vector vLastValidHitPos;
var float fLOS_Distance;
var bool bInvisibleCursor;
var globalconfig bool bSpellCursorAlwaysOn;
var Vector vTargetOffset;
var Vector vHitLocation;
var Vector vHitNormal;
var bool bHitSomething;
var Sprite SpellGesture;
var Class<Sprite> SpellGestureClass;
var Vector vGestureOffset;
var float fFinalGestureDistance;
var bool bDebugMode;
var Sound SpellTargetSound;
var Sound SpellTargetLoop;
var Sound SpellOffTargetSound;

function SetDebugMode(bool bOn)
{
    bDebugMode = bOn;
    return;
}

function bool IsLockedOn()
{
    return aCurrentTarget != none;
    return;
}

function PreBeginPlay()
{
    playerHero = Hero(Level.PlayerHeroActor);
    // End:0x36
    if(!bSpellCursorAlwaysOn || bInvisibleCursor)
    {
        EnableEmission(false);
    }
    SpellGesture = __NFUN_278__(SpellGestureClass);
    // End:0x89
    if(SpellGesture == none)
    {
        playerHero.ClientMessage(" Could not create Sprite SpellGesture!!! ");
    }
    return;
}

function Destroyed()
{
    // End:0x17
    if(SpellGesture != none)
    {
        SpellGesture.Destroy();
    }
    super(Actor).Destroyed();
    return;
}

function SetLOSDistance(float fNewDistance)
{
    // End:0x17
    if(fNewDistance == byte(0))
    {
        fNewDistance = default.fLOS_Distance;
    }
    fLOS_Distance = fNewDistance;
    playerHero.ClientMessage("SpellCursor: Set spell distance to " $ string(fNewDistance));
    return;
}

function WetTexture GetGestureTexture(Actor.ESpellType SpellType)
{
    switch(SpellType)
    {
        // End:0x0E
        case 0:
            return none;
        // End:0x19
        case 13:
            return WetTexture'SpellShapes.SpellFX.FlipendoWet1';
        // End:0x24
        case 4:
            return WetTexture'SpellShapes.SpellFX.LumosWet1';
        // End:0x2F
        case 1:
            return WetTexture'SpellShapes.SpellFX.AlohomoraWet1';
        // End:0x3A
        case 21:
            return WetTexture'SpellShapes.SpellFX.SkurgeWet1';
        // End:0x45
        case 23:
            return WetTexture'SpellShapes.SpellFX.RictusWet1';
        // End:0x50
        case 20:
            return WetTexture'SpellShapes.SpellFX.DiffindoWet1';
        // End:0x5B
        case 22:
            return WetTexture'SpellShapes.SpellFX.SpongifyWet1';
        // End:0x66
        case 15:
            return WetTexture'SpellShapes.SpellFX.SpongifyWet1';
        // End:0x71
        case 16:
            return WetTexture'SpellShapes.SpellFX.FlipendoWet1';
        // End:0xFFFF
        default:
            return;
            break;
    }
}

function TurnOnSpellGestureFX(Actor.ESpellType SpellType, Vector vLocation, float fFXSize)
{
    // End:0x0D
    if(aCurrentTarget == none)
    {
        return;
    }
    // End:0x2A
    if(fFXSize < 50.0000000)
    {
        fFXSize = 50.0000000;        
    }
    else
    {
        // End:0x44
        if(fFXSize > 100.0000000)
        {
            fFXSize = 100.0000000;
        }
    }
    SpellGesture.SetLocation(vLocation);
    SpellGesture.SetRotation(playerHero.Rotation);
    SpellGesture.Texture = GetGestureTexture(SpellType);
    SpellGesture.DrawScale = 1.0000000;
    return;
}

function bool CanCameraSeeYouInFOV(int rOutsideFOV, Vector Pos)
{
    local Vector Normal, Dir;
    local Rotator OutsideFOV;

    Dir = Pos - playerHero.Cam.Location;
    // End:0x65
    if((aCurrentTarget.__NFUN_303__('spellTrigger') && spellTrigger(aCurrentTarget).bHitJustFromFront) && !IsHeroFacingTarget(aCurrentTarget))
    {
        return false;
    }
    // End:0x7F
    if(VSize(Dir) > (fLOS_Distance * 1.2500000))
    {
        return false;
    }
    OutsideFOV.Yaw = playerHero.Cam.Rotation.Yaw - rOutsideFOV;
    Normal = int(OutsideFOV);
    // End:0x121
    if((Normal Dot Dir) > 0.0000000)
    {
        OutsideFOV.Yaw = playerHero.Cam.Rotation.Yaw + rOutsideFOV;
        Normal = int(OutsideFOV);
        // End:0x121
        if((Normal Dot Dir) > 0.0000000)
        {
            return true;
        }
    }
    return false;
    return;
}

function bool IsHeroFacingTarget(Actor aTarget)
{
    local float fDotProduct;
    local Vector X, Y, Z;

    GetAxes(aTarget.Rotation, X, Y, Z);
    fDotProduct = playerHero.Cam.vForward Dot X;
    playerHero.cm((("vLOS_Dir = " $ string(vLOS_Dir)) $ " dot =") $ string(fDotProduct));
    // End:0x8A
    if(fDotProduct >= 0.0000000)
    {
        return false;
    }
    return true;
    return;
}

function UpdateCursor(optional bool bJustStopAtClosestPawnOrWall)
{
    local Actor HitActor;
    local bool bHitActor;
    local Vector vFirstHitPos;
    local float fDotProduct;

    // End:0x1B
    if((bEmit == false) && !bInvisibleCursor)
    {
        return;
    }
    aPossibleTarget = none;
    bHitSomething = false;
    vLOS_Start = playerHero.Cam.CamTarget.Location;
    // End:0x91
    if(playerHero.bInDuelingMode)
    {
        vLOS_End = playerHero.Location + (int(playerHero.Rotation) * fLOS_Distance);        
    }
    else
    {
        // End:0x113
        if(playerHero.bHeroUsingSword)
        {
            vLOS_End = playerHero.Cam.Location + (int(playerHero.Cam.Rotation + playerHero.AimRotOffset) * (playerHero.Cam.CurrentSet.fLookAtDistance + fLOS_Distance));            
        }
        else
        {
            vLOS_End = playerHero.Cam.Location + (playerHero.Cam.vForward * (playerHero.Cam.CurrentSet.fLookAtDistance + fLOS_Distance));
        }
    }
    vLOS_Dir = Normal(vLOS_End - vLOS_Start);
    HitActor = Trace(vHitLocation, vHitNormal, vLOS_End, playerHero.Cam.Location);
    // End:0x1F5
    if((HitActor != none) && !HitActor.__NFUN_303__('BaseHero'))
    {
        bHitSomething = true;
        vLOS_End = vHitLocation + (vLOS_Dir * 5.0000000);
    }
    // End:0x3FC
    foreach TraceActors(Class'Engine.Actor', HitActor, vHitLocation, vHitNormal, vLOS_End, vLOS_Start)
    {
        // End:0x28A
        if(((HitActor == Owner) || HitActor.__NFUN_303__('Hero')) || (!HitActor.__NFUN_303__('Pawn') && !HitActor.__NFUN_303__('GridMover')) && !HitActor.__NFUN_303__('spellTrigger'))
        {
            continue;            
        }
        // End:0x2D1
        if(bEmit && bDebugMode)
        {
            playerHero.ClientMessage(" TraceActors Hit actor -> " $ string(HitActor));
        }
        // End:0x30D
        if(!bHitActor && !HitActor.bHidden)
        {
            bHitSomething = true;
            bHitActor = true;
            vFirstHitPos = vHitLocation;
        }
        // End:0x328
        if(bool(HitActor.eVulnerableToSpell) == bool(0))
        {
            continue;            
        }
        // End:0x3ED
        if(playerHero.IsInSpellBook(HitActor.eVulnerableToSpell) || bJustStopAtClosestPawnOrWall)
        {
            // End:0x3B1
            if(HitActor.__NFUN_303__('spellTrigger'))
            {
                // End:0x384
                if(!spellTrigger(HitActor).bInitiallyActive)
                {
                    continue;                    
                }
                // End:0x3B1
                if(spellTrigger(HitActor).bHitJustFromFront && !IsHeroFacingTarget(HitActor))
                {
                    continue;                    
                }
            }
            // End:0x3E2
            if(!bJustStopAtClosestPawnOrWall)
            {
                aPossibleTarget = HitActor;
                vTargetOffset = vHitLocation - aPossibleTarget.Location;
            }
            vLastValidHitPos = vHitLocation;
        }
        vLOS_End = vHitLocation;
        // End:0x3FC
        break;        
    }    
    // End:0x41E
    if((aPossibleTarget == none) && bHitActor)
    {
        vLOS_End = vFirstHitPos;
    }
    // End:0x462
    if(aCurrentTarget == none)
    {
        MoveSmooth((vLOS_End - (vLOS_Dir * 8.0000000)) - Location);
        // End:0x462
        if(aPossibleTarget != none)
        {
            SpellGesture.SetLocation(vLOS_End);
        }
    }
    return;
}

function bool LookForTarget()
{
    // End:0x0D
    if(aPossibleTarget == none)
    {
        return false;
    }
    // End:0x1E
    if(aPossibleTarget == aCurrentTarget)
    {
        return true;
    }
    LockOn(aPossibleTarget);
    return true;
    return;
}

function UnLock()
{
    // End:0x0D
    if(aCurrentTarget == none)
    {
        return;
    }
    StopLockedOnSoundLoop();
    aPossibleTarget = none;
    aCurrentTarget = none;
    SpellGesture.bHidden = true;
    return;
}

function LockOn(Actor TargetActor)
{
    local float fTargetWidth, fTargetHeight, fTargetDepth;
    local Vector dwh;

    // End:0x80
    if(((bool(TargetActor.CollideType) == bool(0)) || bool(TargetActor.CollideType) == bool(1)) || TargetActor.CollisionWidth == byte(0))
    {
        dwh = Vec(TargetActor.CollisionRadius, TargetActor.CollisionRadius, TargetActor.CollisionHeight);        
    }
    else
    {
        dwh = Vec(TargetActor.CollisionRadius, TargetActor.CollisionWidth, TargetActor.CollisionHeight);
    }
    fTargetDepth = (dwh.X * 2.2000000) * TargetActor.SizeModifier;
    fTargetWidth = (dwh.Y * 2.2000000) * TargetActor.SizeModifier;
    fTargetHeight = (dwh.Z * 2.2000000) * TargetActor.SizeModifier;
    // End:0x1BA
    if(((TargetActor == none) || playerHero == none) || playerHero.Weapon == none)
    {
        LogInternal("SpellCursor::LockOn() -> ERROR TargetActor or playerHero or playerHero.Weapon is invalid!!!");
        return;
    }
    // End:0x1F5
    if(fTargetDepth < fTargetWidth)
    {
        fFinalGestureDistance = ((fTargetDepth * 0.5000000) + 2.0000000) + TargetActor.GestureDistance;        
    }
    else
    {
        fFinalGestureDistance = ((fTargetWidth * 0.5000000) + 2.0000000) + TargetActor.GestureDistance;
    }
    baseWand(playerHero.Weapon).ChooseSpell(TargetActor.eVulnerableToSpell);
    aCurrentTarget = TargetActor;
    // End:0x2E5
    if(aCurrentTarget.bGestureFaceHorizOnly)
    {
        vGestureOffset = -Vec(fFinalGestureDistance, 0.0000000, 0.0000000);
        TurnOnSpellGestureFX(TargetActor.eVulnerableToSpell, (TargetActor.Location + TargetActor.CentreOffset) + (vGestureOffset >> playerHero.Rotation), fFinalGestureDistance * TargetActor.SizeModifier);        
    }
    else
    {
        vGestureOffset = Normal(playerHero.Location - aCurrentTarget.Location) * fFinalGestureDistance;
        TurnOnSpellGestureFX(TargetActor.eVulnerableToSpell, vLOS_End, fFinalGestureDistance * TargetActor.SizeModifier);
    }
    // End:0x3A7
    if(bDebugMode)
    {
        playerHero.ClientMessage((((("LockedOnto Target using Depth:" $ string(fTargetDepth)) $ " Width:") $ string(fTargetWidth)) $ " Height:") $ string(fTargetHeight));
    }
    SetSparklesLockedOn(fTargetWidth, fTargetHeight, fTargetDepth);
    SetRotation(TargetActor.Rotation);
    StartLockedOnSoundLoop();
    return;
}

function StartLockedOnSoundLoop()
{
    __NFUN_264__(SpellTargetSound, 1);
    __NFUN_264__(SpellTargetLoop, 3);
    return;
}

function StopLockedOnSoundLoop()
{
    __NFUN_568__(SpellTargetLoop, 3);
    return;
}

function TurnSparklesOff()
{
    return;
}

function SetSparklesIdle()
{
    ParticlesPerSec.Base = 20.0000000;
    SourceWidth.Base = 3.0000000;
    SourceHeight.Base = 3.0000000;
    SourceDepth.Base = 3.0000000;
    Speed.Base = 0.0000000;
    Lifetime.Base = 0.3000000;
    SizeWidth.Base = 4.0000000;
    SizeLength.Base = 4.0000000;
    SizeEndScale.Base = 0.7500000;
    SpinRate.Base = 4.0000000;
    SpinRate.Rand = -8.0000000;
    ParticlesAlive = 10;
    ColorStart.Base.R = bool(255);
    ColorStart.Base.G = 0;
    ColorStart.Base.B = 0;
    ColorEnd.Base.R = bool(255);
    ColorEnd.Base.G = bool(255);
    ColorEnd.Base.B = bool(255);
    return;
}

function SetSparklesSeeking()
{
    ParticlesPerSec.Base = 20.0000000;
    SourceWidth.Base = 10.0000000;
    SourceHeight.Base = 10.0000000;
    SourceDepth.Base = 10.0000000;
    AngularSpreadWidth.Base = 2.0000000;
    AngularSpreadHeight.Base = 2.0000000;
    Speed.Base = 5.0000000;
    Lifetime.Base = 2.0000000;
    SizeWidth.Base = 8.0000000;
    SizeWidth.Rand = 10.0000000;
    SizeLength.Base = 8.0000000;
    SizeLength.Rand = 10.0000000;
    SizeEndScale.Base = -0.5000000;
    SpinRate.Base = 1.0000000;
    SpinRate.Rand = 20.0000000;
    Attraction.X = 10.0000000;
    Attraction.Y = 10.0000000;
    ParticlesAlive = 10;
    ColorStart.Base.R = bool(255);
    ColorStart.Base.G = bool(255);
    ColorStart.Base.B = bool(255);
    ColorEnd.Base.R = bool(255);
    ColorEnd.Base.G = bool(255);
    ColorEnd.Base.B = 0;
    return;
}

function SetSparklesLockedOn(float fTargetWidth, float fTargetHeight, float fTargetDepth)
{
    playerHero.cm((((("SetSparklesLockedOn -> fTargetWidth=" $ string(fTargetWidth)) $ " fTargetHeight=") $ string(fTargetHeight)) $ " fTargetDepth=") $ string(fTargetDepth));
    ParticlesPerSec.Base = 60.0000000;
    SourceWidth.Base = fTargetWidth;
    SourceHeight.Base = fTargetHeight;
    SourceDepth.Base = fTargetDepth;
    AngularSpreadWidth.Base = 2.0000000;
    AngularSpreadHeight.Base = 2.0000000;
    Speed.Base = 5.0000000;
    Lifetime.Base = 2.0000000;
    SizeWidth.Base = 2.0000000;
    SizeWidth.Rand = 10.0000000;
    SizeLength.Base = 2.0000000;
    SizeLength.Rand = 10.0000000;
    SizeEndScale.Base = -0.5000000;
    SpinRate.Base = 1.0000000;
    SpinRate.Rand = 20.0000000;
    Attraction.X = 10.0000000;
    Attraction.Y = 10.0000000;
    ParticlesAlive = 30;
    bRotateToDesired = true;
    ColorStart.Base.R = bool(255);
    ColorStart.Base.G = 0;
    ColorStart.Base.B = bool(255);
    ColorEnd.Base.R = bool(255);
    ColorEnd.Base.G = 0;
    ColorEnd.Base.B = bool(255);
    return;
}

function TurnTargetingOn()
{
    return;
}

function TurnTargetingOff()
{
    UnLock();
    GotoState('stateIdle');
    return;
}

auto state stateIdle
{
    function BeginState()
    {
        SetSparklesIdle();
        // End:0x23
        if(!bSpellCursorAlwaysOn || bInvisibleCursor)
        {
            EnableEmission(false);
        }
        return;
    }

    function Tick(float fTimeDelta)
    {
        UpdateCursor(playerHero.bHeroUsingSword);
        // End:0x59
        if(bHitSomething)
        {
            ColorStart.Base.R = bool(255);
            ColorStart.Base.G = bool(255);
            ColorStart.Base.B = 0;            
        }
        else
        {
            ColorStart.Base.R = bool(255);
            ColorStart.Base.G = 0;
            ColorStart.Base.B = 0;
        }
        return;
    }

    function TurnTargetingOn()
    {
        GotoState('stateSeeking');
        return;
    }
Begin:

    // End:0x31
    if(bDebugMode)
    {
        playerHero.ClientMessage("BeginState -> StateIdle");
    }
    stop;        
}

state stateSeeking
{
    function BeginState()
    {
        // End:0x12
        if(!bInvisibleCursor)
        {
            EnableEmission(true);
        }
        SetSparklesSeeking();
        return;
    }

    function EndState()
    {
        return;
    }

    function Tick(float fTimeDelta)
    {
        UpdateCursor(playerHero.bHeroUsingSword);
        // End:0x59
        if(bHitSomething)
        {
            ColorStart.Base.R = bool(255);
            ColorStart.Base.G = bool(255);
            ColorStart.Base.B = 0;            
        }
        else
        {
            ColorStart.Base.R = bool(255);
            ColorStart.Base.G = 0;
            ColorStart.Base.B = 0;
        }
        // End:0xA3
        if(true == (LookForTarget()))
        {
            GotoState('stateLockedOn');
        }
        return;
    }
Begin:

    // End:0x34
    if(bDebugMode)
    {
        playerHero.ClientMessage("BeginState -> StateSeeking");
    }
    stop;            
}

state stateLockedOn
{
    function Tick(float fTimeDelta)
    {
        UpdateCursor();
        // End:0x3E
        if(!LookForTarget() && !CanCameraSeeYouInFOV(10923, aCurrentTarget.Location))
        {
            UnLock();
            GotoState('stateSeeking');
        }
        SetLocation(aCurrentTarget.Location);
        // End:0xC4
        if((aCurrentTarget != none) && aCurrentTarget.bGestureFaceHorizOnly)
        {
            SpellGesture.SetLocation((aCurrentTarget.Location + aCurrentTarget.CentreOffset) + (vGestureOffset >> playerHero.Rotation));
            SpellGesture.bHidden = false;            
        }
        else
        {
            // End:0x164
            if(aPossibleTarget != none)
            {
                // End:0x117
                if(SpellGesture.bHidden && aPossibleTarget == aCurrentTarget)
                {
                    SpellGesture.SetLocation(vLOS_End);
                    SpellGesture.bHidden = false;                    
                }
                else
                {
                    SpellGesture.MoveSmooth(((vLOS_End - SpellGesture.Location) * 10.0000000) * fTimeDelta);
                }
                vTargetOffset = SpellGesture.Location - Location;                
            }
            else
            {
                // End:0x206
                if(aCurrentTarget != none)
                {
                    vGestureOffset = Normal(playerHero.Location - aCurrentTarget.Location) * fFinalGestureDistance;
                    SpellGesture.MoveSmooth(((((aCurrentTarget.Location + aCurrentTarget.CentreOffset) + vGestureOffset) - SpellGesture.Location) * 8.0000000) * fTimeDelta);
                    vTargetOffset = SpellGesture.Location - Location;
                }
            }
        }
        // End:0x257
        if(bHitSomething || aCurrentTarget != none)
        {
            ColorStart.Base.R = bool(255);
            ColorStart.Base.G = bool(255);
            ColorStart.Base.B = 0;            
        }
        else
        {
            ColorStart.Base.R = bool(255);
            ColorStart.Base.G = 0;
            ColorStart.Base.B = 0;
        }
        return;
    }
Begin:

    // End:0x46
    if(bDebugMode)
    {
        playerHero.ClientMessage(("BeginState -> StateLockedOn ( " $ string(aCurrentTarget)) $ " )");
    }
    stop;    
}

defaultproperties
{
    fLOS_Distance=448.0000000
    ParticlesPerSec=()
    SourceWidth=()
    SourceHeight=()
    SourceDepth=()
    AngularSpreadWidth=()
    AngularSpreadHeight=()
    Speed=()
    Lifetime=()
    ColorStart=()
    ColorEnd=()
    SizeWidth=()
    SizeLength=()
    SizeEndScale=()
    SpinRate=()
    Attraction=(X=10.0000000,Y=10.0000000,Z=0.0000000)
    ParticlesAlive=10
    Textures=Texture'HPParticle.hp_fx.Particles.Sparkle_1'
    Rotation=(Pitch=16640,Yaw=0,Roll=0)
    bRotateToDesired=true
}