class ParticleTrigger extends Dispatcher
    notplaceable;

var(Dispatcher) bool bParticleInstant;

state Dispatch
{
    function Activate(name Event)
    {
        local ParticleFX P;

        // End:0x63
        foreach AllActors(Class'Engine.ParticleFX', P, Event)
        {
            // End:0x42
            if(bParticleInstant)
            {
                P.bHidden = !P.bHidden;
                // End:0x62
                continue;
            }
            P.EnableEmission(!P.bEmit);            
        }        
        return;
    }
Begin:

    Disable('Trigger');
    I = 0;
    J0x0E:

    // End:0x58 [Loop If]
    if(I < 8)
    {
        // End:0x4E
        if(OutEvents[I] != 'None')
        {
            Sleep(OutDelays[I]);
            Activate(OutEvents[I]);
        }
        I++;
        // [Loop Continue]
        goto J0x0E;
    }
    Enable('Trigger');
    stop;                
}
