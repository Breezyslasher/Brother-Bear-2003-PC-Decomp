class SpawnThingy extends Triggers;

var() Class<Actor> SpawnClass;
var() float fVelocityModifier;
var() name SpawnTag;
var() bool bThrowItem;
var() bool bKeepingTryingSpawnZOnly;
var() float fAdditionalZVelocity;
var(SpawnThingyPatrol) name nameFirstPatrolPoint;
var(SpawnThingyPatrol) bool bLoopPatrolPath;

function Trigger(Actor Other, Pawn Instigator)
{
    local Actor SpawnedObject;
    local Vector Vel;
    local Rotator SpawnDirection;

    // End:0x161
    if(SpawnClass != none)
    {
        // End:0x40
        if(SpawnTag != 'None')
        {
            SpawnedObject = FancySpawn(SpawnClass,, SpawnTag, Location,, bKeepingTryingSpawnZOnly);            
        }
        else
        {
            SpawnedObject = FancySpawn(SpawnClass,,, Location,, bKeepingTryingSpawnZOnly);
        }
        // End:0xB8
        if((nameFirstPatrolPoint != 'None') && SpawnedObject.__NFUN_303__('HPawn'))
        {
            HPawn(SpawnedObject).firstPatrolPointObjectName = nameFirstPatrolPoint;
            HPawn(SpawnedObject).bLoopPath = bLoopPatrolPath;
        }
        // End:0x161
        if(bThrowItem || SpawnedObject.__NFUN_303__('Jellybean') && bDirectional)
        {
            Vel.X = (96.0000000 - byte(32)) + byte(Rand(64));
            Vel.Y = 0.0000000;
            Vel.Z = 40.0000000 + fAdditionalZVelocity;
            Vel = Vel >> Rotation;
            SpawnedObject.Velocity = Vel * fVelocityModifier;
            SpawnedObject.SetPhysics(2);
        }
    }
    return;
}

defaultproperties
{
    fVelocityModifier=1.0000000
    Style=2
    Texture=Texture'HGame.SthingE'
}