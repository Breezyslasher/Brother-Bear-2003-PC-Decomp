class LumosLight extends Actor
    notplaceable;

var bool bLumosOn;
var ParticleFX Particles;
var float fLumosTimeToTurnOff;
var float fLumosTime;
var bool bInfiniteLumos;
var bool bUseDebugMode;
var Hero playerHero;

function bool EncroachingOn(Actor Other)
{
    return false;
    return;
}

singular simulated function Touch(Actor Other)
{
    return;
}

simulated function ProcessTouch(Actor Other, Vector HitLocation)
{
    return;
}

simulated function HitWall(Vector HitNormal, Actor Wall)
{
    return;
}

simulated function Explode(Vector HitLocation, Vector HitNormal)
{
    return;
}

function bool IsRelevantToMover()
{
    return false;
    return;
}

function PreBeginPlay()
{
    playerHero = Hero(Level.PlayerHeroActor);
    SetPhysics(0);
    SetCollision(false, false, false);
    bLumosOn = false;
    Disable('Tick');
    playerHero.bLumosOn = false;
    return;
}

event Destroyed()
{
    playerHero.ClientMessage("LumosLight: Destroyed() CALLED!!!!!!!!!!!!!! while playerHero.bLumosOn = " $ string(playerHero.bLumosOn));
    TurnOff();
    // End:0x89
    if(Particles != none)
    {
        Particles.Destroy();
    }
    return;
}

event FellOutOfWorld()
{
    return;
}

function ShowDebugInfo()
{
    playerHero.ClientMessage("bLumosOn = " $ string(bLumosOn));
    playerHero.ClientMessage("LightRadius   = " $ string(LightRadius));
    playerHero.ClientMessage("fLumosTime = " $ string(fLumosTime));
    playerHero.ClientMessage("player.bLumosOn = " $ string(playerHero.bLumosOn));
    return;
}

function ScaleParticles(float fScale)
{
    fScale = FClamp(fScale, 0.0000000, 1.0000000);
    LightRadius = int(byte(5) + (byte(10) * fScale));
    Particles.SizeWidth.Base = Particles.default.SizeWidth.Base * fScale;
    Particles.SizeLength.Base = Particles.default.SizeLength.Base * fScale;
    return;
}

function Tick(float fTimeDelta)
{
    // End:0x0D
    if(!bLumosOn)
    {
        return;
    }
    fLumosTime += fTimeDelta;
    // End:0x4B
    if(bInfiniteLumos)
    {
        ScaleParticles(0.7500000 - (0.5000000 * Abs(Sin(fLumosTime * 0.2500000))));
        return;        
    }
    else
    {
        // End:0x6B
        if(fLumosTime > fLumosTimeToTurnOff)
        {
            fLumosTime = fLumosTimeToTurnOff;
            TurnOff();
        }
    }
    ScaleParticles(1.0000000 - (fLumosTime / fLumosTimeToTurnOff));
    return;
}

function UpdateLocation(Vector NewLocation)
{
    SetLocation(NewLocation);
    Particles.SetLocation(NewLocation);
    return;
}

function TurnOn()
{
    local Actor A;

    // End:0x59
    if(bUseDebugMode)
    {
        playerHero.ClientMessage("LumosLight.TurnOn()  Resetting Lumos counter to 0, was " $ string(fLumosTime));
    }
    fLumosTime = 0.0000000;
    // End:0x78
    if(playerHero.bLumosOn)
    {
        return;
    }
    bLumosOn = true;
    playerHero.bLumosOn = true;
    Enable('Tick');
    TurnDynamicLightOn();
    // End:0xBE
    foreach AllActors(Class'Engine.Actor', A)
    {
        A.OnLumosOn();        
    }    
    // End:0xD6
    if(Particles != none)
    {
        Particles.Destroy();
    }
    Particles = __NFUN_278__(Class'HPParticle.LumosLightFX', self,, Location);
    // End:0x133
    if(Particles == none)
    {
        playerHero.ClientMessage("ERROR!!! Particles could not be spawned!!!!!");
    }
    Particles.EnableEmission(true);
    // End:0x1C5
    if(bUseDebugMode)
    {
        playerHero.ClientMessage((("LumosLight: Successfuly turned lumos ON!!! while bLumosOn = " $ string(playerHero.bLumosOn)) $ " fLumosTime = ") $ string(fLumosTime));
    }
    return;
}

function TurnOff()
{
    local Actor A;

    // End:0x38
    if(bUseDebugMode)
    {
        playerHero.ClientMessage("LumosLight: TurnOff() called! ");
    }
    fLumosTime = 30.0000000;
    bLumosOn = false;
    playerHero.bLumosOn = false;
    Disable('Tick');
    TurnDynamicLightOff();
    // End:0x89
    foreach AllActors(Class'Engine.Actor', A)
    {
        A.OnLumosOff();        
    }    
    // End:0xA1
    if(Particles != none)
    {
        Particles.Destroy();
    }
    // End:0x124
    if(bUseDebugMode)
    {
        playerHero.ClientMessage((("LumosLight: Successfuly turned lumos OFF!!! while bLumosOn = " $ string(playerHero.bLumosOn)) $ " fLumosTime = ") $ string(fLumosTime));
    }
    return;
}

function TurnDynamicLightOn()
{
    LightType = 1;
    LightEffect = 13;
    LightBrightness = bool(400);
    LightHue = 32;
    LightSaturation = 72;
    LightRadius = 15;
    LightRadiusInner = 5;
    return;
}

function TurnDynamicLightOff()
{
    LightType = 0;
    LightEffect = 0;
    LightBrightness = 0;
    LightHue = 0;
    LightSaturation = 0;
    LightRadius = 0;
    LightRadiusInner = 0;
    return;
}

defaultproperties
{
    fLumosTimeToTurnOff=30.0000000
    bUseDebugMode=true
    RemoteRole=2
    DrawType=2
    Style=3
    Texture=none
}