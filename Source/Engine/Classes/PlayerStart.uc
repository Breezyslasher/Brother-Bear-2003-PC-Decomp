class PlayerStart extends NavigationPoint
    native
    notplaceable;

var() byte TeamNumber;
var() bool bSinglePlayerStart;
var() bool bCoopStart;
var() bool bEnabled;

function Trigger(Actor Other, Pawn EventInstigator)
{
    bEnabled = !bEnabled;
    return;
}

function PlayTeleportEffect(Actor Incoming, bool bOut)
{
    // End:0x4A
    if(Level.Game.bDeathMatch && Incoming.__NFUN_303__('PlayerPawn'))
    {
        PlayerPawn(Incoming).SetFOVAngle(135.0000000);
    }
    Level.Game.PlayTeleportEffect(Incoming, bOut, Level.Game.bDeathMatch);
    return;
}

defaultproperties
{
    bSinglePlayerStart=true
    bCoopStart=true
    bEnabled=true
    bDirectional=true
    Texture=Texture'Engine.S_Player'
    SoundVolume=0.5000000
    CollisionRadius=18.0000000
    CollisionHeight=40.0000000
}