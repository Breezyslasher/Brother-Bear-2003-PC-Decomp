class AmbushPoint extends NavigationPoint
    notplaceable;

var Vector lookDir;
var byte survivecount;
var() float SightRadius;
var() bool bSniping;

function PreBeginPlay()
{
    lookDir = byte(2000) * int(Rotation);
    super(Actor).PreBeginPlay();
    return;
}

defaultproperties
{
    SightRadius=5000.0000000
    bDirectional=true
    SoundVolume=0.5000000
}