class IceRunFinishLineTrigger extends Trigger;

function Activate(Actor Other, Pawn Instigator)
{
    // End:0x3D
    if(Instigator.__NFUN_303__('Kenai'))
    {
        Kenai(Level.PlayerHeroActor).IceRunManager.KenaiCrossedFinishLine();        
    }
    else
    {
        // End:0x77
        if(Instigator.__NFUN_303__('Koda'))
        {
            Kenai(Level.PlayerHeroActor).IceRunManager.KodaCrossedFinishLine();
        }
    }
    return;
}
