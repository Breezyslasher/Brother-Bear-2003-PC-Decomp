class FadeActorController extends Actor
    notplaceable;

var() float TimeEnd;
var() float FadeEnd;
var float FadeStart;
var Actor FadingActor;
var float TimeCur;
var string SavedCue;
var bool bDontDestroy;
var Hero playerHero;

event BeginPlay()
{
    super.BeginPlay();
    playerHero = Hero(Level.PlayerHeroActor);
    return;
}

function Init(Actor A, float fEndOpacity, float fTime, optional string cue)
{
    FadingActor = A;
    CutNotifyActor = A;
    FadeEnd = FClamp(fEndOpacity, 0.0000000, 1.0000000);
    FadeStart = FClamp(FadingActor.Opacity, 0.0000000, 1.0000000);
    TimeEnd = fTime;
    SavedCue = cue;
    playerHero.ClientMessage((((("===---> Going to set actor " $ string(FadingActor)) $ " from ") $ string(FadeStart)) $ " to ") $ string(FadeEnd));
    return;
}

function CutBypass()
{
    Finish();
    super.CutBypass();
    return;
}

function Finish()
{
    FadingActor.Opacity = FadeEnd;
    CutCue(SavedCue);
    playerHero.ClientMessage((((("===---> Finishing FadeActor " $ string(FadingActor)) $ " from ") $ string(FadeStart)) $ " to ") $ string(FadeEnd));
    // End:0x84
    if(!bDontDestroy)
    {
        Destroy();
    }
    return;
}

event Tick(float fTimeDelta)
{
    TimeCur += fTimeDelta;
    // End:0x48
    if(TimeCur < TimeEnd)
    {
        FadingActor.Opacity += ((FadeEnd - FadeStart) * (fTimeDelta / TimeEnd));        
    }
    else
    {
        Finish();
    }
    return;
}

defaultproperties
{
    TimeEnd=5.0000000
    FadeStart=1.0000000
    bHidden=true
}