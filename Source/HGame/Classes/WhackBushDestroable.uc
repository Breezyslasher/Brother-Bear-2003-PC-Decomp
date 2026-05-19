class WhackBushDestroable extends WhackBush
    config;

var Sound BushDestroySounds[5];

event Destroyed()
{
    __NFUN_264__(BushDestroySounds[Rand(5)]);
    super(HPawn).Destroyed();
    return;
}

defaultproperties
{
    BushDestroySounds(0)=Sound'HPSounds.Events.bush_destroy'
    BushDestroySounds(1)=Sound'HPSounds.Events.bush_destroy1'
    BushDestroySounds(2)=Sound'HPSounds.Events.bush_destroy2'
    BushDestroySounds(3)=Sound'HPSounds.Events.bush_destroy3'
    BushDestroySounds(4)=Sound'HPSounds.Events.bush_destroy4'
    bDestroable=true
}