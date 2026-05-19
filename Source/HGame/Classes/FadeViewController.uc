class FadeViewController extends Actor
    notplaceable;

var() bool bFadeFlash;
var() float fadetime;
var() Plane FadeEnd;
var Plane FadeStart;
var float CurTime;
var Hero playerHero;

event BeginPlay()
{
    super.BeginPlay();
    playerHero = Hero(Level.PlayerHeroActor);
    DestroyAllFadeViewControllers();
    FadeStart = playerHero.ConstantGlowFog;
    return;
}

function Init(float A, float R, float G, float B, float fTime, optional bool bFlash)
{
    FadeEnd.W = FClamp(A, 0.0000000, 1.0000000);
    FadeEnd.X = FClamp(R, 0.0000000, 1.0000000);
    FadeEnd.Y = FClamp(G, 0.0000000, 1.0000000);
    FadeEnd.Z = FClamp(B, 0.0000000, 1.0000000);
    fadetime = fTime;
    bFadeFlash = bFlash;
    // End:0xBF
    if(bFadeFlash)
    {
        fadetime = fadetime / byte(2);
        FadeStart = playerHero.FlashFog;
        GotoState('stateFlash');        
    }
    else
    {
        FadeEnd.W = -FadeEnd.W;
        FadeStart = playerHero.ConstantGlowFog;
    }
    playerHero.ClientMessage(((((((("Fade translated " $ "R:") $ string(FadeEnd.X)) $ "G:") $ string(FadeEnd.Y)) $ "B:") $ string(FadeEnd.Z)) $ "A:") $ string(FadeEnd.W));
    return;
}

function DestroyAllFadeViewControllers()
{
    local FadeViewController A;

    // End:0x2B
    foreach AllActors(Class'HGame.FadeViewController', A)
    {
        // End:0x2A
        if(A != self)
        {
            A.Finish();
        }        
    }    
    return;
}

function Finish()
{
    return;
}

function CutBypass()
{
    Finish();
    super.CutBypass();
    return;
}

auto state stateFade
{
    event Tick(float fTimeDelta)
    {
        local float fSpeedAndTime;

        CurTime += fTimeDelta;
        // End:0xF8
        if(CurTime < fadetime)
        {
            fSpeedAndTime = fTimeDelta / fadetime;
            playerHero.ConstantGlowFog.X += ((FadeEnd.X - FadeStart.X) * fSpeedAndTime);
            playerHero.ConstantGlowFog.Y += ((FadeEnd.Y - FadeStart.Y) * fSpeedAndTime);
            playerHero.ConstantGlowFog.Z += ((FadeEnd.Z - FadeStart.Z) * fSpeedAndTime);
            playerHero.ConstantGlowFog.W += ((FadeEnd.W - FadeStart.W) * fSpeedAndTime);            
        }
        else
        {
            Finish();
        }
        return;
    }

    function Finish()
    {
        playerHero.ConstantGlowFog = FadeEnd;
        Destroy();
        return;
    }
    stop;
}

state stateFlash
{
    event Tick(float fTimeDelta)
    {
        local float fSpeedAndTime;

        CurTime += fTimeDelta;
        // End:0xF8
        if(CurTime < fadetime)
        {
            fSpeedAndTime = fTimeDelta / fadetime;
            playerHero.FlashFog.X += ((FadeEnd.X - FadeStart.X) * fSpeedAndTime);
            playerHero.FlashFog.Y += ((FadeEnd.Y - FadeStart.Y) * fSpeedAndTime);
            playerHero.FlashFog.Z += ((FadeEnd.Z - FadeStart.Z) * fSpeedAndTime);
            playerHero.FlashFog.W += ((FadeEnd.W - FadeStart.W) * fSpeedAndTime);            
        }
        else
        {
            playerHero.FlashFog = FadeEnd;
            // End:0x11A
            if(!bFadeFlash)
            {
                Destroy();
            }
            bFadeFlash = false;
            FadeEnd = FadeStart;
            FadeStart = playerHero.FlashFog;
            fadetime *= byte(2);
        }
        return;
    }

    function Finish()
    {
        // End:0x20
        if(bFadeFlash)
        {
            playerHero.FlashFog = FadeStart;            
        }
        else
        {
            playerHero.FlashFog = FadeEnd;
        }
        Destroy();
        return;
    }
    stop;
}

defaultproperties
{
    fadetime=5.0000000
    FadeEnd=(W=1.0000000,X=1.0000000,Y=1.0000000,Z=1.0000000)
    bHidden=true
}