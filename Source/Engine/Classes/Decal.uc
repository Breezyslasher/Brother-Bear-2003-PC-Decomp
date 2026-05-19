class Decal extends Actor
    native
    notplaceable;

var int MultiDecalLevel;
var float LastRenderedTime;
var() float DecalTraceDistance;
var() Vector DecalOrientation;
var const array<int> SurfList;

// Export UDecal::execAttachDecal(FFrame&, void* const)
native simulated function Texture AttachDecal(float TraceDistance, optional Vector DecalDir);

// Export UDecal::execDetachDecal(FFrame&, void* const)
native simulated function DetachDecal();

simulated event PostBeginPlay()
{
    AttachToSurface();
    return;
}

simulated function AttachToSurface()
{
    // End:0x19
    if((AttachDecal(DecalTraceDistance, DecalOrientation)) == none)
    {
        Destroy();
    }
    return;
}

simulated event Destroyed()
{
    DetachDecal();
    super.Destroyed();
    return;
}

event Update(Actor L)
{
    return;
}

defaultproperties
{
    MultiDecalLevel=4
    DecalTraceDistance=100.0000000
    bHighDetail=true
    bNetTemporary=true
    bNetOptional=true
    RemoteRole=0
    DrawType=0
    bUnlit=true
    bGameRelevant=true
    CollisionRadius=10.0000000
    CollisionHeight=1.0000000
}