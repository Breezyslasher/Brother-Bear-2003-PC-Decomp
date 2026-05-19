class StatLogFile extends StatLog
    native
    config
    notplaceable;

var bool bWatermark;
var int LogAr;
var string StatLogFile;
var string StatLogFinal;

// Export UStatLogFile::execOpenLog(FFrame&, void* const)
native final function OpenLog();

// Export UStatLogFile::execCloseLog(FFrame&, void* const)
native final function CloseLog();

// Export UStatLogFile::execWatermark(FFrame&, void* const)
native final function Watermark(string EventString);

// Export UStatLogFile::execGetChecksum(FFrame&, void* const)
native final function GetChecksum(out string Checksum);

// Export UStatLogFile::execFileFlush(FFrame&, void* const)
native final function FileFlush();

// Export UStatLogFile::execFileLog(FFrame&, void* const)
native final function FileLog(string EventString);

function StartLog()
{
    local string FileName, AbsoluteTime;

    SaveConfig();
    AbsoluteTime = GetShortAbsoluteTime();
    // End:0x92
    if(!bWorld)
    {
        FileName = (((((((LocalLogDir $ "/") $ GameName) $ ".") $ LocalStandard) $ ".") $ AbsoluteTime) $ ".") $ string(Level.Game.GetServerPort());
        StatLogFile = FileName $ ".tmp";
        StatLogFinal = FileName $ ".log";        
    }
    else
    {
        FileName = (((((((WorldLogDir $ "/") $ GameName) $ ".") $ WorldStandard) $ ".") $ AbsoluteTime) $ ".") $ string(Level.Game.GetServerPort());
        StatLogFile = FileName $ ".tmp";
        StatLogFinal = FileName $ ".log";
        bWatermark = true;
    }
    OpenLog();
    return;
}

function StopLog()
{
    FlushLog();
    CloseLog();
    return;
}

function FlushLog()
{
    FileFlush();
    return;
}

function LogEventString(string EventString)
{
    // End:0x14
    if(bWatermark)
    {
        Watermark(EventString);
    }
    FileLog(EventString);
    FlushLog();
    return;
}

function string GetLogFileName()
{
    return StatLogFinal;
    return;
}

function LogPlayerConnect(Pawn Player, optional string Checksum)
{
    // End:0x170
    if(bWorld)
    {
        // End:0x32
        if(Player.PlayerReplicationInfo.bIsABot)
        {
            Checksum = "IsABot";
        }
        // End:0xDF
        if(Player.__NFUN_303__('PlayerPawn'))
        {
            LogEventString(((((((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Connect") $ Chr(9)) $ Player.PlayerReplicationInfo.PlayerName) $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(PlayerPawn(Player).bAdmin)) $ Chr(9)) $ Checksum);            
        }
        else
        {
            LogEventString(((((((((((((GetTimeStamp()) $ Chr(9)) $ "player") $ Chr(9)) $ "Connect") $ Chr(9)) $ Player.PlayerReplicationInfo.PlayerName) $ Chr(9)) $ string(Player.PlayerReplicationInfo.PlayerID)) $ Chr(9)) $ string(false)) $ Chr(9)) $ Checksum);
        }
        LogPlayerInfo(Player);        
    }
    else
    {
        super.LogPlayerConnect(Player, Checksum);
    }
    return;
}

function LogGameEnd(string Reason)
{
    local string Checksum;

    // End:0x5B
    if(bWorld)
    {
        bWatermark = false;
        GetChecksum(Checksum);
        LogEventString((((((((GetTimeStamp()) $ Chr(9)) $ "game_end") $ Chr(9)) $ Reason) $ Chr(9)) $ Checksum) $ "");        
    }
    else
    {
        super.LogGameEnd(Reason);
    }
    return;
}

defaultproperties
{
    StatLogFile="../Logs/unreal.ngStats.Unknown.log"
}