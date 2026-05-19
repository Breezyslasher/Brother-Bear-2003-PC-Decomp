class LevelInfo extends ZoneInfo
    native
    nativereplication
    config
    notplaceable;

enum ELevelAction
{
    LEVACT_None,                    // 0
    LEVACT_Loading,                 // 1
    LEVACT_Saving,                  // 2
    LEVACT_Connecting,              // 3
    LEVACT_Precaching               // 4
};

enum ENetMode
{
    NM_Standalone,                  // 0
    NM_DedicatedServer,             // 1
    NM_ListenServer,                // 2
    NM_Client                       // 3
};

var() float TimeDilation;
var float TimeSeconds;
var transient int Year;
var transient int Month;
var transient int Day;
var transient int DayOfWeek;
var transient int Hour;
var transient int Minute;
var transient int Second;
var transient int Millisecond;
var() localized string Title;
var() string Author;
var() localized string IdealPlayerCount;
var() int RecommendedEnemies;
var() int RecommendedTeammates;
var() localized string LevelEnterText;
var() string LocalizedPkg;
var string Pauser;
var LevelSummary Summary;
var string VisibleGroups;
var() bool bLonePlayer;
var bool bBegunPlay;
var bool bPlayersOnly;
var bool bHighDetailMode;
var bool bDropDetail;
var bool bAggressiveLOD;
var bool bStartup;
var() bool bHumansOnly;
var bool bNoCheating;
var bool bAllowFOV;
var config bool bLowRes;
var(Audio) const string Song;
var(Audio) const byte SongSection;
var(Audio) const byte CdTrack;
var(Audio) const bool bDisableDefaultSong;
var(Audio) float PlayerDoppler;
var() float Brightness;
var() Texture Screenshot;
var Texture DefaultTexture;
var int HubStackLevel;
var transient LevelInfo.ELevelAction LevelAction;
var() bool bNeverPrecache;
var LevelInfo.ENetMode NetMode;
var string ComputerName;
var string EngineVersion;
var string MinNetVersion;
var() Class<GameInfo> DefaultGameType;
var GameInfo Game;
var const NavigationPoint NavigationPointList;
var const Pawn PawnList;
var const Pawn SpecialPawnList;
var string NextURL;
var bool bNextItems;
var float NextSwitchCountdown;
var int AIProfile[8];
var float AvgAITime;
var() bool bCheckWalkSurfaces;
var SpawnNotify SpawnNotify;
var PlayerPawn PlayerHeroActor;

replication
{
    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        Pauser, TimeDilation, 
        bAllowFOV, bNoCheating;
}

// Export ULevelInfo::execGetLocalURL(FFrame&, void* const)
native simulated function string GetLocalURL();

// Export ULevelInfo::execGetAddressURL(FFrame&, void* const)
native simulated function string GetAddressURL();

event PreBeginPlay()
{
    // End:0x14
    foreach AllActors(Class'Engine.PlayerPawn', PlayerHeroActor)
    {
        // End:0x14
        break;        
    }    
    super.PreBeginPlay();
    return;
}

event ServerTravel(string URL, bool bItems)
{
    // End:0x57
    if(NextURL == "")
    {
        bNextItems = bItems;
        NextURL = URL;
        // End:0x4C
        if(Game != none)
        {
            Game.ProcessServerTravel(URL, bItems);            
        }
        else
        {
            NextSwitchCountdown = 0.0000000;
        }
    }
    return;
}

defaultproperties
{
    TimeDilation=1.0000000
    Title="Untitled"
    VisibleGroups="None"
    bHighDetailMode=true
    CdTrack=255
    Brightness=1.0000000
    DefaultTexture=Texture'Engine.DefaultTexture'
    bHiddenEd=true
}