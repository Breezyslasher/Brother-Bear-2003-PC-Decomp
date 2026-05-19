class Spectator extends PlayerPawn
    config(User)
    notplaceable;

var bool bChaseCam;

function InitPlayerReplicationInfo()
{
    super.InitPlayerReplicationInfo();
    PlayerReplicationInfo.bIsSpectator = true;
    return;
}

event FootZoneChange(ZoneInfo newFootZone)
{
    return;
}

event HeadZoneChange(ZoneInfo newHeadZone)
{
    return;
}

event PainTimer()
{
    return;
}

exec function Walk()
{
    return;
}

exec function BehindView(bool B)
{
    bBehindView = B;
    bChaseCam = bBehindView;
    // End:0x2D
    if(ViewTarget == none)
    {
        bBehindView = false;
    }
    return;
}

function ChangeTeam(int N)
{
    Level.Game.ChangeTeam(self, N);
    return;
}

exec function Taunt(name Sequence)
{
    return;
}

exec function CallForHelp()
{
    return;
}

exec function ThrowWeapon()
{
    return;
}

exec function Suicide()
{
    return;
}

exec function Fly()
{
    UnderWaterTime = -1.0000000;
    SetCollision(false, false, false);
    bCollideWorld = true;
    GotoState('CheatFlying');
    ClientReStart();
    return;
}

function ServerChangeSkin(coerce string SkinName, coerce string FaceName, byte TeamNum)
{
    return;
}

function ClientReStart()
{
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    BaseEyeHeight = default.BaseEyeHeight;
    EyeHeight = BaseEyeHeight;
    GotoState('CheatFlying');
    return;
}

function PlayerTimeOut()
{
    // End:0x1C
    if(Health > 0)
    {
        Died(none, 'dropped', Location);
    }
    return;
}

exec function Grab()
{
    return;
}

exec function Say(string Msg)
{
    local Pawn P;

    // End:0xC5
    if(bAdmin && Left(Msg, 1) == "#")
    {
        Msg = Right(Msg, Len(Msg) - 1);
        P = Level.PawnList;
        J0x46:

        // End:0xC3 [Loop If]
        if(P != none)
        {
            // End:0xAC
            if(P.__NFUN_303__('PlayerPawn'))
            {
                PlayerPawn(P).ClearProgressMessages();
                PlayerPawn(P).SetProgressTime(6.0000000);
                PlayerPawn(P).SetProgressMessage(Msg, 0);
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x46;
        }
        return;
    }
    // End:0xE2
    if(Len(Msg) > 63)
    {
        Msg = Left(Msg, 63);
    }
    // End:0x120
    if(!Level.Game.bMuteSpectators)
    {
        BroadcastMessage((PlayerReplicationInfo.PlayerName $ ":") $ Msg, true);
    }
    return;
}

exec function RestartLevel()
{
    return;
}

function Possess()
{
    bIsPlayer = true;
    DodgeClickTime = FMin(0.3000000, DodgeClickTime);
    EyeHeight = BaseEyeHeight;
    NetPriority = 2.0000000;
    Weapon = none;
    Inventory = none;
    Fly();
    return;
}

function PostBeginPlay()
{
    // End:0x29
    if(Level.LevelEnterText != "")
    {
        ClientMessage(Level.LevelEnterText);
    }
    bIsPlayer = true;
    FlashFog.W = 1.0000000;
    // End:0x75
    if(bool(Level.NetMode) != bool(NM_Client))
    {
        ScoringType = Level.Game.ScoreBoardType;
    }
    return;
}

exec function SwitchWeapon(byte F)
{
    return;
}

exec function NextItem()
{
    return;
}

exec function PrevItem()
{
    return;
}

exec function Fire(optional float F)
{
    ViewPlayerNum(-1);
    bBehindView = bChaseCam;
    // End:0x2B
    if(ViewTarget == none)
    {
        bBehindView = false;
    }
    return;
}

exec function AltFire(optional float F)
{
    bBehindView = false;
    ViewTarget = none;
    ClientMessage(ViewingFrom @ OwnCamera, 'Event', true);
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    return;
}

defaultproperties
{
    bChaseCam=true
    AirSpeed=400.0000000
    Visibility=0
    AttitudeToPlayer=5
    MenuName="Spectator"
    bHidden=true
    bCollideActors=false
    bCollideWorld=false
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
}