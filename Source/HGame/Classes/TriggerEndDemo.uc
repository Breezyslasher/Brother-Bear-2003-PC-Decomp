class TriggerEndDemo extends Trigger;

function ProcessTrigger()
{
    local Hero playerHero;

    playerHero = Hero(Level.PlayerHeroActor);
    // End:0x63
    if(playerHero == none)
    {
        LogInternal("TriggerEndDemo: Couldn't find Hero, and that ain't right!");
        return;
    }
    HPConsole(playerHero.Player.Console).menuBook.ShowDemoAds(20.0000000);
    return;
}

auto state Waiting
{
    event Trigger(Actor Other, Pawn EventInstigator)
    {
        ProcessTrigger();
        Level.PlayerHeroActor.ClientMessage(string(self) $ " Here");
        return;
    }

    function Touch(Actor Other)
    {
        super(Trigger).Touch(Other);
        // End:0x29
        if(Other == Level.PlayerHeroActor)
        {
            ProcessTrigger();
        }
        return;
    }
    stop;
}

defaultproperties
{
    InitialState="None"
}