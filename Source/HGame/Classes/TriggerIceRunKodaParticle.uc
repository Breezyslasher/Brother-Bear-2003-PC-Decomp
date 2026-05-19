class TriggerIceRunKodaParticle extends Trigger;

var IceRunEffectKoda EffectsMgr;

function Activate(Actor Other, Pawn Instigator)
{
    local Vector vEffectSpawnSpot;
    local Koda KodaBear;

    KodaBear = Koda(Kenai(Level.PlayerHeroActor).TrailingChar[0]);
    vEffectSpawnSpot = KodaBear.Location + Vec(0.0000000, 0.0000000, 444.0000000);
    // End:0x86
    if(EffectsMgr == none)
    {
        EffectsMgr = __NFUN_278__(Class'HGame.IceRunEffectKoda',,, vEffectSpawnSpot);
        EffectsMgr.IdleEffect();        
    }
    else
    {
        EffectsMgr.Shutdown();
    }
    return;
}
