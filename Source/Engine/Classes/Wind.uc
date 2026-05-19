class Wind extends Actor
    native
    notplaceable;

var() float WindSpeed;
var() byte WindRadius;
var() byte WindRadiusInner;
var() byte WindFluctuation;
var() byte WindFlucPeriod;
var() Actor.ELightSource WindSource;
var() bool bPermeating;
var transient Vector Fluc;
var transient Vector FlucVel;

// Export UWind::execGetWind(FFrame&, void* const)
native(425) final function Vector GetWind(Vector Loc);

defaultproperties
{
    WindSpeed=256.0000000
    WindRadius=32
    WindFlucPeriod=32
    WindSource=1
    bHidden=true
    bDirectional=true
    Texture=Texture'Engine.S_Flag'
}