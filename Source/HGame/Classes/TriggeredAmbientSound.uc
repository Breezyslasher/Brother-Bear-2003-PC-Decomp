class TriggeredAmbientSound extends Keypoint;

var() bool bInitiallyOn;
var() float rePlayTime;
var() float rePlayVariance;
var() bool bPlayOnceOnly;
var() bool bLooping;
var() bool bDisable3D;
var bool bIsOn;
var bool bPlayedOnce;

function PostBeginPlay()
{
    local float timeDelta;

    // End:0x32
    if(bInitiallyOn)
    {
        __NFUN_264__(AmbientSound,, SoundVolume,, SoundRadius,, bDisable3D, bLooping);
        bIsOn = true;
    }
    return;
}

state() TriggerToggled
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        bIsOn = !bIsOn;
        bPlayedOnce = false;
        // End:0x28
        if(!bIsOn)
        {
            __NFUN_568__();            
        }
        else
        {
            __NFUN_264__(AmbientSound,, SoundVolume,, SoundRadius,, bDisable3D, bLooping);
        }
        return;
    }
    stop;
}

state() OnWhileTriggered
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        bIsOn = true;
        bPlayedOnce = false;
        return;
    }

    function UnTrigger(Actor Other, Pawn EventInstigator)
    {
        bIsOn = false;
        return;
    }
Begin:

    bIsOn = false;
    stop;            
}

defaultproperties
{
    bLooping=true
    bStatic=false
    InitialState="TriggerToggled"
    SoundVolume=1.0000000
}