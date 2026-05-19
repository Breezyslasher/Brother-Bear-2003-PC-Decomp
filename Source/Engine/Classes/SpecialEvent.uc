class SpecialEvent extends Triggers
    notplaceable;

var() int Damage;
var() name DamageType;
var() localized string DamageString;
var(Sound) Sound Sound;
var(Sound) bool bLoopSound;
var() bool UseSoundParameters;
var() localized string Message;
var() bool bBroadcast;
var() bool bPlayerViewRot;

function Trigger(Actor Other, Pawn EventInstigator)
{
    local Pawn P;

    // End:0x1D
    if(bBroadcast)
    {
        BroadcastMessage(Message, true, 'CriticalEvent');        
    }
    else
    {
        // End:0x4B
        if((EventInstigator != none) && Len(Message) != 0)
        {
            EventInstigator.ClientMessage(Message);
        }
    }
    return;
}

state() DisplayMessage
{    stop;
}

state() DamageInstigator
{    stop;
}

state() KillInstigator
{    stop;
}

state() PlaySoundEffect
{    stop;
}

state() PlayersPlaySoundEffect
{    stop;
}

state() PlayAmbientSoundEffect
{    stop;
}

state() PlayerPath
{    stop;
}

defaultproperties
{
    UseSoundParameters=true
    Texture=Texture'Engine.S_SpecialEvent'
}