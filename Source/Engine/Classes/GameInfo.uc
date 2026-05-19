class GameInfo extends Info
    native
    config
    notplaceable;

var int ItemGoals;
var int KillGoals;
var int SecretGoals;
var byte Difficulty;
var() config bool bNoMonsters;
var() globalconfig bool bMuteSpectators;
var() config bool bHumansOnly;
var() bool bRestartLevel;
var() bool bPauseable;
var() config bool bCoopWeaponMode;
var() config bool bClassicDeathMessages;
var globalconfig bool bLowGore;
var bool bCanChangeSkin;
var() bool bTeamGame;
var globalconfig bool bVeryLowGore;
var() globalconfig bool bNoCheating;
var() globalconfig bool bAllowFOV;
var() bool bDeathMatch;
var bool bGameEnded;
var bool bOverTime;
var localized bool bAlternateMode;
var bool bCanViewOthers;
var globalconfig bool bExternalBatcher;
var() globalconfig float AutoAim;
var() globalconfig float GameSpeed;
var float StartTime;
var() Class<PlayerPawn> DefaultPlayerClass;
var() Class<Weapon> DefaultWeapon;
var() globalconfig int MaxSpectators;
var int NumSpectators;
var() private globalconfig string AdminPassword;
var() private globalconfig string GamePassword;
var() Class<ScoreBoard> ScoreBoardType;
var() Class<Menu> GameMenuType;
var() string BotMenuType;
var() string RulesMenuType;
var() string SettingsMenuType;
var() string GameUMenuType;
var() string MultiplayerUMenuType;
var() string GameOptionsMenuType;
var() Class<HUD> HUDType;
var() Class<MapList> MapListType;
var() string MapPrefix;
var() string BeaconName;
var() string SpecialDamageString;
var localized string SwitchLevelMessage;
var int SentText;
var localized string DefaultPlayerName;
var localized string LeftMessage;
var localized string FailedSpawnMessage;
var localized string FailedPlaceMessage;
var localized string FailedTeamMessage;
var localized string NameChangedMessage;
var localized string EnteredMessage;
var localized string GameName;
var localized string MaxedOutMessage;
var localized string WrongPassword;
var localized string NeedPassword;
var localized string IPBanned;
var() globalconfig int MaxPlayers;
var int NumPlayers;
var int CurrentID;
var() globalconfig string IPPolicies[50];
var Class<LocalMessage> DeathMessageClass;
var Class<LocalMessage> DMMessageClass;
var Class<Mutator> MutatorClass;
var Mutator BaseMutator;
var Mutator DamageMutator;
var Mutator MessageMutator;
var Class<ZoneInfo> WaterZoneType;
var name DefaultPlayerState;
var() Class<GameReplicationInfo> GameReplicationInfoClass;
var GameReplicationInfo GameReplicationInfo;
var globalconfig string ServerLogName;
var StatLog LocalLog;
var StatLog WorldLog;
var globalconfig bool bLocalLog;
var globalconfig bool bWorldLog;
var globalconfig bool bBatchLocal;
var bool bLoggingGame;
var string LocalLogFileName;
var string WorldLogFileName;
var Class<StatLog> StatLogClass;
var globalconfig int DemoBuild;
var globalconfig int DemoHasTuts;
var string EnabledMutators;

function AdminLogin(PlayerPawn P, string Password)
{
    // End:0x0E
    if(AdminPassword == "")
    {
        return;
    }
    // End:0xB1
    if(Password == AdminPassword)
    {
        P.bAdmin = true;
        P.PlayerReplicationInfo.bAdmin = P.bAdmin;
        LogInternal("Administrator logged in.");
        BroadcastMessage(P.PlayerReplicationInfo.PlayerName @ "became a server administrator.");
    }
    return;
}

function AdminLogout(PlayerPawn P)
{
    local float OldScore;

    // End:0x12D
    if(P.bAdmin)
    {
        P.bAdmin = false;
        P.PlayerReplicationInfo.bAdmin = P.bAdmin;
        // End:0x77
        if(P.ReducedDamageType == 'All')
        {
            P.ReducedDamageType = 'None';
        }
        P.StartWalk();
        OldScore = P.PlayerReplicationInfo.Score;
        P.Suicide();
        P.PlayerReplicationInfo.Score = OldScore;
        LogInternal("Administrator logged out.");
        BroadcastMessage(P.PlayerReplicationInfo.PlayerName @ "gave up administrator abilities.");
    }
    return;
}

function PreBeginPlay()
{
    StartTime = 0.0000000;
    SetGameSpeed(GameSpeed);
    Level.bNoCheating = bNoCheating;
    Level.bAllowFOV = bAllowFOV;
    return;
}

function PostBeginPlay()
{
    local ZoneInfo W;

    // End:0x19
    if(bAlternateMode)
    {
        bLowGore = true;
        bVeryLowGore = true;
    }
    // End:0x2A
    if(bVeryLowGore)
    {
        bLowGore = true;
    }
    // End:0x11D
    if(WaterZoneType != none)
    {
        // End:0x11C
        foreach AllActors(Class'Engine.ZoneInfo', W)
        {
            // End:0x11B
            if(W.bWaterZone)
            {
                // End:0x88
                if(W.EntryActor == none)
                {
                    W.EntryActor = WaterZoneType.default.EntryActor;
                }
                // End:0xB9
                if(W.ExitActor == none)
                {
                    W.ExitActor = WaterZoneType.default.ExitActor;
                }
                // End:0xEA
                if(W.EntrySound == none)
                {
                    W.EntrySound = WaterZoneType.default.EntrySound;
                }
                // End:0x11B
                if(W.ExitSound == none)
                {
                    W.ExitSound = WaterZoneType.default.ExitSound;
                }
            }            
        }        
    }
    InitLogging();
    super(Actor).PostBeginPlay();
    return;
}

function InitLogging()
{
    local Mutator M;

    // End:0xEF
    if(bLocalLog && bLoggingGame)
    {
        LogInternal("Initiating local logging...");
        LocalLog = __NFUN_278__(StatLogClass);
        LocalLog.bWorld = false;
        LocalLog.StartLog();
        LocalLog.LogStandardInfo();
        LocalLog.LogServerInfo();
        LocalLog.LogMapParameters();
        M = BaseMutator;
        J0x99:

        // End:0xCF [Loop If]
        if(M != none)
        {
            LocalLog.LogMutator(M);
            M = M.NextMutator;
            // [Loop Continue]
            goto J0x99;
        }
        LogGameParameters(LocalLog);
        LocalLogFileName = LocalLog.GetLogFileName();
    }
    // End:0x121
    if((bool(Level.NetMode) != bool(NM_DedicatedServer)) && bool(Level.NetMode) != bool(NM_ListenServer))
    {
        return;
    }
    // End:0x220
    if(bWorldLog && bLoggingGame)
    {
        LogInternal("Initiating world logging...");
        WorldLog = __NFUN_278__(StatLogClass);
        WorldLog.bWorld = true;
        WorldLog.StartLog();
        WorldLog.LogStandardInfo();
        WorldLog.LogServerInfo();
        WorldLog.LogMapParameters();
        WorldLog.InitialCheck(self);
        M = BaseMutator;
        J0x1CA:

        // End:0x200 [Loop If]
        if(M != none)
        {
            WorldLog.LogMutator(M);
            M = M.NextMutator;
            // [Loop Continue]
            goto J0x1CA;
        }
        LogGameParameters(WorldLog);
        WorldLogFileName = WorldLog.GetLogFileName();
    }
    return;
}

function Timer()
{
    SentText = 0;
    return;
}

event GameEnding()
{
    // End:0x48
    if(LocalLog != none)
    {
        LocalLog.LogGameEnd("serverquit");
        LocalLog.StopLog();
        LocalLog.Destroy();
        LocalLog = none;
    }
    // End:0x90
    if(WorldLog != none)
    {
        WorldLog.LogGameEnd("serverquit");
        WorldLog.StopLog();
        WorldLog.Destroy();
        WorldLog = none;
    }
    return;
}

function InitGameReplicationInfo()
{
    // End:0x60
    if(GameReplicationInfo != none)
    {
        GameReplicationInfo.bTeamGame = bTeamGame;
        GameReplicationInfo.GameName = GameName;
        GameReplicationInfo.GameClass = string(Class);
        GameReplicationInfo.bClassicDeathMessages = bClassicDeathMessages;
    }
    return;
}

// Export UGameInfo::execGetNetworkNumber(FFrame&, void* const)
native function string GetNetworkNumber();

function string GetInfo()
{
    local string ResultSet;

    // End:0x3A
    if((WorldLog != none) && !WorldLog.bWorldBatcherError)
    {
        ResultSet = "\\worldlog\\true";        
    }
    else
    {
        ResultSet = "\\worldlog\\false";
    }
    // End:0x80
    if(WorldLog != none)
    {
        ResultSet = ResultSet $ "\\wantworldlog\\true";        
    }
    else
    {
        ResultSet = ResultSet $ "\\wantworldlog\\false";
    }
    return ResultSet;
    return;
}

function string GetRules()
{
    local string ResultSet;
    local Mutator M;
    local string NextMutator, NextDesc;
    local int Num, I;

    ResultSet = "";
    // End:0x16B
    if(EnabledMutators == "")
    {
        M = BaseMutator.NextMutator;
        J0x28:

        // End:0x13F [Loop If]
        if(M != none)
        {
            Num = 0;
            NextMutator = "";
            GetNextIntDesc("Engine.Mutator", 0, NextMutator, NextDesc);
            J0x63:

            // End:0x128 [Loop If]
            if((NextMutator != "") && Num < 50)
            {
                // End:0xF9
                if(NextMutator ~= string(M.Class))
                {
                    I = InStr(NextDesc, ",");
                    // End:0xC7
                    if(I != -1)
                    {
                        NextDesc = Left(NextDesc, I);
                    }
                    // End:0xE4
                    if(EnabledMutators != "")
                    {
                        EnabledMutators = EnabledMutators $ ", ";
                    }
                    EnabledMutators = EnabledMutators $ NextDesc;
                    // [Explicit Break]
                    goto J0x128;
                }
                Num++;
                GetNextIntDesc("Engine.Mutator", Num, NextMutator, NextDesc);
                // [Loop Continue]
                goto J0x63;
            }
            J0x128:

            M = M.NextMutator;
            // [Loop Continue]
            goto J0x28;
        }
        // End:0x16B
        if(EnabledMutators != "")
        {
            ResultSet = (ResultSet $ "\\mutators\\") $ EnabledMutators;
        }
    }
    ResultSet = (((ResultSet $ "\\listenserver\\") $ string(bool(Level.NetMode) == bool(NM_ListenServer))) $ "\\password\\") $ string(GamePassword != "");
    return ResultSet;
    return;
}

function int GetServerPort()
{
    local string S;
    local int I;

    S = Level.GetAddressURL();
    I = InStr(S, ":");
    assert(I >= 0);
    return int(Mid(S, I + 1));
    return;
}

function bool SetPause(bool bPause, PlayerPawn P)
{
    // End:0x7E
    if((bPauseable || P.bAdmin) || bool(Level.NetMode) == bool(NM_Standalone))
    {
        // End:0x68
        if(bPause)
        {
            Level.Pauser = P.PlayerReplicationInfo.PlayerName;            
        }
        else
        {
            Level.Pauser = "";
        }
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function LogGameParameters(StatLog StatLog)
{
    // End:0x0D
    if(StatLog == none)
    {
        return;
    }
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "GameName") $ Chr(9)) $ GameName);
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "GameClass") $ Chr(9)) $ string(Class));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "GameVersion") $ Chr(9)) $ Level.EngineVersion);
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "MinNetVersion") $ Chr(9)) $ Level.MinNetVersion);
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "NoMonsters") $ Chr(9)) $ string(bNoMonsters));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "MuteSpectators") $ Chr(9)) $ string(bMuteSpectators));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "HumansOnly") $ Chr(9)) $ string(bHumansOnly));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "WeaponsStay") $ Chr(9)) $ string(bCoopWeaponMode));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "ClassicDeathmessages") $ Chr(9)) $ string(bClassicDeathMessages));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "LowGore") $ Chr(9)) $ string(bLowGore));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "VeryLowGore") $ Chr(9)) $ string(bVeryLowGore));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "TeamGame") $ Chr(9)) $ string(bTeamGame));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "GameSpeed") $ Chr(9)) $ string(bool(GameSpeed * byte(100))));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "MaxSpectators") $ Chr(9)) $ string(MaxSpectators));
    StatLog.LogEventString((((((StatLog.GetTimeStamp() $ Chr(9)) $ "game") $ Chr(9)) $ "MaxPlayers") $ Chr(9)) $ string(MaxPlayers));
    return;
}

function SetGameSpeed(float T)
{
    GameSpeed = FMax(T, 0.1000000);
    Level.TimeDilation = GameSpeed;
    SetTimer(Level.TimeDilation, true);
    return;
}

static function ResetGame()
{
    return;
}

event DetailChange()
{
    local Actor A;
    local ZoneInfo Z;
    local SkyZoneInfo S;

    // End:0x6B
    if(!Level.bHighDetailMode)
    {
        // End:0x6A
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0x69
            if(A.bHighDetail && !A.bGameRelevant)
            {
                A.Role = ROLE_Authority;
                A.Destroy();
            }            
        }        
    }
    // End:0xB4
    if(__NFUN_329__())
    {
        // End:0xB3
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0xB2
            if(!A.bRelevantInSoftwareRenderer)
            {
                A.Role = ROLE_Authority;
                A.Destroy();
            }            
        }        
    }
    // End:0xD4
    foreach AllActors(Class'Engine.ZoneInfo', Z)
    {
        Z.LinkToSkybox();        
    }    
    return;
}

function bool IsRelevant(Actor Other)
{
    local byte bSuperRelevant;

    // End:0x19
    if(BaseMutator.AlwaysKeep(Other))
    {
        return true;
    }
    // End:0x46
    if(BaseMutator.IsRelevant(Other, bSuperRelevant))
    {
        // End:0x43
        if(bool(bSuperRelevant) == 1)
        {
            return true;
        }        
    }
    else
    {
        return false;
    }
    // End:0x180
    if((((((((bool(Difficulty) == 0) && !Other.bDifficulty0) || (bool(Difficulty) == 1) && !Other.bDifficulty1) || (bool(Difficulty) == 2) && !Other.bDifficulty2) || (bool(Difficulty) == 3) && !Other.bDifficulty3) || !Other.bSinglePlayer && bool(Level.NetMode) == bool(NM_Standalone)) || !Other.bNet && (bool(Level.NetMode) == bool(NM_DedicatedServer)) || bool(Level.NetMode) == bool(NM_ListenServer)) || !Other.bNetSpecial && bool(Level.NetMode) == bool(NM_Client))
    {
        return false;
    }
    // End:0x1B8
    if((bNoMonsters && Pawn(Other) != none) && !Pawn(Other).bIsPlayer)
    {
        return false;
    }
    // End:0x1CF
    if(FRand() > Other.OddsOfAppearing)
    {
        return false;
    }
    // End:0x1E8
    if(Other.bIsSecretGoal)
    {
        SecretGoals++;
    }
    // End:0x201
    if(Other.bIsItemGoal)
    {
        ItemGoals++;
    }
    // End:0x21A
    if(Other.bIsKillGoal)
    {
        KillGoals++;
    }
    return true;
    return;
}

function bool GrabOption(out string Options, out string Result)
{
    // End:0x8A
    if(Left(Options, 1) == "?")
    {
        Result = Mid(Options, 1);
        // End:0x45
        if(InStr(Result, "?") >= 0)
        {
            Result = Left(Result, InStr(Result, "?"));
        }
        Options = Mid(Options, 1);
        // End:0x7D
        if(InStr(Options, "?") >= 0)
        {
            Options = Mid(Options, InStr(Options, "?"));            
        }
        else
        {
            Options = "";
        }
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function GetKeyValue(string Pair, out string Key, out string Value)
{
    // End:0x44
    if(InStr(Pair, "=") >= 0)
    {
        Key = Left(Pair, InStr(Pair, "="));
        Value = Mid(Pair, InStr(Pair, "=") + 1);        
    }
    else
    {
        Key = Pair;
        Value = "";
    }
    return;
}

function bool HasOption(string Options, string InKey)
{
    local string Pair, Key, Value;

    J0x00:
    // End:0x3C [Loop If]
    if(GrabOption(Options, Pair))
    {
        GetKeyValue(Pair, Key, Value);
        // End:0x39
        if(Key ~= InKey)
        {
            return true;
        }
        // [Loop Continue]
        goto J0x00;
    }
    return false;
    return;
}

function string ParseOption(string Options, string InKey)
{
    local string Pair, Key, Value;

    J0x00:
    // End:0x40 [Loop If]
    if(GrabOption(Options, Pair))
    {
        GetKeyValue(Pair, Key, Value);
        // End:0x3D
        if(Key ~= InKey)
        {
            return Value;
        }
        // [Loop Continue]
        goto J0x00;
    }
    return "";
    return;
}

event InitGame(string Options, out string Error)
{
    local string InOpt, LeftOpt;
    local int Pos;
    local Class<Mutator> MClass;

    LogInternal("InitGame:" @ Options);
    MaxPlayers = Min(32, GetIntOption(Options, "MaxPlayers", MaxPlayers));
    InOpt = ParseOption(Options, "Difficulty");
    // End:0x70
    if(InOpt != "")
    {
        Difficulty = bool(int(InOpt));
    }
    InOpt = ParseOption(Options, "AdminPassword");
    // End:0xA7
    if(InOpt != "")
    {
        AdminPassword = InOpt;
    }
    InOpt = ParseOption(Options, "GameSpeed");
    // End:0xEF
    if(InOpt != "")
    {
        LogInternal("GameSpeed" @ InOpt);
        SetGameSpeed(float(InOpt));
    }
    BaseMutator = __NFUN_278__(MutatorClass);
    LogInternal("Base Mutator is " $ string(BaseMutator));
    InOpt = ParseOption(Options, "Mutator");
    // End:0x20B
    if(InOpt != "")
    {
        LogInternal("Mutators" @ InOpt);
        J0x152:

        // End:0x20B [Loop If]
        if(InOpt != "")
        {
            Pos = InStr(InOpt, ",");
            // End:0x1AC
            if(Pos > 0)
            {
                LeftOpt = Left(InOpt, Pos);
                InOpt = Right(InOpt, (Len(InOpt) - Pos) - 1);                
            }
            else
            {
                LeftOpt = InOpt;
                InOpt = "";
            }
            LogInternal("Add mutator " $ LeftOpt);
            MClass = Class<Mutator>(DynamicLoadObject(LeftOpt, Class'Core.Class'));
            BaseMutator.AddMutator(__NFUN_278__(MClass));
            // [Loop Continue]
            goto J0x152;
        }
    }
    InOpt = ParseOption(Options, "GamePassword");
    // End:0x258
    if(InOpt != "")
    {
        GamePassword = InOpt;
        LogInternal("GamePassword" @ InOpt);
    }
    InOpt = ParseOption(Options, "LocalLog");
    // End:0x28B
    if(InOpt ~= "true")
    {
        bLocalLog = true;
    }
    InOpt = ParseOption(Options, "WorldLog");
    // End:0x2BE
    if(InOpt ~= "true")
    {
        bWorldLog = true;
    }
    return;
}

event string GetBeaconText()
{
    return (((((((Level.ComputerName $ " ") $ Left(Level.Title, 24)) $ " ") $ BeaconName) $ " ") $ string(NumPlayers)) $ "/") $ string(MaxPlayers);
    return;
}

function ProcessServerTravel(string URL, bool bItems)
{
    local PlayerPawn P, LocalPlayer;

    // End:0x47
    if(LocalLog != none)
    {
        LocalLog.LogGameEnd("mapchange");
        LocalLog.StopLog();
        LocalLog.Destroy();
        LocalLog = none;
    }
    // End:0x8E
    if(WorldLog != none)
    {
        WorldLog.LogGameEnd("mapchange");
        WorldLog.StopLog();
        WorldLog.Destroy();
        WorldLog = none;
    }
    LogInternal("ProcessServerTravel:" @ URL);
    // End:0x110
    foreach AllActors(Class'Engine.PlayerPawn', P)
    {
        // End:0xF5
        if(NetConnection(P.Player) != none)
        {
            P.ClientTravel(URL, 2, bItems);
            // End:0x10F
            continue;
        }
        LocalPlayer = P;
        P.PreClientTravel();        
    }    
    // End:0x1F9
    if((bool(Level.NetMode) == bool(NM_ListenServer)) && LocalPlayer != none)
    {
        Level.NextURL = (((((((((Level.NextURL $ "?Skin=") $ LocalPlayer.GetDefaultURL("Skin")) $ "?Face=") $ LocalPlayer.GetDefaultURL("Face")) $ "?Team=") $ LocalPlayer.GetDefaultURL("Team")) $ "?Name=") $ LocalPlayer.GetDefaultURL("Name")) $ "?Class=") $ LocalPlayer.GetDefaultURL("Class");
    }
    // End:0x23D
    if((bool(Level.NetMode) != bool(NM_DedicatedServer)) && bool(Level.NetMode) != bool(NM_ListenServer))
    {
        Level.NextSwitchCountdown = 0.0000000;
    }
    return;
}

function bool AtCapacity(string Options)
{
    return (MaxPlayers > 0) && NumPlayers >= MaxPlayers;
    return;
}

event PreLogin(string Options, string Address, out string Error, out string FailCode)
{
    local string InPassword;

    Error = "";
    InPassword = ParseOption(Options, "Password");
    // End:0x58
    if((bool(Level.NetMode) != bool(NM_Standalone)) && AtCapacity(Options))
    {
        Error = MaxedOutMessage;        
    }
    else
    {
        // End:0xDE
        if(((GamePassword != "") && Caps(InPassword) != Caps(GamePassword)) && (AdminPassword == "") || Caps(InPassword) != Caps(AdminPassword))
        {
            // End:0xC4
            if(InPassword == "")
            {
                Error = NeedPassword;
                FailCode = "NEEDPW";                
            }
            else
            {
                Error = WrongPassword;
                FailCode = "WRONGPW";
            }
        }
    }
    // End:0xF9
    if(!CheckIPPolicy(Address))
    {
        Error = IPBanned;
    }
    return;
}

function bool CheckIPPolicy(string Address)
{
    local int I, J, LastMatchingPolicy;
    local string Policy, Mask;
    local bool bAcceptAddress, bAcceptPolicy;

    J = InStr(Address, ":");
    // End:0x31
    if(J != -1)
    {
        Address = Left(Address, J);
    }
    bAcceptAddress = true;
    I = 0;
    J0x40:

    // End:0x17E [Loop If]
    if((I < 50) && IPPolicies[I] != "")
    {
        J = InStr(IPPolicies[I], ",");
        // End:0x88
        if(J == -1)
        {
            // [Explicit Continue]
            goto J0x174;
        }
        Policy = Left(IPPolicies[I], J);
        Mask = Mid(IPPolicies[I], J + 1);
        // End:0xD8
        if(Policy ~= "ACCEPT")
        {
            bAcceptPolicy = true;            
        }
        else
        {
            // End:0xF3
            if(Policy ~= "DENY")
            {
                bAcceptPolicy = false;                
            }
            else
            {
                // [Explicit Continue]
                goto J0x174;
            }
        }
        J = InStr(Mask, "*");
        // End:0x14D
        if(J != -1)
        {
            // End:0x14A
            if(Left(Mask, J) == Left(Address, J))
            {
                bAcceptAddress = bAcceptPolicy;
                LastMatchingPolicy = I;
            }
            // [Explicit Continue]
            goto J0x174;
        }
        // End:0x174
        if(Mask == Address)
        {
            bAcceptAddress = bAcceptPolicy;
            LastMatchingPolicy = I;
        }
        J0x174:

        I++;
        // [Loop Continue]
        goto J0x40;
    }
    // End:0x1CB
    if(!bAcceptAddress)
    {
        LogInternal((("Denied connection for " $ Address) $ " with IP policy ") $ IPPolicies[LastMatchingPolicy]);
    }
    return bAcceptAddress;
    return;
}

function int GetIntOption(string Options, string ParseString, int CurrentValue)
{
    local string InOpt;

    InOpt = ParseOption(Options, ParseString);
    // End:0x37
    if(InOpt != "")
    {
        LogInternal(ParseString @ InOpt);
        return int(InOpt);
    }
    return CurrentValue;
    return;
}

event PlayerPawn Login(string Portal, string Options, out string Error, Class<PlayerPawn> SpawnClass)
{
    local NavigationPoint StartSpot;
    local PlayerPawn NewPlayer, TestPlayer;
    local Pawn PawnLink;
    local string InName, InPassword, InSkin, InFace, InChecksum;

    local byte InTeam;

    // End:0x95
    if(bool(Level.NetMode) != bool(NM_Standalone))
    {
        // End:0x6C
        if(ClassIsChildOf(SpawnClass, Class'Engine.Spectator'))
        {
            // End:0x69
            if((NumSpectators >= MaxSpectators) && (bool(Level.NetMode) != bool(NM_ListenServer)) || NumPlayers > 0)
            {
                Error = MaxedOutMessage;
                return none;
            }            
        }
        else
        {
            // End:0x95
            if((MaxPlayers > 0) && NumPlayers >= MaxPlayers)
            {
                Error = MaxedOutMessage;
                return none;
            }
        }
    }
    BaseMutator.ModifyLogin(SpawnClass, Portal, Options);
    InName = Left(ParseOption(Options, "Name"), 20);
    InTeam = bool(GetIntOption(Options, "Team", 255));
    InPassword = ParseOption(Options, "Password");
    InSkin = ParseOption(Options, "Skin");
    InFace = ParseOption(Options, "Face");
    InChecksum = ParseOption(Options, "Checksum");
    LogInternal("Login:" @ InName);
    // End:0x17C
    if(InPassword != "")
    {
        LogInternal("Password" @ InPassword);
    }
    StartSpot = FindPlayerStart(none, InTeam, Portal);
    // End:0x1AB
    if(StartSpot == none)
    {
        Error = FailedPlaceMessage;
        return none;
    }
    PawnLink = Level.PawnList;
    J0x1BF:

    // End:0x2DE [Loop If]
    if(PawnLink != none)
    {
        TestPlayer = PlayerPawn(PawnLink);
        // End:0x2C7
        if((((((TestPlayer != none) && TestPlayer.Player == none) && TestPlayer.PlayerReplicationInfo != none) && TestPlayer.bIsPlayer) && TestPlayer.PlayerReplicationInfo.PlayerName != Class'Engine.PlayerReplicationInfo'.default.PlayerName) && TestPlayer.bIsMainPlayer)
        {
            // End:0x2C7
            if((bool(Level.NetMode) == bool(NM_Standalone)) || (TestPlayer.PlayerReplicationInfo.PlayerName ~= InName) && TestPlayer.Password ~= InPassword)
            {
                NewPlayer = TestPlayer;
                // [Explicit Break]
                goto J0x2DE;
            }
        }
        PawnLink = PawnLink.nextPawn;
        // [Loop Continue]
        goto J0x1BF;
    }
    J0x2DE:

    // End:0x38F
    if(NewPlayer == none)
    {
        // End:0x33B
        if(((bHumansOnly || Level.bHumansOnly) && !SpawnClass.default.bIsHuman) && !ClassIsChildOf(SpawnClass, Class'Engine.Spectator'))
        {
            SpawnClass = DefaultPlayerClass;
        }
        NewPlayer = __NFUN_278__(SpawnClass,,, StartSpot.Location, StartSpot.Rotation);
        // End:0x38F
        if(NewPlayer != none)
        {
            NewPlayer.ViewRotation = StartSpot.Rotation;
        }
    }
    // End:0x3CC
    if(NewPlayer == none)
    {
        LogInternal("Couldn't spawn player at " $ string(StartSpot));
        Error = FailedSpawnMessage;
        return none;
    }
    NewPlayer.SetMultiSkin(NewPlayer, InSkin, InFace, InTeam);
    NewPlayer.PlayerReplicationInfo.PlayerID = CurrentID++;
    NewPlayer.ClientSetRotation(NewPlayer.Rotation);
    // End:0x442
    if(InName == "")
    {
        InName = DefaultPlayerName;
    }
    // End:0x48D
    if((bool(Level.NetMode) != bool(NM_Standalone)) || NewPlayer.PlayerReplicationInfo.PlayerName == DefaultPlayerName)
    {
        ChangeName(NewPlayer, InName, false);
    }
    // End:0x4B0
    if(!ChangeTeam(NewPlayer, bool(InTeam)))
    {
        Error = FailedTeamMessage;
        return none;
    }
    // End:0x4E4
    if(NewPlayer.__NFUN_303__('Spectator') && bool(Level.NetMode) == bool(NM_DedicatedServer))
    {
        NumSpectators++;
    }
    NewPlayer.Password = InPassword;
    NewPlayer.bAdmin = (AdminPassword != "") && Caps(InPassword) == Caps(AdminPassword);
    NewPlayer.PlayerReplicationInfo.bAdmin = NewPlayer.bAdmin;
    // End:0x57C
    if(NewPlayer.bAdmin)
    {
        LogInternal("Administrator logged in!");
    }
    // End:0x59B
    if(GameReplicationInfo != none)
    {
        NewPlayer.GameReplicationInfo = GameReplicationInfo;
    }
    // End:0x5F0
    if((bool(Level.NetMode) == bool(NM_DedicatedServer)) || bool(Level.NetMode) == bool(NM_ListenServer))
    {
        BroadcastMessage(NewPlayer.PlayerReplicationInfo.PlayerName $ EnteredMessage, false);
    }
    StartSpot.PlayTeleportEffect(NewPlayer, true);
    // End:0x624
    if(LocalLog != none)
    {
        LocalLog.LogPlayerConnect(NewPlayer);
    }
    // End:0x648
    if(WorldLog != none)
    {
        WorldLog.LogPlayerConnect(NewPlayer, InChecksum);
    }
    NewPlayer.ReceivedSecretChecksum = !InChecksum ~= "NoChecksum";
    // End:0x68A
    if(!NewPlayer.__NFUN_303__('Spectator'))
    {
        NumPlayers++;
    }
    return NewPlayer;
    return;
}

event PostLogin(PlayerPawn NewPlayer)
{
    local Pawn P;
    local string Song;

    // End:0x28
    if(!Level.bDisableDefaultSong)
    {
        Song = Level.Song;
    }
    // End:0x1EF
    if(bool(Level.NetMode) != bool(NM_Standalone))
    {
        P = Level.PawnList;
        J0x53:

        // End:0x1EF [Loop If]
        if(P != none)
        {
            // End:0x1D8
            if(P.bIsPlayer && P != NewPlayer)
            {
                // End:0xE7
                if(P.bIsMultiSkinned)
                {
                    NewPlayer.ClientReplicateSkins(P.MultiSkins[0], P.MultiSkins[1], P.MultiSkins[2], P.MultiSkins[3]);                    
                }
                else
                {
                    NewPlayer.ClientReplicateSkins(P.Skin);
                }
                // End:0x1D8
                if(((P.PlayerReplicationInfo != none) && P.PlayerReplicationInfo.bWaitingPlayer) && P.__NFUN_303__('PlayerPawn'))
                {
                    // End:0x1B6
                    if(NewPlayer.bIsMultiSkinned)
                    {
                        PlayerPawn(P).ClientReplicateSkins(NewPlayer.MultiSkins[0], NewPlayer.MultiSkins[1], NewPlayer.MultiSkins[2], NewPlayer.MultiSkins[3]);                        
                    }
                    else
                    {
                        PlayerPawn(P).ClientReplicateSkins(NewPlayer.Skin);
                    }
                }
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x53;
        }
    }
    return;
}

function bool AddBot()
{
    return;
}

function bool ForceAddBot()
{
    return;
}

function Logout(Pawn Exiting)
{
    local bool bMessage;

    bMessage = true;
    // End:0x60
    if(Exiting.__NFUN_303__('PlayerPawn'))
    {
        // End:0x59
        if(Exiting.__NFUN_303__('Spectator'))
        {
            bMessage = false;
            // End:0x56
            if(bool(Level.NetMode) == bool(NM_DedicatedServer))
            {
                NumSpectators--;
            }            
        }
        else
        {
            NumPlayers--;
        }
    }
    // End:0xC0
    if(bMessage && (bool(Level.NetMode) == bool(NM_DedicatedServer)) || bool(Level.NetMode) == bool(NM_ListenServer))
    {
        BroadcastMessage(Exiting.PlayerReplicationInfo.PlayerName $ LeftMessage, false);
    }
    // End:0xDF
    if(LocalLog != none)
    {
        LocalLog.LogPlayerDisconnect(Exiting);
    }
    // End:0xFE
    if(WorldLog != none)
    {
        WorldLog.LogPlayerDisconnect(Exiting);
    }
    return;
}

event AcceptInventory(Pawn PlayerPawn)
{
    local Inventory Inv;

    AddDefaultInventory(PlayerPawn);
    LogInternal(("All inventory from" @ PlayerPawn.PlayerReplicationInfo.PlayerName) @ "is accepted");
    return;
}

function AddDefaultInventory(Pawn PlayerPawn)
{
    local Weapon NewWeapon;
    local Class<Weapon> WeapClass;

    PlayerPawn.JumpZ *= (PlayerJumpZScaling());
    // End:0x2C
    if(PlayerPawn.__NFUN_303__('Spectator'))
    {
        return;
    }
    WeapClass = BaseMutator.MutatedDefaultWeapon();
    // End:0x113
    if((WeapClass != none) && PlayerPawn.FindInventoryType(WeapClass) == none)
    {
        NewWeapon = __NFUN_278__(WeapClass,,, PlayerPawn.Location);
        // End:0x113
        if(NewWeapon != none)
        {
            NewWeapon.Instigator = PlayerPawn;
            NewWeapon.BecomeItem();
            PlayerPawn.AddInventory(NewWeapon);
            NewWeapon.BringUp();
            NewWeapon.GiveAmmo(PlayerPawn);
            NewWeapon.SetSwitchPriority(PlayerPawn);
            NewWeapon.WeaponSet(PlayerPawn);
        }
    }
    BaseMutator.ModifyPlayer(PlayerPawn);
    return;
}

function NavigationPoint FindPlayerStart(Pawn Player, optional byte InTeam, optional string incomingName)
{
    local PlayerStart Dest;
    local Teleporter Tel;

    // End:0x3E
    if(incomingName != "")
    {
        // End:0x3D
        foreach AllActors(Class'Engine.Teleporter', Tel)
        {
            // End:0x3C
            if(string(Tel.Tag) ~= incomingName)
            {                
                return Tel;
            }            
        }        
    }
    // End:0x7C
    foreach AllActors(Class'Engine.PlayerStart', Dest)
    {
        // End:0x7B
        if(Dest.bSinglePlayerStart && Dest.bEnabled)
        {            
            return Dest;
        }        
    }    
    LogInternal("WARNING: All single player starts were disabled - picking one anyway!");
    // End:0xF0
    foreach AllActors(Class'Engine.PlayerStart', Dest)
    {
        // End:0xEF
        if(Dest.bSinglePlayerStart)
        {            
            return Dest;
        }        
    }    
    LogInternal("No single player start found");
    return none;
    return;
}

function bool RestartPlayer(Pawn aPlayer)
{
    local NavigationPoint StartSpot;
    local bool foundStart;

    // End:0x3D
    if((bRestartLevel && bool(Level.NetMode) != bool(NM_DedicatedServer)) && bool(Level.NetMode) != bool(NM_ListenServer))
    {
        return true;
    }
    StartSpot = FindPlayerStart(aPlayer, bool(255));
    // End:0x7C
    if(StartSpot == none)
    {
        LogInternal(" Player start not found!!!");
        return false;
    }
    foundStart = aPlayer.SetLocation(StartSpot.Location);
    // End:0x1DA
    if(foundStart)
    {
        StartSpot.PlayTeleportEffect(aPlayer, true);
        aPlayer.SetRotation(StartSpot.Rotation);
        aPlayer.ViewRotation = aPlayer.Rotation;
        aPlayer.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        aPlayer.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        aPlayer.Health = aPlayer.default.Health;
        aPlayer.SetCollision(true, true, true);
        aPlayer.ClientSetLocation(StartSpot.Location, StartSpot.Rotation);
        aPlayer.bHidden = false;
        aPlayer.DamageScaling = aPlayer.default.DamageScaling;
        aPlayer.SoundDampening = aPlayer.default.SoundDampening;
        AddDefaultInventory(aPlayer);        
    }
    else
    {
        LogInternal(string(StartSpot) $ " Player start not useable!!!");
    }
    return foundStart;
    return;
}

function StartPlayer(PlayerPawn Other)
{
    // End:0x59
    if(((bool(Level.NetMode) == bool(NM_DedicatedServer)) || bool(Level.NetMode) == bool(NM_ListenServer)) || !bRestartLevel)
    {
        Other.GotoState(Other.PlayerReStartState);        
    }
    else
    {
        Other.ClientTravel("?restart", 2, false);
    }
    return;
}

function Killed(Pawn Killer, Pawn Other, name DamageType)
{
    local string Message, KillerWeapon, OtherWeapon;
    local bool bSpecialDamage;

    // End:0x5A7
    if(Other.bIsPlayer)
    {
        // End:0xAF
        if((Killer != none) && !Killer.bIsPlayer)
        {
            Message = Killer.KillMessage(DamageType, Other);
            BroadcastMessage(Message, false, 'DeathMessage');
            // End:0x88
            if(LocalLog != none)
            {
                LocalLog.LogSuicide(Other, DamageType, none);
            }
            // End:0xAD
            if(WorldLog != none)
            {
                WorldLog.LogSuicide(Other, DamageType, none);
            }
            return;
        }
        // End:0x130
        if((DamageType == 'SpecialDamage') && SpecialDamageString != "")
        {
            BroadcastMessage(ParseKillMessage(Killer.PlayerReplicationInfo.PlayerName, Other.PlayerReplicationInfo.PlayerName, Killer.Weapon.ItemName, SpecialDamageString), false, 'DeathMessage');
            bSpecialDamage = true;
        }
        Other.PlayerReplicationInfo.Deaths += byte(1);
        // End:0x35A
        if((Killer == Other) || Killer == none)
        {
            // End:0x1CB
            if(DamageType == 'None')
            {
                // End:0x19F
                if(LocalLog != none)
                {
                    LocalLog.LogSuicide(Other, 'Unknown', Killer);
                }
                // End:0x1C8
                if(WorldLog != none)
                {
                    WorldLog.LogSuicide(Other, 'Unknown', Killer);
                }                
            }
            else
            {
                // End:0x1F4
                if(LocalLog != none)
                {
                    LocalLog.LogSuicide(Other, DamageType, Killer);
                }
                // End:0x21D
                if(WorldLog != none)
                {
                    WorldLog.LogSuicide(Other, DamageType, Killer);
                }
            }
            // End:0x357
            if(!bSpecialDamage)
            {
                // End:0x256
                if(DamageType == 'Fell')
                {
                    BroadcastLocalizedMessage(DeathMessageClass, 2, Other.PlayerReplicationInfo, none);                    
                }
                else
                {
                    // End:0x284
                    if(DamageType == 'Eradicated')
                    {
                        BroadcastLocalizedMessage(DeathMessageClass, 3, Other.PlayerReplicationInfo, none);                        
                    }
                    else
                    {
                        // End:0x2B2
                        if(DamageType == 'Drowned')
                        {
                            BroadcastLocalizedMessage(DeathMessageClass, 4, Other.PlayerReplicationInfo, none);                            
                        }
                        else
                        {
                            // End:0x2E0
                            if(DamageType == 'Burned')
                            {
                                BroadcastLocalizedMessage(DeathMessageClass, 5, Other.PlayerReplicationInfo, none);                                
                            }
                            else
                            {
                                // End:0x30E
                                if(DamageType == 'Corroded')
                                {
                                    BroadcastLocalizedMessage(DeathMessageClass, 6, Other.PlayerReplicationInfo, none);                                    
                                }
                                else
                                {
                                    // End:0x33C
                                    if(DamageType == 'Mortared')
                                    {
                                        BroadcastLocalizedMessage(DeathMessageClass, 7, Other.PlayerReplicationInfo, none);                                        
                                    }
                                    else
                                    {
                                        BroadcastLocalizedMessage(DeathMessageClass, 1, Other.PlayerReplicationInfo, none);
                                    }
                                }
                            }
                        }
                    }
                }
            }            
        }
        else
        {
            // End:0x5A7
            if(Killer.bIsPlayer)
            {
                KillerWeapon = "None";
                // End:0x3A9
                if(Killer.Weapon != none)
                {
                    KillerWeapon = Killer.Weapon.ItemName;
                }
                OtherWeapon = "None";
                // End:0x3E6
                if(Other.Weapon != none)
                {
                    OtherWeapon = Other.Weapon.ItemName;
                }
                // End:0x4CC
                if(bool(Killer.PlayerReplicationInfo.Team) == bool(Other.PlayerReplicationInfo.Team))
                {
                    // End:0x472
                    if(LocalLog != none)
                    {
                        LocalLog.LogTeamKill(Killer.PlayerReplicationInfo.PlayerID, Other.PlayerReplicationInfo.PlayerID, KillerWeapon, OtherWeapon, DamageType);
                    }
                    // End:0x4C9
                    if(WorldLog != none)
                    {
                        WorldLog.LogTeamKill(Killer.PlayerReplicationInfo.PlayerID, Other.PlayerReplicationInfo.PlayerID, KillerWeapon, OtherWeapon, DamageType);
                    }                    
                }
                else
                {
                    // End:0x523
                    if(LocalLog != none)
                    {
                        LocalLog.LogKill(Killer.PlayerReplicationInfo.PlayerID, Other.PlayerReplicationInfo.PlayerID, KillerWeapon, OtherWeapon, DamageType);
                    }
                    // End:0x57A
                    if(WorldLog != none)
                    {
                        WorldLog.LogKill(Killer.PlayerReplicationInfo.PlayerID, Other.PlayerReplicationInfo.PlayerID, KillerWeapon, OtherWeapon, DamageType);
                    }
                }
                // End:0x5A7
                if(!bSpecialDamage && Other != none)
                {
                    BroadcastRegularDeathMessage(Killer, Other, DamageType);
                }
            }
        }
    }
    ScoreKill(Killer, Other);
    return;
}

function BroadcastRegularDeathMessage(Pawn Killer, Pawn Other, name DamageType)
{
    BroadcastLocalizedMessage(DeathMessageClass, 0, Killer.PlayerReplicationInfo, Other.PlayerReplicationInfo, Killer.Weapon.Class);
    return;
}

// Export UGameInfo::execParseKillMessage(FFrame&, void* const)
native static function string ParseKillMessage(string KillerName, string VictimName, string WeaponName, string DeathMessage);

function ScoreKill(Pawn Killer, Pawn Other)
{
    Other.DieCount++;
    // End:0x4A
    if((Killer == Other) || Killer == none)
    {
        Other.PlayerReplicationInfo.Score -= byte(1);        
    }
    else
    {
        // End:0x94
        if(Killer != none)
        {
            Killer.KillCount++;
            // End:0x94
            if(Killer.PlayerReplicationInfo != none)
            {
                Killer.PlayerReplicationInfo.Score += byte(1);
            }
        }
    }
    BaseMutator.ScoreKill(Killer, Other);
    return;
}

static function string KillMessage(name DamageType, Pawn Other)
{
    return " died.";
    return;
}

function bool CanSpectate(Pawn Viewer, Actor ViewTarget)
{
    return true;
    return;
}

function RegisterDamageMutator(Mutator M)
{
    M.NextDamageMutator = DamageMutator;
    DamageMutator = M;
    return;
}

function RegisterMessageMutator(Mutator M)
{
    M.NextMessageMutator = MessageMutator;
    MessageMutator = M;
    return;
}

function int ReduceDamage(int Damage, name DamageType, Pawn injured, Pawn InstigatedBy)
{
    // End:0x22
    if(injured.Region.Zone.bNeutralZone)
    {
        return 0;
    }
    return Damage;
    return;
}

function ScoreEvent(name EventName, Actor EventActor, Pawn InstigatedBy)
{
    return;
}

function bool ShouldRespawn(Actor Other)
{
    // End:0x19
    if(bool(Level.NetMode) == bool(NM_Standalone))
    {
        return false;
    }
    return (Inventory(Other) != none) && Inventory(Other).RespawnTime != 0.0000000;
    return;
}

function bool PickupQuery(Pawn Other, Inventory Item)
{
    local Mutator M;
    local byte bAllowPickup;

    // End:0x2B
    if(BaseMutator.HandlePickupQuery(Other, Item, bAllowPickup))
    {
        return bool(bAllowPickup) == 1;
    }
    // End:0x44
    if(Other.Inventory == none)
    {
        return true;        
    }
    else
    {
        return !Other.Inventory.HandlePickupQuery(Item);
    }
    return;
}

function DiscardInventory(Pawn Other)
{
    local Actor dropped;
    local Inventory Inv;
    local Weapon weap;
    local float Speed;

    // End:0xFD
    if(Other.DropWhenKilled != none)
    {
        dropped = __NFUN_278__(Other.DropWhenKilled,,, Other.Location);
        Inv = Inventory(dropped);
        // End:0x79
        if(Inv != none)
        {
            Inv.RespawnTime = 0.0000000;
            Inv.BecomePickup();
        }
        // End:0xDD
        if(dropped != none)
        {
            dropped.RemoteRole = ROLE_DumbProxy;
            dropped.SetPhysics(2);
            dropped.bCollideWorld = true;
            dropped.Velocity = Other.Velocity + (VRand() * byte(280));
        }
        // End:0xFD
        if(Inv != none)
        {
            Inv.GotoState('Pickup', 'dropped');
        }
    }
    // End:0x264
    if(((Other.Weapon != none) && Other.Weapon.Class != Level.Game.BaseMutator.MutatedDefaultWeapon()) && Other.Weapon.bCanThrow)
    {
        Speed = VSize(Other.Velocity);
        weap = Other.Weapon;
        // End:0x1E6
        if(Speed != byte(0))
        {
            weap.Velocity = Normal((Other.Velocity / Speed) + (0.5000000 * VRand())) * (Speed + byte(280));            
        }
        else
        {
            weap.Velocity.X = 0.0000000;
            weap.Velocity.Y = 0.0000000;
            weap.Velocity.Z = 0.0000000;
        }
        Other.TossWeapon();
        // End:0x264
        if(weap.PickupAmmoCount == 0)
        {
            weap.PickupAmmoCount = 1;
        }
    }
    Other.Weapon = none;
    Other.SelectedItem = none;
    Inv = Other.Inventory;
    J0x298:

    // End:0x2C6 [Loop If]
    if(Inv != none)
    {
        Inv.Destroy();
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x298;
    }
    return;
}

function float PlayerJumpZScaling()
{
    return 1.0000000;
    return;
}

function ChangeName(Pawn Other, coerce string S, bool bNameChange)
{
    // End:0x0E
    if(S == "")
    {
        return;
    }
    // End:0x2D
    if(LocalLog != none)
    {
        LocalLog.LogNameChange(Other);
    }
    // End:0x4C
    if(WorldLog != none)
    {
        WorldLog.LogNameChange(Other);
    }
    Other.PlayerReplicationInfo.PlayerName = S;
    // End:0x9F
    if(bNameChange)
    {
        Other.ClientMessage(NameChangedMessage $ Other.PlayerReplicationInfo.PlayerName);
    }
    return;
}

function bool ChangeTeam(Pawn Other, int N)
{
    Other.PlayerReplicationInfo.Team = bool(N);
    // End:0x3D
    if(LocalLog != none)
    {
        LocalLog.LogTeamChange(Other);
    }
    // End:0x5C
    if(WorldLog != none)
    {
        WorldLog.LogTeamChange(Other);
    }
    return true;
    return;
}

function float PlaySpawnEffect(Inventory Inv)
{
    return 0.3000000;
    return;
}

static function string PlayerKillMessage(name DamageType, PlayerReplicationInfo Other)
{
    local string Message;

    Message = " was killed by ";
    return Message;
    return;
}

static function string CreatureKillMessage(name DamageType, Pawn Other)
{
    return " was killed by a ";
    return;
}

function SendPlayer(PlayerPawn aPlayer, string URL)
{
    aPlayer.ClientTravel(URL, 2, true);
    return;
}

function PlayTeleportEffect(Actor Incoming, bool bOut, bool bSound)
{
    return;
}

function RestartGame()
{
    Level.ServerTravel("?Restart", false);
    return;
}

function bool AllowsBroadcast(Actor broadcaster, int Len)
{
    local PlayerPawn P;

    P = PlayerPawn(broadcaster);
    // End:0x96
    if(P != none)
    {
        // End:0x5B
        if(((Level.TimeSeconds - P.LastMessageWindow) < byte(20)) && Level.TimeSeconds > byte(20))
        {
            return false;
        }
        P.LastMessageWindow = (0.7500000 * P.LastMessageWindow) + (0.2500000 * Level.TimeSeconds);
    }
    SentText += Len;
    return SentText < 260;
    return;
}

function EndGame(string Reason)
{
    local Actor A;
    local Mutator M;

    // End:0x30
    if(!BaseMutator.HandleEndGame() && !SetEndCams(Reason))
    {
        bOverTime = true;
        return;
    }
    bGameEnded = true;
    // End:0x5F
    foreach AllActors(Class'Engine.Actor', A, 'EndGame')
    {
        A.Trigger(self, none);        
    }    
    // End:0xB9
    if(LocalLog != none)
    {
        LocalLog.LogGameEnd(Reason);
        LocalLog.StopLog();
        // End:0xA6
        if(bBatchLocal)
        {
            LocalLog.ExecuteSilentLogBatcher();
        }
        LocalLog.Destroy();
        LocalLog = none;
    }
    // End:0x109
    if(WorldLog != none)
    {
        WorldLog.LogGameEnd(Reason);
        WorldLog.StopLog();
        WorldLog.ExecuteWorldLogBatcher();
        WorldLog.Destroy();
        WorldLog = none;
    }
    return;
}

function bool SetEndCams(string Reason)
{
    local Pawn aPawn;

    aPawn = Level.PawnList;
    J0x14:

    // End:0x67 [Loop If]
    if(aPawn != none)
    {
        // End:0x50
        if(aPawn.bIsPlayer)
        {
            aPawn.GotoState('GameEnded');
            aPawn.ClientGameEnded();
        }
        aPawn = aPawn.nextPawn;
        // [Loop Continue]
        goto J0x14;
    }
    return true;
    return;
}

defaultproperties
{
    Difficulty=1
    bRestartLevel=true
    bPauseable=true
    bCanChangeSkin=true
    bNoCheating=true
    bCanViewOthers=true
    AutoAim=0.9300000
    GameSpeed=1.0000000
    MaxSpectators=2
    BotMenuType="UMenu.UMenuBotConfigSClient"
    RulesMenuType="UMenu.UMenuGameRulesSClient"
    SettingsMenuType="UMenu.UMenuGameSettingsSClient"
    GameUMenuType="UMenu.UMenuGameMenu"
    MultiplayerUMenuType="UMenu.UMenuMultiplayerMenu"
    GameOptionsMenuType="UMenu.UMenuOptionsMenu"
    SwitchLevelMessage="Switching Levels"
    DefaultPlayerName="Player"
    LeftMessage=" left the game."
    FailedSpawnMessage="Failed to spawn player actor"
    FailedPlaceMessage="Could not find starting spot (level might need a 'PlayerStart' actor)"
    FailedTeamMessage="Could not find team for player"
    NameChangedMessage="Name changed to "
    EnteredMessage=" entered the game."
    GameName="Game"
    MaxedOutMessage="Server is already at capacity."
    WrongPassword="The password you entered is incorrect."
    NeedPassword="You need to enter a password to join this game."
    IPBanned="Your IP address has been banned on this server."
    MaxPlayers=16
    IPPolicies="ACCEPT,*"
    DeathMessageClass=Class'Engine.LocalMessage'
    MutatorClass=Class'Engine.Mutator'
    DefaultPlayerState="frozen"
    ServerLogName="server.log"
    bLocalLog=true
    bWorldLog=true
    StatLogClass=Class'Engine.StatLogFile'
}