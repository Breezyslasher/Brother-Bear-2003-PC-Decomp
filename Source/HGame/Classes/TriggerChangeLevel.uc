class TriggerChangeLevel extends Trigger;

var() string NewMapName;

function ProcessTrigger()
{
    local Hero playerHero;

    playerHero = Hero(Level.PlayerHeroActor);
    // End:0x67
    if(playerHero == none)
    {
        LogInternal("TriggerChangeLevel: Couldn't find Hero, and that ain't right!");
        return;
    }
    playerHero.LoadLevel(NewMapName);
    // End:0x123
    if(InStr(Caps(NewMapName), "STARTUP") > -1)
    {
        HPConsole(playerHero.Player.Console).menuBook.bGamePlaying = false;
        HPConsole(playerHero.Player.Console).menuBook.OpenBook("Main");
        HPConsole(playerHero.Player.Console).LaunchUWindow();
    }
    return;
}

auto state Waiting
{
    event Trigger(Actor Other, Pawn EventInstigator)
    {
        ProcessTrigger();
        Level.PlayerHeroActor.ClientMessage(string(self) $ " Here1");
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