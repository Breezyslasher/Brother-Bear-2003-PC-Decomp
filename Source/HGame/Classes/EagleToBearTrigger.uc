class EagleToBearTrigger extends Trigger;

enum eThrowKodaDirection
{
    ThrowKoda_Forward,              // 0
    ThrowKoda_Back,                 // 1
    ThrowKoda_Right,                // 2
    ThrowKoda_Left                  // 3
};

var() EagleToBearTrigger.eThrowKodaDirection TossKodaDir;

function Activate(Actor Other, Pawn Instigator)
{
    // End:0xF1
    if((Other != none) && Kenai(Other) != none)
    {
        LogInternal("EagleToBearTrigger Activate");
        switch(TossKodaDir)
        {
            // End:0x61
            case 0:
                BearHero(Other).TossKodaDir = 0;
                // End:0xBE
                break;
            // End:0x7F
            case 1:
                BearHero(Other).TossKodaDir = 1;
                // End:0xBE
                break;
            // End:0x9D
            case 2:
                BearHero(Other).TossKodaDir = 2;
                // End:0xBE
                break;
            // End:0xBB
            case 3:
                BearHero(Other).TossKodaDir = 3;
                // End:0xBE
                break;
            // End:0xFFFF
            default:
                break;
        }
        // End:0xF1
        if(BearHero(Other).TransformToBear())
        {
            // End:0xF1
            if(Event != 'None')
            {
                TriggerEvent(Event, self, none);
            }
        }
    }
    return;
}

defaultproperties
{
    TossKodaDir=1
}