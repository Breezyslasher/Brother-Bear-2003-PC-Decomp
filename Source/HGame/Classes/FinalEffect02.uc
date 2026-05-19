class FinalEffect02 extends BearsEffects
    config;

auto state StartWaving
{Begin:

    __NFUN_260__('middle', __NFUN_1033__(0.8000000, 1.2000000));
    stop;        
}

defaultproperties
{
    bRotate=true
    rRotationRate=(Pitch=0,Yaw=10000,Roll=0)
    Tag="FinalEffect02"
    Mesh=SkeletalMesh'HProps.skFinalEffect02Mesh'
    DrawScale=2.0000000
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bBlockCamera=false
}