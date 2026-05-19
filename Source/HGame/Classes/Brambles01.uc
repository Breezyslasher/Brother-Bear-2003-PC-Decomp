class Brambles01 extends BearDestroyableObject
    config;

var Sound BushDestroySounds[5];

event Bump(Actor Other)
{
    super.Bump(Other);
    return;
}

function OnExplode()
{
    CutSound = BushDestroySounds[Rand(5)];
    super(DestroyableObject).OnExplode();
    return;
}

defaultproperties
{
    BushDestroySounds(0)=Sound'HPSounds.Events.bush_destroy'
    BushDestroySounds(1)=Sound'HPSounds.Events.bush_destroy1'
    BushDestroySounds(2)=Sound'HPSounds.Events.bush_destroy2'
    BushDestroySounds(3)=Sound'HPSounds.Events.bush_destroy3'
    BushDestroySounds(4)=Sound'HPSounds.Events.bush_destroy4'
    fxExplodeClass0=Class'HPParticle.bearBushSticks'
    fxExplodeClass1=Class'HPParticle.BearBushDust'
    fxExplodeClass2=Class'HPParticle.bearBushSticks'
    fSingleCutTimer=0.1000000
    fTimer=0.5000000
    Tag="Brambles01"
    Mesh=SkeletalMesh'HProps.skBrambles01Mesh'
    CollisionRadius=25.0000000
    CollisionWidth=70.0000000
    CollisionHeight=45.0000000
    CollideType=2
}