class TriggerExtraCost extends Triggers;

var() float AffectOdds;
var() int ExtraCost;

function Trigger(Actor Other, Pawn EventInstigator)
{
    local NavigationPoint AffectedNode;

    // End:0xA5
    if(FRand() < AffectOdds)
    {
        AffectedNode = Level.NavigationPointList;
        J0x20:

        // End:0xA5 [Loop If]
        if(AffectedNode != none)
        {
            // End:0x8E
            if(AffectedNode.Tag == Event)
            {
                LogInternal((("Setting extra cost of Node " $ string(AffectedNode)) $ " to ") $ string(ExtraCost));
                AffectedNode.ExtraCost = ExtraCost;
            }
            AffectedNode = AffectedNode.nextNavigationPoint;
            // [Loop Continue]
            goto J0x20;
        }
    }
    return;
}

defaultproperties
{
    AffectOdds=1.0000000
    ExtraCost=10000000
}