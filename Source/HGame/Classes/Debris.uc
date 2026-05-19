class Debris extends Projectile;

var Rotator RandSpin;
var int NumBounces;
var int PlaySoundTimer;
var Class<ParticleFX> Particles;
var Sound MySound;
var float newDrawScale;
var bool hasParticles;
var float MaxLiveTime;
var float ScaleDown;
var float LifeBase;
var float LifeRand;
var int MaxParticles;
var int VelocityMultiplier;

function InitializeDebris()
{
    local Rotator randRotVelocity;
    local int velocityMult;

    DrawScale *= (0.5000000 + ((3.0000000 - 0.5000000) * FRand()));
    RandSpin = RotRand() / byte(4);
    randRotVelocity = RotRand();
    velocityMult = VelocityMultiplier;
    Velocity = int(randRotVelocity) * byte(velocityMult);
    Velocity.Z += (2.0000000 * byte(velocityMult));
    NumBounces = 1 + Rand(2);
    return;
}

auto state isFalling
{
    function BeginState()
    {
        MaxLiveTime = 1.0000000;
        return;
    }

    function Tick(float DeltaTime)
    {
        local ParticleFX p;

        SetRotation(Rotation + ((RandSpin * DeltaTime) * byte(3)));
        Velocity.Z -= (DeltaTime * byte(1000));
        MaxLiveTime -= DeltaTime;
        // End:0x13A
        if(MaxLiveTime < byte(0))
        {
            // End:0x137
            if(hasParticles)
            {
                p = __NFUN_278__(Particles,,, Location, rot(0, 0, 0));
                // End:0x137
                if(p != none)
                {
                    p.DrawScale *= newDrawScale;
                    // End:0xD9
                    if(LifeBase > byte(0))
                    {
                        p.Lifetime.Base = LifeBase;
                        p.Lifetime.Base *= ScaleDown;
                    }
                    // End:0x118
                    if(LifeRand > byte(0))
                    {
                        p.Lifetime.Rand = LifeRand;
                        p.Lifetime.Rand *= ScaleDown;
                    }
                    // End:0x137
                    if(MaxParticles > 0)
                    {
                        p.ParticlesMax = MaxParticles;
                    }
                }
            }
            Destroy();
        }
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        local ParticleFX p;

        Velocity.Z *= (0.2000000 + (FRand() * 0.3000000));
        Velocity = MirrorVectorByNormal(Velocity, HitNormal);
        __NFUN_264__(MySound, 0, 0.7500000,, 100000.0000000, __NFUN_1033__(0.9000000, 1.1000000));
        // End:0x139
        if(hasParticles)
        {
            p = __NFUN_278__(Particles,,, Location, rot(0, 0, 0));
            // End:0x139
            if(p != none)
            {
                p.DrawScale *= newDrawScale;
                // End:0xDB
                if(LifeBase > byte(0))
                {
                    p.Lifetime.Base = LifeBase;
                    p.Lifetime.Base *= ScaleDown;
                }
                // End:0x11A
                if(LifeRand > byte(0))
                {
                    p.Lifetime.Rand = LifeRand;
                    p.Lifetime.Rand *= ScaleDown;
                }
                // End:0x139
                if(MaxParticles > 0)
                {
                    p.ParticlesMax = MaxParticles;
                }
            }
        }
        // End:0x147
        if(NumBounces == 0)
        {
            Destroy();
        }
        NumBounces--;
        return;
    }

    function Landed(Vector HitNormal)
    {
        Velocity = MirrorVectorByNormal(Velocity, HitNormal);
        return;
    }
Begin:

    stop;            
}

defaultproperties
{
    Physics=2
    CollisionRadius=1.0000000
    CollisionHeight=1.0000000
    bBounce=true
}