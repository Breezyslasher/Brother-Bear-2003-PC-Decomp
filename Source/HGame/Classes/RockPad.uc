class RockPad extends BearsRocks
    config;

auto state() stateIdle
{Begin:

    __NFUN_260__('wobble',, 0.1200000);
    stop;    
}

defaultproperties
{
    Tag="RockPad"
    Mesh=SkeletalMesh'HProps.skRockPadMesh'
    DrawScale=1.5000000
    CollisionRadius=91.4137600
    CollisionHeight=5.6235550
    bBlockCamera=false
}