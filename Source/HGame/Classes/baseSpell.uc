class baseSpell extends Projectile;

var Actor.ESpellType SpellType;
var Texture SpellIcon;
var float SpellCharge;
var float SpellLifeTime;
var baseWand SpellWand;
var Actor TargetActor;
var Vector TargetOffset;
var() float SeekSpeed;
var Vector CurrentDir;
var(VisualFX) ParticleFX fxFlyParticleEffect;
var(VisualFX) Class<ParticleFX> fxFlyParticleEffectClass;
var(VisualFX) ParticleFX fxHitParticleEffect;
var(VisualFX) Class<ParticleFX> fxHitParticleEffectClass;
var(VisualFX) ParticleFX fxHitWallParticleEffect;
var(VisualFX) Class<ParticleFX> fxHitWallParticleEffectClass;
var(VisualFX) ParticleFX fxReactParticleEffect;
var(VisualFX) Class<ParticleFX> fxReactParticleEffectClass;
var Sound CastSound;
var string SpellIncantation;
var string QuietSpellIncantation;
var Hero playerHero;
var bool bUseDebugMode;

function SetDebugMode(bool bOn)
{
    bUseDebugMode = bOn;
    return;
}

function InitSpell(Actor CastedBy, Actor CastedAt, optional Vector CastedAtOffset, optional float CastedChargeAmount, optional baseWand CastedFromWand)
{
    local float Scale;

    SetOwner(CastedBy);
    TargetActor = CastedAt;
    TargetOffset = CastedAtOffset;
    SpellWand = CastedFromWand;
    // End:0x71
    if((fxFlyParticleEffect == none) && fxFlyParticleEffectClass != none)
    {
        fxFlyParticleEffect = __NFUN_278__(fxFlyParticleEffectClass);
        fxFlyParticleEffect.SetLocation(Location);
        fxFlyParticleEffect.SetRotation(Rotation);
    }
    SetSpellCharge(CastedChargeAmount);
    // End:0xF7
    if(bUseDebugMode)
    {
        playerHero.ClientMessage((((((((("InitSpell: " $ string(self)) $ " owner: ") $ string(Owner)) $ " target: ") $ string(TargetActor)) $ " charge: ") $ string(SpellCharge)) $ " speed: ") $ string(Speed));
    }
    OnSpellInit();
    return;
}

simulated function PostBeginPlay()
{
    local float Scale;

    super(Actor).PostBeginPlay();
    playerHero = Hero(Level.PlayerHeroActor);
    CurrentDir = int(Rotation);
    return;
}

event Destroyed()
{
    // End:0x1B
    if(SpellWand != none)
    {
        SpellWand.SubtractFromCastedSpellList(self);
    }
    // End:0x35
    if(fxFlyParticleEffect != none)
    {
        fxFlyParticleEffect.Shutdown();
    }
    OnSpellShutdown();
    return;
}

function OnSpellInit()
{
    return;
}

function OnSpellShutdown()
{
    return;
}

event FellOutOfWorld()
{
    return;
}

function PlayIncantationSound(Actor Instigator)
{
    // End:0x30
    if(Instigator.__NFUN_303__('Hero'))
    {
        Hero(Instigator).HandleSpellIncantationSound(SpellType);        
    }
    else
    {
        // End:0x5D
        if(Instigator.__NFUN_303__('HPawn'))
        {
            HPawn(Instigator).HandleSpellIncantationSound(SpellType);
        }
    }
    return;
}

event Tick(float fTimeDelta)
{
    // End:0x54
    if((SpellLifeTime -= fTimeDelta) < byte(0))
    {
        // End:0x4B
        if(bUseDebugMode)
        {
            playerHero.ClientMessage(("Spell " $ string(self)) $ " LifeTime is up!");
        }
        OnSpellShutdown();
        Destroy();
    }
    return;
}

function bool OnSpellHitHero(Actor aHit, Vector HitLocation)
{
    return false;
    return;
}

function bool OnSpellHitHPawn(Actor aHit, Vector HitLocation)
{
    return false;
    return;
}

function bool OnSpellHitWall(Actor aWall, Vector HitNormal)
{
    fxHitWallParticleEffect = __NFUN_278__(fxHitWallParticleEffectClass, self,, Location);
    return true;
    return;
}

simulated function HitWall(Vector HitNormal, Actor Wall)
{
    // End:0x6C
    if(Wall.__NFUN_303__('GridMover'))
    {
        // End:0x59
        if(bUseDebugMode)
        {
            playerHero.ClientMessage((("Spell: " $ string(self)) $ " HitWall GridMover: ") $ string(Wall));
        }
        CreateHitEffects(Wall, Location);        
    }
    else
    {
        // End:0xAD
        if(bUseDebugMode)
        {
            playerHero.ClientMessage((("Spell: " $ string(self)) $ " HitWall Other: ") $ string(Wall));
        }
        // End:0xC5
        if(false == (OnSpellHitWall(Wall, HitNormal)))
        {
            return;
        }
    }
    OnSpellShutdown();
    Destroy();
    return;
}

function ProcessTouch(Actor Other, Vector HitLocation)
{
    // End:0x48
    if(bUseDebugMode)
    {
        playerHero.ClientMessage((("Spell::ProcessTouch : " $ string(self)) $ " other :") $ string(Other));
    }
    // End:0xE3
    if(((Other == Owner) || Other.__NFUN_303__('baseSpell')) || Other.__NFUN_303__('ParticleFX'))
    {
        // End:0xDE
        if(bUseDebugMode)
        {
            playerHero.ClientMessage(((("Spell: " $ string(self)) $ " *INVALID* Touch to :") $ string(Other)) $ "will not die yet.");
        }
        return;        
    }
    else
    {
        // End:0x210
        if(Other.__NFUN_303__('Hero'))
        {
            // End:0x19D
            if(false == (OnSpellHitHero(Other, HitLocation)))
            {
                // End:0x19B
                if(bUseDebugMode)
                {
                    playerHero.ClientMessage(((("Spell:" $ string(self.Name)) $ " *INVALID* Touch to Hero:") $ string(Other.Name)) $ " NOT RELEVANT, OnSpellHitHero() returned false!");
                }
                return;
            }
            // End:0x1FD
            if(bUseDebugMode)
            {
                playerHero.ClientMessage((((("Spell: " $ string(self)) $ " VALID Touch to Hero:") $ string(Other)) $ " SpellCharge: ") $ string(SpellCharge));
            }
            CreateHitEffects(Other, HitLocation);            
        }
        else
        {
            // End:0x35A
            if(Other.__NFUN_303__('HPawn'))
            {
                // End:0x2CC
                if(false == (OnSpellHitHPawn(Other, HitLocation)))
                {
                    // End:0x2CA
                    if(bUseDebugMode)
                    {
                        playerHero.ClientMessage(((("Spell:" $ string(self.Name)) $ " *INVALID* Touch to HPAWN:") $ string(Other.Name)) $ " NOT RELEVANT, OnSpellHitHPawn() returned false!");
                    }
                    return;
                }
                // End:0x32D
                if(bUseDebugMode)
                {
                    playerHero.ClientMessage((((("Spell: " $ string(self)) $ " VALID Touch to HPAWN:") $ string(Other)) $ " SpellCharge: ") $ string(SpellCharge));
                }
                HPawn(Other).OnSpellHit(self, HitLocation);
                CreateHitEffects(Other, HitLocation);                
            }
            else
            {
                // End:0x3CF
                if(Other.__NFUN_303__('spellTrigger'))
                {
                    // End:0x3BC
                    if(bUseDebugMode)
                    {
                        playerHero.ClientMessage((("Spell: " $ string(self)) $ " VALID Touch to spellTrigger:") $ string(Other));
                    }
                    CreateHitEffects(Other, HitLocation);                    
                }
                else
                {
                    // End:0x41C
                    if(bUseDebugMode)
                    {
                        playerHero.ClientMessage((("Spell: " $ string(self)) $ " Touched ***UNCLASSIFIED***:") $ string(Other));
                    }
                }
            }
        }
    }
    SetPhysics(0);
    OnSpellShutdown();
    Destroy();
    return;
}

static function Texture GetSpellIcon()
{
    return default.SpellIcon;
    return;
}

function bool IsRelevantToMover()
{
    return true;
    return;
}

function ScaleParticles(ParticleFX FX, float Scale)
{
    FX.ParticlesPerSec.Base = FX.default.ParticlesPerSec.Base * Scale;
    FX.SourceHeight.Base = FX.default.SourceHeight.Base * Scale;
    FX.SourceWidth.Base = FX.default.SourceWidth.Base * Scale;
    FX.SourceDepth.Base = FX.default.SourceDepth.Base * Scale;
    FX.SizeWidth.Base = FX.default.SizeWidth.Base * Scale;
    FX.SizeLength.Base = FX.default.SizeLength.Base * Scale;
    FX.AngularSpreadWidth.Base = FX.default.AngularSpreadWidth.Base * Scale;
    FX.AngularSpreadHeight.Base = FX.default.AngularSpreadHeight.Base * Scale;
    FX.SpinRate.Base = FX.default.SpinRate.Base * Scale;
    return;
}

function CreateHitEffects(Actor ActorHit, Vector vHitLocation)
{
    local float Scale, lTime;

    // End:0x25
    if(ImpactSound != none)
    {
        __NFUN_264__(ImpactSound, 0, 1.0000000, false, 2000.0000000, 1.0000000);
    }
    // End:0x93
    if(bUseDebugMode)
    {
        PlayerPawn(Instigator).ClientMessage((("Spell::CreateHitEffects using hitFXClass = " $ string(fxHitParticleEffectClass)) $ " reactFXClass = ") $ string(fxReactParticleEffectClass));
    }
    // End:0x120
    if(fxHitParticleEffectClass != none)
    {
        fxHitParticleEffect = __NFUN_278__(fxHitParticleEffectClass);
        fxHitParticleEffect.SetLocation(vHitLocation);
        fxHitParticleEffect.SetRotation(fxHitParticleEffect.default.Rotation);
        fxHitParticleEffect.SetOwner(ActorHit);
        // End:0x120
        if((SpellCharge > byte(0)) && SpellWand != none)
        {
            ScaleParticles(fxHitParticleEffect, SpellWand.GetChargeParticleFXScale(SpellCharge));
        }
    }
    // End:0x19C
    if(fxReactParticleEffectClass != none)
    {
        fxReactParticleEffect = __NFUN_278__(fxReactParticleEffectClass);
        fxReactParticleEffect.SetLocation(vHitLocation);
        fxReactParticleEffect.SetRotation(fxHitParticleEffect.default.Rotation);
        fxReactParticleEffect.SetOwner(ActorHit);
        fxReactParticleEffect.SourceWidth.Base = HProp(ActorHit).CollisionRadius;
    }
    return;
}

function SetSpellDirection(Vector Dir)
{
    CurrentDir = Normal(Dir);
    DesiredRotation = Rotator(CurrentDir);
    SetRotation(DesiredRotation);
    fxFlyParticleEffect.SetRotation(DesiredRotation);
    return;
}

function Vector GetTargetHitLocation()
{
    return TargetActor.Location + TargetOffset;
    return;
}

function UpdateRotationWithSeeking(float fTimeDelta)
{
    local Vector TargetDir;

    // End:0x0D
    if(TargetActor == none)
    {
        return;
    }
    TargetDir = Normal((GetTargetHitLocation()) - Location);
    CurrentDir += ((TargetDir - CurrentDir) * FMin(1.0000000, SeekSpeed * fTimeDelta));
    CurrentDir = Normal(CurrentDir);
    DesiredRotation = Rotator(CurrentDir);
    SetRotation(DesiredRotation);
    Velocity = CurrentDir * Speed;
    return;
}

function SetSpellCharge(float fNewCharge)
{
    local float Scale;

    SpellCharge = fNewCharge;
    // End:0x43
    if((SpellCharge > byte(0)) && SpellWand != none)
    {
        ScaleParticles(fxFlyParticleEffect, SpellWand.GetChargeParticleFXScale(SpellCharge));
    }
    return;
}

function Reflect(Actor aNewOwner, float fNewCharge, float fNewSpeed)
{
    local Pawn PawnOwner;

    // End:0x1B
    if(SpellWand != none)
    {
        SpellWand.SubtractFromCastedSpellList(self);
    }
    // End:0x85
    if(aNewOwner.__NFUN_303__('Pawn'))
    {
        PawnOwner = Pawn(aNewOwner);
        // End:0x85
        if(PawnOwner.Weapon.__NFUN_303__('baseWand'))
        {
            SpellWand = baseWand(PawnOwner.Weapon);
            SpellWand.AddToCastedSpellList(self);
        }
    }
    TargetActor = Owner;
    SetOwner(aNewOwner);
    SetSpellCharge(fNewCharge);
    SetSpellDirection((GetTargetHitLocation()) - Location);
    Speed = fNewSpeed;
    Velocity = CurrentDir * Speed;
    SpellLifeTime = default.SpellLifeTime;
    LifeSpan = default.LifeSpan;
    // End:0x183
    if(bUseDebugMode)
    {
        playerHero.ClientMessage((((((((("*Spell REFLECTED by " $ string(aNewOwner)) $ ", new owner = ") $ string(Owner)) $ " new target: ") $ string(TargetActor)) $ " new charge: ") $ string(SpellCharge)) $ " new speed: ") $ string(Speed));
    }
    return;
}

defaultproperties
{
    SpellIcon=Texture'HGame.Icons.defaultSpellIcon'
    SpellLifeTime=8.0000000
    SeekSpeed=7.0000000
    fxHitWallParticleEffectClass=Class'HPParticle.DustCloud02_small'
    Speed=500.0000000
    Damage=5.0000000
    bNetTemporary=false
    RemoteRole=2
    LifeSpan=10.0000000
    Style=3
    DrawScale=0.3000000
    bUnlit=true
    CollisionRadius=2.0000000
    CollisionHeight=2.0000000
    bProjTarget=true
    LightType=1
    LightEffect=13
    LightBrightness=201
    LightHue=165
    LightSaturation=72
    LightRadius=10
    bFixedRotationDir=true
}