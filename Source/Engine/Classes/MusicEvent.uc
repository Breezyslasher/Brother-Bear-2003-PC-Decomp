class MusicEvent extends Triggers
    notplaceable;

var() string Song;
var() byte SongSection;
var() byte CdTrack;
var() Actor.EMusicTransition Transition;
var() bool bSilence;
var() bool bOnceOnly;
var() bool bAffectAllPlayers;
var(MusicEventBoost) bool bDoBoost;
var(MusicEventBoost) byte PercentMusicVolume;
var(MusicEventBoost) float BoostTime;
var(MusicEventBoost) Actor.EMusicTransition EndTransition;
var(MusicEventTrigger) bool bPlayOnceOnly;
var(MusicEventTrigger) name TriggerToSendWhenDone;
var byte PrevPercentMusicVolume;
var float TimeSoFar;
var PlayerPawn P;
var float MusicFade;

function BeginPlay()
{
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    return;
}

function CancelEvent()
{
    return;
}

function SetMusic()
{
    return;
}

function GotoTriggeredState(bool bBoostDone)
{
    return;
}

auto state untriggered
{    stop;
}

state BoostTriggered
{
    function BeginState()
    {
        return;
    }

    function Tick(float DeltaTime)
    {
        return;
    }
    stop;
}

state WaitForSongToFinish
{
    function Tick(float DeltaTime)
    {
        return;
    }
    stop;
}
