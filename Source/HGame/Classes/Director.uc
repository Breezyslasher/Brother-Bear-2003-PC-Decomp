class Director extends Actor
    notplaceable;

var Hero playerHero;
var baseConsole Console;

function PreBeginPlay()
{
    super.PreBeginPlay();
    // End:0x1A
    foreach AllActors(Class'HGame.Hero', playerHero)
    {
        // End:0x1A
        break;        
    }    
    return;
}

function OnTouchEvent(Pawn Subject, Actor Object)
{
    playerHero.ClientMessage((string(Subject.Name) $ " touched ") $ string(Object.Name));
    return;
}

function OnUnTouchEvent(Pawn Subject, Actor Object)
{
    playerHero.ClientMessage((string(Subject.Name) $ " untouched ") $ string(Object.Name));
    return;
}

function OnBumpEvent(Pawn Subject, Actor Object)
{
    playerHero.ClientMessage((string(Subject.Name) $ " bumped ") $ string(Object.Name));
    return;
}

function OnHitEvent(Pawn Subject)
{
    playerHero.ClientMessage(string(Subject.Name) $ " hit an obstacle");
    return;
}

function OnTakeDamage(Pawn Subject, int Damage, Pawn InstigatedBy, name DamageType)
{
    playerHero.ClientMessage(((string(Subject.Name) $ " took '") $ string(DamageType)) $ "' damage");
    return;
}

function OnCutSceneEvent(name CutSceneTag)
{
    playerHero.ClientMessage(("CutScene " $ string(CutSceneTag)) $ " triggered Director");
    return;
}

function OnTriggerEvent(Actor Other, Pawn EventInstigator)
{
    playerHero.ClientMessage((string(Other) $ " triggered Director with ") $ string(EventInstigator));
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    local CutScene CutScene;

    CutScene = CutScene(Other);
    // End:0x32
    if(CutScene != none)
    {
        OnCutSceneEvent(CutScene.Tag);        
    }
    else
    {
        OnTriggerEvent(Other, EventInstigator);
    }
    return;
}

function bool OnCutCapture()
{
    return true;
    return;
}

function bool OnCutRelease()
{
    return true;
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x33
    if(sActualCommand ~= "Capture")
    {
        return OnCutCapture();        
    }
    else
    {
        // End:0x50
        if(sActualCommand ~= "Release")
        {
            return OnCutRelease();            
        }
        else
        {
            playerHero.ClientMessage("Director received an unknown cut-command");
            return super.CutCommand(Command, cue, bFastFlag);
        }
    }
    return;
}

function bool CutQuestion(string question)
{
    CutErrorString = "Unanswered";
    return false;
    return;
}

function OnPlayerPossessed()
{
    LogInternal("Player possessed");
    Console = baseConsole(playerHero.Player.Console);
    return;
}

function OnPlayerTravelPostAccept()
{
    LogInternal("Player processed TravelPostAccept event");
    return;
}

function OnPlayerDying()
{
    playerHero.ClientMessage("Player dying...");
    return;
}

function OnPlayersDeath()
{
    playerHero.ClientMessage("Director: Player died");
    return;
}

function OnActionKeyPressed()
{
    playerHero.ClientMessage("Action key pressed");
    return;
}

defaultproperties
{
    bHidden=true
    Tag="Director"
    Texture=Texture'Engine.S_Flag'
    DrawScale=3.0000000
}