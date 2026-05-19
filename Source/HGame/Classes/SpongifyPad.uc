class SpongifyPad extends SpongifyObjects
    config;

enum SpongifyType
{
    ST_ByTime,                      // 0
    ST_ByAngle                      // 1
};

var Actor Target;
var Vector vStartPosition;
var Rotator rLast;
var float fScale;
var() bool bEnableOnEvent;
var float fTimeLeft;
var() float fTimeEnabled;
var() float fRaiseAmount;
var() float fTimeToHitTarget;
var() Vector PadDir;
var() float PadSpeed;
var() ParticleFX fxSparkles;
var() Class<ParticleFX> fxSparklesClass;
var SpongifySheet fxSheet;
var bool bBouncing;
var() Sound BounceSound;
var() float fLogTimeInc;
var() SpongifyPad.SpongifyType eSpongifyType;
var() float SpongifyAngle;
var() name EventToSendOnBounce;
var() bool bHeroesOnly;

function float ConvertDegToRot(float fDeg)
{
    return (fDeg / byte(360)) * byte(65536);
    return;
}

function Color Col(float R, float G, float B)
{
    local Color C;

    C.R = int(R);
    C.G = int(G);
    C.B = int(B);
    return C;
    return;
}

function PreBeginPlay()
{
    local float Time;
    local Vector Vel;

    PostBeginPlay();
    playerHero = Hero(Level.PlayerHeroActor);
    SetCollision();
    // End:0x60
    if(Event != 'None')
    {
        // End:0x5F
        foreach AllActors(Class'Engine.Actor', Target)
        {
            // End:0x5E
            if(Event == Target.Tag)
            {
                // End:0x5F
                break;
            }            
        }        
    }
    // End:0xA9
    if(Target != none)
    {
        Vel = ComputeTrajectoryByTime(Location, Target.Location, fTimeToHitTarget);
        PadSpeed = VSize(Vel);
        PadDir = Normal(Vel);
    }
    vStartPosition = Location;
    return;
}

function Vector ProjectFuturePosition(float AtTime)
{
    return (Location + ((PadDir * PadSpeed) * AtTime)) + (Region.Zone.ZoneGravity * AtTime);
    return;
}

event Destroyed()
{
    TurnOffSpecialFX();
    super(HPawn).Destroyed();
    return;
}

function bool IsEnabled()
{
    return !IsInState('stateDisabled');
    return;
}

function TurnOnSpecialFX()
{
    local Vector hwd, hwdRotated;

    // End:0x70
    if(fxSheet == none)
    {
        fxSheet = __NFUN_278__(Class'HGame.SpongifySheet', self,, Location);
        fxSheet.DesiredRotation = rot(0, 0, 0);
        fxSheet.DesiredRotation.Yaw += 16383;
        fxSheet.SetRotation(fxSheet.DesiredRotation);
    }
    // End:0x177
    if(fxSparkles == none)
    {
        // End:0xC5
        if(((bool(CollideType) == bool(0)) || bool(CollideType) == bool(1)) || CollisionWidth == byte(0))
        {
            hwd = Vec(CollisionRadius, CollisionRadius, CollisionHeight);            
        }
        else
        {
            hwd = Vec(CollisionRadius, CollisionWidth, CollisionHeight);
        }
        hwdRotated = hwd >> Rotation;
        fxSparkles = __NFUN_278__(fxSparklesClass, self,, Location);
        fxSparkles.SourceDepth.Base = hwdRotated.X * 2.0000000;
        fxSparkles.SourceWidth.Base = hwdRotated.Y * 2.0000000;
        fxSparkles.SourceHeight.Base = hwdRotated.Z * 1.0000000;
    }
    return;
}

function TurnOffSpecialFX()
{
    // End:0x21
    if(fxSparkles != none)
    {
        fxSparkles.Shutdown();
        fxSparkles = none;
    }
    // End:0x3F
    if(fxSheet != none)
    {
        fxSheet.Destroy();
        fxSheet = none;
    }
    return;
}

function UpdateSpecialFX(float fTimeDelta)
{
    fxSparkles.SetRotation(Rotation);
    fxSparkles.SetLocation(Location);
    fxSheet.DesiredRotation = Rotation;
    fxSheet.DesiredRotation.Yaw += 16383;
    fxSheet.SetRotation(fxSheet.DesiredRotation);
    fxSheet.SetLocation(Location);
    // End:0xE7
    if(bBouncing)
    {
        // End:0xC2
        if(fxSheet.DrawScale > fxSheet.default.DrawScale)
        {
            fxSheet.DrawScale -= (byte(4) * fTimeDelta);            
        }
        else
        {
            fxSheet.DrawScale = fxSheet.default.DrawScale;
            bBouncing = false;
        }
    }
    return;
}

function OnBounce(Actor Other)
{
    playerHero.ClientMessage(" ONBounce called " $ string(Other));
    // End:0x197
    if(Other.__NFUN_303__('Hero') || Other.__NFUN_303__('Pawn') && !bHeroesOnly)
    {
        // End:0x118
        if(Target != none)
        {
            // End:0xB3
            if(bool(eSpongifyType) == bool(0))
            {
                Other.Velocity = ComputeTrajectoryByTime(Other.Location, Target.Location, fTimeToHitTarget);                
            }
            else
            {
                // End:0xFA
                if(bool(eSpongifyType) == bool(1))
                {
                    Other.Velocity = ComputeTrajectoryByAngle(Other.Location, Target.Location, SpongifyAngle);                    
                }
                else
                {
                    Other.Velocity = PadDir * PadSpeed;
                }
            }            
        }
        else
        {
            Other.Velocity = PadDir * PadSpeed;
        }
        // End:0x160
        if(fxSheet != none)
        {
            fxSheet.DrawScale = fxSheet.default.DrawScale * byte(2);
        }
        bBouncing = true;
        __NFUN_264__(BounceSound, 0,, true,,, true);
        // End:0x197
        if(EventToSendOnBounce != 'None')
        {
            TriggerEvent(EventToSendOnBounce, Other, self);
        }
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    GotoState('stateDisabled');
    return;
}

auto state stateWaitForEvent
{
    function BeginState()
    {
        // End:0x12
        if(!bEnableOnEvent)
        {
            GotoState('stateDisabled');
        }
        return;
    }
    stop;
}

state stateDisabled
{
    function BeginState()
    {
        eVulnerableToSpell = 22;
        bHidden = true;
        DesiredRotation = default.Rotation;
        SetRotation(DesiredRotation);
        TurnOffSpecialFX();
        return;
    }

    function bool HandleSpellSpongify(optional baseSpell spell, optional Vector vHitLocation)
    {
        GotoState('stateGoingToEnabled');
        return true;
        return;
    }
    stop;
}

state stateGoingToEnabled
{
    function BeginState()
    {
        local Vector vNewPos;
        local Rotator rNewRot;

        eVulnerableToSpell = 0;
        TurnOnSpecialFX();
        rNewRot = Rotator(PadDir);
        DesiredRotation.Yaw = rNewRot.Yaw;
        rLast = DesiredRotation;
        SetLocation(vStartPosition + Vec(0.0000000, 0.0000000, fRaiseAmount));
        // End:0x75
        if(fxSheet != none)
        {
            fxSheet.SetLocation(Location);
        }
        return;
    }

    function Tick(float fTimeDelta)
    {
        local float fNewZ;

        UpdateSpecialFX(fTimeDelta);
        // End:0x4C
        if((rLast == Rotation) && fxSheet.Location.Z == (vStartPosition.Z + fRaiseAmount))
        {
            GotoState('stateEnabled');
        }
        rLast = Rotation;
        return;
    }
    stop;
}

state stateEnabled
{
    function BeginState()
    {
        fTimeEnabled = 0.0000000;
        return;
    }

    function Tick(float fTimeDelta)
    {
        fTimeEnabled += fTimeDelta;
        UpdateSpecialFX(fTimeDelta);
        // End:0x2D
        if(fTimeEnabled > default.fTimeEnabled)
        {
            GotoState('stateGoingToDisabled');
        }
        return;
    }
    stop;
}

state stateGoingToDisabled
{
    function BeginState()
    {
        DesiredRotation = rot(0, 0, 0);
        SetLocation(vStartPosition);
        fxSheet.SetLocation(Location);
        return;
    }

    function Tick(float fTimeDelta)
    {
        UpdateSpecialFX(fTimeDelta);
        // End:0x21
        if(rLast == Rotation)
        {
            GotoState('stateDisabled');
        }
        rLast = Rotation;
        return;
    }
    stop;
}

defaultproperties
{
    fTimeEnabled=30.0000000
    fRaiseAmount=10.0000000
    fTimeToHitTarget=2.0000000
    PadDir=(X=0.0000000,Y=0.0000000,Z=1.0000000)
    PadSpeed=500.0000000
    fxSparklesClass=Class'HPParticle.SpongifyFlash'
    fLogTimeInc=0.1000000
    SpongifyAngle=45.0000000
    bHeroesOnly=true
    bHidden=true
    Physics=5
    DrawType=1
    Texture=Texture'HGame.SpongifyTexture'
    Mesh=none
    CollisionRadius=48.0000000
    CollisionWidth=48.0000000
    CollisionHeight=4.0000000
    CollideType=2
    bBlockActors=false
    bBlockPlayers=false
    RotationRate=(Pitch=50000,Yaw=50000,Roll=50000)
}