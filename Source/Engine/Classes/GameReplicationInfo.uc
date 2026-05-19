class GameReplicationInfo extends ReplicationInfo
    native
    nativereplication
    config
    notplaceable;

var string GameName;
var string GameClass;
var bool bTeamGame;
var bool bClassicDeathMessages;
var bool bStopCountDown;
var int RemainingTime;
var int ElapsedTime;
var int RemainingMinute;
var float SecondCount;
var int NumPlayers;
var int SumFrags;
var float UpdateTimer;
var() globalconfig string ServerName;
var() globalconfig string ShortName;
var() globalconfig string AdminName;
var() globalconfig string AdminEmail;
var() globalconfig int Region;
var() globalconfig string MOTDLine1;
var() globalconfig string MOTDLine2;
var() globalconfig string MOTDLine3;
var() globalconfig string MOTDLine4;
var string GameEndedComments;
var PlayerReplicationInfo PRIArray[32];

replication
{
    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        GameEndedComments, NumPlayers, 
        RemainingMinute, bStopCountDown;

    // Pos:0x00B
    reliable if(bNetInitial && bool(Role) == bool(ROLE_Authority))
        AdminEmail, AdminName, 
        ElapsedTime, GameClass, 
        GameName, MOTDLine1, 
        MOTDLine2, MOTDLine3, 
        MOTDLine4, Region, 
        RemainingTime, ServerName, 
        ShortName, bTeamGame;
}

simulated function PostBeginPlay()
{
    // End:0x4F
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        ServerName = "";
        AdminName = "";
        AdminEmail = "";
        MOTDLine1 = "";
        MOTDLine2 = "";
        MOTDLine3 = "";
        MOTDLine4 = "";
    }
    SecondCount = Level.TimeSeconds;
    SetTimer(0.2000000, true);
    return;
}

simulated function Timer()
{
    local PlayerReplicationInfo PRI;
    local int I, FragAcc;

    // End:0x97
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        // End:0x97
        if((Level.TimeSeconds - SecondCount) >= Level.TimeDilation)
        {
            ElapsedTime++;
            // End:0x63
            if(RemainingMinute != 0)
            {
                RemainingTime = RemainingMinute;
                RemainingMinute = 0;
            }
            // End:0x82
            if((RemainingTime > 0) && !bStopCountDown)
            {
                RemainingTime--;
            }
            SecondCount += Level.TimeDilation;
        }
    }
    I = 0;
    J0x9E:

    // End:0xC1 [Loop If]
    if(I < 32)
    {
        PRIArray[I] = none;
        I++;
        // [Loop Continue]
        goto J0x9E;
    }
    I = 0;
    // End:0xEC
    foreach AllActors(Class'Engine.PlayerReplicationInfo', PRI)
    {
        PRIArray[I++] = PRI;        
    }    
    UpdateTimer = 0.0000000;
    I = 0;
    J0xFF:

    // End:0x142 [Loop If]
    if(I < 32)
    {
        // End:0x138
        if(PRIArray[I] != none)
        {
            FragAcc += bool(PRIArray[I].Score);
        }
        I++;
        // [Loop Continue]
        goto J0xFF;
    }
    SumFrags = FragAcc;
    // End:0x17E
    if(Level.Game != none)
    {
        NumPlayers = Level.Game.NumPlayers;
    }
    return;
}

defaultproperties
{
    bStopCountDown=true
    ServerName="Another UT Demo Server"
    ShortName="UT Server"
    RemoteRole=2
}