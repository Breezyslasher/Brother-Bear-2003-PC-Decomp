class HomeBase extends NavigationPoint
    notplaceable;

var() float Extent;
var Vector lookDir;

function PreBeginPlay()
{
    lookDir = byte(200) * int(Rotation);
    super(Actor).PreBeginPlay();
    return;
}

defaultproperties
{
    Extent=700.0000000
    Texture=Texture'Engine.S_Flag'
    SoundVolume=0.5000000
}