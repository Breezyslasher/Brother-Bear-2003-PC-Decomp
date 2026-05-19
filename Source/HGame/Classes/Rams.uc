class Rams extends Creatures
    abstract
    config;

var Sound RamHeadsSound;

function PlayRamHeadSound()
{
    __NFUN_264__(RamHeadsSound);
    return;
}

defaultproperties
{
    RamHeadsSound=Sound'HPSounds.Critters.RAMS_butt_heads'
    bContinueCurrentAnimation=true
    ShadowScale=1.9000000
    HeadRootBoneName="Body_Neck1"
    AnimTurnLeft="turnleft"
    AnimTurnRight="turnright"
    TurnAnimRate=1.5000000
    bDoEyeBlinks=true
    DrawScale=1.7000000
    AmbientGlow=40
    TransientSoundRadius=10000.0000000
    CollisionRadius=44.0000000
    CollisionHeight=40.0000000
}