class Fragment extends Projectile
    notplaceable;

var() Mesh Fragments[11];
var int numFragmentTypes;
var bool bFirstHit;

function PostBeginPlay()
{
    // End:0x1D
    if(Region.Zone.bDestructive)
    {
        Destroy();        
    }
    else
    {
        super(Actor).PostBeginPlay();
    }
    return;
}

simulated function CalcVelocity(Vector Momentum, float ExplosionSize)
{
    Velocity = VRand() * (((ExplosionSize + (FRand() * 150.0000000)) + 100.0000000) + (VSize(Momentum) / byte(80)));
    return;
}

simulated function HitWall(Vector HitNormal, Actor HitWall)
{
    Velocity = 0.5000000 * ((((Velocity Dot HitNormal) * HitNormal) * -2.0000000) + Velocity);
    Speed = VSize(Velocity);
    // End:0x9C
    if(bFirstHit && Speed < byte(400))
    {
        bFirstHit = false;
        bRotateToDesired = true;
        bFixedRotationDir = false;
        DesiredRotation.Pitch = 0;
        DesiredRotation.Yaw = bool(FRand() * byte(65536));
        DesiredRotation.Roll = 0;
    }
    RotationRate.Yaw = bool(byte(RotationRate.Yaw) * 0.7500000);
    RotationRate.Roll = bool(byte(RotationRate.Roll) * 0.7500000);
    RotationRate.Pitch = bool(byte(RotationRate.Pitch) * 0.7500000);
    // End:0x130
    if((Speed < byte(60)) && HitNormal.Z > 0.7000000)
    {
        SetPhysics(0);
        bBounce = false;
        GotoState('Dying');        
    }
    else
    {
        // End:0x1AC
        if(Speed > byte(50))
        {
            // End:0x17C
            if(FRand() < 0.5000000)
            {
                __NFUN_264__(ImpactSound, 0, 0.5000000 + (FRand() * 0.5000000),, 300.0000000, 0.8500000 + (FRand() * 0.3000000));                
            }
            else
            {
                __NFUN_264__(MiscSound, 0, 0.5000000 + (FRand() * 0.5000000),, 300.0000000, 0.8500000 + (FRand() * 0.3000000));
            }
        }
    }
    return;
}

auto state Flying
{
    simulated function Timer()
    {
        GotoState('Dying');
        return;
    }

    simulated function Touch(Actor Other)
    {
        // End:0x12
        if(Pawn(Other) == none)
        {
            return;
        }
        // End:0x2E
        if(!Pawn(Other).bIsPlayer)
        {
            Destroy();
        }
        return;
    }

    singular simulated function ZoneChange(ZoneInfo NewZone)
    {
        local float splashSize;
        local Actor splash;

        // End:0x144
        if(NewZone.bWaterZone)
        {
            Velocity = 0.2000000 * Velocity;
            splashSize = 0.0005000 * (byte(250) - (0.5000000 * Velocity.Z));
            // End:0xDB
            if(bool(Level.NetMode) != bool(NM_DedicatedServer))
            {
                // End:0x8A
                if(NewZone.EntrySound != none)
                {
                    __NFUN_264__(NewZone.EntrySound, 3, splashSize);
                }
                // End:0xDB
                if(NewZone.EntryActor != none)
                {
                    splash = __NFUN_278__(NewZone.EntryActor);
                    // End:0xDB
                    if(splash != none)
                    {
                        splash.DrawScale = 4.0000000 * splashSize;
                    }
                }
            }
            // End:0x12A
            if(bFirstHit)
            {
                bFirstHit = false;
                bRotateToDesired = true;
                bFixedRotationDir = false;
                DesiredRotation.Pitch = 0;
                DesiredRotation.Yaw = bool(FRand() * byte(65536));
                DesiredRotation.Roll = 0;
            }
            RotationRate = 0.2000000 * RotationRate;
            GotoState('Dying');
        }
        // End:0x16F
        if(NewZone.bPainZone && NewZone.DamagePerSec > 0)
        {
            Destroy();
        }
        return;
    }

    simulated function BeginState()
    {
        RandSpin(125000.0000000);
        // End:0x45
        if((RotationRate.Pitch > -10000) && RotationRate.Pitch < 10000)
        {
            RotationRate.Pitch = 10000;
        }
        // End:0x7F
        if((RotationRate.Roll > -10000) && RotationRate.Roll < 10000)
        {
            RotationRate.Roll = 10000;
        }
        Mesh = Fragments[bool(FRand() * byte(numFragmentTypes))];
        // End:0xC1
        if(bool(Level.NetMode) == bool(NM_Standalone))
        {
            LifeSpan = 20.0000000 + (byte(40) * FRand());
        }
        SetTimer(5.0000000, true);
        return;
    }
    stop;
}

state Dying
{
    simulated function HitWall(Vector HitNormal, Actor HitWall)
    {
        Velocity = 0.5000000 * ((((Velocity Dot HitNormal) * HitNormal) * -2.0000000) + Velocity);
        Speed = VSize(Velocity);
        // End:0x9C
        if(bFirstHit && Speed < byte(400))
        {
            bFirstHit = false;
            bRotateToDesired = true;
            bFixedRotationDir = false;
            DesiredRotation.Pitch = 0;
            DesiredRotation.Yaw = bool(FRand() * byte(65536));
            DesiredRotation.Roll = 0;
        }
        RotationRate.Yaw = bool(byte(RotationRate.Yaw) * 0.7500000);
        RotationRate.Roll = bool(byte(RotationRate.Roll) * 0.7500000);
        RotationRate.Pitch = bool(byte(RotationRate.Pitch) * 0.7500000);
        // End:0x12E
        if((Velocity.Z < byte(50)) && HitNormal.Z > 0.7000000)
        {
            SetPhysics(0);
            bBounce = false;            
        }
        else
        {
            // End:0x1AA
            if(Speed > byte(80))
            {
                // End:0x17A
                if(FRand() < 0.5000000)
                {
                    __NFUN_264__(ImpactSound, 0, 0.5000000 + (FRand() * 0.5000000),, 300.0000000, 0.8500000 + (FRand() * 0.3000000));                    
                }
                else
                {
                    __NFUN_264__(MiscSound, 0, 0.5000000 + (FRand() * 0.5000000),, 300.0000000, 0.8500000 + (FRand() * 0.3000000));
                }
            }
        }
        return;
    }

    function TakeDamage(int Dam, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
    {
        Destroy();
        return;
    }

    simulated function Timer()
    {
        // End:0x0B
        if(!PlayerCanSeeMe())
        {
            Destroy();
        }
        return;
    }

    simulated function BeginState()
    {
        SetTimer(1.5000000, true);
        SetCollision(true, false, false);
        return;
    }
    stop;
}

defaultproperties
{
    bFirstHit=true
    bNetTemporary=false
    bNetOptional=true
    Physics=2
    RemoteRole=2
    LifeSpan=20.0000000
    CollisionRadius=18.0000000
    CollisionHeight=4.0000000
    bCollideActors=false
    bBounce=true
    bFixedRotationDir=true
    NetPriority=1.4000000
}