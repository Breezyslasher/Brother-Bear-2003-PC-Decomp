class basePopup extends Actor
    notplaceable;

var Hero playerHero;

function Draw(Canvas Canvas)
{
    return;
}

function PostBeginPlay()
{
    super.PostBeginPlay();
    // End:0x1A
    foreach AllActors(Class'HGame.Hero', playerHero)
    {
        // End:0x1A
        break;        
    }    
    return;
}

auto state popstate
{Begin:

    Sleep(0.5000000);
    playerHero.ClearMessages = false;
poploop:


    // End:0x3F
    if(playerHero.ClearMessages)
    {
        playerHero.ClearMessages = false;
        Destroy();
    }
    Sleep(0.0300000);
    goto 'poploop';
    stop;        
}

defaultproperties
{
    bHidden=true
    LifeSpan=1.0000000
}