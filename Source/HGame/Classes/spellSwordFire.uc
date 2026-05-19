class spellSwordFire extends baseSpell;

var() float fNormalDamage;
var() float fFullDamage;
var() float fNormalScale;
var() float fFullScale;
var float fCurrentScale;
var() float fHalfLife;

event BeginEvent()
{
    return;
}

event EndEvent()
{
    return;
}

event KilledBy(Pawn EventInstigator)
{
    return;
}

function OnSpellShutdown()
{
    return;
}

function bool OnSpellHitWall(Actor aWall, Vector HitNormal)
{
    // End:0x7D
    if(Hero(Level.PlayerHeroActor).bMSword)
    {
        __NFUN_278__(Class'HPParticle.DustCloud05_lrg', self,, Location);
        Hero(Level.PlayerHeroActor).ShakeView(1.0000000, 150.0000000, 150.0000000);
        Hero(Level.PlayerHeroActor).AutoHitAreaEffect(300.0000000);
    }
    return super.OnSpellHitWall(aWall, HitNormal);
    return;
}

function bool OnSpellHitHPawn(Actor aHit, Vector vHitLocation)
{
    // End:0xA3
    if(Hero(Level.PlayerHeroActor).bMSword)
    {
        aHit.__NFUN_278__(Class'HPParticle.ChessExplo');
        aHit.__NFUN_278__(Class'HPParticle.CloudPuffs',,,, rot(0, 8000, 0));
        aHit.__NFUN_278__(Class'HPParticle.DobbyBurst');
        aHit.__NFUN_278__(Class'HPParticle.DustCloud04_med');
        aHit.__NFUN_278__(Class'HPParticle.Verd_hit');
        aHit.Destroy();
        CreateHitEffects(aHit, vHitLocation);
        return false;
    }
    // End:0xB9
    if(aHit.__NFUN_303__('GenericColObj'))
    {
        return true;
    }
    // End:0xCF
    if(!aHit.bBlockActors)
    {
        return false;
    }
    return true;
    return;
}

function PlayIncantationSound(Actor Instigator)
{
    return;
}

function DamagePercent(float Scale)
{
    local float scale2;

    Damage = fNormalDamage + ((fFullDamage - fNormalDamage) * Scale);
    scale2 = fNormalScale + ((fFullScale - fNormalScale) * Scale);
    fxFlyParticleEffect.SizeWidth.Base = fxFlyParticleEffect.default.SizeWidth.Base * scale2;
    fxFlyParticleEffect.SizeLength.Base = fxFlyParticleEffect.default.SizeLength.Base * scale2;
    fxFlyParticleEffect.ParticlesPerSec.Base = fxFlyParticleEffect.default.ParticlesPerSec.Base * scale2;
    fxFlyParticleEffect.SourceHeight.Base = fxFlyParticleEffect.default.SourceHeight.Base * scale2;
    fxFlyParticleEffect.SourceWidth.Base = fxFlyParticleEffect.default.SourceWidth.Base * scale2;
    fxFlyParticleEffect.SourceDepth.Base = fxFlyParticleEffect.default.SourceDepth.Base * scale2;
    return;
}

auto state StateFlying
{
    function BeginState()
    {
        Velocity = int(Rotation) * Speed;
        return;
    }

    event Tick(float fTimeDelta)
    {
        local float Scale;

        super(baseSpell).Tick(fTimeDelta);
        // End:0x12E
        if(fxFlyParticleEffect != none)
        {
            fxFlyParticleEffect.SetLocation(Location);
            // End:0x12E
            if(false)
            {
                Scale = 1.0000000 / Exp(fTimeDelta / fHalfLife);
                fCurrentScale *= Scale;
                fxFlyParticleEffect.SizeWidth.Base *= Scale;
                fxFlyParticleEffect.SizeLength.Base *= Scale;
                fxFlyParticleEffect.ParticlesPerSec.Base *= Scale;
                fxFlyParticleEffect.SourceHeight.Base *= Scale;
                fxFlyParticleEffect.SourceWidth.Base *= Scale;
                fxFlyParticleEffect.SourceDepth.Base *= Scale;
                fxFlyParticleEffect.AlphaStart.Base *= Scale;
                fxFlyParticleEffect.AlphaEnd.Base *= Scale;
                Damage *= Scale;
            }
        }
        return;
    }
    stop;
}

defaultproperties
{
    fNormalDamage=3.0000000
    fFullDamage=23.0000000
    fNormalScale=0.5000000
    fFullScale=6.0000000
    fCurrentScale=1.0000000
    fHalfLife=0.7500000
    SpellType=13
    SpellIcon=none
    SeekSpeed=50.0000000
    fxHitParticleEffectClass=Class'HPParticle.Flip_hit'
    SpellIncantation="spells1"
    QuietSpellIncantation="spells10"
    DrawType=0
    CollisionRadius=35.0000000
    CollisionHeight=35.0000000
}