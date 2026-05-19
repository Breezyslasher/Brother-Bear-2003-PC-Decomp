class Pawn extends Actor
    abstract
    native
    nativereplication
    config
    notplaceable;

const NUM_WALKTO_LOCATIONS = 5;
const MAX_FOOTSTEP_SURFACE_NAMES = 13;
const MAX_FOOTSTEP_VARIANT_SOUNDS = 11;
const MAX_LANDED_VARIANT_SOUNDS = 5;

enum EAttitude
{
    ATTITUDE_Fear,                  // 0
    ATTITUDE_Hate,                  // 1
    ATTITUDE_Frenzy,                // 2
    ATTITUDE_Threaten,              // 3
    ATTITUDE_Ignore,                // 4
    ATTITUDE_Friendly,              // 5
    ATTITUDE_Follow                 // 6
};

enum EIntelligence
{
    BRAINS_NONE,                    // 0
    BRAINS_REPTILE,                 // 1
    BRAINS_MAMMAL,                  // 2
    BRAINS_HUMAN                    // 3
};

enum enumMoveType
{
    MOVE_TYPE_LINEAR,               // 0
    MOVE_SNAP,                      // 1
    MOVE_TYPE_EASE_FROM,            // 2
    MOVE_TYPE_EASE_TO,              // 3
    MOVE_TYPE_EASE_FROM_AND_TO      // 4
};

struct VarFootstepSoundInfo
{
    var Sound Variants[8];
    var int TotalVariations;
};

struct VarLandedSoundInfo
{
    var Sound Variants[4];
    var int TotalVariations;
};

var bool bBehindView;
var bool bIsPlayer;
var bool bJustLanded;
var bool bUpAndOut;
var bool bIsWalking;
var const bool bHitSlopedWall;
var globalconfig bool bNeverSwitchOnPickup;
var bool bWarping;
var bool bUpdatingDisplay;
var name EyeRootBoneName;
var name EyeCloseAnimName;
var name EyeOpenAnimName;
var float EyeBlinkPeriodMin;
var float EyeBlinkPeriodMax;
var name HeadRootBoneName;
var name BrowRootBoneName;
var name AnimTurnLeft;
var name AnimTurnRight;
var float TurnAnimRate;
var float TurnYawOverride;
var(Combat) bool bCanStrafe;
var(Orders) bool bFixedStart;
var const bool bReducedSpeed;
var bool bCanJump;
var bool bCanWalk;
var bool bCanSwim;
var bool bCanFly;
var bool bCanOpenDoors;
var bool bCanDoSpecial;
var bool bDrowning;
var const bool bLOSflag;
var bool bFromWall;
var bool bHunting;
var bool bAvoidLedges;
var bool bStopAtLedges;
var bool bJumpOffPawn;
var bool bShootSpecial;
var bool bAutoActivate;
var bool bIsHuman;
var bool bIsFemale;
var bool bIsMultiSkinned;
var bool bCountJumps;
var bool bAdvancedTactics;
var bool bViewTarget;
var bool bNoZoneFriction;
var bool bPathToGoal;
var name PathActorTag;
var bool bPendingBigJump;
var float SightCounter;
var float PainTime;
var float SpeechTime;
var const float AvgPhysicsTime;
var PointRegion FootRegion;
var PointRegion HeadRegion;
var float MoveTimer;
var float MoveToSecondsTimeOut;
var Actor MoveTarget;
var Actor LastMoveTarget;
var Actor FaceTarget;
var Vector Destination;
var Vector Focus;
var float DesiredSpeed;
var float MaxDesiredSpeed;
var(Combat) float MeleeRange;
var bool bClimbSpecial;
var() bool bSpecialPawn;
var(Movement) name Climb32Anim;
var(Movement) name Climb64Anim;
var(Movement) name Climb96Anim;
var(Movement) name Climb96StartAnim;
var(Movement) name Climb96EndAnim;
var(Movement) float GroundSpeed;
var(Movement) float GroundJumpSpeed;
var(Movement) float WaterSpeed;
var(Movement) float AirSpeed;
var(Movement) float AccelRate;
var(Movement) float JumpZ;
var float JumpTime;
var(Movement) float MaxStepHeight;
var(Movement) float MaxMountHeight;
var Vector MountDelta;
var Actor MountBase;
var bool bFallingMount;
var name StateToGotoAfterMount;
var(Movement) float StepHeight;
var(Movement) float StepWidth;
var(Movement) float AirControl;
var bool bMinimalBuoyancy;
var float AutoJumpThreshold;
var float MinAutoJumpCos;
var bool bAutoJumpVelocityCapped;
var bool bAutoJumpWaterCheck;
var float MinHitWall;
var() byte Visibility;
var float Alertness;
var float Stimulus;
var(AI) float SightRadius;
var(AI) float PeripheralVision;
var(AI) float HearingThreshold;
var Vector LastSeenPos;
var Vector LastSeeingPos;
var float LastSeenTime;
var Pawn Enemy;
var travel Weapon Weapon;
var Vector WeaponLoc;
var Rotator WeaponRot;
var Weapon PendingWeapon;
var travel Inventory SelectedItem;
var Rotator ViewRotation;
var Vector WalkBob;
var() float BaseEyeHeight;
var float EyeHeight;
var const Vector Floor;
var float SplashTime;
var float OrthoZoom;
var() float FovAngle;
var int DieCount;
var int ItemCount;
var int KillCount;
var int SecretCount;
var int Spree;
var() travel int Health;
var() string SelectionMesh;
var() string SpecialMesh;
var() name ReducedDamageType;
var() float ReducedDamagePct;
var() Class<Inventory> DropWhenKilled;
var(Movement) float UnderWaterTime;
var(AI) Pawn.EAttitude AttitudeToPlayer;
var(AI) Pawn.EIntelligence Intelligence;
var(AI) float Skill;
var Actor SpecialGoal;
var float SpecialPause;
var const Vector noise1spot;
var const float noise1time;
var const Pawn noise1other;
var const float noise1loudness;
var const Vector noise2spot;
var const float noise2time;
var const Pawn noise2other;
var const float noise2loudness;
var float LastPainSound;
var const Pawn nextPawn;
var const Pawn nextSpecialPawn;
var(Sounds) Sound HitSound1;
var(Sounds) Sound HitSound2;
var(Sounds) Sound Land;
var(Sounds) Sound Die;
var(Sounds) Sound WaterStep;
var input byte bZoom;
var input byte bRun;
var input byte bLook;
var input byte bDuck;
var input byte bSnapLevel;
var input byte bStrafe;
var input byte bFire;
var input byte bAltFire;
var input byte bFreeLook;
var input byte bExtra0;
var input byte bExtra1;
var input byte bExtra2;
var input byte bExtra3;
var(Combat) float CombatStyle;
var NavigationPoint home;
var name NextState;
var name NextLabel;
var float SoundDampening;
var float DamageScaling;
var(Orders) name AlarmTag;
var(Orders) name SharedAlarmTag;
var Decoration carriedDecoration;
var name PlayerReStartState;
var() localized string MenuName;
var() localized string NameArticle;
var() byte VoicePitch;
var() string VoiceType;
var float OldMessageTime;
var NavigationPoint RouteCache[16];
var name StateToGotoWhenDone;
var bool bSnapToLocIfYouDontMakeIt;
var Vector vMoveToLoc[5];
var float fMoveToSpeed;
var int MoveToLocIdx;
var bool bTurnTo_FollowActor;
var Actor TurnTo_TargetActor;
var bool bSendQWhenDone;
var(patrol) name IdleAnimName;
var(patrol) name WalkAnimName;
var(patrol) name RunAnimName;
var(patrol) name TalkAnimName;
var(patrol) name RotateLeftAnimName;
var(patrol) name RotateRightAnimName;
var bool bDoingWalk;
var(Movement) float GroundWalkSpeed;
var(Movement) float GroundRunSpeed;
var Controller MovementController;
var() Class<PlayerReplicationInfo> PlayerReplicationInfoClass;
var PlayerReplicationInfo PlayerReplicationInfo;
var name CutAnimName;
var bool bCutAnimLoop;
var float fCutAnimRate;
var float fCutAnimTween;
var name nCutAnimBone;
var name TalkStartAnimName;
var name TalkLoopAnimName;
var name TalkEndAnimName;
var cHeadLookAnimChannel HeadLookAnimChannel;
var cFacialAnimChannel FacialAnimChannel;
var cEyeBlinkAnimChannel EyeBlinkAnimChannel;
var() bool bDoEyeBlinks;
var SplineManager SplineManager;
var(Spline) name SplinePathName;
var(Spline) name FirstSplinePoint;
var(Spline) name DestSplinePoint;
var(Spline) float SplineSpeed;
var(Spline) float SplineAccel;
var(Spline) Pawn.enumMoveType eSplineMoveType;
var InterpolationPoint LastIPoint;
var Rotator SplineRotSave;
var VarFootstepSoundInfo FootstepSounds[13];
var int DefaultFootstepSoundType;
var VarLandedSoundInfo LandedSounds[11];
var int DefaultLandedSoundType;
var JumpTrigger JumpDest;
var() float FootstepSoundRollOff;
var Actor PathToActor;
var Actor LeadCharacter;
var bool bWaitForLeadCharacter;
var bool bWaitUntilLeadCatchesUp;
var Actor CachedNavPoint;
var float MoveSpeed;
var(Movement) float RunAnimRate;
var float TweenIntoHeadLookTime;
var float TweenOutOfHeadLookTime;
var bool bExtraLedgeCheck;
var bool bOnLedge;
var Vector ExtraLedgeExtent;
var float ExtraLedgeZCheck;

replication
{
    // Pos:0x07F
    unreliable if((!bDemoRecording || bClientDemoRecording && bClientDemoNetFunc) && bool(Role) == bool(ROLE_Authority))
        ClientHearSound;

    // Pos:0x12F
    unreliable if(bool(Role) < bool(ROLE_Authority))
        NextItem, SendVoiceMessage, 
        SwitchToBestWeapon, TeamBroadcast;

    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        Health, PlayerReplicationInfo, 
        Weapon, bCanFly;

    // Pos:0x00B
    reliable if(bNetOwner && bool(Role) == bool(ROLE_Authority))
        AccelRate, AirControl, 
        AirSpeed, GroundSpeed, 
        JumpZ, PlayerReStartState, 
        SelectedItem, WaterSpeed, 
        bBehindView, bIsPlayer, 
        carriedDecoration;

    // Pos:0x021
    reliable if((((bNetOwner && bIsPlayer) && bNetInitial) && bool(Role) == bool(ROLE_Authority)) || bDemoRecording)
        ViewRotation;

    // Pos:0x058
    reliable if(bNetOwner && bool(Role) == bool(ROLE_Authority))
        MoveTarget;

    // Pos:0x06E
    reliable if(bDemoRecording)
        EyeHeight;

    // Pos:0x074
    reliable if(bool(RemoteRole) == bool(ROLE_AutonomousProxy))
        ClientDying, ClientGameEnded, 
        ClientPutDown, ClientReStart, 
        ClientSetLocation, ClientSetRotation;

    // Pos:0x0AD
    reliable if((!bDemoRecording || bClientDemoRecording && bClientDemoNetFunc) && bool(Role) == bool(ROLE_Authority))
        ClientVoiceMessage;

    // Pos:0x0DB
    reliable if(((!bDemoRecording || bClientDemoRecording && bClientDemoNetFunc) || (bool(Level.NetMode) == bool(NM_Standalone)) && __NFUN_303__('PlayerPawn')) && bool(Role) == bool(ROLE_Authority))
        ClientMessage, ReceiveLocalizedMessage, 
        TeamMessage;
}

// Export UPawn::execMoveTo(FFrame&, void* const)
native(500) final latent function MoveTo(Vector NewDestination, optional float Speed);

// Export UPawn::execMoveToward(FFrame&, void* const)
native(502) final latent function MoveToward(Actor NewTarget, optional float Speed);

// Export UPawn::execStrafeTo(FFrame&, void* const)
native(504) final latent function StrafeTo(Vector NewDestination, Vector NewFocus, optional float Speed);

// Export UPawn::execStrafeFacing(FFrame&, void* const)
native(506) final latent function StrafeFacing(Vector NewDestination, Actor NewTarget, optional float Speed);

// Export UPawn::execTurnTo(FFrame&, void* const)
native(508) final latent function TurnTo(Vector NewFocus);

// Export UPawn::execTurnToward(FFrame&, void* const)
native(510) final latent function TurnToward(Actor NewTarget);

// Export UPawn::execLineOfSightTo(FFrame&, void* const)
native(514) final function bool LineOfSightTo(Actor Other);

// Export UPawn::execCanSee(FFrame&, void* const)
native(533) final function bool CanSee(Actor Other);

// Export UPawn::execCanSeeFrom(FFrame&, void* const)
native(535) final function bool CanSeeFrom(Actor Other, Vector FromLocation, optional Rotator FaceDirection);

// Export UPawn::execFindPathTo(FFrame&, void* const)
native(518) final function Actor FindPathTo(Vector aPoint, optional bool bSinglePath, optional bool bClearPaths);

// Export UPawn::execFindPathToward(FFrame&, void* const)
native(517) final function Actor FindPathToward(Actor AnActor, optional bool bSinglePath, optional bool bClearPaths);

// Export UPawn::execFindPath(FFrame&, void* const)
native(553) final function NavigationPoint FindPath(Actor StartPoint, name DestClass);

// Export UPawn::execFindRandomDest(FFrame&, void* const)
native(525) final function NavigationPoint FindRandomDest(optional bool bClearPaths);

// Export UPawn::execClearPaths(FFrame&, void* const)
native(522) final function ClearPaths();

// Export UPawn::execEAdjustJump(FFrame&, void* const)
native(523) final function Vector EAdjustJump();

// Export UPawn::execpointReachable(FFrame&, void* const)
native(521) final function bool pointReachable(Vector aPoint);

// Export UPawn::execactorReachable(FFrame&, void* const)
native(520) final function bool actorReachable(Actor AnActor);

// Export UPawn::execPickWallAdjust(FFrame&, void* const)
native(526) final function bool PickWallAdjust();

// Export UPawn::execFindStairRotation(FFrame&, void* const)
native(524) final function int FindStairRotation(float DeltaTime);

// Export UPawn::execWaitForLanding(FFrame&, void* const)
native(527) final latent function WaitForLanding();

// Export UPawn::execFindBestInventoryPath(FFrame&, void* const)
native(540) final function Actor FindBestInventoryPath(out float MinWeight, bool bPredictRespawns);

// Export UPawn::execAddPawn(FFrame&, void* const)
native(529) final function AddPawn();

// Export UPawn::execRemovePawn(FFrame&, void* const)
native(530) final function RemovePawn();

// Export UPawn::execPickTarget(FFrame&, void* const)
native(531) final function Pawn PickTarget(out float bestAim, out float bestDist, Vector FireDir, Vector projStart);

// Export UPawn::execPickAnyTarget(FFrame&, void* const)
native(534) final function Actor PickAnyTarget(out float bestAim, out float bestDist, Vector FireDir, Vector projStart);

// Export UPawn::execAddSpecialPawn(FFrame&, void* const)
native(406) final function AddSpecialPawn();

// Export UPawn::execRemoveSpecialPawn(FFrame&, void* const)
native(4090) final function RemoveSpecialPawn();

// Export UPawn::execStopWaiting(FFrame&, void* const)
native function StopWaiting();

// Export UPawn::execCheckValidSkinPackage(FFrame&, void* const)
native static final function bool CheckValidSkinPackage(string SkinPack, string MeshName);

event MayFall()
{
    return;
}

event AlterDestination()
{
    return;
}

event Mount(Vector Delta)
{
    return;
}

simulated event RenderOverlays(Canvas Canvas)
{
    // End:0x1F
    if(Weapon != none)
    {
        Weapon.RenderOverlays(Canvas);
    }
    return;
}

function string GetHumanName()
{
    // End:0x1A
    if(PlayerReplicationInfo != none)
    {
        return PlayerReplicationInfo.PlayerName;
    }
    return NameArticle $ MenuName;
    return;
}

function ClientPutDown(Weapon Current, Weapon Next)
{
    Current.ClientPutDown(Next);
    return;
}

function SetDisplayProperties(Actor.ERenderStyle NewStyle, Texture NewTexture, bool bLighting, bool bEnviroMap)
{
    Style = NewStyle;
    Texture = NewTexture;
    bUnlit = bLighting;
    bMeshEnviroMap = bEnviroMap;
    // End:0x60
    if(Weapon != none)
    {
        Weapon.SetDisplayProperties(Style, Texture, bUnlit, bMeshEnviroMap);
    }
    // End:0x8F
    if(!bUpdatingDisplay && Inventory != none)
    {
        bUpdatingDisplay = true;
        Inventory.SetOwnerDisplay();
    }
    bUpdatingDisplay = false;
    return;
}

function BigJump(Actor JumpDest)
{
    return;
}

function SetDefaultDisplayProperties()
{
    Style = default.Style;
    Texture = default.Texture;
    bUnlit = default.bUnlit;
    bMeshEnviroMap = default.bMeshEnviroMap;
    // End:0x84
    if(Weapon != none)
    {
        Weapon.SetDisplayProperties(Weapon.default.Style, Weapon.default.Texture, Weapon.default.bUnlit, Weapon.default.bMeshEnviroMap);
    }
    // End:0xB3
    if(!bUpdatingDisplay && Inventory != none)
    {
        bUpdatingDisplay = true;
        Inventory.SetOwnerDisplay();
    }
    bUpdatingDisplay = false;
    return;
}

event ClientMessage(coerce string S, optional name Type, optional bool bBeep)
{
    return;
}

event TeamMessage(PlayerReplicationInfo PRI, coerce string S, name Type, optional bool bBeep)
{
    return;
}

event ReceiveLocalizedMessage(Class<LocalMessage> Message, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
    return;
}

function BecomeViewTarget()
{
    bViewTarget = true;
    return;
}

event FellOutOfWorld()
{
    // End:0x10
    if(bool(Role) < bool(ROLE_Authority))
    {
        return;
    }
    Health = -1;
    SetPhysics(0);
    Weapon = none;
    cm(string(self) $ "Fell outa world!");
    Died(none, 'Fell', Location);
    return;
}

function PlayRecoil(float Rate)
{
    return;
}

function SpecialFire()
{
    return;
}

function bool CheckFutureSight(float DeltaTime)
{
    return true;
    return;
}

function PickedUp(Actor Other)
{
    return;
}

function RestartPlayer()
{
    return;
}

simulated function PlayFootStep()
{
    local Sound step;
    local float decision;
    local Texture HitTexture;
    local int Flags, SurfType;
    local Sound NewStepSound;

    // End:0x33
    if(FootRegion.Zone.bWaterZone)
    {
        __NFUN_264__(WaterStep, 3, 1.0000000, false, 1000.0000000, 1.0000000);
        return;
    }
    HitTexture = __NFUN_285__(Location + vect(0.0000000, 0.0000000, -128.0000000), Location, Flags);
    // End:0x7D
    if(HitTexture != none)
    {
        SurfType = bool(HitTexture.FootstepSound);        
    }
    else
    {
        // End:0xA5
        if((DefaultFootstepSoundType > -1) && DefaultFootstepSoundType < 13)
        {
            SurfType = DefaultFootstepSoundType;
        }
    }
    NewStepSound = FootstepSounds[SurfType].Variants[Rand(FootstepSounds[SurfType].TotalVariations)];
    __NFUN_264__(NewStepSound, 3, (GetFootStepVol()) * __NFUN_1033__(0.7000000, 1.0000000), false, 1000.0000000, __NFUN_1033__(0.7000000, 1.3000000),,,, FootstepSoundRollOff);
    return;
}

function HandleSpecialPause()
{
    return;
}

function float GetFootStepVol()
{
    return 0.5000000;
    return;
}

function TeamBroadcast(coerce string Msg)
{
    local Pawn P;
    local bool bGlobal;

    // End:0x2F
    if(Left(Msg, 1) ~= "@")
    {
        Msg = Right(Msg, Len(Msg) - 1);
        bGlobal = true;
    }
    // End:0x57
    if(Left(Msg, 1) ~= ".")
    {
        Msg = ("." $ string(VoicePitch)) $ Msg;
    }
    // End:0x120
    if(bGlobal || !Level.Game.bTeamGame)
    {
        // End:0x11E
        if(Level.Game.AllowsBroadcast(self, Len(Msg)))
        {
            P = Level.PawnList;
            J0xB6:

            // End:0x11E [Loop If]
            if(P != none)
            {
                // End:0x107
                if(P.bIsPlayer || P.__NFUN_303__('MessagingSpectator'))
                {
                    P.TeamMessage(PlayerReplicationInfo, Msg, 'Say');
                }
                P = P.nextPawn;
                // [Loop Continue]
                goto J0xB6;
            }
        }
        return;
    }
    // End:0x1EB
    if(Level.Game.AllowsBroadcast(self, Len(Msg)))
    {
        P = Level.PawnList;
        J0x157:

        // End:0x1EB [Loop If]
        if(P != none)
        {
            // End:0x1D4
            if(P.bIsPlayer && bool(P.PlayerReplicationInfo.Team) == bool(PlayerReplicationInfo.Team))
            {
                // End:0x1D4
                if(P.__NFUN_303__('PlayerPawn'))
                {
                    P.TeamMessage(PlayerReplicationInfo, Msg, 'TeamSay');
                }
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x157;
        }
    }
    return;
}

function SendGlobalMessage(PlayerReplicationInfo Recipient, name MessageType, byte MessageID, float Wait)
{
    SendVoiceMessage(PlayerReplicationInfo, Recipient, MessageType, MessageID, 'Global');
    return;
}

function SendTeamMessage(PlayerReplicationInfo Recipient, name MessageType, byte MessageID, float Wait)
{
    SendVoiceMessage(PlayerReplicationInfo, Recipient, MessageType, MessageID, 'Team');
    return;
}

function SendVoiceMessage(PlayerReplicationInfo Sender, PlayerReplicationInfo Recipient, name MessageType, byte MessageID, name broadcasttype)
{
    local Pawn P;
    local bool bNoSpeak;

    // End:0x2A
    if((Level.TimeSeconds - OldMessageTime) < 2.5000000)
    {
        bNoSpeak = true;        
    }
    else
    {
        OldMessageTime = Level.TimeSeconds;
    }
    P = Level.PawnList;
    J0x52:

    // End:0x189 [Loop If]
    if(P != none)
    {
        // End:0x122
        if(P.__NFUN_303__('PlayerPawn'))
        {
            // End:0x11F
            if(!bNoSpeak)
            {
                // End:0xD0
                if((broadcasttype == 'Global') || !Level.Game.bTeamGame)
                {
                    P.ClientVoiceMessage(Sender, Recipient, MessageType, MessageID);                    
                }
                else
                {
                    // End:0x11F
                    if(bool(Sender.Team) == bool(P.PlayerReplicationInfo.Team))
                    {
                        P.ClientVoiceMessage(Sender, Recipient, MessageType, MessageID);
                    }
                }
            }            
        }
        else
        {
            // End:0x172
            if((P.PlayerReplicationInfo == Recipient) || (MessageType == 'ORDER') && Recipient == none)
            {
                P.BotVoiceMessage(MessageType, MessageID, self);
            }
        }
        P = P.nextPawn;
        // [Loop Continue]
        goto J0x52;
    }
    return;
}

function ClientVoiceMessage(PlayerReplicationInfo Sender, PlayerReplicationInfo Recipient, name MessageType, byte MessageID)
{
    return;
}

function BotVoiceMessage(name MessageType, byte MessageID, Pawn Sender)
{
    return;
}

function HandleHelpMessageFrom(Pawn Other)
{
    return;
}

function FearThisSpot(Actor ASpot)
{
    return;
}

function float GetRating()
{
    return 1000.0000000;
    return;
}

function AddVelocity(Vector NewVelocity)
{
    // End:0x13
    if(bool(Physics) == bool(1))
    {
        SetPhysics(2);
    }
    // End:0x4C
    if((Velocity.Z > byte(380)) && NewVelocity.Z > byte(0))
    {
        NewVelocity.Z *= 0.5000000;
    }
    Velocity += NewVelocity;
    return;
}

function ClientSetLocation(Vector NewLocation, Rotator NewRotation)
{
    local Pawn P;

    ViewRotation = NewRotation;
    // End:0x8E
    if((ViewRotation.Pitch > RotationRate.Pitch) && ViewRotation.Pitch < (65536 - RotationRate.Pitch))
    {
        // End:0x72
        if(ViewRotation.Pitch < 32768)
        {
            NewRotation.Pitch = RotationRate.Pitch;            
        }
        else
        {
            NewRotation.Pitch = 65536 - RotationRate.Pitch;
        }
    }
    NewRotation.Roll = 0;
    SetRotation(NewRotation);
    SetLocation(NewLocation);
    return;
}

function ClientSetRotation(Rotator NewRotation)
{
    local Pawn P;

    ViewRotation = NewRotation;
    NewRotation.Pitch = 0;
    NewRotation.Roll = 0;
    SetRotation(NewRotation);
    return;
}

function ClientDying(name DamageType, Vector HitLocation)
{
    PlayDying(DamageType, HitLocation);
    GotoState('Dying');
    return;
}

function ClientReStart()
{
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    BaseEyeHeight = default.BaseEyeHeight;
    EyeHeight = BaseEyeHeight;
    PlayWaiting();
    // End:0x9B
    if(Region.Zone.bWaterZone && PlayerReStartState == 'PlayerWalking')
    {
        // End:0x8C
        if(HeadRegion.Zone.bWaterZone)
        {
            PainTime = UnderWaterTime;
        }
        SetPhysics(3);
        GotoState('PlayerSwimming');        
    }
    else
    {
        GotoState(PlayerReStartState);
    }
    return;
}

function ClientGameEnded()
{
    GotoState('GameEnded');
    return;
}

function float AdjustDesireFor(Inventory Inv)
{
    return 0.0000000;
    return;
}

function TossWeapon()
{
    local Vector X, Y, Z;

    // End:0x0D
    if(Weapon == none)
    {
        return;
    }
    GetAxes(Rotation, X, Y, Z);
    Weapon.DropFrom((Location + ((0.8000000 * CollisionRadius) * X)) + ((-0.5000000 * CollisionRadius) * Y));
    return;
}

exec function NextItem()
{
    local Inventory Inv;

    // End:0x22
    if(SelectedItem == none)
    {
        SelectedItem = Inventory.SelectNext();
        return;
    }
    // End:0x57
    if(SelectedItem.Inventory != none)
    {
        SelectedItem = SelectedItem.Inventory.SelectNext();        
    }
    else
    {
        SelectedItem = Inventory.SelectNext();
    }
    // End:0x8C
    if(SelectedItem == none)
    {
        SelectedItem = Inventory.SelectNext();
    }
    return;
}

function Inventory FindInventoryType(Class DesiredClass)
{
    local Inventory Inv;

    Inv = Inventory;
    J0x0B:

    // End:0x4B [Loop If]
    if(Inv != none)
    {
        // End:0x34
        if(Inv.Class == DesiredClass)
        {
            return Inv;
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x0B;
    }
    return none;
    return;
}

function bool AddInventory(Inventory NewItem)
{
    local Inventory Inv;

    // End:0x32
    if(NewItem == none)
    {
        LogInternal("tried to add none inventory to " $ string(self));
    }
    Inv = Inventory;
    J0x3D:

    // End:0x70 [Loop If]
    if(Inv != none)
    {
        // End:0x59
        if(Inv == NewItem)
        {
            return false;
        }
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x3D;
    }
    NewItem.SetOwner(self);
    NewItem.Inventory = Inventory;
    Inventory = NewItem;
    return true;
    return;
}

function bool DeleteInventory(Inventory Item)
{
    local Actor Link;

    // End:0x16
    if(Item == Weapon)
    {
        Weapon = none;
    }
    // End:0x2C
    if(Item == SelectedItem)
    {
        SelectedItem = none;
    }
    Link = self;
    J0x33:

    // End:0x8D [Loop If]
    if(Link != none)
    {
        // End:0x76
        if(Link.Inventory == Item)
        {
            Link.Inventory = Item.Inventory;
            // [Explicit Break]
            goto J0x8D;
        }
        Link = Link.Inventory;
        // [Loop Continue]
        goto J0x33;
    }
    J0x8D:

    Item.SetOwner(none);
    return;
}

function bool FindBestPathToward(Actor Desired, optional bool bDontSet)
{
    local Actor Path;
    local bool bSuccess;
    local int I;

    SetCollisionSize(18.0000000, 39.0000000);
    // End:0x23
    if(SpecialGoal != none)
    {
        Desired = SpecialGoal;
    }
    Path = none;
    Path = FindPathToward(Desired);
    bSuccess = Path != none;
    SetCollisionSize(default.CollisionRadius, default.CollisionHeight);
    // End:0x90
    if(bSuccess && !bDontSet)
    {
        MoveTarget = Path;
        Destination = Path.Location;
        return bSuccess;
    }
    return bSuccess;
    return;
}

function ChangedWeapon()
{
    local Weapon OldWeapon;

    OldWeapon = Weapon;
    // End:0x83
    if(Weapon == PendingWeapon)
    {
        // End:0x2E
        if(Weapon == none)
        {
            SwitchToBestWeapon();            
        }
        else
        {
            // End:0x51
            if(Weapon.IsInState('DownWeapon'))
            {
                Weapon.BringUp();
            }
        }
        // End:0x6B
        if(Weapon != none)
        {
            Weapon.SetDefaultDisplayProperties();
        }
        Inventory.ChangedWeapon();
        PendingWeapon = none;
        return;
    }
    // End:0x99
    if(PendingWeapon == none)
    {
        PendingWeapon = Weapon;
    }
    PlayWeaponSwitch(PendingWeapon);
    // End:0xDA
    if(((PendingWeapon != none) && PendingWeapon.Mass > byte(20)) && carriedDecoration != none)
    {
        DropDecoration();
    }
    // End:0xF4
    if(Weapon != none)
    {
        Weapon.SetDefaultDisplayProperties();
    }
    Weapon = PendingWeapon;
    Inventory.ChangedWeapon();
    // End:0x183
    if(Weapon != none)
    {
        Weapon.RaiseUp(OldWeapon);
        // End:0x183
        if((Level.Game != none) && bool(Level.Game.Difficulty) > 1)
        {
            MakeNoise(0.1000000 * byte(Level.Game.Difficulty));
        }
    }
    PendingWeapon = none;
    return;
}

event bool EncroachingOn(Actor Other)
{
    // End:0x28
    if((Other.Brush != none) || Brush(Other) != none)
    {
        return true;
    }
    // End:0x52
    if((!bIsPlayer || bWarping) && Pawn(Other) != none)
    {
        return true;
    }
    return false;
    return;
}

event EncroachedBy(Actor Other)
{
    return;
}

function gibbedBy(Actor Other)
{
    local Pawn InstigatedBy;

    // End:0x10
    if(bool(Role) < bool(ROLE_Authority))
    {
        return;
    }
    InstigatedBy = Pawn(Other);
    // End:0x3F
    if(InstigatedBy == none)
    {
        InstigatedBy = Other.Instigator;
    }
    Health = -1000;
    cm((string(self) $ "Gibbed by:") $ string(Other));
    Died(InstigatedBy, 'Gibbed', Location);
    return;
}

event PlayerTimeOut()
{
    // End:0x1C
    if(Health > 0)
    {
        Died(none, 'Suicided', Location);
    }
    return;
}

function JumpOffPawn()
{
    Velocity += (byte(60) * VRand());
    Velocity.Z = 180.0000000;
    SetPhysics(2);
    return;
}

function JumpOffDecoration()
{
    // End:0x3A
    if(Decoration(Base).bSlick)
    {
        Velocity += (byte(60) * VRand());
        Velocity.Z = 180.0000000;
        SetPhysics(2);
    }
    return;
}

function UnderLift(Mover M)
{
    return;
}

singular event BaseChange()
{
    local float decorMass;

    // End:0x23
    if((Base == none) && bool(Physics) == bool(0))
    {
        SetPhysics(2);        
    }
    else
    {
        // End:0xCC
        if(Pawn(Base) != none)
        {
            // End:0xA1
            if(Mass > Base.Mass)
            {
                Base.TakeDamage(bool((byte(bool(byte(1) - (Velocity.Z / byte(400)))) * Mass) / Base.Mass), self, Location, 0.5000000 * Velocity, 'stomped');
            }
            // End:0xC9
            if(bJumpOffPawn || Pawn(Base).PawnCantStandOnMe())
            {
                JumpOffPawn();
            }            
        }
        else
        {
            // End:0x162
            if((Decoration(Base) != none) && Velocity.Z < byte(-400))
            {
                decorMass = FMax(Decoration(Base).Mass, 1.0000000);
                Base.TakeDamage(bool((((byte(-2) * Mass) / decorMass) * Velocity.Z) / byte(400)), self, Location, 0.5000000 * Velocity, 'stomped');
            }
        }
    }
    // End:0x178
    if(Decoration(Base) != none)
    {
        JumpOffDecoration();
    }
    return;
}

function bool PawnCantStandOnMe()
{
    return true;
    return;
}

event LongFall()
{
    return;
}

simulated event Destroyed()
{
    local Inventory Inv;
    local Pawn OtherPawn;

    // End:0x17
    if(Shadow != none)
    {
        Shadow.Destroy();
    }
    // End:0x27
    if(bool(Role) < bool(ROLE_Authority))
    {
        return;
    }
    // End:0x33
    if(bSpecialPawn)
    {
        __NFUN_4090__();
    }
    __NFUN_530__();
    Inv = Inventory;
    J0x41:

    // End:0x6F [Loop If]
    if(Inv != none)
    {
        Inv.Destroy();
        Inv = Inv.Inventory;
        // [Loop Continue]
        goto J0x41;
    }
    Weapon = none;
    Inventory = none;
    // End:0xB5
    if(bIsPlayer && Level.Game != none)
    {
        Level.Game.Logout(self);
    }
    // End:0xCC
    if(PlayerReplicationInfo != none)
    {
        PlayerReplicationInfo.Destroy();
    }
    OtherPawn = Level.PawnList;
    J0xE0:

    // End:0x118 [Loop If]
    if(OtherPawn != none)
    {
        OtherPawn.Killed(none, self, 'None');
        OtherPawn = OtherPawn.nextPawn;
        // [Loop Continue]
        goto J0xE0;
    }
    super.Destroyed();
    return;
}

// Export UPawn::execClientHearSound(FFrame&, void* const)
native simulated event ClientHearSound(Actor Actor, int Id, Sound S, Vector SoundLocation, Vector Parameters, bool Disable3D, bool Loop, float PitchVariance, float RollOff);

event PreBeginPlay()
{
    // End:0x0C
    if(bSpecialPawn)
    {
        __NFUN_406__();
    }
    __NFUN_529__();
    super.PreBeginPlay();
    // End:0x20
    if(bDeleteMe)
    {
        return;
    }
    Instigator = self;
    DesiredRotation = Rotation;
    SightCounter = 0.2000000 * FRand();
    // End:0x74
    if(Level.Game != none)
    {
        Skill += byte(Level.Game.Difficulty);
    }
    Skill = FClamp(Skill, 0.0000000, 3.0000000);
    PreSetMovement();
    // End:0x102
    if(bIsPlayer)
    {
        // End:0xD2
        if(PlayerReplicationInfoClass != none)
        {
            PlayerReplicationInfo = __NFUN_278__(PlayerReplicationInfoClass, self,, vect(0.0000000, 0.0000000, 0.0000000), rot(0, 0, 0));            
        }
        else
        {
            PlayerReplicationInfo = __NFUN_278__(Class'Engine.PlayerReplicationInfo', self,, vect(0.0000000, 0.0000000, 0.0000000), rot(0, 0, 0));
        }
        InitPlayerReplicationInfo();
    }
    // End:0x158
    if(!bIsPlayer)
    {
        // End:0x12B
        if(BaseEyeHeight == byte(0))
        {
            BaseEyeHeight = 0.8000000 * CollisionHeight;
        }
        EyeHeight = BaseEyeHeight;
        // End:0x158
        if(bool(Fatness) == 0)
        {
            Fatness = bool((bool(120) + Rand(8)) + Rand(8));
        }
    }
    // End:0x176
    if(MenuName == "")
    {
        MenuName = GetItemName(string(Class));
    }
    // End:0x18E
    if(SelectionMesh == "")
    {
        SelectionMesh = string(Mesh);
    }
    return;
}

event PostBeginPlay()
{
    super.PostBeginPlay();
    SplashTime = 0.0000000;
    // End:0x20
    if(bDoEyeBlinks)
    {
        CreateEyeBlinkAnimChannel();
    }
    return;
}

simulated event PostNetBeginPlay()
{
    // End:0x10
    if(bool(Role) != bool(ROLE_SimulatedProxy))
    {
        return;
    }
    // End:0x5B
    if(bIsMultiSkinned)
    {
        // End:0x58
        if(MultiSkins[1] == none)
        {
            // End:0x4B
            if(bIsPlayer)
            {
                SetMultiSkin(self, "", "", PlayerReplicationInfo.Team);                
            }
            else
            {
                SetMultiSkin(self, "", "", 0);
            }
        }        
    }
    else
    {
        // End:0x71
        if(Skin == none)
        {
            Skin = default.Skin;
        }
    }
    // End:0x9F
    if((PlayerReplicationInfo != none) && PlayerReplicationInfo.Owner == none)
    {
        PlayerReplicationInfo.SetOwner(self);
    }
    return;
}

function bool CreateHeadLookAnimChannel()
{
    // End:0x10E
    if(HeadLookAnimChannel == none)
    {
        // End:0x8A
        if(__NFUN_268__(HeadRootBoneName) <= 0)
        {
            LogInternal(((("Error: Couldn't create HeadLookAnimChannel for character '" $ string(self.Name)) $ "'  '") $ string(HeadRootBoneName)) $ "' doesn't exist.");
            return false;
        }
        HeadLookAnimChannel = cHeadLookAnimChannel(__NFUN_265__(Class'Engine.cHeadLookAnimChannel', 0, HeadRootBoneName));
        // End:0x101
        if(HeadLookAnimChannel == none)
        {
            LogInternal(("Error: Couldn't create HeadLookAnimChannel for character '" $ string(self.Name)) $ "'");
            return false;
        }
        HeadLookAnimChannel.SetOwner(self);
    }
    return true;
    return;
}

function bool EnableEyeBlinks(bool bEnable)
{
    // End:0x1C
    if((EyeBlinkAnimChannel == none) && bEnable)
    {
        CreateEyeBlinkAnimChannel();
    }
    // End:0x29
    if(EyeBlinkAnimChannel == none)
    {
        return false;
    }
    EyeBlinkAnimChannel.bBlinksEnabled = bEnable;
    return true;
    return;
}

function bool CreateEyeBlinkAnimChannel()
{
    // End:0x1AF
    if(EyeBlinkAnimChannel == none)
    {
        // End:0x8A
        if(__NFUN_268__(EyeRootBoneName) <= 0)
        {
            LogInternal(((("Error: Couldn't create EyeBlinkAnimChannel for character '" $ string(self.Name)) $ "'  '") $ string(EyeRootBoneName)) $ "' doesn't exist.");
            return false;
        }
        // End:0x10B
        if(!__NFUN_263__(EyeCloseAnimName))
        {
            LogInternal(((("Error: Couldn't create EyeBlinkAnimChannel for character '" $ string(self.Name)) $ "'  anim ") $ string(EyeCloseAnimName)) $ " doesn't exist.");
            return false;
        }
        EyeBlinkAnimChannel = cEyeBlinkAnimChannel(__NFUN_265__(Class'Engine.cEyeBlinkAnimChannel', 0, EyeRootBoneName));
        // End:0x182
        if(EyeBlinkAnimChannel == none)
        {
            LogInternal(("Error: Couldn't create EyeBlinkAnimChannel for character '" $ string(self.Name)) $ "'");
            return false;
        }
        EyeBlinkAnimChannel.SetOwner(self);
        EyeBlinkAnimChannel.InitChannel();
        EyeBlinkAnimChannel.bAnimNotReplaceable = true;
    }
    return true;
    return;
}

function DestroyControllers()
{
    DestroyMovementController();
    return;
}

function DestroyMovementController()
{
    // End:0x3D
    if(SplineManager != none)
    {
        TickParent = none;
        SplineManager.SetOwner(none);
        SplineManager.Destroy();
        SplineManager = none;
        IPSpeed = 0.0000000;
    }
    // End:0x6F
    if(MovementController != none)
    {
        TickParent = none;
        MovementController.SetOwner(none);
        MovementController.Destroy();
        MovementController = none;
    }
    return;
}

function CreateMovementController(Class<ControllerMovement> Type)
{
    DestroyMovementController();
    MovementController = __NFUN_278__(Type, self);
    TickParent = MovementController;
    return;
}

function PreSetMovement()
{
    // End:0x14
    if(JumpZ > byte(0))
    {
        bCanJump = true;
    }
    bCanWalk = true;
    bCanSwim = false;
    bCanFly = false;
    MinHitWall = -0.6000000;
    // End:0x4D
    if(bool(Intelligence) > bool(1))
    {
        bCanOpenDoors = true;
    }
    // End:0x63
    if(bool(Intelligence) == bool(3))
    {
        bCanDoSpecial = true;
    }
    return;
}

simulated function SetMesh()
{
    Mesh = default.Mesh;
    return;
}

static function SetMultiSkin(Actor SkinActor, string SkinName, string FaceName, byte TeamNum)
{
    local Texture NewSkin;

    // End:0x46
    if(SkinName != "")
    {
        NewSkin = Texture(DynamicLoadObject(SkinName, Class'Engine.Texture'));
        // End:0x46
        if(NewSkin != none)
        {
            SkinActor.Skin = NewSkin;
        }
    }
    return;
}

static function GetMultiSkin(Actor SkinActor, out string SkinName, out string FaceName)
{
    SkinName = string(SkinActor.Skin);
    FaceName = "";
    return;
}

static function bool SetSkinElement(Actor SkinActor, int SkinNo, string SkinName, string DefaultSkinName)
{
    local Texture NewSkin;
    local bool bProscribed;
    local string pkg, SkinItem, MeshName;
    local int I;

    // End:0x151
    if(((bool(SkinActor.Level.NetMode) != bool(NM_Standalone)) && bool(SkinActor.Level.NetMode) != bool(NM_Client)) && DefaultSkinName != "")
    {
        // End:0x8B
        if(SkinActor.Mesh != none)
        {
            MeshName = SkinActor.GetItemName(string(SkinActor.Mesh));            
        }
        else
        {
            MeshName = SkinActor.GetItemName(string(SkinActor.default.Mesh));
        }
        SkinItem = SkinActor.GetItemName(SkinName);
        pkg = Left(SkinName, (Len(SkinName) - Len(SkinItem)) - 1);
        bProscribed = !CheckValidSkinPackage(pkg, MeshName);
        // End:0x151
        if(bProscribed)
        {
            LogInternal((("Attempted to use illegal skin from package " $ pkg) $ " for ") $ MeshName);
        }
    }
    NewSkin = Texture(DynamicLoadObject(SkinName, Class'Engine.Texture'));
    // End:0x1A3
    if(!bProscribed && NewSkin != none)
    {
        SkinActor.MultiSkins[SkinNo] = NewSkin;
        return true;        
    }
    else
    {
        LogInternal((("Failed to load " $ SkinName) $ " so load ") $ DefaultSkinName);
        // End:0x212
        if(DefaultSkinName != "")
        {
            NewSkin = Texture(DynamicLoadObject(DefaultSkinName, Class'Engine.Texture'));
            SkinActor.MultiSkins[SkinNo] = NewSkin;
        }
        return false;
    }
    return;
}

function InitPlayerReplicationInfo()
{
    // End:0x32
    if(PlayerReplicationInfo.PlayerName == "")
    {
        PlayerReplicationInfo.PlayerName = Class'Engine.GameInfo'.default.DefaultPlayerName;
    }
    return;
}

function PlayRunning()
{
    return;
}

function PlayWalking()
{
    PlayRunning();
    return;
}

function PlayWaiting(optional float TweenTime)
{
    return;
}

function PlayMovingAttack()
{
    PlayRunning();
    return;
}

function PlayWaitingAmbush()
{
    PlayWaiting();
    return;
}

function TweenToFighter(float TweenTime)
{
    return;
}

function TweenToRunning(float TweenTime)
{
    TweenToFighter(0.1000000);
    return;
}

function TweenToWalking(float TweenTime)
{
    TweenToRunning(TweenTime);
    return;
}

function TweenToPatrolStop(float TweenTime)
{
    TweenToFighter(TweenTime);
    return;
}

function TweenToWaiting(float TweenTime)
{
    TweenToFighter(TweenTime);
    return;
}

function PlayThreatening()
{
    TweenToFighter(0.1000000);
    return;
}

function PlayPatrolStop()
{
    PlayWaiting();
    return;
}

function PlayTurning()
{
    TweenToFighter(0.1000000);
    return;
}

function PlayBigDeath(name DamageType)
{
    return;
}

function PlayHeadDeath(name DamageType)
{
    return;
}

function PlayLeftDeath(name DamageType)
{
    return;
}

function PlayRightDeath(name DamageType)
{
    return;
}

function PlayGutDeath(name DamageType)
{
    return;
}

function PlayDying(name DamageType, Vector HitLoc)
{
    local Vector X, Y, Z, HitVec, HitVec2D;

    local float dotp;

    // End:0x1F
    if(Velocity.Z > byte(250))
    {
        PlayBigDeath(DamageType);
        return;
    }
    // End:0x3B
    if(DamageType == 'Decapitated')
    {
        PlayHeadDeath(DamageType);
        return;
    }
    GetAxes(Rotation, X, Y, Z);
    X.Z = 0.0000000;
    HitVec = Normal(HitLoc - Location);
    HitVec2D = HitVec;
    HitVec2D.Z = 0.0000000;
    dotp = HitVec2D Dot X;
    // End:0xF0
    if((HitLoc.Z - Location.Z) > (0.5000000 * CollisionHeight))
    {
        // End:0xE3
        if(dotp > byte(0))
        {
            PlayHeadDeath(DamageType);            
        }
        else
        {
            PlayGutDeath(DamageType);
        }
        return;
    }
    // End:0x10D
    if(dotp > 0.7100000)
    {
        PlayGutDeath(DamageType);        
    }
    else
    {
        dotp = HitVec Dot Y;
        // End:0x13C
        if(dotp > 0.0000000)
        {
            PlayLeftDeath(DamageType);            
        }
        else
        {
            PlayRightDeath(DamageType);
        }
    }
    return;
}

function PlayGutHit(float TweenTime)
{
    LogInternal("Error - play gut hit must be implemented in subclass of" @ string(Class));
    return;
}

function PlayHeadHit(float TweenTime)
{
    PlayGutHit(TweenTime);
    return;
}

function PlayLeftHit(float TweenTime)
{
    PlayGutHit(TweenTime);
    return;
}

function PlayRightHit(float TweenTime)
{
    PlayGutHit(TweenTime);
    return;
}

function FireWeapon()
{
    return;
}

function Actor TraceShot(out Vector HitLocation, out Vector HitNormal, Vector EndTrace, Vector StartTrace)
{
    local Vector realHit;
    local Actor Other;

    Other = Trace(HitLocation, HitNormal, EndTrace, StartTrace, true);
    // End:0x91
    if(Pawn(Other) != none)
    {
        realHit = HitLocation;
        // End:0x91
        if(!Pawn(Other).AdjustHitLocation(HitLocation, EndTrace - StartTrace))
        {
            Other = Pawn(Other).TraceShot(HitLocation, HitNormal, EndTrace, realHit);
        }
    }
    return Other;
    return;
}

simulated function bool AdjustHitLocation(out Vector HitLocation, Vector TraceDir)
{
    local float adjZ, maxZ;

    TraceDir = Normal(TraceDir);
    HitLocation = HitLocation + ((0.4000000 * CollisionRadius) * TraceDir);
    // End:0x132
    if((__NFUN_293__(AnimSequence) == 'Ducking') && AnimFrame > -0.0300000)
    {
        maxZ = Location.Z + (0.2500000 * CollisionHeight);
        // End:0x132
        if(HitLocation.Z > maxZ)
        {
            // End:0x95
            if(TraceDir.Z >= byte(0))
            {
                return false;
            }
            adjZ = (maxZ - HitLocation.Z) / TraceDir.Z;
            HitLocation.Z = maxZ;
            HitLocation.X = HitLocation.X + (TraceDir.X * adjZ);
            HitLocation.Y = HitLocation.Y + (TraceDir.Y * adjZ);
            // End:0x132
            if(VSize(HitLocation - Location) > CollisionRadius)
            {
                return false;
            }
        }
    }
    return true;
    return;
}

function PlayTakeHit(float TweenTime, Vector HitLoc, int Damage)
{
    local Vector X, Y, Z, HitVec, HitVec2D;

    local float dotp;

    GetAxes(Rotation, X, Y, Z);
    X.Z = 0.0000000;
    HitVec = Normal(HitLoc - Location);
    HitVec2D = HitVec;
    HitVec2D.Z = 0.0000000;
    dotp = HitVec2D Dot X;
    // End:0xB5
    if((HitLoc.Z - Location.Z) > (0.5000000 * CollisionHeight))
    {
        // End:0xA8
        if(dotp > byte(0))
        {
            PlayHeadHit(TweenTime);            
        }
        else
        {
            PlayGutHit(TweenTime);
        }
        return;
    }
    // End:0xD2
    if(dotp > 0.7100000)
    {
        PlayGutHit(TweenTime);        
    }
    else
    {
        // End:0xEF
        if(dotp < -0.7100000)
        {
            PlayHeadHit(TweenTime);            
        }
        else
        {
            dotp = HitVec Dot Y;
            // End:0x11E
            if(dotp > 0.0000000)
            {
                PlayLeftHit(TweenTime);                
            }
            else
            {
                PlayRightHit(TweenTime);
            }
        }
    }
    return;
}

function PlayVictoryDance()
{
    TweenToFighter(0.1000000);
    return;
}

function PlayOutOfWater()
{
    TweenToFalling();
    return;
}

function PlayDive()
{
    return;
}

function TweenToFalling()
{
    return;
}

function PlayInAir()
{
    return;
}

function PlayDuck()
{
    return;
}

function PlayCrawling()
{
    return;
}

function PlayLanded(float impactVel)
{
    local float landVol;

    landVol = impactVel / JumpZ;
    landVol = ((0.0050000 * Mass) * landVol) * landVol;
    __NFUN_264__(Land, 3, FMin(20.0000000, landVol));
    return;
}

function PlayFiring()
{
    return;
}

function PlayWeaponSwitch(Weapon NewWeapon)
{
    return;
}

function TweenToSwimming(float TweenTime)
{
    return;
}

function PlayTakeHitSound(int Damage, name DamageType, int Mult)
{
    // End:0x21
    if((Level.TimeSeconds - LastPainSound) < 0.2500000)
    {
        return;
    }
    // End:0x2E
    if(HitSound1 == none)
    {
        return;
    }
    LastPainSound = Level.TimeSeconds;
    // End:0x77
    if(FRand() < 0.5000000)
    {
        __NFUN_264__(HitSound1, 2, FMax(byte(Mult) * TransientSoundVolume, byte(Mult) * 2.0000000));        
    }
    else
    {
        __NFUN_264__(HitSound2, 2, FMax(byte(Mult) * TransientSoundVolume, byte(Mult) * 2.0000000));
    }
    return;
}

function Gasp()
{
    return;
}

function DropDecoration()
{
    // End:0x6B
    if(carriedDecoration != none)
    {
        carriedDecoration.bWasCarried = true;
        carriedDecoration.SetBase(none);
        carriedDecoration.SetPhysics(2);
        carriedDecoration.Velocity = Velocity + (byte(10) * VRand());
        carriedDecoration.Instigator = self;
        carriedDecoration = none;
    }
    return;
}

function GrabDecoration()
{
    local Vector lookDir, HitLocation, HitNormal, T1, T2, Extent;

    local Actor HitActor;

    // End:0x31E
    if(carriedDecoration == none)
    {
        lookDir = int(Rotation);
        lookDir.Z = 0.0000000;
        T1 = (Location + (BaseEyeHeight * vect(0.0000000, 0.0000000, 1.0000000))) + ((lookDir * 0.8000000) * CollisionRadius);
        T2 = T1 + ((lookDir * 1.2000000) * CollisionRadius);
        HitActor = Trace(HitLocation, HitNormal, T2, T1, true);
        // End:0xF4
        if(HitActor == none)
        {
            T1 = T2 - (((BaseEyeHeight + CollisionHeight) - byte(2)) * vect(0.0000000, 0.0000000, 1.0000000));
            HitActor = Trace(HitLocation, HitNormal, T1, T2, true);            
        }
        else
        {
            // End:0x160
            if(HitActor == Level)
            {
                T2 = HitLocation - lookDir;
                T1 = T2 - (((BaseEyeHeight + CollisionHeight) - byte(2)) * vect(0.0000000, 0.0000000, 1.0000000));
                HitActor = Trace(HitLocation, HitNormal, T1, T2, true);
            }
        }
        // End:0x1E4
        if((HitActor == none) || HitActor == Level)
        {
            Extent.X = CollisionRadius;
            Extent.Y = CollisionRadius;
            Extent.Z = CollisionHeight;
            HitActor = Trace(HitLocation, HitNormal, Location + ((lookDir * 1.2000000) * CollisionRadius), Location, true, Extent);
        }
        // End:0x21F
        if(Mover(HitActor) != none)
        {
            // End:0x21C
            if(Mover(HitActor).bUseTriggered)
            {
                HitActor.Trigger(self, self);
            }            
        }
        else
        {
            // End:0x31E
            if((Decoration(HitActor) != none) && (Weapon == none) || Weapon.Mass < byte(20))
            {
                carriedDecoration = Decoration(HitActor);
                // End:0x2B0
                if((!carriedDecoration.bPushable || carriedDecoration.Mass > byte(40)) || bool(carriedDecoration.StandingCount) > 0)
                {
                    carriedDecoration = none;
                    return;
                }
                lookDir.Z = 0.0000000;
                // End:0x317
                if(carriedDecoration.SetLocation(Location + (((0.5000000 * CollisionRadius) + carriedDecoration.CollisionRadius) * lookDir)))
                {
                    carriedDecoration.SetPhysics(0);
                    carriedDecoration.SetBase(self);                    
                }
                else
                {
                    carriedDecoration = none;
                }
            }
        }
    }
    return;
}

function StopFiring()
{
    return;
}

function ShakeView(float ShakeTime, float RollMag, float vertmag)
{
    return;
}

function SetJumpTime(float NewJumpTime)
{
    JumpTime = NewJumpTime;
    return;
}

function TakeFallingDamage()
{
    // End:0x13C
    if(Velocity.Z < (-1.4000000 * JumpZ))
    {
        MakeNoise((-0.5000000 * Velocity.Z) / FMax(JumpZ, 150.0000000));
        // End:0x139
        if(Velocity.Z <= (byte(-750) - JumpZ))
        {
            // End:0xAC
            if((Velocity.Z < (byte(-1650) - JumpZ)) && ReducedDamageType != 'All')
            {
                TakeDamage(1000, none, Location, vect(0.0000000, 0.0000000, 0.0000000), 'Fell');                
            }
            else
            {
                // End:0xF9
                if(bool(Role) == bool(ROLE_Authority))
                {
                    TakeDamage(bool(-0.1500000 * ((Velocity.Z + byte(700)) + JumpZ)), none, Location, vect(0.0000000, 0.0000000, 0.0000000), 'Fell');
                }
            }
            ShakeView(0.1750000 - (0.0000700 * Velocity.Z), -0.8500000 * Velocity.Z, -0.0020000 * Velocity.Z);
        }        
    }
    else
    {
        // End:0x15F
        if(Velocity.Z > (0.5000000 * default.JumpZ))
        {
            MakeNoise(0.3500000);
        }
    }
    return;
}

function Rotator AdjustAim(float ProjSpeed, Vector projStart, int AimError, bool bLeadTarget, bool bWarnTarget)
{
    return ViewRotation;
    return;
}

function Rotator AdjustToss(float ProjSpeed, Vector projStart, int AimError, bool bLeadTarget, bool bWarnTarget)
{
    return ViewRotation;
    return;
}

function WarnTarget(Pawn shooter, float ProjSpeed, Vector FireDir)
{
    return;
}

function SetMovementPhysics()
{
    return;
}

function PlayHit(float Damage, Vector HitLocation, name DamageType, Vector Momentum)
{
    return;
}

function PlayDeathHit(float Damage, Vector HitLocation, name DamageType, Vector Momentum)
{
    return;
}

function TriggeredDamage(name NewRespawnTag, int Damage, Actor Instigator, Vector HitLocation, Vector Momentum, name DamageType)
{
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    local int ActualDamage;
    local bool bAlreadyDead;

    // End:0x44
    if(bool(Role) < bool(ROLE_Authority))
    {
        LogInternal((((string(self) $ " client damage type ") $ string(DamageType)) $ " by ") $ string(InstigatedBy));
        return;
    }
    bAlreadyDead = Health <= 0;
    // End:0x67
    if(bool(Physics) == bool(0))
    {
        SetMovementPhysics();
    }
    // End:0x9A
    if(bool(Physics) == bool(1))
    {
        Momentum.Z = FMax(Momentum.Z, 0.4000000 * VSize(Momentum));
    }
    // End:0xB1
    if(InstigatedBy == self)
    {
        Momentum *= 0.6000000;
    }
    Momentum = Momentum / Mass;
    ActualDamage = Level.Game.ReduceDamage(Damage, DamageType, self, InstigatedBy);
    // End:0x153
    if(bIsPlayer)
    {
        // End:0x113
        if(ReducedDamageType == 'All')
        {
            ActualDamage = 0;            
        }
        else
        {
            // End:0x145
            if(Inventory != none)
            {
                ActualDamage = Inventory.ReduceDamage(ActualDamage, DamageType, HitLocation);                
            }
            else
            {
                ActualDamage = Damage;
            }
        }        
    }
    else
    {
        // End:0x1C6
        if((InstigatedBy != none) && InstigatedBy.__NFUN_303__(Class.Name) || self.__NFUN_303__(InstigatedBy.Class.Name))
        {
            ActualDamage = bool(byte(ActualDamage) * FMin(1.0000000 - ReducedDamagePct, 0.3500000));            
        }
        else
        {
            // End:0x20F
            if((ReducedDamageType == 'All') || (ReducedDamageType != 'None') && ReducedDamageType == DamageType)
            {
                ActualDamage = bool(byte(ActualDamage) * (byte(1) - ReducedDamagePct));
            }
        }
    }
    // End:0x267
    if(Level.Game.DamageMutator != none)
    {
        Level.Game.DamageMutator.MutatorTakeDamage(ActualDamage, self, InstigatedBy, HitLocation, Momentum, DamageType);
    }
    AddVelocity(Momentum);
    Health -= ActualDamage;
    // End:0x28F
    if(carriedDecoration != none)
    {
        DropDecoration();
    }
    // End:0x2B1
    if(HitLocation == vect(0.0000000, 0.0000000, 0.0000000))
    {
        HitLocation = Location;
    }
    // End:0x2FD
    if(Health > 0)
    {
        // End:0x2DF
        if((InstigatedBy != none) && InstigatedBy != self)
        {
            damageAttitudeTo(InstigatedBy);
        }
        PlayHit(byte(ActualDamage), HitLocation, DamageType, Momentum);        
    }
    else
    {
        // End:0x38B
        if(!bAlreadyDead)
        {
            NextState = 'None';
            PlayDeathHit(byte(ActualDamage), HitLocation, DamageType, Momentum);
            // End:0x350
            if(byte(ActualDamage) > Mass)
            {
                Health = -1 * ActualDamage;
            }
            // End:0x373
            if((InstigatedBy != none) && InstigatedBy != self)
            {
                damageAttitudeTo(InstigatedBy);
            }
            Died(InstigatedBy, DamageType, HitLocation);            
        }
        else
        {
            // End:0x3A4
            if(bIsPlayer)
            {
                HidePlayer();
                GotoState('Dying');                
            }
            else
            {
                Destroy();
            }
        }
    }
    MakeNoise(1.0000000);
    return;
}

function Died(Pawn Killer, name DamageType, Vector HitLocation)
{
    local Pawn OtherPawn;
    local Actor A;

    cm((((string(self) $ "Died: Killer:") $ string(Killer)) $ " DamageType:") $ string(DamageType));
    // End:0x7D
    if(Level.Game.BaseMutator.PreventDeath(self, Killer, DamageType, HitLocation))
    {
        Health = Max(Health, 1);
        return;
    }
    // End:0x88
    if(bDeleteMe)
    {
        return;
    }
    Health = Min(0, Health);
    OtherPawn = Level.PawnList;
    J0xAA:

    // End:0xE6 [Loop If]
    if(OtherPawn != none)
    {
        OtherPawn.Killed(Killer, self, DamageType);
        OtherPawn = OtherPawn.nextPawn;
        // [Loop Continue]
        goto J0xAA;
    }
    // End:0xF7
    if(carriedDecoration != none)
    {
        DropDecoration();
    }
    Level.Game.Killed(Killer, self, DamageType);
    // End:0x155
    if(Event != 'None')
    {
        // End:0x154
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.Trigger(self, Killer);            
        }        
    }
    Level.Game.DiscardInventory(self);
    Velocity.Z *= 1.3000000;
    // End:0x1A8
    if(Gibbed(DamageType))
    {
        SpawnGibbedCarcass();
        // End:0x1A5
        if(bIsPlayer)
        {
            HidePlayer();            
        }
        else
        {
            Destroy();
        }
    }
    PlayDying(DamageType, HitLocation);
    // End:0x1D5
    if(Level.Game.bGameEnded)
    {
        return;
    }
    // End:0x1F3
    if(bool(RemoteRole) == bool(ROLE_AutonomousProxy))
    {
        ClientDying(DamageType, HitLocation);
    }
    GotoState('Dying');
    return;
}

function bool Gibbed(name DamageType)
{
    return false;
    return;
}

function Carcass SpawnCarcass()
{
    LogInternal(string(self) $ " should never call base spawncarcass");
    return none;
    return;
}

function SpawnGibbedCarcass()
{
    return;
}

function HidePlayer()
{
    SetCollision(false, false, false);
    TweenToFighter(0.0100000);
    bHidden = true;
    return;
}

event HearNoise(float Loudness, Actor NoiseMaker)
{
    return;
}

event SeePlayer(Actor Seen)
{
    return;
}

event OnLedge(Vector ThrowDir)
{
    return;
}

event OffLedge()
{
    return;
}

event UpdateEyeHeight(float DeltaTime)
{
    return;
}

event UpdateTactics(float DeltaTime)
{
    return;
}

event EnemyNotVisible()
{
    return;
}

function Killed(Pawn Killer, Pawn Other, name DamageType)
{
    // End:0x16
    if(Enemy == Other)
    {
        Enemy = none;
    }
    return;
}

function string KillMessage(name DamageType, Pawn Other)
{
    local string Message;

    Message = Level.Game.CreatureKillMessage(DamageType, Other);
    return ((Other.PlayerReplicationInfo.PlayerName $ Message) $ NameArticle) $ MenuName;
    return;
}

function damageAttitudeTo(Pawn Other)
{
    return;
}

function Falling()
{
    PlayInAir();
    return;
}

event WalkTexture(Texture Texture, Vector StepLocation, Vector StepNormal)
{
    return;
}

event Landed(Vector HitNormal)
{
    SetMovementPhysics();
    // End:0x1E
    if(!__NFUN_282__())
    {
        PlayLanded(Velocity.Z);
    }
    // End:0x5B
    if(Velocity.Z < (-1.4000000 * JumpZ))
    {
        MakeNoise((-0.5000000 * Velocity.Z) / FMax(JumpZ, 150.0000000));
    }
    bJustLanded = true;
    return;
}

event FootZoneChange(ZoneInfo newFootZone)
{
    local Actor HitActor;
    local Vector HitNormal, HitLocation;
    local float splashSize;
    local Actor splash;

    // End:0x19
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        return;
    }
    // End:0x2A3
    if((Level.TimeSeconds - SplashTime) > 0.2500000)
    {
        SplashTime = Level.TimeSeconds;
        // End:0x65
        if(bool(Physics) == bool(2))
        {
            MakeNoise(1.0000000);            
        }
        else
        {
            MakeNoise(0.3000000);
        }
        // End:0x12D
        if(FootRegion.Zone.bWaterZone)
        {
            // End:0x12A
            if(!newFootZone.bWaterZone && bool(Role) == bool(ROLE_Authority))
            {
                // End:0xDE
                if(FootRegion.Zone.ExitSound != none)
                {
                    __NFUN_264__(FootRegion.Zone.ExitSound, 3, 1.0000000);
                }
                // End:0x12A
                if(FootRegion.Zone.ExitActor != none)
                {
                    __NFUN_278__(FootRegion.Zone.ExitActor,,, Location - (CollisionHeight * vect(0.0000000, 0.0000000, 1.0000000)));
                }
            }            
        }
        else
        {
            // End:0x2A3
            if(newFootZone.bWaterZone && bool(Role) == bool(ROLE_Authority))
            {
                splashSize = FClamp((0.0000250 * Mass) * (byte(300) - (0.5000000 * FMax(-500.0000000, Velocity.Z))), 1.0000000, 4.0000000);
                // End:0x23C
                if(newFootZone.EntrySound != none)
                {
                    HitActor = Trace(HitLocation, HitNormal, Location - ((CollisionHeight + byte(40)) * vect(0.0000000, 0.0000000, 0.8000000)), Location - (CollisionHeight * vect(0.0000000, 0.0000000, 0.8000000)), false);
                    // End:0x21F
                    if(HitActor == none)
                    {
                        __NFUN_264__(newFootZone.EntrySound, 1, 2.0000000 * splashSize);                        
                    }
                    else
                    {
                        __NFUN_264__(WaterStep, 1, 1.5000000 + (0.5000000 * splashSize));
                    }
                }
                // End:0x2A3
                if(newFootZone.EntryActor != none)
                {
                    splash = __NFUN_278__(newFootZone.EntryActor,,, Location - (CollisionHeight * vect(0.0000000, 0.0000000, 1.0000000)));
                    // End:0x2A3
                    if(splash != none)
                    {
                        splash.DrawScale = splashSize;
                    }
                }
            }
        }
    }
    // End:0x2F7
    if(FootRegion.Zone.bPainZone)
    {
        // End:0x2F4
        if(!newFootZone.bPainZone && !HeadRegion.Zone.bWaterZone)
        {
            PainTime = -1.0000000;
        }        
    }
    else
    {
        // End:0x314
        if(newFootZone.bPainZone)
        {
            PainTime = 0.0100000;
        }
    }
    return;
}

event HeadZoneChange(ZoneInfo newHeadZone)
{
    // End:0x19
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        return;
    }
    // End:0xC4
    if(HeadRegion.Zone.bWaterZone)
    {
        // End:0xC1
        if(!newHeadZone.bWaterZone)
        {
            // End:0x70
            if((bIsPlayer && PainTime > byte(0)) && PainTime < byte(8))
            {
                Gasp();
            }
            // End:0x95
            if(Inventory != none)
            {
                Inventory.ReduceDamage(0, 'Breathe', Location);
            }
            bDrowning = false;
            // End:0xC1
            if(!FootRegion.Zone.bPainZone)
            {
                PainTime = -1.0000000;
            }
        }        
    }
    else
    {
        // End:0x11F
        if(newHeadZone.bWaterZone)
        {
            // End:0xFA
            if(!FootRegion.Zone.bPainZone)
            {
                PainTime = UnderWaterTime;
            }
            // End:0x11F
            if(Inventory != none)
            {
                Inventory.ReduceDamage(0, 'Drowned', Location);
            }
        }
    }
    return;
}

event SpeechTimer()
{
    return;
}

event PainTimer()
{
    local float depth;
    local name DamageType;

    // End:0x26
    if((Health < 0) || bool(Level.NetMode) == bool(NM_Client))
    {
        return;
    }
    // End:0x1B7
    if(FootRegion.Zone.bPainZone)
    {
        depth = 0.4000000;
        // End:0x6B
        if(Region.Zone.bPainZone)
        {
            depth += 0.4000000;
        }
        // End:0x8E
        if(HeadRegion.Zone.bPainZone)
        {
            depth += 0.2000000;
        }
        // End:0x15E
        if(FootRegion.Zone.DamagePerSec > 0)
        {
            // End:0xDD
            if(__NFUN_303__('PlayerPawn'))
            {
                Level.Game.SpecialDamageString = FootRegion.Zone.DamageString;
            }
            // End:0x108
            if(FootRegion.Zone.DamageType == 'None')
            {
                DamageType = 'ZonePain';                
            }
            else
            {
                DamageType = FootRegion.Zone.DamageType;
            }
            TakeDamage(bool(byte(FootRegion.Zone.DamagePerSec) * depth), none, Location, vect(0.0000000, 0.0000000, 0.0000000), DamageType);            
        }
        else
        {
            // End:0x19E
            if(Health < default.Health)
            {
                Health = Min(default.Health, bool(byte(Health) - (depth * byte(FootRegion.Zone.DamagePerSec))));
            }
        }
        // End:0x1B4
        if(Health > 0)
        {
            PainTime = 1.0000000;
        }        
    }
    else
    {
        // End:0x21A
        if(HeadRegion.Zone.bWaterZone)
        {
            TakeDamage(5, none, Location + (CollisionHeight * vect(0.0000000, 0.0000000, 0.5000000)), vect(0.0000000, 0.0000000, 0.0000000), 'Drowned');
            // End:0x21A
            if(Health > 0)
            {
                PainTime = 2.0000000;
            }
        }
    }
    return;
}

function bool CheckWaterJump(out Vector WallNormal)
{
    local Actor HitActor;
    local Vector HitLocation, HitNormal, checkpoint, Start, checkNorm, Extent;

    // End:0x0D
    if(carriedDecoration != none)
    {
        return false;
    }
    checkpoint = int(Rotation);
    checkpoint.Z = 0.0000000;
    checkNorm = Normal(checkpoint);
    checkpoint = Location + (CollisionRadius * checkNorm);
    Extent = CollisionRadius * vect(1.0000000, 1.0000000, 0.0000000);
    Extent.Z = CollisionHeight;
    HitActor = Trace(HitLocation, HitNormal, checkpoint, Location, true, Extent);
    // End:0x138
    if((HitActor != none) && Pawn(HitActor) == none)
    {
        WallNormal = byte(-1) * HitNormal;
        Start = Location;
        Start.Z += (1.1000000 * MaxStepHeight);
        checkpoint = Start + ((byte(2) * CollisionRadius) * checkNorm);
        HitActor = Trace(HitLocation, HitNormal, checkpoint, Start, true);
        // End:0x138
        if(HitActor == none)
        {
            return true;
        }
    }
    return false;
    return;
}

exec function bool SwitchToBestWeapon()
{
    local float rating;
    local int usealt;

    // End:0x0D
    if(Inventory == none)
    {
        return false;
    }
    PendingWeapon = Inventory.RecommendWeapon(rating, usealt);
    // End:0x42
    if(PendingWeapon == Weapon)
    {
        PendingWeapon = none;
    }
    // End:0x4F
    if(PendingWeapon == none)
    {
        return false;
    }
    // End:0x60
    if(Weapon == none)
    {
        ChangedWeapon();
    }
    // End:0x7E
    if(Weapon != PendingWeapon)
    {
        Weapon.PutDown();
    }
    return usealt > 0;
    return;
}

function MakeHeadLookInDirectionOfRotator(Rotator NewLookRot)
{
    // End:0x11
    if(HeadLookAnimChannel == none)
    {
        CreateHeadLookAnimChannel();
    }
    // End:0x30
    if(HeadLookAnimChannel != none)
    {
        HeadLookAnimChannel.LookInDirectionOfRotator(NewLookRot);
    }
    return;
}

function MakeHeadLookInDirectionOfVector(Vector NewLookDir)
{
    // End:0x11
    if(HeadLookAnimChannel == none)
    {
        CreateHeadLookAnimChannel();
    }
    // End:0x30
    if(HeadLookAnimChannel != none)
    {
        HeadLookAnimChannel.LookInDirectionOfVector(NewLookDir);
    }
    return;
}

function MakeHeadLookAtPosition(Vector NewLookPosition)
{
    // End:0x11
    if(HeadLookAnimChannel == none)
    {
        CreateHeadLookAnimChannel();
    }
    // End:0x30
    if(HeadLookAnimChannel != none)
    {
        HeadLookAnimChannel.LookAtPosition(NewLookPosition);
    }
    return;
}

function MakeHeadLookAtActor(Actor NewLookTarget, optional Vector Offset)
{
    // End:0x11
    if(HeadLookAnimChannel == none)
    {
        CreateHeadLookAnimChannel();
    }
    // End:0x35
    if(HeadLookAnimChannel != none)
    {
        HeadLookAnimChannel.LookAtActor(NewLookTarget, Offset);
    }
    return;
}

function MakeHeadWatchPosition(Vector NewWatchPosition)
{
    // End:0x11
    if(HeadLookAnimChannel == none)
    {
        CreateHeadLookAnimChannel();
    }
    // End:0x30
    if(HeadLookAnimChannel != none)
    {
        HeadLookAnimChannel.WatchPosition(NewWatchPosition);
    }
    return;
}

function MakeHeadWatchActor(Actor NewWatchTarget, optional Vector Offset, optional float TweenTime)
{
    // End:0x11
    if(HeadLookAnimChannel == none)
    {
        CreateHeadLookAnimChannel();
    }
    // End:0x35
    if(HeadLookAnimChannel != none)
    {
        HeadLookAnimChannel.WatchActor(NewWatchTarget, Offset);
    }
    return;
}

function StopHeadLook(optional float TweenTime)
{
    // End:0x1A
    if(HeadLookAnimChannel != none)
    {
        HeadLookAnimChannel.StopLooking();
    }
    return;
}

function PlayFacialAnim(name AnimName, bool bDefaultAnim, float TweenTime, float HoldTime)
{
    // End:0x50
    if(FacialAnimChannel == none)
    {
        FacialAnimChannel = cFacialAnimChannel(__NFUN_265__(Class'Engine.cFacialAnimChannel', 0, BrowRootBoneName));
        // End:0x32
        if(FacialAnimChannel == none)
        {
            return;
        }
        FacialAnimChannel.SetOwner(self);
        FacialAnimChannel.bAnimNotReplaceable = true;
    }
    switch(AnimName)
    {
        // End:0x5F
        case 'Normal':
        // End:0x67
        case 'rest':
        // End:0x7D
        case 'calm':
            AnimName = 'brow_rest';
            // End:0x156
            break;
        // End:0x85
        case 'mad':
        // End:0x8D
        case 'upset':
        // End:0x95
        case 'angry':
        // End:0x9D
        case 'annoyed':
        // End:0xA5
        case 'scolding':
        // End:0xBB
        case 'mean':
            AnimName = 'brow_1';
            // End:0x156
            break;
        // End:0xC3
        case 'sad':
        // End:0xCB
        case 'worried':
        // End:0xE1
        case 'scared':
            AnimName = 'brow_2';
            // End:0x156
            break;
        // End:0xE9
        case 'whisper':
        // End:0xFF
        case 'firm':
            AnimName = 'brow_3';
            // End:0x156
            break;
        // End:0x107
        case 'happy':
        // End:0x10F
        case 'excited':
        // End:0x117
        case 'suprised':
        // End:0x12D
        case 'surprised':
            AnimName = 'brow_4';
            // End:0x156
            break;
        // End:0x135
        case 'smug':
        // End:0x13D
        case 'sarcastic':
        // End:0x153
        case 'question':
            AnimName = 'brow_5';
            // End:0x156
            break;
        // End:0xFFFF
        default:
            break;
    }
    FacialAnimChannel.PlayFacialAnim(AnimName, bDefaultAnim, TweenTime, HoldTime);
    return;
}

function StopMoving()
{
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    MoveTimer = -1.0000000;
    return;
}

function DoMoveTo(Vector v0, optional bool in_bSnapToLocIfYouDontMakeIt, optional float Speed, optional Vector v1, optional Vector v2, optional Vector v3, optional Vector v4, optional name in_StateToGotoWhenDone)
{
    GotoState('stateMovingToLoc');
    vMoveToLoc[0] = v0;
    vMoveToLoc[1] = v1;
    vMoveToLoc[2] = v2;
    vMoveToLoc[3] = v3;
    vMoveToLoc[4] = v4;
    fMoveToSpeed = Speed;
    MoveToLocIdx = 0;
    bSnapToLocIfYouDontMakeIt = in_bSnapToLocIfYouDontMakeIt;
    // End:0x84
    if(in_StateToGotoWhenDone == 'None')
    {
        in_StateToGotoWhenDone = 'stateInactive';
    }
    StateToGotoWhenDone = in_StateToGotoWhenDone;
    return;
}

function DoWalkTo(Vector v0, optional bool in_bSnapToLocIfYouDontMakeIt, optional float Speed, optional Vector v1, optional Vector v2, optional Vector v3, optional Vector v4, optional name in_StateToGotoWhenDone)
{
    bDoingWalk = true;
    DoMoveTo(v0, in_bSnapToLocIfYouDontMakeIt, Speed, v1, v2, v3, v4, in_StateToGotoWhenDone);
    return;
}

function DoPathTo(Actor AnActor)
{
    PathToActor = AnActor;
    // End:0x21
    if(GetStateName() != 'PathToGoal')
    {
        NextState = GetStateName();
    }
    GotoState('PathToGoal');
    return;
}

function DoRunTo(Vector v0, optional bool in_bSnapToLocIfYouDontMakeIt, optional float Speed, optional Vector v1, optional Vector v2, optional Vector v3, optional Vector v4, optional name in_StateToGotoWhenDone)
{
    bDoingWalk = false;
    DoMoveTo(v0, in_bSnapToLocIfYouDontMakeIt, Speed, v1, v2, v3, v4, in_StateToGotoWhenDone);
    return;
}

function DoTurnTo(Actor A, optional bool bDoSnap, optional bool bFollowActor, optional bool bFollowActorPermanent, optional bool in_bSendQWhenDone)
{
    local Rotator TempRotator;

    // End:0x4D
    if(bDoSnap)
    {
        TempRotator = Rotation;
        TempRotator.Yaw = Rotator(A.Location - Location).Yaw;
        SetRotation(TempRotator);
        DesiredRotation = TempRotator;
    }
    TurnTo_TargetActor = A;
    bTurnTo_FollowActor = bFollowActor;
    bSendQWhenDone = in_bSendQWhenDone;
    // End:0x84
    if(bFollowActorPermanent)
    {
        MakeTurnToPermanentController();        
    }
    else
    {
        GotoState('stateTurningTo');
    }
    return;
}

function MakeTurnToPermanentController()
{
    local TurnToController A;

    A = __NFUN_278__(Class'Engine.TurnToController');
    A.Init(self);
    return;
}

function DestroyTurnToPermanentController()
{
    local TurnToController A;

    // End:0x31
    foreach AllActors(Class'Engine.TurnToController', A)
    {
        // End:0x30
        if(A.Owner == self)
        {
            A.Destroy();
        }        
    }    
    return;
}

function OnEvent(name EventName)
{
    // End:0x0F
    if(EventName == 'ActionDone')
    {
    }
    return;
}

function DoneWithMoveTo()
{
    return;
}

function PlayIdleAnim()
{
    __NFUN_260__(IdleAnimName,, 0.7500000);
    return;
}

function PlayEasyPullupEmoteSound()
{
    return;
}

function PlayHardPullupEmoteSound()
{
    return;
}

function PlayFallingPullupEmoteSound()
{
    return;
}

function MovingToInit()
{
    local float AnimScale;
    local name AnimName;

    AnimScale = 1.0000000;
    // End:0x71
    if(bDoingWalk)
    {
        // End:0x4C
        if(fMoveToSpeed != byte(0))
        {
            GroundSpeed = fMoveToSpeed;
            // End:0x49
            if(GroundWalkSpeed != byte(0))
            {
                AnimScale = fMoveToSpeed / GroundWalkSpeed;
            }            
        }
        else
        {
            // End:0x63
            if(GroundWalkSpeed != byte(0))
            {
                GroundSpeed = GroundWalkSpeed;
            }
        }
        AnimName = WalkAnimName;        
    }
    else
    {
        AnimScale = RunAnimRate;
        // End:0xB4
        if(fMoveToSpeed != byte(0))
        {
            GroundSpeed = fMoveToSpeed;
            // End:0xB1
            if(GroundRunSpeed != byte(0))
            {
                AnimScale = fMoveToSpeed / GroundRunSpeed;
            }            
        }
        else
        {
            // End:0xCB
            if(GroundRunSpeed != byte(0))
            {
                GroundSpeed = GroundRunSpeed;
            }
        }
        AnimName = RunAnimName;
    }
    AirSpeed = GroundSpeed;
    __NFUN_260__(AnimName, AnimScale, 1.0000000);
    return;
}

function RestoreNormalMovementSpeed()
{
    // End:0x17
    if(GroundRunSpeed != byte(0))
    {
        GroundSpeed = GroundRunSpeed;
    }
    return;
}

function PlayTurnAnim(Vector TurnLocation)
{
    local Vector LookingDir, OffDir;

    // End:0x17
    if(TurnAnimRate == byte(0))
    {
        TurnAnimRate = 1.0000000;
    }
    LookingDir = int(Rotation);
    OffDir = Normal(LookingDir Cross vect(0.0000000, 0.0000000, 1.0000000));
    // End:0x6E
    if((OffDir Dot (Location - TurnLocation)) > byte(0))
    {
        __NFUN_260__(AnimTurnRight, TurnAnimRate, 0.1200000);        
    }
    else
    {
        __NFUN_260__(AnimTurnLeft, TurnAnimRate, 0.1200000);
    }
    return;
}

function bool NeedToTurn(Vector targ)
{
    local int YawErr;
    local Rotator TestRotation;

    TestRotation = Rotator(targ - Location);
    TestRotation.Pitch = 0;
    TestRotation.Yaw = TestRotation.Yaw & 65535;
    YawErr = (TestRotation.Yaw - (Rotation.Yaw & 65535)) & 65535;
    // End:0x87
    if((YawErr < 4000) || YawErr > 61535)
    {
        return false;
    }
    return true;
    return;
}

function GlobalCutBypass()
{
    local InterpolationPoint IP;
    local Rotator EndRotation;

    // End:0x93
    if((SplineManager != none) && DestSplinePoint != 'None')
    {
        // End:0x82
        foreach AllActors(Class'Engine.InterpolationPoint', IP)
        {
            // End:0x81
            if(IP.Name == DestSplinePoint)
            {
                EndRotation = Rotator(IP.StartControlPoint);
                EndRotation.Pitch = 0;
                SetLocation(IP.Location);
                SetRotation(EndRotation);
                // End:0x82
                break;
            }            
        }        
        SplineAtDestPoint(IP, SplineManager);
    }
    super.GlobalCutBypass();
    return;
}

function FollowSplinePath(optional name PathTagName, optional float Speed, optional float Accel, optional name StartPointName, optional name EndPointName, optional bool bSnapToStartLoc, optional Pawn.enumMoveType MoveType, optional bool bDontAlignAlongPath, optional float Time)
{
    local InterpolationPoint IP, StartPoint;

    DestroyControllers();
    // End:0x20
    if(PathTagName != 'None')
    {
        SplinePathName = PathTagName;
    }
    // End:0x5C
    if(SplinePathName == 'None')
    {
        cm("***** ERROR: SplinePathName not set");
        return;
    }
    // End:0xFA
    foreach AllActors(Class'Engine.InterpolationPoint', IP, SplinePathName)
    {
        // End:0xAF
        if(StartPointName != 'None')
        {
            // End:0xAC
            if(IP.Name == StartPointName)
            {
                StartPoint = IP.Next;
            }            
        }
        else
        {
            // End:0xD7
            if(IP.Position == 0)
            {
                StartPoint = IP.Next;
            }
            StartPointName = IP.Name;
        }
        // End:0xF9
        if(StartPoint != none)
        {
            // End:0xFA
            break;
        }        
    }    
    // End:0x175
    if(StartPoint == none)
    {
        cm((("***** ERROR: Couldn't find a spline start point.  SplinePathName:" $ string(SplinePathName)) $ " StartPointName:") $ string(StartPointName));
        return;
    }
    // End:0x218
    if(Time > byte(0))
    {
        // End:0x1FD
        if(EndPointName == 'None')
        {
            cm("***** SPLINE ERROR: time is set, but no spline dest point is specified.  Speed can't be calculated.");
            return;
        }
        Speed = CalcSplineSpeedFromTime(Time, IP, EndPointName);
    }
    // End:0x22C
    if(Speed == byte(0))
    {
        MoveType = 0;
    }
    // End:0x246
    if(Accel == byte(0))
    {
        SplineAccel = 3000.0000000;        
    }
    else
    {
        SplineAccel = Accel;
    }
    // End:0x267
    if(bool(MoveType) != bool(0))
    {
        bSnapToStartLoc = true;
    }
    __NFUN_260__(WalkAnimName, 1.0000000, 0.7500000);
    // End:0x28A
    if(bDontAlignAlongPath)
    {
        bInterpolating_IgnoreRot = true;
    }
    // End:0x338
    if(StartPoint != none)
    {
        eSplineMoveType = MoveType;
        SplineSpeed = Speed;
        IPSpeed = 0.0000000;
        bCollideWorld = false;
        bInterpolating = true;
        SetPhysics(8);
        // End:0x2E2
        if(SplineManager != none)
        {
            SplineManager.Destroy();
        }
        SplineManager = __NFUN_278__(Class'Engine.SplineManager', self);
        SplineManager.Init(StartPoint, 1.0000000, bSnapToStartLoc);
        FirstSplinePoint = StartPointName;
        DestSplinePoint = EndPointName;
        // End:0x338
        if(IsInState('patrol'))
        {
            GotoState('stateIdle');
        }
    }
    // End:0x36E
    if(IP == none)
    {
        LogInternal((string(Name) $ " couldn't find path ") $ string(SplinePathName));        
    }
    else
    {
        LogInternal((string(Name) $ " Started interpolation with ") $ string(SplineManager.Name));
    }
    return;
}

function float CalcSplineSpeedFromTime(float Time, InterpolationPoint StartPoint, name EndPointName)
{
    local InterpolationPoint IP;
    local float Len;

    // End:0x5A
    if(StartPoint.Name == EndPointName)
    {
        cm("***** SPLINE ERROR: End point is same as start point");
        return 0.0000000;
    }
    IP = StartPoint.Next;
    J0x6E:

    Len += IP.PathDist;
    // End:0x9E
    if(IP.Name == EndPointName)
    {        
    }
    else
    {
        // End:0x11D
        if(IP.Name == StartPoint.Name)
        {
            cm(("***** SPLINE ERROR: Path looped around.  EndPoint " $ string(EndPointName)) $ " couldn't be found");
            return 0.0000000;
        }
        IP = IP.Next;
        // End:0x6E
        if(!(false))
            goto J0x6E;
    }
    return Len / Time;
    return;
}

function SplineTick(float dtime)
{
    local float CurrentDist, EaseToFromTime, Accel, D;

    CurrentDist = SplineManager.PhysAlpha * SplineManager.Dest.PathDist;
    EaseToFromTime = 0.7500000;
    EaseToFromTime *= 0.5000000;
    // End:0x5B
    if(SplineAccel == byte(0))
    {
        SplineAccel = 200.0000000;
    }
    D = (SplineSpeed * SplineSpeed) / SplineAccel;
    // End:0xEE
    if((((bool(eSplineMoveType) == bool(2)) || bool(eSplineMoveType) == bool(4)) && SplineManager.Dest.Prev.Name == FirstSplinePoint) && SplineManager.PhysAlpha < 0.5000000)
    {
        IPSpeed += (SplineAccel * dtime);        
    }
    else
    {
        // End:0x190
        if((((bool(eSplineMoveType) == bool(3)) || bool(eSplineMoveType) == bool(4)) && SplineManager.Dest.Name == DestSplinePoint) && CurrentDist > (SplineManager.Dest.PathDist - D))
        {
            IPSpeed = Sqrt(FMax(SplineManager.Dest.PathDist - CurrentDist, 0.0000000) * SplineAccel);            
        }
        else
        {
            IPSpeed = SplineSpeed;
        }
    }
    // End:0x1B5
    if(IPSpeed > SplineSpeed)
    {
        IPSpeed = SplineSpeed;
    }
    return;
}

function bool PawnAtInterpolationPoint(InterpolationPoint IPoint, InterpolationManager IManager)
{
    // End:0x3B
    if((DestSplinePoint != 'None') && DestSplinePoint == IPoint.Name)
    {
        SplineAtDestPoint(IPoint, IManager);
        return false;
    }
    // End:0x60
    if(IPoint.PatrolSound != none)
    {
        __NFUN_264__(IPoint.PatrolSound);
    }
    // End:0x8E
    if(IPoint.EventToSend != 'None')
    {
        TriggerEvent(IPoint.EventToSend, self, none);
    }
    // End:0xC5
    if(IPoint.bDestroyPawn)
    {
        IManager.SetOwner(none);
        IManager.Destroy();
        Destroy();
        SplineManager = none;
        return false;
    }
    // End:0x109
    if(IPoint.PauseTime > byte(0))
    {
        LastIPoint = IPoint;
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        bInterpolating = false;
        GotoState('stateSplinePause');
        return false;
    }
    // End:0x152
    if((IPoint.PatrolAnim != 'None') && AnimSequence != IPoint.PatrolAnim)
    {
        __NFUN_260__(IPoint.PatrolAnim,, 0.7500000);
    }
    return true;
    return;
}

function SplineAtDestPoint(InterpolationPoint IPoint, InterpolationManager IManager)
{
    // End:0x21
    if(IManager == SplineManager)
    {
        SplineManager = none;
        IPSpeed = 0.0000000;
    }
    IManager.SetOwner(none);
    IManager.Destroy();
    OnEvent('ActionDone');
    DoCutCueNotify();
    TickParent = none;
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x43
    if(sActualCommand ~= "WalkTo")
    {
        return CutCommand_WalkTo(Command, cue, bFastFlag, false);        
    }
    else
    {
        // End:0x73
        if(sActualCommand ~= "WatchActor")
        {
            return CutCommand_WatchActor(Command, cue, bFastFlag);            
        }
        else
        {
            // End:0xA7
            if(sActualCommand ~= "StopWatchActor")
            {
                return CutCommand_StopWatchActor(Command, cue, bFastFlag);                
            }
            else
            {
                // End:0xD7
                if(sActualCommand ~= "PathRunTo")
                {
                    return CutCommand_PathTo(Command, cue, bFastFlag, true);                    
                }
                else
                {
                    // End:0x105
                    if(sActualCommand ~= "PathWalkTo")
                    {
                        return CutCommand_PathTo(Command, cue, bFastFlag, false);
                    }
                }
            }
        }
    }
    // End:0x13D
    if(sActualCommand ~= "SetIdle")
    {
        // BadToken (0x5A)
        IdleAnimName = ;
        ParseDelimitedString(Command, " ", 2, false);
        CutCue(cue);
        return true;
    }
    // End:0x186
    if(sActualCommand ~= "ReallySetIdle")
    {
        // BadToken (0x5A)
        IdleAnimName = ;
        ParseDelimitedString(Command, " ", 2, false);
        __NFUN_260__(IdleAnimName);
        CutCue(cue);
        return true;        
    }
    else
    {
        // End:0x1B3
        if(sActualCommand ~= "Animate")
        {
            return CutCommand_Animate(Command, cue, bFastFlag);            
        }
        else
        {
            // End:0x1DF
            if(sActualCommand ~= "RunTo")
            {
                return CutCommand_WalkTo(Command, cue, bFastFlag, true);                
            }
            else
            {
                // End:0x21D
                if((sActualCommand ~= "Face") || sActualCommand ~= "TurnTo")
                {
                    return CutCommand_TurnTo(Command, cue, bFastFlag);                    
                }
                else
                {
                    // End:0x252
                    if(sActualCommand ~= "StopTurnToFollowing")
                    {
                        DestroyTurnToPermanentController();
                        CutCue(cue);
                        return true;                        
                    }
                    else
                    {
                        // End:0x29E
                        if(sActualCommand ~= "SetRotateRate")
                        {
                            RotationRate.Yaw = bool((float(ParseDelimitedString(Command, " ", 2, false)) / byte(360)) * byte(65536));
                            return true;                            
                        }
                        else
                        {
                            // End:0x2D5
                            if(sActualCommand ~= "AttachActorToBone")
                            {
                                return CutCommand_AttachActorToBone(Command, cue, bFastFlag);                                
                            }
                            else
                            {
                                // End:0x308
                                if(sActualCommand ~= "UnAttachActor")
                                {
                                    return CutCommand_UnAttachActor(Command, cue, bFastFlag);                                    
                                }
                                else
                                {
                                    // End:0x332
                                    if(sActualCommand ~= "Talk")
                                    {
                                        return CutCommand_Talk(Command, cue, bFastFlag);                                        
                                    }
                                    else
                                    {
                                        // End:0x366
                                        if(sActualCommand ~= "PlayFacialAnim")
                                        {
                                            return CutCommand_PlayFacialAnim(Command, cue, bFastFlag);                                            
                                        }
                                        else
                                        {
                                            // End:0x3D4
                                            if(sActualCommand ~= "FacialAnimsOff")
                                            {
                                                FacialAnimChannel.bDoFacialAnims = false;
                                                FacialAnimChannel.bAnimNotReplaceable = false;
                                                EyeBlinkAnimChannel.bBlinksEnabled = false;
                                                EyeBlinkAnimChannel.bAnimNotReplaceable = false;
                                                CutCue(cue);
                                                return true;                                                
                                            }
                                            else
                                            {
                                                // End:0x441
                                                if(sActualCommand ~= "FacialAnimsOn")
                                                {
                                                    FacialAnimChannel.bDoFacialAnims = true;
                                                    FacialAnimChannel.bAnimNotReplaceable = true;
                                                    EyeBlinkAnimChannel.bBlinksEnabled = true;
                                                    EyeBlinkAnimChannel.bAnimNotReplaceable = true;
                                                    CutCue(cue);
                                                    return true;                                                    
                                                }
                                                else
                                                {
                                                    // End:0x473
                                                    if(sActualCommand ~= "FollowSpline")
                                                    {
                                                        return CutCommand_FollowSpline(Command, cue, bFastFlag);                                                        
                                                    }
                                                    else
                                                    {
                                                        // End:0x4A2
                                                        if(sActualCommand ~= "PlayMusic")
                                                        {
                                                            return CutCommand_PlayMusic(Command, cue, bFastFlag);                                                            
                                                        }
                                                        else
                                                        {
                                                            // End:0x4DF
                                                            if(sActualCommand ~= "StopMusic")
                                                            {
                                                                return CutCommand_PlayMusic("PlayMusic " $ Command, cue, bFastFlag);                                                                
                                                            }
                                                            else
                                                            {
                                                                // End:0x510
                                                                if(sActualCommand ~= "DestroyControllers")
                                                                {
                                                                    DestroyControllers();
                                                                    CutCue(cue);
                                                                    return true;
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return super.CutCommand(Command, cue, bFastFlag);
    return;
}

function bool CutCommand_PlayMusic(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sString;
    local int I;
    local string Song;
    local float fadetime;
    local bool bStopMusic;

    fadetime = 1.0000000;
    I = 2;
    Song = ParseDelimitedString(Command, " ", I, false);
    I++;
    I = I;
    J0x3F:

    // End:0xB4 [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x77
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xB4;
            // [Explicit Continue]
            goto J0xAA;
        }
        // End:0xAA
        if(Left(sString, Len("fade=")) ~= "fade=")
        {
            fadetime = float(Mid(sString, Len("fade=")));
        }
        J0xAA:

        I++;
        // [Loop Continue]
        goto J0x3F;
    }
    J0xB4:

    // End:0xD1
    if(Song ~= "StopMusic")
    {
        bStopMusic = true;
    }
    // End:0xE8
    if(bStopMusic)
    {
        StopAllMusic(fadetime);        
    }
    else
    {
        PlayMusic(Song, fadetime);
    }
    CutCue(cue);
    return true;
    return;
}

function bool CutCommand_WatchActor(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sString;
    local int I;
    local string Song;
    local float TweenTime;
    local string sCutName;

    I = 2;
    sCutName = ParseDelimitedString(Command, " ", I, false);
    // End:0x4F
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x4E
        if(A.Tag == )
        {            
            // End:0x4F
            break;
        }        
    }    
    // End:0x98
    if(A == none)
    {
        CutErrorString = ("No actor with Tag '" $ sCutName) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    I = I;
    J0xA3:

    // End:0x127 [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0xDB
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x127;
            // [Explicit Continue]
            goto J0x11D;
        }
        // End:0x11D
        if(Left(sString, Len("TweenTime=")) ~= "TweenTime=")
        {
            TweenTime = float(Mid(sString, Len("TweenTime=")));
        }
        J0x11D:

        I++;
        // [Loop Continue]
        goto J0xA3;
    }
    J0x127:

    // End:0x141
    if(TweenTime > 0.0000000)
    {
        TweenIntoHeadLookTime = TweenTime;
    }
    MakeHeadWatchActor(A);
    CutCue(cue);
    return true;
    return;
}

function bool CutCommand_StopWatchActor(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sString;
    local int I;
    local string Song;
    local float TweenTime;
    local string sCutName;

    I = 2;
    I = I;
    J0x13:

    // End:0x97 [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x4B
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x97;
            // [Explicit Continue]
            goto J0x8D;
        }
        // End:0x8D
        if(Left(sString, Len("TweenTime=")) ~= "TweenTime=")
        {
            TweenTime = float(Mid(sString, Len("TweenTime=")));
        }
        J0x8D:

        I++;
        // [Loop Continue]
        goto J0x13;
    }
    J0x97:

    TweenOutOfHeadLookTime = TweenTime;
    StopHeadLook();
    CutCue(cue);
    return true;
    return;
}

function bool CutCommand_PlayFacialAnim(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sString;
    local int I;
    local name AnimName;
    local bool bDefaultAnim;
    local float HoldTime, TweenTime;

    I = 2;
    // BadToken (0x5A)
    AnimName = ;
    ParseDelimitedString(Command, " ", I, false);
    // End:0x3D
    if(AnimName == 'Default')
    {
        AnimName = 'None';
    }
    I++;
    // End:0x5A
    if(bFastFlag)
    {
        CutCue(cue);
        return true;
    }
    I = I;
    J0x65:

    // End:0x149 [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x9D
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x149;
            // [Explicit Continue]
            goto J0x13F;
        }
        // End:0xE2
        if(Left(sString, Len("TweenTime=")) ~= "TweenTime=")
        {
            TweenTime = float(Mid(sString, Len("TweenTime=")));
            // [Explicit Continue]
            goto J0x13F;
        }
        // End:0x124
        if(Left(sString, Len("HoldTime=")) ~= "HoldTime=")
        {
            HoldTime = float(Mid(sString, Len("HoldTime=")));
            // [Explicit Continue]
            goto J0x13F;
        }
        // End:0x13F
        if(sString ~= "default")
        {
            bDefaultAnim = true;
        }
        J0x13F:

        I++;
        // [Loop Continue]
        goto J0x65;
    }
    J0x149:

    PlayFacialAnim(AnimName, bDefaultAnim, TweenTime, HoldTime);
    CutCue(cue);
    return true;
    return;
}

function bool CutCommand_Talk(string Command, optional string cue, optional bool bFastFlag)
{
    local string sString;
    local name AnimName;
    local string sAnimName;
    local int I;

    // End:0x16
    if(bFastFlag)
    {
        CutCue(cue);
        return true;
    }
    TalkStartAnimName = 'None';
    TalkLoopAnimName = 'None';
    TalkEndAnimName = 'None';
    I = 0;
    J0x3E:

    // End:0x1BE [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x76
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x1BE;            
        }
        else
        {
            // End:0xE5
            if(Left(sString, Len("STARTANIM=")) ~= "STARTANIM=")
            {
                sAnimName = Mid(sString, Len("STARTANIM="));
                AnimName = StringToAnimName(sAnimName);
                // End:0xE2
                if(AnimName != 'None')
                {
                    TalkStartAnimName = AnimName;
                }                
            }
            else
            {
                // End:0x14E
                if(Left(sString, Len("LOOPANIM=")) ~= "LOOPANIM=")
                {
                    sAnimName = Mid(sString, Len("LOOPANIM="));
                    AnimName = StringToAnimName(sAnimName);
                    // End:0x14E
                    if(AnimName != 'None')
                    {
                        TalkLoopAnimName = AnimName;
                    }
                }
            }
        }
        // End:0x1B4
        if(Left(sString, Len("ENDANIM=")) ~= "ENDANIM=")
        {
            sAnimName = Mid(sString, Len("ENDANIM="));
            AnimName = StringToAnimName(sAnimName);
            // End:0x1B4
            if(AnimName != 'None')
            {
                TalkEndAnimName = AnimName;
            }
        }
        I++;
        // [Loop Continue]
        goto J0x3E;
    }
    J0x1BE:

    // End:0x1E3
    if(CutCommand_Say(Command, cue, bFastFlag))
    {
        GotoState('DoingTalk');
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function bool CutCommand_PathTo(string Command, optional string cue, optional bool bFastFlag, optional bool bRun)
{
    local string sCutName;
    local Actor A;
    local int I, Count;
    local float Speed;
    local Vector V[5];

    I = 2;
    sCutName = ParseDelimitedString(Command, " ", I, false);
    // End:0x4F
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x4E
        if(A.Tag == )
        {            
            // End:0x4F
            break;
        }        
    }    
    // End:0x98
    if(A == none)
    {
        CutErrorString = ("No actor with Tag '" $ sCutName) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    I = I;
    J0xA3:

    // End:0x108 [Loop If]
    if(I < 20)
    {
        sCutName = ParseDelimitedString(Command, " ", I, false);
        // End:0xD8
        if(sCutName == "")
        {
            // [Explicit Break]
            goto J0x108;
        }
        // End:0xFE
        if(Left(sCutName, 6) ~= "speed=")
        {
            Speed = float(Mid(sCutName, 6));
        }
        I++;
        // [Loop Continue]
        goto J0xA3;
    }
    J0x108:

    PathActorTag = A.Tag;
    // End:0x14F
    if(bFastFlag)
    {
        SetLocation2(A.Location);
        CutNotifyActor.CutCue(cue);
        return true;
    }
    // End:0x192
    if(A != none)
    {
        // End:0x171
        if(bRun)
        {
            MoveSpeed = 1.0000000;            
        }
        else
        {
            MoveSpeed = 0.2500000;
        }
        DoPathTo(A);
        sCutNotifyCue = cue;
    }
    return true;
    return;
}

function bool CutCommand_WalkTo(string Command, optional string cue, optional bool bFastFlag, optional bool bRun)
{
    local string sCutName;
    local Actor A;
    local int I, Count;
    local float Speed;
    local Vector V[5];

    I = 2;
    J0x08:

    sCutName = ParseDelimitedString(Command, " ", I, false);
    // End:0x47
    if((InStr(sCutName, "=") != -1) || sCutName == "")
    {        
    }
    else
    {
        // End:0x73
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0x72
            if(A.CutName ~= sCutName)
            {
                // End:0x73
                break;
            }            
        }        
        // End:0xC0
        if(A == none)
        {
            CutErrorString = ("No actor with CutName '" $ sCutName) $ "'";
            CutNotifyActor.CutCue(cue);
            return false;
        }
        // End:0x131
        if(Count >= 5)
        {
            CutErrorString = "Too many runto/walkto locations.  Just use another runto/walkto line...";
            CutNotifyActor.CutCue(cue);
            return false;
        }
        V[Count] = A.Location;
        Count++;
        I++;
        // [Loop Continue]
        goto J0x08;
    }
    // End:0x1A7
    if(Count == 0)
    {
        CutErrorString = "No runto/walkto locations defined.";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    I = I;
    J0x1B2:

    // End:0x217 [Loop If]
    if(I < 20)
    {
        sCutName = ParseDelimitedString(Command, " ", I, false);
        // End:0x1E7
        if(sCutName == "")
        {
            // [Explicit Break]
            goto J0x217;
        }
        // End:0x20D
        if(Left(sCutName, 6) ~= "speed=")
        {
            Speed = float(Mid(sCutName, 6));
        }
        I++;
        // [Loop Continue]
        goto J0x1B2;
    }
    J0x217:

    // End:0x24A
    if(bFastFlag)
    {
        SetLocation2(V[Count - 1]);
        CutNotifyActor.CutCue(cue);
        return true;
    }
    // End:0x2D0
    if(A != none)
    {
        // End:0x293
        if(bRun)
        {
            DoRunTo(V[0], true, Speed, V[1], V[2], V[3], V[4]);            
        }
        else
        {
            DoWalkTo(V[0], true, Speed, V[1], V[2], V[3], V[4]);
        }
        sCutNotifyCue = cue;
    }
    return true;
    return;
}

function bool CutCommand_TurnTo(string Command, optional string cue, optional bool bFastFlag)
{
    local string sString;
    local bool bDoSnap, bDoFollow, bDoFollowPermanent;
    local Rotator TempRotator;
    local string sActualCommand, sCutName;
    local Actor A;
    local int I;
    local bool bSendQWhenDone;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x2E
    if(sActualCommand ~= "Face")
    {
        bDoSnap = true;
    }
    sCutName = ParseDelimitedString(Command, " ", 2, false);
    // End:0x71
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x70
        if(A.CutName ~= sCutName)
        {
            // End:0x71
            break;
        }        
    }    
    // End:0xBE
    if(A == none)
    {
        CutErrorString = ("No Actor with CutName '" $ sCutName) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    // End:0x12D
    if(bFastFlag)
    {
        TempRotator = Rotation;
        TempRotator.Yaw = Rotator(A.Location - Location).Yaw;
        TempRotator.Pitch = 0;
        SetRotation(TempRotator);
        DesiredRotation = TempRotator;
        CutNotifyActor.CutCue(cue);
        return true;
    }
    I = 3;
    J0x135:

    // End:0x1F7 [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x16A
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x1F7;
        }
        // End:0x184
        if(sString ~= "Follow")
        {
            bDoFollow = true;
        }
        // End:0x1B2
        if(sString ~= "FollowPermanent")
        {
            bDoFollow = true;
            bDoFollowPermanent = true;
            // [Explicit Continue]
            goto J0x1ED;
        }
        // End:0x1ED
        if(Left(sString, 5) ~= "rate=")
        {
            RotationRate.Yaw = bool((float(Mid(sString, 5)) / byte(360)) * byte(65536));
        }
        J0x1ED:

        I++;
        // [Loop Continue]
        goto J0x135;
    }
    J0x1F7:

    // End:0x217
    if(!bDoSnap && !bDoFollow)
    {
        bSendQWhenDone = true;
    }
    // End:0x253
    if(bDoFollow || !bDoSnap)
    {
        DoTurnTo(A, bDoSnap, bDoFollow, bDoFollowPermanent, bSendQWhenDone);        
    }
    else
    {
        TempRotator = Rotation;
        TempRotator.Yaw = Rotator(A.Location - Location).Yaw;
        SetRotation(TempRotator);
        DesiredRotation = TempRotator;
    }
    // End:0x2AE
    if(bSendQWhenDone)
    {
        sCutNotifyCue = cue;        
    }
    else
    {
        CutNotifyActor.CutCue(cue);
    }
    return true;
    return;
}

function bool CutCommand_Animate(string Command, optional string cue, optional bool bFastFlag)
{
    local string sString;
    local name AnimName;
    local string sAnimName;
    local int I;

    // End:0x16
    if(bFastFlag)
    {
        CutCue(cue);
        return true;
    }
    sAnimName = ParseDelimitedString(Command, " ", 2, false);
    AnimName = StringToAnimName(sAnimName);
    // End:0x58
    if(AnimName != 'None')
    {
        CutAnimName = AnimName;
    }
    bCutAnimLoop = false;
    fCutAnimRate = 1.0000000;
    fCutAnimTween = 1.0000000;
    nCutAnimBone = 'None';
    I = 0;
    J0x88:

    // End:0x191 [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0xC0
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x191;
            // [Explicit Continue]
            goto J0x187;
        }
        // End:0xE5
        if(Left(sString, Len("LOOP")) ~= "LOOP")
        {
            bCutAnimLoop = true;
            // [Explicit Continue]
            goto J0x187;
        }
        // End:0x11B
        if(Left(sString, Len("rate=")) ~= "rate=")
        {
            fCutAnimRate = float(Mid(sString, Len("rate=")));
            // [Explicit Continue]
            goto J0x187;
        }
        // End:0x154
        if(Left(sString, Len("tween=")) ~= "tween=")
        {
            fCutAnimTween = float(Mid(sString, Len("tween=")));
            // [Explicit Continue]
            goto J0x187;
        }
        // End:0x187
        if(Left(sString, Len("bone=")) ~= "bone=")
        {
            // BadToken (0x5A)
            nCutAnimBone = ;
            Mid(sString, Len("bone="));
        }
        J0x187:

        I++;
        // [Loop Continue]
        goto J0x88;
    }
    J0x191:

    // End:0x243
    if(AnimName != 'None')
    {
        // End:0x1F7
        if(bCutAnimLoop)
        {
            // End:0x1CD
            if(nCutAnimBone == 'None')
            {
                __NFUN_260__(CutAnimName, fCutAnimRate, fCutAnimTween);                
            }
            else
            {
                __NFUN_260__(CutAnimName, fCutAnimRate, fCutAnimTween,, 1, nCutAnimBone);
            }
            CutCue(cue);
            return true;            
        }
        else
        {
            // End:0x22C
            if(nCutAnimBone != 'None')
            {
                __NFUN_259__(CutAnimName, fCutAnimRate, fCutAnimTween, 1, nCutAnimBone);
                CutCue(cue);
                return true;
            }
        }
        sCutNotifyCue = cue;
        GotoState('DoingCutAnimate');
        return true;        
    }
    else
    {
        CutCue(cue);
        CutErrorString = "Cant find Animation named:" $ sAnimName;
        return false;
    }
    return;
}

function bool CutCommand_AttachActorToBone(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local name BoneName;
    local string sString;
    local int I;

    I = 2;
    // End:0x101
    if(true)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x52
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0x51
            if(A.CutName ~= sString)
            {
                // End:0x52
                break;
            }            
        }        
        // End:0x96
        if(A == none)
        {
            CutErrorString = ("No Actor with CutName '" $ sString) $ "'";
            CutCue(cue);
            return false;
        }
        I++;
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0xEE
        if(sString == "")
        {
            CutErrorString = "No Bone name specified";
            CutCue(cue);
            return false;
        }
        // BadToken (0x5A)
        BoneName = ;
        sString
        I++;
    }
    A.SetOwner(self);
    // End:0x12B
    if(BoneName == 'Weapon')
    {
        AttachActorToWeaponBone(A);        
    }
    else
    {
        A.AttachToOwner(BoneName);
    }
    A.SetCollision(false, false, false);
    CutCue(cue);
    return true;
    return;
}

function AttachActorToWeaponBone(Actor A)
{
    return;
}

function UnAttachActorFromWeaponBone()
{
    return;
}

function bool CutCommand_UnAttachActor(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sString;
    local int I;

    I = 2;
    // End:0x9D
    if(true)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x52
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0x51
            if(A.CutName ~= sString)
            {
                // End:0x52
                break;
            }            
        }        
        // End:0x96
        if(A == none)
        {
            CutErrorString = ("No Actor with CutName '" $ sString) $ "'";
            CutCue(cue);
            return false;
        }
        I++;
    }
    A.SetPhysics(2);
    A.AnimBone = 0;
    A.SetCollision(bCollideActors);
    A.bCollideWorld = true;
    // End:0x101
    if(A == self)
    {
        Pawn(A).StopMoving();        
    }
    else
    {
        A.Velocity = (Normal((A.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000)) + vect(0.0000000, 0.0000000, 1.5000000)) * byte(75);
    }
    A.SetOwner(none);
    UnAttachActorFromWeaponBone();
    CutCue(cue);
    return true;
    return;
}

function bool CutCommand_FollowSpline(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sString;
    local int I;
    local name SplineTag, StartActorName, DestActorName;
    local float Speed, Time, Accel;
    local InterpolationPoint IP;
    local Pawn.enumMoveType MoveType;
    local bool bAlignAlongSpline;
    local Rotator EndRotation;

    MoveType = 0;
    I = 2;
    // BadToken (0x5A)
    SplineTag = ;
    ParseDelimitedString(Command, " ", 2, false);
    I++;
    I = I;
    J0x3A:

    // End:0x370 [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x72
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x370;
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x137
        if(Left(sString, Len("start=")) ~= "start=")
        {
            sString = Mid(sString, Len("start="));
            // End:0xD3
            foreach AllActors(Class'Engine.Actor', A)
            {
                // End:0xD2
                if(A.CutName ~= sString)
                {
                    // End:0xD3
                    break;
                }                
            }            
            // End:0x120
            if(A == none)
            {
                CutErrorString = ("No Actor with CutName '" $ sString) $ "'";
                CutNotifyActor.CutCue(cue);
                return false;
            }
            StartActorName = A.Name;
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x1EB
        if(Left(sString, 5) ~= "dest=")
        {
            sString = Mid(sString, 5);
            // End:0x187
            foreach AllActors(Class'Engine.Actor', A)
            {
                // End:0x186
                if(A.CutName ~= sString)
                {
                    // End:0x187
                    break;
                }                
            }            
            // End:0x1D4
            if(A == none)
            {
                CutErrorString = ("No Actor with CutName '" $ sString) $ "'";
                CutNotifyActor.CutCue(cue);
                return false;
            }
            DestActorName = A.Name;
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x224
        if(Left(sString, Len("speed=")) ~= "speed=")
        {
            Speed = float(Mid(sString, Len("speed=")));
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x25A
        if(Left(sString, Len("time=")) ~= "time=")
        {
            Time = float(Mid(sString, Len("time=")));
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x293
        if(Left(sString, Len("accel=")) ~= "accel=")
        {
            Accel = float(Mid(sString, Len("accel=")));
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x2B2
        if(sString ~= "EaseFrom")
        {
            MoveType = 2;
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x2CF
        if(sString ~= "EaseTo")
        {
            MoveType = 3;
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x2F1
        if(sString ~= "EaseBetween")
        {
            MoveType = 4;
            // [Explicit Continue]
            goto J0x366;
        }
        // End:0x30D
        if(sString ~= "Align")
        {
            bAlignAlongSpline = true;
            // [Explicit Continue]
            goto J0x366;
        }
        cm(((("***** ERROR:" $ string(self)) $ ":FollowSpline option '") $ sString) $ "' not recognised.  Ignoring.");
        J0x366:

        I++;
        // [Loop Continue]
        goto J0x3A;
    }
    J0x370:

    // End:0x3FE
    if((DestActorName == 'None') && Time != byte(0))
    {
        cm(("  *** WARNING:" $ string(self)) $ ":FollowSpline: Cant have time=n with no dest point.  Use Speed=n instead");
        Time = 0.0000000;
    }
    // End:0x494
    if(bFastFlag)
    {
        // End:0x491
        if(DestActorName != 'None')
        {
            // End:0x490
            foreach AllActors(Class'Engine.InterpolationPoint', IP)
            {
                // End:0x48F
                if(IP.Name == DestActorName)
                {
                    EndRotation = Rotator(IP.StartControlPoint);
                    EndRotation.Pitch = 0;
                    SetLocation(IP.Location);
                    SetRotation(EndRotation);
                    CutNotifyActor.CutCue(cue);
                    // End:0x490
                    break;
                }                
            }            
        }        
    }
    else
    {
        FollowSplinePath(SplineTag, Speed, Accel, StartActorName, DestActorName, false, MoveType, !bAlignAlongSpline, Time);
    }
    // End:0x4E3
    if(DestActorName != 'None')
    {
        sCutNotifyCue = cue;        
    }
    else
    {
        CutNotifyActor.CutCue(cue);
    }
    return true;
    return;
}

state Dying
{
    ignores LongFall, Died, WarnTarget, KilledBy;

    function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
    {
        // End:0x0B
        if(bDeleteMe)
        {
            return;
        }
        Health = Health - Damage;
        Momentum = Momentum / Mass;
        AddVelocity(Momentum);
        // End:0x78
        if(!bHidden && Gibbed(DamageType))
        {
            bHidden = true;
            SpawnGibbedCarcass();
            // End:0x75
            if(bIsPlayer)
            {
                HidePlayer();                
            }
            else
            {
                Destroy();
            }
        }
        return;
    }

    function Timer()
    {
        // End:0x2E
        if(!bHidden)
        {
            bHidden = true;
            SpawnCarcass();
            // End:0x2B
            if(bIsPlayer)
            {
                HidePlayer();                
            }
            else
            {
                Destroy();
            }
        }
        return;
    }

    event Landed(Vector HitNormal)
    {
        SetPhysics(0);
        return;
    }

    function BeginState()
    {
        SetTimer(0.3000000, false);
        return;
    }
    stop;
}

state GameEnded
{
    ignores Died, WarnTarget, TakeDamage, KilledBy;

    function BeginState()
    {
        SetPhysics(0);
        HidePlayer();
        return;
    }
    stop;
}

state() stateInactive
{    stop;
}

state stateMovingToLoc
{
    function EndState()
    {
        // End:0x4A
        if(__NFUN_303__('Hero'))
        {
            Level.PlayerHeroActor.ClientMessage("**** Hero Left state stateMovingToLoc");
        }
        // End:0x61
        if(bDoingWalk)
        {
            RestoreNormalMovementSpeed();
            bDoingWalk = false;
        }
        StopMoving();
        bNoZoneFriction = false;
        // End:0x84
        if(MoveToSecondsTimeOut > byte(0))
        {
            SetTimer(0.0000000, false);
        }
        return;
    }

    function CutBypass()
    {
        J0x00:
        // End:0x35 [Loop If]
        if((vMoveToLoc[MoveToLocIdx] != vect(0.0000000, 0.0000000, 0.0000000)) && MoveToLocIdx < 5)
        {
            MoveToLocIdx++;
            // [Loop Continue]
            goto J0x00;
        }
        MoveToLocIdx--;
        SetLocation2(vMoveToLoc[MoveToLocIdx]);
        DoneWithMoveTo();
        DesiredRotation.Pitch = 0;
        return;
    }

    function DoneWithMoveTo()
    {
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        AirSpeed = 0.0000000;
        __NFUN_260__(IdleAnimName, 1.0000000, 1.0000000);
        // End:0x52
        if(bDoingWalk)
        {
            RestoreNormalMovementSpeed();
        }
        bDoingWalk = false;
        GotoState(StateToGotoWhenDone);
        OnEvent('ActionDone');
        DoCutCueNotify();
        return;
    }

    function Timer()
    {
        // End:0x6D
        if((((MoveToSecondsTimeOut > byte(0)) && MoveTimer > -1.0000000) && bSnapToLocIfYouDontMakeIt) && VSize2D(Location - vMoveToLoc[MoveToLocIdx]) > byte(16))
        {
            StopMoving();
            SetLocation2(vMoveToLoc[MoveToLocIdx]);
            GotoState('stateMovingToLoc', 'EndLoop');
        }
        return;
    }
Begin:

    bNoZoneFriction = true;
    MovingToInit();
Loop:


    // End:0x65
    if(VSize(Location - vMoveToLoc[MoveToLocIdx]) < byte(8500))
    {
        // End:0x42
        if(MoveToSecondsTimeOut > byte(0))
        {
            SetTimer(MoveToSecondsTimeOut, false);
        }
        MoveTo(vMoveToLoc[MoveToLocIdx]);
        // End:0x65
        if(MoveToSecondsTimeOut > byte(0))
        {
            SetTimer(0.0000000, false);
        }
    }
    DesiredRotation.Yaw = Rotation.Yaw;
    // End:0xB6
    if(bSnapToLocIfYouDontMakeIt && VSize2D(Location - vMoveToLoc[MoveToLocIdx]) > byte(16))
    {
        SetLocation2(vMoveToLoc[MoveToLocIdx]);
    }
EndLoop:


    MoveToLocIdx++;
    // End:0xEE
    if((MoveToLocIdx < 5) && vMoveToLoc[MoveToLocIdx] != vect(0.0000000, 0.0000000, 0.0000000))
    {
        goto 'Loop';
    }
    DoneWithMoveTo();
    stop;            
}

state Mounting
{
    function BeginState()
    {
        bFallingMount = bool(Physics) == bool(2);
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        SetPhysics(6);
        SetBase(MountBase);
        return;
    }
Begin:

    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    DesiredRotation.Yaw = Rotator(Vec(Destination.X, Destination.Y, Location.Z) - Location).Yaw;
    DesiredRotation.Pitch = 0;
    MountDelta = Destination - Location;
    MountDelta -= (Normal(MountDelta * vect(1.0000000, 1.0000000, 0.0000000)) * byte(30));
    // End:0xFA
    if(bFallingMount && MountDelta.Z >= (byte(80) * DrawScale))
    {
        MountDelta.Z -= (byte(82) * DrawScale);
        __NFUN_259__(Climb96EndAnim,, 0.2000000,, 'Move');
        PlayFallingPullupEmoteSound();        
    }
    else
    {
        // End:0x146
        if(MountDelta.Z < (byte(48) * DrawScale))
        {
            MountDelta.Z -= (byte(32) * DrawScale);
            __NFUN_259__(Climb32Anim, 1.0000000,,, 'Move');
            PlayEasyPullupEmoteSound();            
        }
        else
        {
            // End:0x18E
            if(MountDelta.Z < (byte(80) * DrawScale))
            {
                MountDelta.Z -= (byte(64) * DrawScale);
                __NFUN_259__(Climb64Anim,,,, 'Move');
                PlayHardPullupEmoteSound();                
            }
            else
            {
                MountDelta.Z -= (byte(96) * DrawScale);
                __NFUN_259__('Climb96StartAnim',,,, 'Move');
            }
        }
    }
    GotoState('MountFinish');
    stop;                
}

state MountFinish
{
    event PlayerTick(float DeltaTime)
    {
        local Vector V;

        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        V = (MountDelta * DeltaTime) * AnimRate;
        V *= vect(0.0000000, 0.0000000, 1.0000000);
        Move(V);
        ViewRotation = Rotation;
        return;
    }

    event Tick(float DeltaTime)
    {
        PlayerTick(DeltaTime);
        return;
    }

    function BeginState()
    {
        SetCollisionSize(CollisionRadius * 0.5000000, CollisionHeight * 0.5000000, CollisionHeight * 0.5000000);
        PrePivot.Z -= CollisionHeight;
        return;
    }

    function EndState()
    {
        local int I;

        PrePivot.Z += CollisionHeight;
        SetCollisionSize(CollisionRadius * byte(2), CollisionHeight * byte(2), 0.0000000);
        StateToGotoAfterMount = 'None';
        return;
    }

    function GotoNextState()
    {
        // End:0x19
        if(StateToGotoAfterMount != 'None')
        {
            GotoState(StateToGotoAfterMount);            
        }
        else
        {
            GotoState('PlayerWalking');
        }
        return;
    }
Begin:

    // End:0x34
    if(AnimSequence == Climb96StartAnim)
    {
        MountDelta *= 0.5000000;
        FinishAnim();
        __NFUN_259__(Climb96EndAnim,,,, 'Move');
        PlayHardPullupEmoteSound();
    }
    FinishAnim();
    SetPhysics(1);
    OnEvent('ClimbDone');
    GotoNextState();
    stop;        
}

state stateTurningTo
{
    function CutBypass()
    {
        local Rotator R;

        R = Rotator(TurnTo_TargetActor.Location - Location);
        R.Pitch = 0;
        SetRotation(R);
        // End:0x3F
        if(bSendQWhenDone)
        {
            DoCutCueNotify();
        }
        OnEvent('ActionDone');
        return;
    }
Begin:

    MoveTarget = none;
    // End:0x3A
    if(AnimTurnLeft != 'None')
    {
        RotationRate.Yaw = 20000;
        PlayTurnAnim(TurnTo_TargetActor.Location);
    }
    __NFUN_510__(TurnTo_TargetActor);
    // End:0x70
    if((AnimSequence == AnimTurnLeft) || AnimSequence == AnimTurnRight)
    {
        __NFUN_260__('Idle',, 0.1200000);
    }
    // End:0x7F
    if(bTurnTo_FollowActor)
    {
        goto 'Begin';
    }
    RotationRate = default.RotationRate;
    // End:0x99
    if(bSendQWhenDone)
    {
        DoCutCueNotify();
    }
    OnEvent('ActionDone');
    stop;            
}

state() patrolFollowSpline
{
    function bool ShouldPlayIdleOnRelease()
    {
        return false;
        return;
    }

    function EndState()
    {
        // End:0x29
        if(SplineManager != none)
        {
            SplineManager.Destroy();
            SplineManager = none;
            IPSpeed = 0.0000000;
        }
        return;
    }
Begin:

    FollowSplinePath(SplinePathName, SplineSpeed, 0.0000000, FirstSplinePoint, DestSplinePoint);
Begin_ParmsSet:


    stop;                
}

state stateSplinePause
{Begin:

    // End:0x3B
    if(LastIPoint.bUseLookDir)
    {
        SplineRotSave = Rotation;
        SetPhysics(5);
        FinishRotation(Location + int(LastIPoint.Rotation));
    }
    // End:0x76
    if(LastIPoint.PauseAnim != 'None')
    {
        __NFUN_260__(LastIPoint.PauseAnim,, LastIPoint.TweenTime);        
    }
    else
    {
        // End:0x9C
        if(IdleAnimName != 'None')
        {
            __NFUN_260__(IdleAnimName,, LastIPoint.TweenTime);
        }
    }
    Sleep(LastIPoint.PauseTime);
    // End:0xE8
    if(LastIPoint.PatrolAnim != 'None')
    {
        __NFUN_260__(LastIPoint.PatrolAnim,, LastIPoint.TweenTime);        
    }
    else
    {
        // End:0x111
        if(WalkAnimName != 'None')
        {
            __NFUN_260__(WalkAnimName,, LastIPoint.TweenTime);            
        }
        else
        {
            // End:0x137
            if(IdleAnimName != 'None')
            {
                __NFUN_260__(IdleAnimName,, LastIPoint.TweenTime);
            }
        }
    }
    // End:0x159
    if(LastIPoint.bUseLookDir)
    {
        FinishRotation(Location + int(SplineRotSave));
    }
    FollowSplinePath(, SplineSpeed,, LastIPoint.Name);
    stop;            
}

state DoingTalk
{
    function CutCue(string cue)
    {
        // End:0x1F
        if(TalkEndAnimName != 'None')
        {
            __NFUN_259__(TalkEndAnimName,, 0.7500000, 1);
        }
        super(Actor).CutCue(cue);
        return;
    }

    function AnimEnd()
    {
        // End:0x15
        if(AnimSequence == TalkEndAnimName)
        {
            PlayIdleAnim();
        }
        return;
    }
Begin:

    // End:0x22
    if(TalkStartAnimName != 'None')
    {
        __NFUN_259__(TalkStartAnimName,, 0.7500000, 1);
        FinishAnim();
    }
    // End:0x45
    if(TalkLoopAnimName != 'None')
    {
        __NFUN_260__(TalkLoopAnimName,, 0.7500000,, 1);        
    }
    else
    {
        PlayIdleAnim();
    }
    stop;                
}

state DoingCutAnimate
{
    function CutBypass()
    {
        // End:0x11
        if(!bCutAnimLoop)
        {
            PlayIdleAnim();
        }
        DoCutCueNotify();
        GotoState('stateInactive');
        return;
    }
Begin:

    // End:0xA7
    if(CutAnimName != 'None')
    {
        // End:0x63
        if(!bCutAnimLoop)
        {
            // End:0x3E
            if(nCutAnimBone == 'None')
            {
                __NFUN_259__(CutAnimName, fCutAnimRate, fCutAnimTween);                
            }
            else
            {
                __NFUN_259__(CutAnimName, fCutAnimRate, fCutAnimTween, 1, nCutAnimBone);
            }
            FinishAnim();
            DoCutCueNotify();            
        }
        else
        {
            DoCutCueNotify();
            // End:0x8D
            if(nCutAnimBone == 'None')
            {
                __NFUN_260__(CutAnimName, fCutAnimRate, fCutAnimTween);                
            }
            else
            {
                __NFUN_260__(CutAnimName, fCutAnimRate, fCutAnimTween,, 1, nCutAnimBone);
            }
        }
    }
    // End:0xB8
    if(!bCutAnimLoop)
    {
        PlayIdleAnim();
    }
    stop;            
}

state PathToGoal
{
    function SetMovementAnim()
    {
        // End:0x1D
        if(MoveSpeed >= 1.0000000)
        {
            TweenToRunning(0.1200000);            
        }
        else
        {
            TweenToWalking(0.1200000);
        }
        return;
    }

    function CutBypass()
    {
        SetLocation2(PathToActor.Location);
        DesiredRotation.Pitch = 0;
        OnEvent('ActionDone');
        DoCutCueNotify();
        return;
    }

    function bool ShouldWait()
    {
        local int I;

        // End:0x0F
        if(!LineOfSightTo(LeadCharacter))
        {
            return false;
        }
        // End:0x33
        if(VSize(Location - LeadCharacter.Location) > byte(312))
        {
            return true;
        }
        return false;
        return;
    }

    function HandleSpecialPause()
    {
        StopMoving();
        GotoState('PathToGoal', 'SpecialPause');
        return;
    }

    function Timer()
    {
        BigJump(MoveTarget);
        return;
    }

    function BeginState()
    {
        StateToGotoAfterMount = 'PathToGoal';
        SetPathActor();
        bIgnoreWaterWhenFalling = true;
        GotoState('PathToGoal', 'Begin');
        return;
    }

    function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x1A
        if(NewZone.bWaterZone)
        {
            SetPhysics(3);            
        }
        else
        {
            PrePivot.Z = default.PrePivot.Z;
        }
        return;
    }

    function SetPathActor()
    {
        local Actor A;

        // End:0x55
        if((PathToActor == none) || PathActorTag != PathToActor.Tag)
        {
            // End:0x54
            foreach AllActors(Class'Engine.Actor', A, PathActorTag)
            {
                PathToActor = A;
                StateToGotoAfterMount = 'PathToGoal';
                // End:0x54
                break;                
            }            
        }
        return;
    }

    function EndState()
    {
        bIgnoreWaterWhenFalling = false;
        return;
    }

    event Landed(Vector HitNormal)
    {
        AirControl = default.AirControl;
        // End:0x28
        if(VSize2D(Velocity) > byte(0))
        {
            TweenToRunning(0.1200000);
        }
        super(Actor).Landed(HitNormal);
        return;
    }
WaitForLeadChar:

    TweenToWaiting(0.1200000);
    __NFUN_510__(LeadCharacter);
    Sleep(0.1000000);
    // End:0x5B
    if((VSize(LeadCharacter.Location - Location) <= byte(312)) && !ShouldWait())
    {
        Sleep(0.1000000);
        goto 'Begin';        
    }
    else
    {
        goto 'WaitForLeadChar';
    }
    J0x61:

    TweenToWaiting(0.1200000);
    Sleep(5.0000000);
    goto 'Begin';
startPath:


    StopMoving();
    SetPathActor();
Begin:


    bIsPlayer = true;
    bCanWalk = true;
    Sleep(0.0000000);
    SetPathActor();
    SetMovementAnim();
    SetPhysics(1);
    // End:0x10E
    if((bWaitForLeadCharacter && ShouldWait()) && VSize(LeadCharacter.Location - Location) > byte(312))
    {
        TweenToWaiting(0.1200000);
        StopMoving();
        __NFUN_510__(LeadCharacter);
        Sleep(0.0000000);
        goto 'WaitForLeadChar';
    }
    // End:0x184
    if(LineOfSightTo(PathToActor) && ActorReachable(PathToActor))
    {
        LastMoveTarget = none;
        MoveTo(PathToActor.Location, MoveSpeed);
        // End:0x173
        if(VSize(PathToActor.Location - Location) > byte(200))
        {
            Sleep(0.0000000);
            goto 'Begin';            
        }
        else
        {
            Sleep(0.0000000);
            goto 'Reached';
        }        
    }
    else
    {
        // End:0x1F8
        if(!FindBestPathToward(PathToActor))
        {
            // End:0x1A8
            if(bPendingBigJump)
            {
                Sleep(2.0000000);                
            }
            else
            {
                // End:0x1D3
                if((PathToActor == LeadCharacter) && bool(PathToActor.Physics) != bool(2))
                {                    
                }
                else
                {
                    // End:0x1E7
                    if(PathToActor != none)
                    {
                        goto 'Reached';                        
                    }
                    else
                    {
                        Sleep(0.2500000);
                        goto 'Begin';
                    }
                }
            }            
        }
        else
        {
            // End:0x257
            if((CachedNavPoint == MoveTarget) && VSize2D(CachedNavPoint.Location - Location) > VSize2D(CachedNavPoint.Location - LeadCharacter.Location))
            {
                GotoState(NextState);                
            }
            else
            {
                CachedNavPoint = MoveTarget;
                // End:0x27E
                if(Region.Zone.bWaterZone)
                {
                    SetPhysics(3);
                }
                MoveTo(Destination, MoveSpeed);
                // End:0x2B3
                if(VSize(PathToActor.Location - Location) < byte(72))
                {
                    goto 'Reached';                    
                }
                else
                {
                    goto 'Begin';
                }
            }
        }
    }
    J0x2B9:

    StopMoving();
    OnEvent('ActionDone');
    DoCutCueNotify();
    TweenToWaiting(0.1200000);
    // End:0x2F3
    if(NextState == GetStateName())
    {
        NextState = 'stateIdle';
    }
    // End:0x309
    if(NextState != 'None')
    {
        GotoState(NextState);
    }
    bPendingBigJump = false;
    bPathToGoal = false;
    NextState = 'None';
    StopMoving();
    GotoState(NextState);
    stop;        
}

defaultproperties
{
    EyeRootBoneName="Body_eye_root"
    EyeCloseAnimName="eye_close"
    EyeBlinkPeriodMin=2.5000000
    EyeBlinkPeriodMax=4.0000000
    HeadRootBoneName="BODY_neck"
    BrowRootBoneName="Body_brow_root"
    AvgPhysicsTime=0.1000000
    MaxDesiredSpeed=1.0000000
    Climb32Anim="'"
    Climb64Anim="'"
    Climb96Anim="'"
    Climb96StartAnim="'"
    Climb96EndAnim="'"
    GroundSpeed=320.0000000
    WaterSpeed=200.0000000
    AccelRate=500.0000000
    JumpZ=325.0000000
    MaxStepHeight=25.0000000
    StepHeight=16.0000000
    StepWidth=32.0000000
    AirControl=0.0500000
    AutoJumpThreshold=10.0000000
    MinAutoJumpCos=0.2500000
    Visibility=128
    SightRadius=2500.0000000
    HearingThreshold=1.0000000
    OrthoZoom=40000.0000000
    FovAngle=90.0000000
    Health=100
    AttitudeToPlayer=1
    Intelligence=2
    noise1time=-10.0000000
    noise2time=-10.0000000
    SoundDampening=1.0000000
    DamageScaling=1.0000000
    PlayerReStartState="PlayerWalking"
    NameArticle=" a "
    IdleAnimName="Idle"
    WalkAnimName="Walk"
    RunAnimName="run"
    TalkAnimName="Talk"
    RotateLeftAnimName="Idle"
    RotateRightAnimName="Idle"
    GroundWalkSpeed=80.0000000
    GroundRunSpeed=210.0000000
    PlayerReplicationInfoClass=Class'Engine.PlayerReplicationInfo'
    FootstepSoundRollOff=1.0000000
    MoveSpeed=1.0000000
    RunAnimRate=1.0000000
    TweenIntoHeadLookTime=4.5000000
    TweenOutOfHeadLookTime=4.5000000
    bCanTeleport=true
    bIsPawn=true
    RemoteRole=2
    AnimSequence="Fighter"
    bDirectional=true
    Texture=Texture'Engine.S_Pawn'
    bIsKillGoal=true
    SoundRadius=225.0000000
    SoundVolume=0.9500000
    TransientSoundVolume=2.0000000
    bCollideActors=true
    bCollideWorld=true
    bBlockActors=true
    bBlockPlayers=true
    bProjTarget=true
    bRotateToDesired=true
    RotationRate=(Pitch=4096,Yaw=50000,Roll=3072)
    NetPriority=2.0000000
}