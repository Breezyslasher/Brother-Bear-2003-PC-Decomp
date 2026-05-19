class DenahiSpear extends Projectile;

var Class<ParticleFX> MyFxClass;
var ParticleFX MyFX;

function PostBeginPlay()
{
    // End:0x29
    if(!IsLowerDetail())
    {
        MyFX = __NFUN_278__(MyFxClass, self);
        MyFX.AttachToOwner();
    }
    __NFUN_264__(Sound'HPSounds.Events.Comb_spear_in_flight', 1, 102000.0000000,, 2800.0000000,,, true,, 0.0000000);
    return;
}

function ZoneChange(ZoneInfo NewZone)
{
    // End:0x21
    if(NewZone.bWaterZone)
    {
        MyFX.Destroy();
        Destroy();
    }
    return;
}

function Tick(float DeltaTime)
{
    // End:0x31
    if(VSize(Velocity) > byte(0))
    {
        PrePivot.X = default.PrePivot.X + byte(30);
        SetRotation(Rotator(Velocity));
    }
    // End:0x4B
    if(VSize(Velocity) == byte(0))
    {
        MyFX.Destroy();
    }
    return;
}

event Destroyed()
{
    __NFUN_568__(Sound'HPSounds.Events.Comb_spear_in_flight', 1);
    // End:0x21
    if(MyFX != none)
    {
        MyFX.Destroy();
    }
    super(Actor).Destroyed();
    return;
}

function Touch(Actor Other)
{
    // End:0x129
    if((((VSize(Velocity) > byte(10)) && !Other.__NFUN_303__('Denahi')) && Other.__NFUN_303__('Kenai')) || Other.__NFUN_303__('LevelInfo'))
    {
        __NFUN_568__(Sound'HPSounds.Events.Comb_spear_in_flight', 1);
        Destroy();
        // End:0x94
        if(!Other.__NFUN_303__('LevelInfo') && !Other.__NFUN_303__('Kenai'))
        {
            Destroy();            
        }
        else
        {
            // End:0xB6
            if(Other.__NFUN_303__('Kenai'))
            {
                LifeSpan = 0.2500000;                
            }
            else
            {
                LifeSpan = 10.0000000;
            }
        }
        // End:0x129
        if(Other.__NFUN_303__('Kenai'))
        {
            Kenai(Other).TakeDamage(25, Pawn(Owner), Other.Location, vect(0.0000000, 0.0000000, 0.0000000), 'SpearImpact');
            Kenai(Other).HandlePain();
        }
    }
    return;
}

function HitWall(Vector HitNormal, Actor Wall)
{
    local int I;
    local Sound ImpactSound;

    I = Rand(3);
    __NFUN_568__(Sound'HPSounds.Events.Comb_spear_in_flight', 1);
    switch(I)
    {
        // End:0x2D
        case 0:
            ImpactSound = Sound'HPSounds.Events.Comb_spear_impact_rock1';
            // End:0x68
            break;
        // End:0x3F
        case 1:
            ImpactSound = Sound'HPSounds.Events.Comb_spear_impact_rock2';
            // End:0x68
            break;
        // End:0x52
        case 2:
            ImpactSound = Sound'HPSounds.Events.Comb_spear_impact_rock3';
            // End:0x68
            break;
        // End:0x65
        case 3:
            ImpactSound = Sound'HPSounds.Events.Comb_spear_impact_rock4';
            // End:0x68
            break;
        // End:0xFFFF
        default:
            break;
    }
    __NFUN_264__(ImpactSound, 1, 1000.0000000,, 800.0000000,,,,, 0.7000000);
    Destroy();
    MyFX.Destroy();
    return;
}

auto state Fall
{    stop;
}

defaultproperties
{
    MyFxClass=Class'HPParticle.SpearEffects'
    Physics=2
    Mesh=SkeletalMesh'HPModels.skSpearMesh'
    CollisionRadius=20.0000000
    CollisionWidth=2.0000000
    CollisionHeight=2.0000000
    CollideType=2
    bBounce=true
    Buoyancy=170.0000000
}