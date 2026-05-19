class SpongifySheet extends SpongifyObjects
    config;

auto state stateIdle
{Begin:

    __NFUN_260__(AnimSequence);
    stop;            
}

defaultproperties
{
    AnimSequence="Idle"
    Style=3
    Mesh=none
    AmbientGlow=254
    MultiSkins=WetTexture'HPParticle.hp_fx.General.SpongifyRugWet'
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
}