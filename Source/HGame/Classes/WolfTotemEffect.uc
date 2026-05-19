class WolfTotemEffect extends Projectile;

var bool bSpecialVelocityAdjust;
var Vector MyDestination;

function PostBeginPlay()
{
    PrePivot.Z = -25.0000000;
    SetLocation(Location + vect(0.0000000, 0.0000000, -128.0000000));
    return;
}

function Kenai GetKenai()
{
    local Kenai k;

    // End:0x18
    foreach AllActors(Class'HGame.Kenai', k)
    {        
        return k;        
    }    
    return;
}

auto state Floating
{
    function Tick(float DeltaTime)
    {
        // End:0x140
        if((Location.Z - (PrePivot.Z * 1.5000000)) >= GetKenai().Location.Z)
        {
            // End:0x7E
            if(Opacity > byte(0))
            {
                // End:0x6F
                if((Opacity - (DeltaTime * 0.6000000)) > byte(0))
                {
                    Opacity -= (DeltaTime * 0.6000000);
                }
                DrawScale += 0.0100000;                
            }
            else
            {
                Destroy();
            }
            // End:0xE0
            if(!bSpecialVelocityAdjust)
            {
                MyDestination = Location + (Normal(Location - Owner.Location) * byte(-256));
                SetPhysics(2);
                Velocity = ComputeTrajectoryByTime(Location, MyDestination, 1.2500000);
                bSpecialVelocityAdjust = true;
            }
            // End:0x13D
            if((bool(Physics) == bool(2)) && Velocity.Z < byte(0))
            {
                DesiredRotation = Rotator(Velocity * byte(-1));
                bRotateToDesired = true;
                RotationRate.Pitch = 25000;
                RotationRate.Yaw = 50000;
            }            
        }
        else
        {
            Velocity.Z = 1500.0000000;
        }
        return;
    }
    stop;
}

defaultproperties
{
    bIgnoreGeometry=true
    LifeSpan=0.0000000
    Style=3
    Mesh=SkeletalMesh'HProps.skWolfTotemEffectMesh'
    DrawScale=1.5000000
    Opacity=0.8000000
    bCollideWorld=false
}