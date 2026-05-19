class PowerRing extends BearsEffects
    config;

var bool bShrinking;
var float StartDelay;

function PostBeginPlay()
{
    bHidden = true;
    Enable('Tick');
    super(HPawn).PostBeginPlay();
    return;
}

function Tick(float DeltaTime)
{
    bHidden = false;
    ScaleGlow -= (DeltaTime * 0.5000000);
    // End:0x41
    if(Koda(Owner) != none)
    {
        DrawScale += (DeltaTime * 8.0000000);        
    }
    else
    {
        DrawScale += ((DeltaTime * 56.0000000) * 0.5000000);
    }
    // End:0x6D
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
    Mesh=SkeletalMesh'HProps.skPowerRingMesh'
    DrawScale=0.0000000
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bAlignBottomAlways=true
    bBlockCamera=false
}