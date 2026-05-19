class Counter extends Triggers
    notplaceable;

var() byte NumToCount;
var() bool bShowMessage;
var() localized string CountMessage;
var() localized string CompleteMessage;
var byte OriginalNum;
var() bool bResetWhenDone;

function BeginPlay()
{
    OriginalNum = NumToCount;
    return;
}

function Reset()
{
    NumToCount = OriginalNum;
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    local string S, Num;
    local int I;
    local Actor A;

    // End:0x1AB
    if(bool(NumToCount) > 0)
    {
        // End:0x96
        if(bool(--NumToCount) == 0)
        {
            // End:0x45
            if(bShowMessage && CompleteMessage != "")
            {
                EventInstigator.ClientMessage(CompleteMessage);
            }
            // End:0x84
            if(Event != 'None')
            {
                // End:0x83
                foreach AllActors(Class'Engine.Actor', A, Event)
                {
                    A.Trigger(Other, EventInstigator);                    
                }                
            }
            // End:0x93
            if(bResetWhenDone)
            {
                Reset();
            }            
        }
        else
        {
            // End:0x1AB
            if(bShowMessage && CountMessage != "")
            {
                switch(NumToCount)
                {
                    // End:0xC7
                    case 1:
                        Num = "one";
                        // End:0x13C
                        break;
                    // End:0xDA
                    case 2:
                        Num = "two";
                        // End:0x13C
                        break;
                    // End:0xEF
                    case 3:
                        Num = "three";
                        // End:0x13C
                        break;
                    // End:0x103
                    case 4:
                        Num = "four";
                        // End:0x13C
                        break;
                    // End:0x117
                    case 5:
                        Num = "five";
                        // End:0x13C
                        break;
                    // End:0x12A
                    case 6:
                        Num = "six";
                        // End:0x13C
                        break;
                    // End:0xFFFF
                    default:
                        Num = string(NumToCount);
                        // End:0x13C
                        break;
                        break;
                }
                S = CountMessage;
                J0x147:

                // End:0x197 [Loop If]
                if(InStr(S, "%i") >= 0)
                {
                    I = InStr(S, "%i");
                    S = (Left(S, I) $ Num) $ Mid(S, I + 2);
                    // [Loop Continue]
                    goto J0x147;
                }
                EventInstigator.ClientMessage(S);
            }
        }
    }
    return;
}

defaultproperties
{
    NumToCount=2
    CountMessage="Only %i more to go..."
    CompleteMessage="Completed!"
    Texture=Texture'Engine.S_Counter'
}