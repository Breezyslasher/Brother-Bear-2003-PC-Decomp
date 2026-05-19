class PowerRingStrong extends BearsEffects
    config;

var float StartDelay;

function PostBeginPlay()
{
    StartDelay = 0.0000000;
    super(HPawn).PostBeginPlay();
    return;
}

function Tick(float DeltaTime)
{
    ScaleGlow -= (DeltaTime * 0.3300000);
    // End:0x39
    if(Koda(Owner) != none)
    {
        DrawScale += (DeltaTime * 4.0000000);        
    }
    else
    {
        DrawScale += (DeltaTime * 56.0000000);
    }
    // End:0x5E
    if(ScaleGlow <= 0.0000000)
    {
        Destroy();
    }
    return;
}

defaultproperties
{
    bStasis=false
    Style=3
    Mesh=SkeletalMesh'HProps.skPowerRingStrongMesh'
    DrawScale=0.0000000
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bAlignBottomAlways=true
    bBlockCamera=false
}