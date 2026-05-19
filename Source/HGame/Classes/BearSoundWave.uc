class BearSoundWave extends Projectile;

function PostBeginPlay()
{
    Velocity = int(Rotation) * Speed;
    // End:0x4A
    if(BearHero(Owner).HasBearTotem())
    {
        Speed *= byte(2);
        DrawScale = 10.0000000;
        LifeSpan = 10.0000000;
    }
    return;
}

function Tick(float DeltaTime)
{
    // End:0x66
    if(BearHero(Owner).HasBearTotem())
    {
        // End:0x63
        if((CollisionWidth < byte(512)) && CollisionHeight < byte(256))
        {
            SetCollisionSize(CollisionRadius, CollisionHeight + (byte(200) * DeltaTime), CollisionWidth + (byte(210) * DeltaTime));
        }        
    }
    else
    {
        // End:0xAF
        if((CollisionWidth < byte(256)) && CollisionHeight < byte(160))
        {
            SetCollisionSize(CollisionRadius, CollisionHeight + (byte(200) * DeltaTime), CollisionWidth + (byte(210) * DeltaTime));
        }
    }
    return;
}

function HitWall(Vector HitNormal, Actor Wall)
{
    return;
}

simulated function ProcessTouch(Actor Other, Vector HitLocation)
{
    LogInternal((("PROCESS TOUCH FOR " $ string(self)) $ " WITH ") $ string(Other));
    return;
}

function Touch(Actor Other)
{
    // End:0x2B
    if(Other.__NFUN_303__('Denahi'))
    {
        Denahi(Other).ReactToRoar();
        Destroy();
    }
    return;
}

auto state Floating
{    stop;
}

defaultproperties
{
    Speed=1500.0000000
    bIgnoreGeometry=true
    bHidden=true
    LifeSpan=1.2500000
    CollisionRadius=12.0000000
    CollisionWidth=30.0000000
    CollisionHeight=12.0000000
    CollideType=2
    bCollideWorld=false
    Buoyancy=170.0000000
}