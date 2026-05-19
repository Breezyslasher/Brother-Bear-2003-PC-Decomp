class UnderwaterGrass extends BearsBushes
    config;

auto state StartWaving
{Begin:

    __NFUN_260__('GrassSway', __NFUN_1033__(0.8000000, 1.2000000));
    stop;        
}

defaultproperties
{
    Mesh=SkeletalMesh'HProps.skUnderwaterGrassMesh'
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bAlignBottomAlways=true
    bBlockCamera=false
}