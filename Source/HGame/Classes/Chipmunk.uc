class Chipmunk extends Critters
    config;

function PlayRunAnim(optional float TweenTime)
{
    __NFUN_260__(RunAnimName, 2.5000000);
    return;
}

defaultproperties
{
    CritterSounds(0)=Sound'HPSounds.Critters.chipmunk_chatter01'
    CritterSounds(1)=Sound'HPSounds.Critters.chipmunk_chatter02'
    CritterSounds(2)=Sound'HPSounds.Critters.chipmunk_chatter03'
    CritterSounds(3)=Sound'HPSounds.Critters.chipmunk_chatter04'
    Mesh=SkeletalMesh'HPModels.skChipmunkMesh'
    CollisionRadius=10.0000000
    CollisionHeight=12.0000000
}