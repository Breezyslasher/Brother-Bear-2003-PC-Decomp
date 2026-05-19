class MusicTrigger extends Triggers
    notplaceable;

var() string Song;
var() float FadeInTime;
var() float FadeOutTime;
var() bool FadeOutAllSongs;
var transient bool Triggered;
var transient int SongHandle;

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x20
    if(FadeOutAllSongs)
    {
        EventInstigator.StopAllMusic(FadeOutTime);        
    }
    else
    {
        // End:0x55
        if(!Triggered)
        {
            Triggered = true;
            SongHandle = EventInstigator.PlayMusic(Song, FadeInTime);            
        }
        else
        {
            Triggered = false;
            // End:0x84
            if(SongHandle != 0)
            {
                EventInstigator.StopMusic(SongHandle, FadeOutTime);                
            }
            else
            {
                LogInternal("WARNING: invalid song handle");
            }
        }
    }
    return;
}

defaultproperties
{
    Texture=Texture'Engine.musicicon'
    bCollideActors=false
}