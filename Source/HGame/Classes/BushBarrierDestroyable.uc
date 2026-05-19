class BushBarrierDestroyable extends BearDestroyableObject
    config;

var Sound BumpSounds[7];
var Sound BushDestroySounds[5];

event Bump(Actor Other)
{
    __NFUN_264__(BumpSounds[Rand(7)], 3,, true);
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
    BumpSounds(0)=Sound'HPSounds.Events.all_Foliage_bump1'
    BumpSounds(1)=Sound'HPSounds.Events.all_Foliage_bump2'
    BumpSounds(2)=Sound'HPSounds.Events.all_Foliage_bump3'
    BumpSounds(3)=Sound'HPSounds.Events.all_Foliage_bump4'
    BumpSounds(4)=Sound'HPSounds.Events.all_Foliage_bump5'
    BumpSounds(5)=Sound'HPSounds.Events.all_Foliage_bump6'
    BumpSounds(6)=Sound'HPSounds.Events.all_Foliage_bump7'
    BushDestroySounds(0)=Sound'HPSounds.Events.bush_destroy'
    BushDestroySounds(1)=Sound'HPSounds.Events.bush_destroy1'
    BushDestroySounds(2)=Sound'HPSounds.Events.bush_destroy2'
    BushDestroySounds(3)=Sound'HPSounds.Events.bush_destroy3'
    BushDestroySounds(4)=Sound'HPSounds.Events.bush_destroy4'
    fxExplodeClass0=Class'HPParticle.bearBushLeaves'
    fxExplodeClass1=Class'HPParticle.bearBushSticks'
    fxExplodeClass2=Class'HPParticle.BearBushDust'
    fSingleCutTimer=0.1000000
    fTimer=0.5000000
    CutSound=Sound'HPSounds.Events.bush_destroy'
    Tag="BushBarrierDestroyable"
    Mesh=SkeletalMesh'HProps.skBushBarrierDestroyableMesh'
    AmbientGlow=125
    CollisionRadius=40.0000000
    bBlockCamera=false
}