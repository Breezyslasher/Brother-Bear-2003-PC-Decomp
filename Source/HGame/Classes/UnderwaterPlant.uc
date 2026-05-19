class UnderwaterPlant extends BearsBushes
    config;

auto state StartWaving
{Begin:

    __NFUN_260__('PlantSway', __NFUN_1033__(0.8000000, 1.2000000));
    stop;        
}

defaultproperties
{
    Tag="UnderwaterPlant"
    Mesh=SkeletalMesh'HProps.skUnderwaterPlantMesh'
    AmbientGlow=100
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bAlignBottomAlways=true
    bBlockCamera=false
}