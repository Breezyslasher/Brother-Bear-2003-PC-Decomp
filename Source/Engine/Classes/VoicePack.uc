class VoicePack extends Info
    abstract
    notplaceable;

function ClientInitialize(PlayerReplicationInfo Sender, PlayerReplicationInfo Recipient, name MessageType, byte messageIndex)
{
    return;
}

function PlayerSpeech(int Type, int Index, int Callsign)
{
    return;
}

defaultproperties
{
    RemoteRole=0
    LifeSpan=10.0000000
}