class AvalancheDirector extends Director
    notplaceable;

var bool bAvalancheStarted;
var bool bAvalancheEnded;
var bool bKeyPressed;
var() float TimeBeforeAbort;

function Tick(float deltaT)
{
    // End:0x36
    if(!bAvalancheStarted)
    {
        // End:0x33
        if(BearHero(Level.PlayerHeroActor).bIsCaptured)
        {
            bAvalancheStarted = true;
        }        
    }
    else
    {
        // End:0x9D
        if(!bAvalancheEnded)
        {
            // End:0x9A
            if(!BearHero(Level.PlayerHeroActor).bIsCaptured && BearHero(Level.PlayerHeroActor).GetStateName() == 'PlayerWalking')
            {
                bAvalancheEnded = true;
                SetTimer(30.0000000, false);
            }            
        }
        else
        {
            // End:0x12B
            if(((BearHero(Level.PlayerHeroActor).IsLeftArrowDown() || BearHero(Level.PlayerHeroActor).IsRightArrowDown()) || BearHero(Level.PlayerHeroActor).IsUpArrowDown()) || BearHero(Level.PlayerHeroActor).IsDownArrowDown())
            {
                bKeyPressed = true;
            }
        }
    }
    return;
}

function Timer()
{
    // End:0x2A
    if(!bKeyPressed)
    {
        TriggerEvent('TheEnd', BearHero(Level.PlayerHeroActor), none);
    }
    return;
}

function OnActionKeyPressed()
{
    bKeyPressed = true;
    return;
}

function OnTouchEvent(Pawn Subject, Actor Object)
{
    return;
}

function OnUnTouchEvent(Pawn Subject, Actor Object)
{
    return;
}

function OnBumpEvent(Pawn Subject, Actor Object)
{
    return;
}

function OnHitEvent(Pawn Subject)
{
    return;
}

function OnTakeDamage(Pawn Subject, int Damage, Pawn InstigatedBy, name DamageType)
{
    return;
}

function OnPlayerTravelPostAccept()
{
    return;
}

function OnPlayerDying()
{
    return;
}

function OnPlayersDeath()
{
    return;
}

defaultproperties
{
    TimeBeforeAbort=30.0000000
    Tag="AvalancheDirector"
}