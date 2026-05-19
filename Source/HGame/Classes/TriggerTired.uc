class TriggerTired extends Trigger;

function Touch(Actor Other)
{
    local Actor A;
    local BearsDialogManager BDM;

    // End:0xB5
    if(Other.__NFUN_303__('Koda') && FRand() < 0.9900000)
    {
        Pawn(Other).NextState = Pawn(Other).GetStateName();
        Other.GotoState('OutOfBreath');
        // End:0x7A
        foreach AllActors(Class'HGame.BearsDialogManager', BDM)
        {
            BDM.SayComment(50, false);            
        }        
        // End:0xB2
        if(Event != 'None')
        {
            // End:0xB1
            foreach AllActors(Class'Engine.Actor', A, Event)
            {
                A.Trigger(self, none);                
            }            
        }
        Destroy();
    }
    return;
}
