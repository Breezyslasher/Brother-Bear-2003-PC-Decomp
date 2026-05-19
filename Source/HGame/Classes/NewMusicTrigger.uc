class NewMusicTrigger extends Trigger;

var() string Song;
var() float FadeInTime;
var() float FadeOutTime;
var() bool FadeOutAllSongs;
var() bool bLoopMusic;
var transient bool Triggered;
var transient int SongHandle;
var Hero playerHero;

function PostBeginPlay()
{
    // End:0x14
    foreach AllActors(Class'HGame.Hero', playerHero)
    {
        // End:0x14
        break;        
    }    
    return;
}

function Activate(Actor Other, Pawn Instigator)
{
    ProcessTrigger();
    return;
}

function ProcessTrigger()
{
    local NewMusicTrigger nmt;

    // End:0x4F
    if(FadeOutAllSongs)
    {
        // End:0x2B
        foreach AllActors(Class'HGame.NewMusicTrigger', nmt)
        {
            nmt.Triggered = false;            
        }        
        StopAllMusic(FadeOutTime);
        BearHero(playerHero).NewMusicTrigger = none;        
    }
    else
    {
        // End:0x93
        if(!Triggered)
        {
            Triggered = true;
            SongHandle = PlayMusic(Song, FadeInTime, bLoopMusic);
            BearHero(playerHero).NewMusicTrigger = self;
        }
    }
    return;
}

defaultproperties
{
    bLoopMusic=true
    bDoActionWhenTriggered=true
    Texture=Texture'HGame.mu_icon'
}