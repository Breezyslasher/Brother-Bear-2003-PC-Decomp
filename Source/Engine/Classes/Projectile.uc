class Projectile extends Actor
    abstract
    native
    notplaceable;

var() float Speed;
var() float MaxSpeed;
var() float Damage;
var() int MomentumTransfer;
var() name MyDamageType;
var() Sound SpawnSound;
var() Sound ImpactSound;
var() Sound MiscSound;
var() float ExploWallOut;
var() Class<Decal> ExplosionDecal;
var bool bIgnoreGeometry;

function bool EncroachingOn(Actor Other)
{
    // End:0x28
    if((Other.Brush != none) || Brush(Other) != none)
    {
        return true;
    }
    return false;
    return;
}

singular simulated function Touch(Actor Other)
{
    local Actor HitActor;
    local Vector HitLocation, HitNormal, TestLocation;

    // End:0x14
    if(Other.bDoNotBlockProjectiles)
    {
        return;
    }
    // End:0x4C
    if(Other.__NFUN_303__('BlockAll'))
    {
        HitWall(Normal(Location - Other.Location), Other);
        return;
    }
    // End:0x141
    if(Other.bProjTarget || Other.bBlockActors && Other.bBlockPlayers)
    {
        HitActor = Trace(HitLocation, HitNormal, Location, OldLocation, true);
        // End:0xFF
        if(HitActor == Other)
        {
            // End:0xEC
            if(Other.bIsPawn && !Pawn(Other).AdjustHitLocation(HitLocation, Velocity))
            {
                return;
            }
            ProcessTouch(Other, HitLocation);            
        }
        else
        {
            ProcessTouch(Other, Other.Location + (Other.CollisionRadius * Normal(Location - Other.Location)));
        }
    }
    return;
}

simulated function ProcessTouch(Actor Other, Vector HitLocation)
{
    return;
}

simulated function HitWall(Vector HitNormal, Actor Wall)
{
    // End:0x72
    if(bool(Role) == bool(ROLE_Authority))
    {
        // End:0x6A
        if((Mover(Wall) != none) && Mover(Wall).bDamageTriggered)
        {
            Wall.TakeDamage(bool(Damage), Instigator, Location, byte(MomentumTransfer) * Normal(Velocity), 'None');
        }
        MakeNoise(1.0000000);
    }
    Explode(Location + (ExploWallOut * HitNormal), HitNormal);
    // End:0xC9
    if((ExplosionDecal != none) && bool(Level.NetMode) != bool(NM_DedicatedServer))
    {
        __NFUN_278__(ExplosionDecal, self,, Location, Rotator(HitNormal));
    }
    return;
}

simulated function Explode(Vector HitLocation, Vector HitNormal)
{
    Destroy();
    return;
}

final simulated function RandSpin(float SpinRate)
{
    DesiredRotation = RotRand();
    RotationRate.Yaw = bool(((SpinRate * byte(2)) * FRand()) - SpinRate);
    RotationRate.Pitch = bool(((SpinRate * byte(2)) * FRand()) - SpinRate);
    RotationRate.Roll = bool(((SpinRate * byte(2)) * FRand()) - SpinRate);
    return;
}

function bool IsRelevantToMover()
{
    return false;
    return;
}

defaultproperties
{
    MaxSpeed=2000.0000000
    bNetTemporary=true
    bReplicateInstigator=true
    Physics=6
    LifeSpan=140.0000000
    bDirectional=true
    DrawType=2
    Texture=Texture'Engine.S_Camera'
    bGameRelevant=true
    SoundVolume=0.0000000
    CollisionRadius=0.0000000
    CollisionHeight=0.0000000
    bCollideActors=true
    bCollideWorld=true
    NetPriority=2.5000000
}