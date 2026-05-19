class WolfEffect03 extends BearsEffects
    config;

auto state StartWaving
{Begin:

    __NFUN_260__('outside', __NFUN_1033__(0.8000000, 1.2000000));
    stop;        
}

defaultproperties
{
    bRotate=true
    rRotationRate=(Pitch=0,Yaw=-10000,Roll=0)
    Tag="WolfEffect03"
    Mesh=SkeletalMesh'HProps.skWolfEffect03Mesh'
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bBlockCamera=false
}