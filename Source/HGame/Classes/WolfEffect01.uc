class WolfEffect01 extends BearsEffects
    config;

auto state StartWaving
{Begin:

    __NFUN_260__('inside', __NFUN_1033__(0.8000000, 1.2000000));
    stop;        
}

defaultproperties
{
    bRotate=true
    rRotationRate=(Pitch=0,Yaw=10000,Roll=0)
    Tag="WolfEffect01"
    Mesh=SkeletalMesh'HProps.skWolfEffect01Mesh'
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bBlockCamera=false
}