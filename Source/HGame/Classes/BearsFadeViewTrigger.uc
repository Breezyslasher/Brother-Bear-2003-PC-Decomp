class BearsFadeViewTrigger extends Triggers;

var() bool bTriggerOnceOnly;
var() bool bFlash;
var() float fadetime;
var() float A;
var() float R;
var() float G;
var() float B;
var FadeViewController FadeController;
var bool bTriggered;
var BearHero playerHero;

event BeginPlay()
{
    super(Actor).BeginPlay();
    playerHero = Kenai(Level.PlayerHeroActor);
    bTriggered = false;
    Disable('Tick');
    return;
}

event Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x16
    if(bTriggerOnceOnly && bTriggered)
    {
        return;
    }
    bTriggered = true;
    FadeController = __NFUN_278__(Class'HGame.FadeViewController');
    A = FClamp(A / byte(255), 0.0000000, 1.0000000);
    R = FClamp(R / byte(255), 0.0000000, 1.0000000);
    G = FClamp(G / byte(255), 0.0000000, 1.0000000);
    B = FClamp(B / byte(255), 0.0000000, 1.0000000);
    FadeController.Init(A, R, G, B, fadetime, bFlash);
    playerHero.ClientMessage(((((((" FadeStart = " $ string(FadeController.FadeStart.X)) $ " ") $ string(FadeController.FadeStart.Y)) $ " ") $ string(FadeController.FadeStart.Z)) $ " ") $ string(FadeController.FadeStart.W));
    playerHero.ClientMessage(((((((" FadeEnd = " $ string(FadeController.FadeEnd.X)) $ " ") $ string(FadeController.FadeEnd.Y)) $ " ") $ string(FadeController.FadeEnd.Z)) $ " ") $ string(FadeController.FadeEnd.W));
    return;
}

defaultproperties
{
    bFlash=true
    fadetime=0.2500000
    A=255.0000000
    R=255.0000000
    G=255.0000000
    B=255.0000000
    bStatic=true
}