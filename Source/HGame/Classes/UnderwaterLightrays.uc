class UnderwaterLightrays extends BearsRaysAuroras
    config;

auto state StartWaving
{Begin:

    __NFUN_260__('RaySpin', __NFUN_1033__(0.2000000, 0.3000000));
    stop;        
}

defaultproperties
{
    bHighDetail=true
    Mesh=SkeletalMesh'HProps.skUnderwaterLightraysMesh'
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bAlignBottomAlways=true
    bBlockCamera=false
}