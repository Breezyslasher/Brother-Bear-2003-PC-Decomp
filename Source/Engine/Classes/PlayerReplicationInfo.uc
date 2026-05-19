class PlayerReplicationInfo extends ReplicationInfo
    native
    nativereplication
    notplaceable;

var string PlayerName;
var string OldName;
var int PlayerID;
var string TeamName;
var byte Team;
var int TeamID;
var float Score;
var float Deaths;
var Class<VoicePack> VoiceType;
var Decoration HasFlag;
var int Ping;
var byte PacketLoss;
var bool bIsFemale;
var bool bIsABot;
var bool bFeigningDeath;
var bool bIsSpectator;
var bool bWaitingPlayer;
var bool bAdmin;
var Texture TalkTexture;
var ZoneInfo PlayerZone;
var LocationID PlayerLocation;
var int StartTime;
var int TimeAcc;

replication
{
    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        Deaths, HasFlag, 
        OldName, PacketLoss, 
        Ping, PlayerID, 
        PlayerLocation, PlayerName, 
        PlayerZone, Score, 
        StartTime, TalkTexture, 
        Team, TeamID, 
        TeamName, VoiceType, 
        bAdmin, bFeigningDeath, 
        bIsABot, bIsFemale, 
        bIsSpectator, bWaitingPlayer;
}

function PostBeginPlay()
{
    StartTime = bool(Level.TimeSeconds);
    Timer();
    SetTimer(2.0000000, true);
    bIsFemale = Pawn(Owner).bIsFemale;
    return;
}

function Timer()
{
    local float MinDist, Dist;
    local LocationID L;

    MinDist = 1000000.0000000;
    PlayerLocation = none;
    // End:0xB8
    if(PlayerZone != none)
    {
        L = PlayerZone.LocationID;
        J0x31:

        // End:0xB8 [Loop If]
        if(L != none)
        {
            Dist = VSize(Owner.Location - L.Location);
            // End:0xA1
            if((Dist < L.Radius) && Dist < MinDist)
            {
                PlayerLocation = L;
                MinDist = Dist;
            }
            L = L.NextLocation;
            // [Loop Continue]
            goto J0x31;
        }
    }
    // End:0xC6
    if(FRand() < 0.6500000)
    {
        return;
    }
    // End:0xFA
    if(PlayerPawn(Owner) != none)
    {
        Ping = int(PlayerPawn(Owner).ConsoleCommand("GETPING"));
    }
    // End:0x12F
    if(PlayerPawn(Owner) != none)
    {
        PacketLoss = bool(int(PlayerPawn(Owner).ConsoleCommand("GETLOSS")));
    }
    return;
}

defaultproperties
{
    Team=255
    NetUpdateFrequency=2.0000000
}