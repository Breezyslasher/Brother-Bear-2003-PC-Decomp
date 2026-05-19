class TriggerAbortFishMiniGame extends Trigger;

function Activate(Actor Other, Pawn Instigator)
{
    local BearHero Kenai;

    // End:0x89
    if((Other != none) && Kenai(Other) != none)
    {
        Kenai = BearHero(Other);
        // End:0x89
        if(Kenai.bInFishRace)
        {
            // End:0x6B
            if(Kenai.MySalmonController != none)
            {
                Kenai.MySalmonController.AbortRace();
            }
            Kenai.bInFishRace = false;
            TriggerEvent(Event, self, none);
        }
    }
    return;
}
