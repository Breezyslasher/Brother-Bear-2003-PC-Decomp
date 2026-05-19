class DemoRecSpectator extends MessagingSpectator
    config(User)
    notplaceable;

var PlayerPawn PlaybackActor;
var GameReplicationInfo PlaybackGRI;

replication
{
    // Pos:0x000
    reliable if(bDemoRecording)
        RepClientMessage, RepClientVoiceMessage, 
        RepReceiveLocalizedMessage, RepTeamMessage;
}

function ClientMessage(coerce string S, optional name Type, optional bool bBeep)
{
    RepClientMessage(S, Type, bBeep);
    return;
}

function TeamMessage(PlayerReplicationInfo PRI, coerce string S, name Type, optional bool bBeep)
{
    RepTeamMessage(PRI, S, Type);
    return;
}

function ClientVoiceMessage(PlayerReplicationInfo Sender, PlayerReplicationInfo Recipient, name MessageType, byte MessageID)
{
    RepClientVoiceMessage(Sender, Recipient, MessageType, MessageID);
    return;
}

function ReceiveLocalizedMessage(Class<LocalMessage> Message, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
    RepReceiveLocalizedMessage(Message, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
    return;
}

simulated function Tick(float Delta)
{
    local PlayerPawn P;
    local GameReplicationInfo G;

    // End:0x109
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        // End:0x9D
        if(PlaybackActor == none)
        {
            // End:0x9C
            foreach AllActors(Class'Engine.PlayerPawn', P)
            {
                // End:0x9B
                if(P.Player.__NFUN_303__('Viewport'))
                {
                    PlaybackActor = P;
                    // End:0x79
                    if(PlaybackGRI != none)
                    {
                        PlaybackActor.GameReplicationInfo = PlaybackGRI;
                    }
                    LogInternal("Attached to player " $ string(P));
                    // End:0x9C
                    break;
                }                
            }            
        }
        // End:0xE7
        if(PlaybackGRI == none)
        {
            // End:0xE6
            foreach AllActors(Class'Engine.GameReplicationInfo', G)
            {
                PlaybackGRI = G;
                // End:0xE2
                if(PlaybackActor != none)
                {
                    PlaybackActor.GameReplicationInfo = PlaybackGRI;
                }
                // End:0xE6
                break;                
            }            
        }
        // End:0x106
        if((PlaybackActor != none) && PlaybackGRI != none)
        {
            Disable('Tick');
        }        
    }
    else
    {
        Disable('Tick');
    }
    return;
}

simulated function RepClientMessage(coerce string S, optional name Type, optional bool bBeep)
{
    // End:0x43
    if((PlaybackActor != none) && bool(PlaybackActor.Role) == bool(ROLE_Authority))
    {
        PlaybackActor.ClientMessage(S, Type, bBeep);
    }
    return;
}

simulated function RepTeamMessage(PlayerReplicationInfo PRI, coerce string S, name Type)
{
    // End:0x42
    if((PlaybackActor != none) && bool(PlaybackActor.Role) == bool(ROLE_Authority))
    {
        PlaybackActor.TeamMessage(PRI, S, Type);
    }
    return;
}

simulated function RepClientVoiceMessage(PlayerReplicationInfo Sender, PlayerReplicationInfo Recipient, name MessageType, byte MessageID)
{
    // End:0x47
    if((PlaybackActor != none) && bool(PlaybackActor.Role) == bool(ROLE_Authority))
    {
        PlaybackActor.ClientVoiceMessage(Sender, Recipient, MessageType, MessageID);
    }
    return;
}

simulated function RepReceiveLocalizedMessage(Class<LocalMessage> Message, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
    // End:0x4C
    if((PlaybackActor != none) && bool(PlaybackActor.Role) == bool(ROLE_Authority))
    {
        PlaybackActor.ReceiveLocalizedMessage(Message, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
    }
    return;
}
