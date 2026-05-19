class StatLog extends Info
    native
    config
    notplaceable;

var int Context;
var bool bWorld;
var float TimeStamp;
var() string LocalStandard;
var() string WorldStandard;
var() string LogVersion;
var() string LogInfoURL;
var() string GameName;
var() string GameCreator;
var() string GameCreatorURL;
var() string DecoderRingURL;
var() globalconfig string LocalBatcherURL;
var() globalconfig string LocalBatcherParams;
var() globalconfig string LocalStatsURL;
var() globalconfig string WorldBatcherURL;
var() globalconfig string WorldBatcherParams;
var() globalconfig string WorldStatsURL;
var() globalconfig string LocalLogDir;
var() globalconfig string WorldLogDir;
var globalconfig bool bWorldBatcherError;

function BeginPlay()
{
    SetTimer(30.0000000, true);
    return;
}

function Timer()
{
    LogPings();
    return;
}

function StartLog()
{
    return;
}

function StopLog()
{
    return;
}

function FlushLog()
{
    return;
}

function LogEventString(string EventString)
{
    LogInternal(EventString);
    return;
}

// Export UStatLog::execExecuteLocalLogBatcher(FFrame&, void* const)
native final function ExecuteLocalLogBatcher();

// Export UStatLog::execExecuteSilentLogBatcher(FFrame&, void* const)
native final function ExecuteSilentLogBatcher();

// Export UStatLog::execBatchLocal(FFrame&, void* const)
native static final function BatchLocal();

// Export UStatLog::execExecuteWorldLogBatcher(FFrame&, void* const)
native final function ExecuteWorldLogBatcher();

// Export UStatLog::execBrowseRelativeLocalURL(FFrame&, void* const)
native static function BrowseRelativeLocalURL(string URL);

// Export UStatLog::execInitialCheck(FFrame&, void* const)
native final function InitialCheck(GameInfo Game);

// Export UStatLog::execLogMutator(FFrame&, void* const)
native final function LogMutator(Mutator M);

// Export UStatLog::execGetPlayerChecksum(FFrame&, void* const)
native static function GetPlayerChecksum(PlayerPawn P, out string Checksum);

// Export UStatLog::execGetGMTRef(FFrame&, void* const)
native final function string GetGMTRef();

function string GetAbsoluteTime()
{
    local string AbsoluteTime, GMTRef;

    AbsoluteTime = string(Level.Year);
    // End:0x4F
    if(Level.Month < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Month);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Month);
    }
    // End:0xAA
    if(Level.Day < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Day);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Day);
    }
    // End:0x105
    if(Level.Hour < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Hour);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Hour);
    }
    // End:0x160
    if(Level.Minute < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Minute);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Minute);
    }
    // End:0x1BB
    if(Level.Second < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Second);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Second);
    }
    // End:0x216
    if(Level.Millisecond < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Millisecond);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Millisecond);
    }
    GMTRef = GetGMTRef();
    AbsoluteTime = (AbsoluteTime $ ".") $ GMTRef;
    TimeStamp = 0.0000000;
    return AbsoluteTime;
    return;
}

function string GetShortAbsoluteTime()
{
    local string AbsoluteTime;

    AbsoluteTime = string(Level.Year);
    // End:0x4F
    if(Level.Month < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Month);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Month);
    }
    // End:0xAA
    if(Level.Day < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Day);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Day);
    }
    // End:0x105
    if(Level.Hour < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Hour);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Hour);
    }
    // End:0x160
    if(Level.Minute < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Minute);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Minute);
    }
    // End:0x1BB
    if(Level.Second < 10)
    {
        AbsoluteTime = (AbsoluteTime $ ".0") $ string(Level.Second);        
    }
    else
    {
        AbsoluteTime = (AbsoluteTime $ ".") $ string(Level.Second);
    }
    TimeStamp = 0.0000000;
    return AbsoluteTime;
    return;
}

function string GetTimeStamp()
{
    local string Time;
    local int Pos;

    Time = string(TimeStamp);
    Time = Left(Time, InStr(Time, ".") + 3);
    return Time;
    return;
}

function string GetLogFileName()
{
    return "";
    return;
}

function Tick(float Delta)
{
    TimeStamp += Delta;
    return;
}

function LogStandardInfo()
{
    // End:0x49
    if(bWorld)
    {
        LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Log_Standard") $ Chr(9)) $ WorldStandard);        
    }
    else
    {
        LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Log_Standard") $ Chr(9)) $ LocalStandard);
    }
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Log_Version") $ Chr(9)) $ LogVersion);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Log_Info_URL") $ Chr(9)) $ LogInfoURL);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Game_Name") $ Chr(9)) $ GameName);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Game_Version") $ Chr(9)) $ Level.EngineVersion);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Game_Creator") $ Chr(9)) $ GameCreator);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Game_Creator_URL") $ Chr(9)) $ GameCreatorURL);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Game_Decoder_Ring_URL") $ Chr(9)) $ DecoderRingURL);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Absolute_Time") $ Chr(9)) $ (GetAbsoluteTime()));
    // End:0x33A
    if(bWorld)
    {
        // End:0x2FE
        if(Level.ConsoleCommand("get UdpServerUplink douplink") ~= string(true))
        {
            LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_Public") $ Chr(9)) $ "1");            
        }
        else
        {
            LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_Public") $ Chr(9)) $ "0");
        }
    }
    return;
}

function LogServerInfo()
{
    local string NetworkNumber;

    NetworkNumber = Level.Game.GetNetworkNumber();
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_ServerName") $ Chr(9)) $ Level.Game.GameReplicationInfo.ServerName);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_AdminName") $ Chr(9)) $ Level.Game.GameReplicationInfo.AdminName);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_AdminEmail") $ Chr(9)) $ Level.Game.GameReplicationInfo.AdminEmail);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_Region") $ Chr(9)) $ string(Level.Game.GameReplicationInfo.Region));
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_MOTDLine1") $ Chr(9)) $ Level.Game.GameReplicationInfo.MOTDLine1);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_MOTDLine2") $ Chr(9)) $ Level.Game.GameReplicationInfo.MOTDLine2);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_MOTDLine3") $ Chr(9)) $ Level.Game.GameReplicationInfo.MOTDLine3);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_MOTDLine4") $ Chr(9)) $ Level.Game.GameReplicationInfo.MOTDLine4);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_IP") $ Chr(9)) $ NetworkNumber);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "info") $ Chr(9)) $ "Server_Port") $ Chr(9)) $ string(Level.Game.GetServerPort()));
    return;
}

final event LogGameSpecial(string SpecialID, string SpecialParam)
{
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "game") $ Chr(9)) $ SpecialID) $ Chr(9)) $ SpecialParam);
    return;
}

final event LogGameSpecial2(string SpecialID, string SpecialParam, string SpecialParam2)
{
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "game") $ Chr(9)) $ SpecialID) $ Chr(9)) $ SpecialParam) $ Chr(9)) $ SpecialParam2);
    return;
}

// Export UStatLog::execGetMapFileName(FFrame&, void* const)
native final function string GetMapFileName();

function LogMapParameters()
{
    local string MapName;

    MapName = GetMapFileName();
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "map") $ Chr(9)) $ "Name") $ Chr(9)) $ MapName);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "map") $ Chr(9)) $ "Title") $ Chr(9)) $ Level.Title);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "map") $ Chr(9)) $ "Author") $ Chr(9)) $ Level.Author);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "map") $ Chr(9)) $ "IdealPlayerCount") $ Chr(9)) $ Level.IdealPlayerCount);
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "map") $ Chr(9)) $ "LevelEnterText") $ Chr(9)) $ Level.LevelEnterText);
    return;
}

function LogPlayerConnect(Pawn Player, optional string Checksum)
{
    // End:0xA0
    if(Player.__NFUN_303__('PlayerPawn'))
    {
        LogEventString(((((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Connect") $ Chr(9)) $ Player.PlayerReplicationInfo.PlayerName) $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(PlayerPawn(Player).bAdmin));        
    }
    else
    {
        LogEventString(((((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Connect") $ Chr(9)) $ Player.PlayerReplicationInfo.PlayerName) $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(false));
    }
    LogPlayerInfo(Player);
    return;
}

function LogPlayerInfo(Pawn Player)
{
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "TeamName") $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ Player.PlayerReplicationInfo.TeamName);
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Team") $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(Player.PlayerReplicationInfo.Team));
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "TeamID") $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(Player.PlayerReplicationInfo.TeamID));
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Ping") $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(Player.PlayerReplicationInfo.Ping));
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "IsABot") $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(Player.PlayerReplicationInfo.bIsABot));
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Skill") $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(Player.Skill));
    return;
}

function LogPlayerDisconnect(Pawn Player)
{
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Disconnect") $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID));
    return;
}

function LogKill(int KillerID, int VictimID, string KillerWeaponName, string VictimWeaponName, name DamageType)
{
    LogEventString(((((((((((((GetTimeStamp()) $ Chr(9)) $ "kill") $ Chr(9)) $ string(KillerID)) $ Chr(9)) $ KillerWeaponName) $ Chr(9)) $ string(VictimID)) $ Chr(9)) $ VictimWeaponName) $ Chr(9)) $ string(DamageType));
    return;
}

function LogTeamKill(int KillerID, int VictimID, string KillerWeaponName, string VictimWeaponName, name DamageType)
{
    LogEventString(((((((((((((GetTimeStamp()) $ Chr(9)) $ "teamkill") $ Chr(9)) $ string(KillerID)) $ Chr(9)) $ KillerWeaponName) $ Chr(9)) $ string(VictimID)) $ Chr(9)) $ VictimWeaponName) $ Chr(9)) $ string(DamageType));
    return;
}

function LogSuicide(Pawn Killed, name DamageType, Pawn Instigator)
{
    local int KilledID;
    local string InstigatorString;

    // End:0x0D
    if(Killed == none)
    {
        return;
    }
    KilledID = Killed.PlayerReplicationInfo.PlayerID;
    // End:0x44
    if(Instigator == none)
    {
        InstigatorString = "None";        
    }
    else
    {
        InstigatorString = "Self";
    }
    // End:0xCC
    if(Killed.Weapon != none)
    {
        LogEventString(((((((((((GetTimeStamp()) $ Chr(9)) $ "suicide") $ Chr(9)) $ string(KilledID)) $ Chr(9)) $ Killed.Weapon.ItemName) $ Chr(9)) $ string(DamageType)) $ Chr(9)) $ InstigatorString);        
    }
    else
    {
        LogEventString(((((((((((GetTimeStamp()) $ Chr(9)) $ "suicide") $ Chr(9)) $ string(KilledID)) $ Chr(9)) $ "None") $ Chr(9)) $ string(DamageType)) $ Chr(9)) $ InstigatorString);
    }
    return;
}

function LogNameChange(Pawn Other)
{
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Rename") $ Chr(9)) $ Other.PlayerReplicationInfo.PlayerName) $ Chr(9)) $ string(Other.PlayerReplicationInfo.PlayerID));
    return;
}

function LogTeamChange(Pawn Other)
{
    LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Teamchange") $ Chr(9)) $ string(Other.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(Other.PlayerReplicationInfo.Team));
    return;
}

function LogTypingEvent(bool bTyping, Pawn Other)
{
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "typing") $ Chr(9)) $ string(bTyping)) $ Chr(9)) $ string(Other.PlayerReplicationInfo.PlayerID));
    return;
}

function LogPickup(Inventory Item, Pawn Other)
{
    // End:0x6C
    if(Item.ItemName != "")
    {
        LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "item_get") $ Chr(9)) $ Item.ItemName) $ Chr(9)) $ string(Other.PlayerReplicationInfo.PlayerID));        
    }
    else
    {
        LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "item_get") $ Chr(9)) $ string(Item.Class)) $ Chr(9)) $ string(Other.PlayerReplicationInfo.PlayerID));
    }
    return;
}

function LogItemActivate(Inventory Item, Pawn Other)
{
    // End:0x30
    if(((Other == none) || Other.PlayerReplicationInfo == none) || Item == none)
    {
        return;
    }
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "item_activate") $ Chr(9)) $ Item.ItemName) $ Chr(9)) $ string(Other.PlayerReplicationInfo.PlayerID));
    return;
}

function LogItemDeactivate(Inventory Item, Pawn Other)
{
    LogEventString(((((((GetTimeStamp()) $ Chr(9)) $ "item_deactivate") $ Chr(9)) $ Item.ItemName) $ Chr(9)) $ string(Other.PlayerReplicationInfo.PlayerID));
    return;
}

function LogSpecialEvent(string EventType, coerce optional string Arg1, coerce optional string Arg2, coerce optional string Arg3, coerce optional string Arg4)
{
    local string Event;

    Event = EventType;
    // End:0x2F
    if(Arg1 != "")
    {
        Event = (Event $ Chr(9)) $ Arg1;
    }
    // End:0x53
    if(Arg2 != "")
    {
        Event = (Event $ Chr(9)) $ Arg2;
    }
    // End:0x77
    if(Arg3 != "")
    {
        Event = (Event $ Chr(9)) $ Arg3;
    }
    // End:0x9B
    if(Arg4 != "")
    {
        Event = (Event $ Chr(9)) $ Arg4;
    }
    LogEventString(((GetTimeStamp()) $ Chr(9)) $ Event);
    return;
}

function LogPings()
{
    local PlayerReplicationInfo PRI;

    // End:0x69
    foreach AllActors(Class'Engine.PlayerReplicationInfo', PRI)
    {
        LogEventString(((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Ping") $ Chr(9)) $ string(PRI.PlayerID)) $ Chr(9)) $ string(PRI.Ping));        
    }    
    return;
}

function LogGameStart()
{
    LogEventString(((GetTimeStamp()) $ Chr(9)) $ "game_start");
    return;
}

function LogGameEnd(string Reason)
{
    LogEventString(((((GetTimeStamp()) $ Chr(9)) $ "game_end") $ Chr(9)) $ Reason);
    return;
}

defaultproperties
{
    LocalStandard="ngLog"
    WorldStandard="ngLog"
    LogVersion="1.2"
    LogInfoURL="http://www.netgamesusa.com/ngLog/"
    GameName="Unreal"
    GameCreator="Epic MegaGames, Inc."
    GameCreatorURL="http://www.epicgames.com/"
    DecoderRingURL="http://unreal.epicgames.com/Unreal_Log_Decoder_Ring.html"
    LocalBatcherURL="../NetGamesUSA.com/ngStats/ngStatsUT.exe"
    LocalStatsURL="../NetGamesUSA.com/ngStats/html/ngStats_Main.html"
    WorldBatcherURL="../NetGamesUSA.com/ngWorldStats/bin/ngWorldStats.exe"
    WorldBatcherParams="-d ../NetGamesUSA.com/ngWorldStats/logs -g UT"
    WorldStatsURL="http://www.netgamesusa.com"
    LocalLogDir="../Logs"
    WorldLogDir="../NetGamesUSA.com/ngWorldStats/logs"
}