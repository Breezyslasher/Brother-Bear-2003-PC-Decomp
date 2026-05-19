class Hero extends PlayerPawn
    config(User);

const NUM_HURT_SOUNDS = 15;
const MAX_NUM_SPELLS = 32;
const NUM_DUEL_SPELLS = 3;
const NUM_SPONGIFY_FX = 2;
const NUM_Hero_ANIM_SETS = 6;
const FALL_DAMAGE_DISTANCE = 400;
const nRICTUSEMPRA_CHALLENGE_IDX = 0;
const nSKURGE_CHALLENGE_IDX = 1;
const nDIFFINDO_CHALLENGE_IDX = 2;
const nSPONGIFY_CHALLENGE_IDX = 3;

enum enumHeroAnimSet
{
    Hero_ANIM_SET_MAIN,             // 0
    Hero_ANIM_SET_ECTO,             // 1
    Hero_ANIM_SET_SLEEPY,           // 2
    Hero_ANIM_SET_SWORD,            // 3
    Hero_ANIM_SET_WEB,              // 4
    Hero_ANIM_SET_DUEL              // 5
};

struct StatusSaveData
{
    var Class<StatusGroup> classGroup;
    var Class<StatusItem> classItem;
    var int nPotential;
    var int nCount;
    var int nMaxCount;
};

struct WCardSaveData
{
    var int nCardId;
    var int nCardOwner;
};

struct cHeroAnims
{
    var name Idle;
    var name Walk;
    var name run;
    var name WalkBack;
    var name StrafeRight;
    var name StrafeLeft;
    var name Jump;
    var name Jump2;
    var name Fall;
    var name Land;
};

struct QuidGameResult
{
    var string opponent;
    var int myScore;
    var int opponentScore;
    var int HousePoints;
    var bool bLocked;
    var bool bWon;
};

struct ChallengeScoreType
{
    var int nHighScore;
    var int nMaxScore;
};

var float HeroLandAnimRate;
var bool bMadeSiblings;
var() Class<Hero> TrailingCharsToMake[2];
var Hero TrailingChar[2];
var Vector SiblingOffset[2];
var Vector vTCTarget[2];
var Vector vLCLocation;
var(HeroFollow) float DegreeOffsetFromBehind;
var(HeroFight) float DegreeOffsetFromBehindFight;
var float DegreeOffsetFromBehindOriginal;
var(HeroFollow) float DistanceOffset;
var(HeroFight) float DistanceOffsetFight;
var float DistanceOffsetOriginal;
var HiddenHPawn vTargetLocator[2];
var Vector vLastGroundPosition;
var int vYawAtLastGroundPosition;
var bool bDoingMountThatTCsShouldFollow;
var BlockMonstersLedge_Manager _BMLManager;
var Hero LeadChar;
var Hero OtherTrailingChar;
var Vector vTargetLoc;
var int iWhichTarget;
var int iWhichTrailingChar;
var(HeroFollow) bool bUseDistFromLeadCharForMovement;
var bool bJumpAfterLand;
var JumpTrigger PendingJumpTrigger;
var(HeroFollow) float Target2dTolerance;
var float Target2dToleranceOriginal;
var(HeroFollow) float LeadCharToleranceTowards;
var(HeroFollow) float Target2dOuterToleranceDelta;
var float Target2dOuterToleranceDeltaOriginal;
var bool bOutsideOfTolerance;
var(HeroFight) float Target2dToleranceFight;
var(HeroFight) float Target2dOuterToleranceDeltaFight;
var float TCMoveToTargetLocTimer;
var float TCWaitToMoveTimer;
var(HeroFollow) float TCWaitToMoveTimeOut;
var(HeroFight) float TCWaitToMoveTimeOutFight;
var float TCWaitToMoveTimeOutOriginal;
var bool bTCWantsToMove;
var float DontFaceMoveDirTimer;
var float fCharDodgeDistInner;
var float fCharDodgeDistOuter;
var Vector vLeadCharSaveLoc1;
var Vector vLeadCharSaveLoc2;
var Vector vLeadCharMountDir;
var bool bReadyToJump;
var bool bNoHeroAnimChannel;
var float IdleMonitorTime;
var(HeroWander) float IdleMonitorTimeOut;
var(HeroWander) float AccelMonitorTimeOut;
var(HeroWander) bool bCanIdleWander;
var(HeroWander) float IdleWanderRadius;
var(HeroWander) float WanderGroundSpeed;
var(HeroWander) float WanderPauseOdds;
var(HeroWander) float WanderPauseDuration;
var(HeroWander) float WanderDistance;
var(HeroWander) float WanderTowardsLeadCharDistance;
var(HeroWander) float IdleRotationRateScale;
var(HeroWander) float IdleWanderTweenTime;
var float fGenericTimer;
var() bool bUseStepTurnAnims;
var float PlayerMotionlessTimer;
var float PlayerAccelerationTimer;
var globalconfig bool bAutoCenterCamera;
var globalconfig bool bMoveWhileCasting;
var globalconfig bool bAutoQuaff;
var globalconfig bool bWithOlly;
var bool bMapQuickLook;
var(Sounds) Sound RictusempraSound;
var(Sounds) Sound FlipendoSound;
var(Sounds) Sound AlohomoraSound;
var(Sounds) Sound SpellAimSound;
var(Sounds) Sound HealthBoostSound;
var(Sounds) Sound SpellLoopSound;
var(Sounds) Sound drown;
var(Sounds) Sound breathagain;
var(Sounds) Sound HitSound3;
var(Sounds) Sound HitSound4;
var(Sounds) Sound Die2;
var(Sounds) Sound Die3;
var(Sounds) Sound Die4;
var(Sounds) Sound GaspSound;
var(Sounds) Sound UWHit1;
var(Sounds) Sound UWHit2;
var(Sounds) Sound LandGrunt;
var(Sounds) Sound Speech[20];
var(Sounds) Sound DeathEmoteSound[3];
var(Sounds) Sound LandedEmoteSound[5];
var(Sounds) Sound FallingPullupEmoteSound;
var(Sounds) Sound EasyPullupEmoteSound;
var(Sounds) Sound HardPullupEmoteSound;
var(Sounds) Sound FallDeepEmoteSound;
var(Display) const Class<Decal> ShadowClass;
var ClickablePageDirector ClickablePageDir;
var bool bLastJumpAlt;
var bool b3DSound;
var globalconfig int AnnouncerVolume;
var string eaid;
var Sound HurtSound[15];
var input float aBroomYaw;
var input float aBroomPitch;
var input float aJoyBroomYaw;
var input float aJoyBroomPitch;
var input float aSpellLessonX;
var input float aSpellLessonY;
var input byte bBroomYawLeft;
var input byte bBroomYawRight;
var input byte bBroomPitchUp;
var input byte bBroomPitchDown;
var input byte bBroomBoost;
var input byte bBroomBrake;
var input byte bBroomAction;
var input byte bDrinkWiggenwell;
var input byte bSpellBallAction;
var input byte bVendorReply;
var input byte bDuelRictusempra;
var input byte bDuelMimblewimble;
var input byte bDuelExpelliarmus;
var input byte bDuelCycleSpell;
var input byte bSpellLessonLeft;
var input byte bSpellLessonRight;
var input byte bSpellLessonUp;
var input byte bSpellLessonDown;
var input byte bOpenMap;
var input byte bSkipCutScene;
var input byte bHoldingJump;
var globalconfig bool bInvertBroomPitch;
var globalconfig bool bAllowBroomMouse;
var(Movement) float turnRate;
var SpellCursor SpellCursor;
var Rotator AimRotOffset;
var float fTimeOfLastWeaponFire;
var() float CastAimAnimRate;
var() float CastAimAnimTween;
var() float CastAnimRate;
var bool bSkipKeyPressed;
var travel int numHousePointsHero;
var int numHousePointsGryffindor;
var int numHousePointsSlytherin;
var int numHousePointsHufflepuff;
var int numHousePointsRavenclaw;
var int numLastHousePointsHero;
var(HousePoints) const int maxPointsPerHouse;
var(HousePoints) const int HeroMultipleForGryffindor;
var(HeroTut) name TriggerToSendOnFirstBean;
var(HeroTut) bool bLockOutForward;
var(HeroTut) bool bLockOutBackward;
var(HeroTut) bool bLockOutStrafeLeft;
var(HeroTut) bool bLockOutStrafeRight;
var bool bHaveBeenSaved;
var Director Director;
var travel StatusSaveData StatusSave[30];
var travel WCardSaveData BronzeCardSave[50];
var travel WCardSaveData SilverCardSave[40];
var travel WCardSaveData GoldCardSave[11];
var travel int nLastCardTypeSave;
var StatusManager managerStatus;
var FEBook menuBook;
var travel bool bHaveNimbus2001;
var travel bool bHaveQArmor;
var travel Class<baseSpell> SpellBook[32];
var bool bNoSpellBookCheck;
var bool bDuelIsOver;
var bool bInDuelingMode;
var bool bSpellCyclePressed;
var bool bReboundingSpells;
var HPawn DuelOpponent;
var int CurrentDuelSpell;
var Class<baseSpell> DuelSpells[3];
var float fTimeAfterHit;
var int nHealthSave;
var float fTimeAfterShield;
var travel int DuelRankHero;
var travel int DuelRankOppon;
var travel int DuelRankBeans;
var globalconfig bool bDisableDialog;
var ParticleFX SpongifyFX[2];
var int VisRadiusDefault;
var bool ClearMessages;
var Actor bustedBy;
var Vector TargetOffset;
var bool bMovingBackwards;
var Actor focusActor;
var HPawn foreachActor;
var bool bVeryAfraid;
var int beansoundCount;
var float LessonScore;
var float LessonPass;
var int iLevelReached;
var int iLessonPoints;
var globalconfig float fDamageMultiplier_Easy;
var globalconfig float fDamageMultiplier_Medium;
var globalconfig float fDamageMultiplier_Hard;
var float fMinDamageScalar;
var SpongifyPad HitSpongifyPad;
var bool bExtendedTargetting;
var Class<BaseCam> CamClass;
var BaseCam Cam;
var bool bHeroMovingNotAiming;
var bool bRapidCasting;
var bool bIsAiming;
var bool bIsAimingWithCharge;
var bool bLockedOnTarget;
var HChar BossTarget;
var HPawn HearHeroRecipient;
var bool bCastFastSpells;
var float MaxIdleTime;
var bool bKeepStationary;
var bool bFixedFaceDirection;
var Vector vFixedFaceDirection;
var bool bStationary;
var bool bTargettingError;
var float fLargestAForward;
var Actor CarryingActor;
var Actor ActorToCarry;
var cHeroAnimChannel HeroAnimChannel;
var bool bThrow;
var bool bCanCast;
var float fTimeLastDrank;
var bool bHeroUsingSword;
var bool bMSword;
var Actor.EAnimType HeroAnimType;
var name SpongifyFallAnim;
var name AnimFalling;
var() bool bNoFallingDamage;
var float NoFallingDamageTimer;
var cHeroAnims HeroAnims[6];
var Hero.enumHeroAnimSet HeroAnimSet;
var float LastAnimFrame;
var Vector vAdditionalAccel;
var bool bTempKillHero;
var bool bAllowHeroToDie;
var bool bScreenRelativeMovement;
var int ScreenRelativeMovementYaw;
var bool bReverseInput;
var bool underAttack;
var Actor attacker;
var Vector lookhere;
var bool bClubDeath;
var bool bInstantDeath;
var bool bSlowDeath;
var bool bConstrainYaw;
var int ConstrainYawVariance;
var name LastState;
var int ShortCutNum;
var float _LastKeyPressTime;
var int _iCurrentStringChar;
var string _CurrentString;
var bool bInSneak;
var bool bIsCrouching;
var bool bIsTurning;
var bool bAnimTransition;
var int WaitingCount;
var byte LastbLook;
var bool bIsPickingUpWizardCard;
var bool bPlayedFallSound;
var float fTimeToStop;
var bool bOldStrafingState;
var float fOldGroundSpeed;
var bool bEndedWizCardPickup;
var Vector ChessTargetLocation;
var float fTimeInAir;
var Actor.EPhysics eLastPhysState;
var float fFallingZ;
var int iSleepyAnimTimer;
var int iMaxSleepyAnim;
var float fSleepySpeed;
var int iWebAnimRefCount;
var float fWebSpeed;
var float fTimeSinceLastAcidHit;
var float fStirSoundDuration;
var Sound soundStirPotion;
var bool bE3DemoLockout;
var travel string PreviousLevelName;
var float FootOffsetZ;
var bool bFraserMode;
var bool bFinishPickBitOfGoyle;
var bool bIsGoyle;
var name CurrFidgetAnimName;
var name CurrIdleAnimName;
var int FidgetNums;
var int IdleNums;
var float fHighestZ;
var travel string strObjectiveId;
var travel bool bHub9CeremonyFlag;
var bool bDisplayedFirstErrorMessages;
var travel bool bSaidVendorInstructions;
var int nCelebrateProgress;
var bool bCelebrateBronze;
var int nPlayerCaptureCount;
var travel int curQuidMatchNum;
var travel QuidGameResult quidGameResults[6];
var travel int curWizardDuel;
var travel int curWizardDuelRank;
var travel int lastUnlockedDuelist;
var travel ChallengeScoreType ChallengeScores[4];
var bool bForceBlackScreen;
var travel bool bHeroKilled;
var int iMinHealthAfterDeath;
var float BaseOldYaw;
var bool bOnBase;
var float ScreenMouseX;
var float ScreenMouseY;
var float ScreenMouseSpeed;
var Class<StatusItem> StatusItemBronzeCardsClass;
var Class<StatusItem> StatusItemSilverCardsClass;
var Class<StatusItem> StatusItemGoldCardsClass;
var Class<StatusGroup> StatusGroupPotionsClass;
var Class<StatusItem> StatusItemWiggenWellClass;
var Class<StatusGroup> StatusGroupPolyIngrClass;
var Class<StatusItem> StatusItemBoomslangClass;
var Class<StatusItem> StatusItemBicornClass;
var Class<StatusGroup> StatusGroupHousePointsClass;
var Class<StatusItem> StatusItemGryffindorPtsClass;

event PreBeginPlay()
{
    super.PreBeginPlay();
    // End:0x1A
    foreach AllActors(Class'HGame.Director', Director)
    {
        // End:0x1A
        break;        
    }    
    // End:0x2F
    foreach AllActors(Class'HGame.ClickablePageDirector', ClickablePageDir)
    {
        // End:0x2F
        break;        
    }    
    SpellCursor = __NFUN_278__(Class'HGame.SpellCursor');
    // End:0x76
    if(managerStatus == none)
    {
        managerStatus = __NFUN_278__(Class'HGame.StatusManager');
        managerStatus.playerHero = self;
        managerStatus.CreateStartupItems();
    }
    AddToSpellBookByType(13);
    AddToSpellBookByType(4);
    AddToSpellBookByType(1);
    AddAllSpellsToSpellBook();
    InitFootstepSoundArray();
    bNoSpellBookCheck = false;
    // End:0xF3
    if((Player != none) && HPConsole(Player.Console).menuBook != none)
    {
        menuBook = HPConsole(Player.Console).menuBook;
    }
    return;
}

function PostBeginPlay()
{
    local Pawn p;
    local Actor A, a2;
    local string AnimName;
    local int I;
    local name nm;

    super.PostBeginPlay();
    _BMLManager = __NFUN_278__(Class'Engine.BlockMonstersLedge_Manager', self);
    FidgetNums = 0;
    I = 1;
    J0x23:

    // End:0x81 [Loop If]
    if(I <= 16)
    {
        AnimName = "fidget_" $ string(I);
        nm = StringToAnimName(AnimName);
        // End:0x77
        if(nm == 'None')
        {
            FidgetNums = I - 1;
            // [Explicit Break]
            goto J0x81;
        }
        I++;
        // [Loop Continue]
        goto J0x23;
    }
    J0x81:

    IdleNums = 0;
    I = 1;
    J0x8F:

    // End:0xEB [Loop If]
    if(I <= 16)
    {
        AnimName = "idle_" $ string(I);
        nm = StringToAnimName(AnimName);
        // End:0xE1
        if(nm == 'None')
        {
            IdleNums = I - 1;
            // [Explicit Break]
            goto J0xEB;
        }
        I++;
        // [Loop Continue]
        goto J0x8F;
    }
    J0xEB:

    bShowMenu = false;
    // End:0x109
    if(HUDType == none)
    {
        HUDType = Class'HGame.HPHUD';
    }
    // End:0x11D
    foreach AllActors(Class'HGame.BaseCam', Cam)
    {
        // End:0x11D
        break;        
    }    
    // End:0x182
    if(bIsMainPlayer && Cam == none)
    {
        LogInternal((((("*********** me:" $ string(self)) $ "CamClass:") $ string(CamClass)) $ "  other:") $ string(CamClass));
        Cam = __NFUN_278__(CamClass);
    }
    // End:0x1A4
    if(bIsMainPlayer && Cam != none)
    {
        ViewClass(Class'HGame.BaseCam', true);
    }
    b3DSound = bool(ConsoleCommand("get ini:Engine.Engine.AudioDevice Use3dHardware"));
    Shadow = __NFUN_278__(ShadowClass, self);
    LogInternal((((((string(self) $ " ShadowClass=") $ string(ShadowClass)) $ " shadow=") $ string(Shadow)) $ " tex=") $ string(Shadow.Texture));
    // End:0x27A
    if(!bNoHeroAnimChannel)
    {
        HeroAnimChannel = cHeroAnimChannel(__NFUN_265__(Class'HGame.cHeroAnimChannel', 0, 'Body_Head'));
        // End:0x27A
        if(HeroAnimChannel != none)
        {
            HeroAnimChannel.SetOwner(self);
        }
    }
    fTimeLastDrank = -1.0000000;
    CompanionInit();
    CopyAllStatusFromHeroToManager();
    return;
}

function SetVisibilityRadius(Class<Actor> ClassType, int iRadius, bool bOverwriteAll)
{
    local Actor A;

    // End:0x4A
    foreach AllActors(ClassType, A)
    {
        // End:0x49
        if(bOverwriteAll || A.VisibilityRadius == byte(VisRadiusDefault))
        {
            A.VisibilityRadius = byte(iRadius);
        }        
    }    
    return;
}

function ResetVisibilityRadiusDefault(int iNewRadius)
{
    VisRadiusDefault = iNewRadius;
    return;
}

function InitLandedSoundArray()
{
    local int C, V;

    C = 0;
    J0x07:

    // End:0x6E [Loop If]
    if(C < 13)
    {
        V = 0;
        J0x1A:

        // End:0x64 [Loop If]
        if(V < 5)
        {
            // End:0x57
            if(LandedSounds[C].Variants[V] != none)
            {
                LandedSounds[C].TotalVariations++;
                // [Explicit Continue]
                goto J0x5A;
            }
            // [Explicit Break]
            goto J0x64;
            J0x5A:

            V++;
            // [Loop Continue]
            goto J0x1A;
        }
        J0x64:

        C++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function InitFootstepSoundArray()
{
    local int C, V;

    C = 0;
    J0x07:

    // End:0x6E [Loop If]
    if(C < 13)
    {
        V = 0;
        J0x1A:

        // End:0x64 [Loop If]
        if(V < 11)
        {
            // End:0x57
            if(FootstepSounds[C].Variants[V] != none)
            {
                FootstepSounds[C].TotalVariations++;
                // [Explicit Continue]
                goto J0x5A;
            }
            // [Explicit Break]
            goto J0x64;
            J0x5A:

            V++;
            // [Loop Continue]
            goto J0x1A;
        }
        J0x64:

        C++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function CompanionInit()
{
    DegreeOffsetFromBehindOriginal = DegreeOffsetFromBehind;
    DistanceOffsetOriginal = DistanceOffset;
    Target2dToleranceOriginal = Target2dTolerance;
    Target2dOuterToleranceDeltaOriginal = Target2dOuterToleranceDelta;
    TCWaitToMoveTimeOutOriginal = TCWaitToMoveTimeOut;
    return;
}

function bool IsLeadChar()
{
    return (TrailingChar[0] != none) || TrailingChar[1] != none;
    return;
}

function bool IsTrailingChar()
{
    return LeadChar != none;
    return;
}

function bool OnlyOneTrailingChar()
{
    return TrailingChar[1] == none;
    return;
}

function MakeSiblings()
{
    local int I;
    local Hero H[2];

    bMadeSiblings = true;
    // End:0x26
    if((TrailingCharsToMake[0] == none) && TrailingCharsToMake[1] == none)
    {
        return;
    }
    I = 0;
    J0x2D:

    // End:0xC5 [Loop If]
    if(I < 2)
    {
        // End:0xB8
        if(TrailingCharsToMake[I] != none)
        {
            H[I] = Hero(FancySpawn(TrailingCharsToMake[I],,, Location + (SiblingOffset[I] >> Rotation)));
            H[I].GotoState('PlayerWalking');
            H[I].bMadeSiblings = true;
            // [Explicit Continue]
            goto J0xBB;
        }
        // [Explicit Break]
        goto J0xC5;
        J0xBB:

        I++;
        // [Loop Continue]
        goto J0x2D;
    }
    J0xC5:

    SetAsLeadChar(H[0], none);
    return;
}

function SetAsLeadChar(Hero TC1, Hero TC2)
{
    local int I;

    StopLeading();
    // End:0x20
    if((TC1 == none) && TC2 == none)
    {
        return;
    }
    // End:0x36
    if(TC1 != none)
    {
        AddTrailingChar(TC1);
    }
    // End:0x4C
    if(TC2 != none)
    {
        AddTrailingChar(TC2);
    }
    _BMLManager.GotoState('stateActive');
    GroundRunSpeed = default.GroundRunSpeed;
    GroundWalkSpeed = default.GroundWalkSpeed;
    GroundSpeed = GroundRunSpeed;
    OtherTrailingChar = none;
    SetTargetLocations();
    MakeDebugTargetLocators();
    return;
}

function MakeDebugTargetLocators()
{
    local int I;

    return;
    I = 0;
    J0x09:

    // End:0x89 [Loop If]
    if(I < 2)
    {
        // End:0x7F
        if(vTargetLocator[I] == none)
        {
            vTargetLocator[I] = __NFUN_278__(Class'HGame.HiddenHPawn');
            vTargetLocator[I].bHidden = false;
            vTargetLocator[I].DrawType = 1;
            vTargetLocator[I].Style = 1;
        }
        I++;
        // [Loop Continue]
        goto J0x09;
    }
    return;
}

function AddTrailingChar(Hero H)
{
    local int I;

    cm((((("* AddTrailingChar:" $ string(H)) $ " isaHPHero:") $ string(__NFUN_303__('HPHero'))) $ " i am:") $ string(self));
    // End:0xAE
    if((TrailingChar[0] != none) && TrailingChar[1] != none)
    {
        cm("Error: AddTrailingChar: LeadChar already has two trailingChars");
        return;
    }
    // End:0xC6
    if(H.IsLeadChar())
    {
        StopLeading();
    }
    I = 0;
    J0xCD:

    // End:0x198 [Loop If]
    if(I < 2)
    {
        // End:0x18E
        if(TrailingChar[I] == none)
        {
            TrailingChar[I] = H;
            H.LeadChar = self;
            H.iWhichTrailingChar = I;
            H.GroundRunSpeed = default.GroundRunSpeed * 1.1000000;
            H.GroundWalkSpeed = default.GroundWalkSpeed * 1.1000000;
            H.GroundSpeed = H.GroundRunSpeed;
            H._BMLManager.GotoState('stateInactive');
            // [Explicit Break]
            goto J0x198;
        }
        I++;
        // [Loop Continue]
        goto J0xCD;
    }
    J0x198:

    // End:0x1BD
    if(TrailingChar[0] != none)
    {
        TrailingChar[0].OtherTrailingChar = TrailingChar[1];
    }
    // End:0x1E2
    if(TrailingChar[1] != none)
    {
        TrailingChar[1].OtherTrailingChar = TrailingChar[0];
    }
    H.OnStartTrailingLeadChar();
    SetTargetLocations();
    _BMLManager.GotoState('stateActive');
    MakeDebugTargetLocators();
    return;
}

function AddTrailingCharBasedOnCutName(string inCutName)
{
    local Hero TC;
    local int I;
    local PlayerPawn A;

    // End:0x54
    if(inCutName == "")
    {
        cm("ERROR: AddTrailingCharBasedOnCutName supplied CutName is empty");
        return;
    }
    // End:0x138
    foreach AllActors(Class'HGame.Hero', TC)
    {
        // End:0x137
        if(TC.CutName ~= inCutName)
        {
            // End:0x105
            if(TC.CutName == self.CutName)
            {
                cm(("ERROR: AddTrailingCharBasedOnCutName found " $ inCutName) $ ", but it's the LeadChar!  Can't do that.");                
                return;                
            }
            else
            {
                // End:0x129
                if(TC.IsTrailingChar())
                {
                    TC.StopFightingWithLeadChar();                    
                }
                else
                {
                    AddTrailingChar(TC);
                }
            }
            // End:0x138
            break;
        }        
    }    
    // End:0x19A
    if(TC == none)
    {
        cm("ERROR: AddTrailingCharBasedOnCutName couldn't find a hero with cutname:" $ inCutName);
    }
    return;
}

function DropTrailingCharBasedOnCutName(string inCutName)
{
    local Hero TC;
    local int I;

    // End:0x55
    if(inCutName == "")
    {
        cm("ERROR: DropTrailingCharBasedOnCutName supplied CutName is empty");
        return;
    }
    I = 0;
    J0x5C:

    // End:0xA3 [Loop If]
    if(I < 2)
    {
        // End:0x99
        if(TrailingChar[I].CutName ~= inCutName)
        {
            DropTrailingChar(TrailingChar[I]);
            return;
        }
        I++;
        // [Loop Continue]
        goto J0x5C;
    }
    cm("ERROR: DropTrailingCharBasedOnCutName couldn't find a hero with cutname:" $ inCutName);
    return;
}

function DropTrailingChar(Hero H, optional bool bFinal)
{
    local int I;

    // End:0x1B
    if(H == TrailingChar[0])
    {
        I = 0;        
    }
    else
    {
        // End:0x36
        if(H == TrailingChar[1])
        {
            I = 1;            
        }
        else
        {
            cm(("Warning: DropTrailingChar: Couldn't drop trailing char " $ string(H)) $ ", wasn't TC[0] or TC[1].");
            return;
        }
    }
    // End:0xBC
    if(!bFinal)
    {
        TrailingChar[I].StopTrailingLeadChar(true);
    }
    TrailingChar[I] = none;
    // End:0xF5
    if((TrailingChar[0] == none) && TrailingChar[1] == none)
    {
        _BMLManager.GotoState('stateInactive');
    }
    return;
}

function StopTrailingLeadChar(optional bool bFinal)
{
    // End:0x44
    if(LeadChar == none)
    {
        cm("Warning: StopTrailingLeadChar: LeadChar == none");
        return;
    }
    // End:0x60
    if(!bFinal)
    {
        LeadChar.DropTrailingChar(self, true);
    }
    OnStopTrailingLeadChar();
    LeadChar = none;
    OtherTrailingChar = none;
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    Velocity *= vect(0.0000000, 0.0000000, 1.0000000);
    __NFUN_260__('Idle', 1.0000000, 0.5000000);
    return;
}

function OnStopTrailingLeadChar()
{
    return;
}

function OnStartTrailingLeadChar()
{
    return;
}

function StopLeading()
{
    local int I;

    // End:0x48
    if(IsLeadChar())
    {
        I = 0;
        J0x10:

        // End:0x48 [Loop If]
        if(I < 2)
        {
            // End:0x3E
            if(TrailingChar[I] != none)
            {
                DropTrailingChar(TrailingChar[I]);
            }
            I++;
            // [Loop Continue]
            goto J0x10;
        }
    }
    return;
}

function TrailingCharFightWithHero(string Command)
{
    local Hero TC;
    local int I, iTC;
    local PlayerPawn A;
    local Pawn aBossFocus;
    local string inCutName, S;

    I = 2;
    inCutName = ParseDelimitedString(Command, " ", I, false);
    I++;
    // End:0x6E
    if(inCutName == "")
    {
        cm("ERROR: FightWithHero: supplied CutName is empty");
        return;
    }
    // End:0xBB
    if(!IsLeadChar())
    {
        cm("ERROR: FightWithHero: Can only be called on the LeadChar");
        return;
    }
    // End:0xDF
    if(TrailingChar[0].CutName ~= inCutName)
    {
        iTC = 0;        
    }
    else
    {
        // End:0x103
        if(TrailingChar[1].CutName ~= inCutName)
        {
            iTC = 1;            
        }
        else
        {
            cm("Error: FightWithHero: Neither TrailingChar had cutName " $ inCutName);
            return;
        }
    }
    S = ParseDelimitedString(Command, " ", I, false);
    // End:0x19E
    if(S != "")
    {
        // End:0x19D
        foreach AllActors(Class'Engine.Pawn', aBossFocus)
        {
            // End:0x19C
            if(aBossFocus.CutName ~= S)
            {
                // End:0x19D
                break;
            }            
        }        
    }
    TrailingChar[iTC].StartFightingWithLeadChar(aBossFocus);
    return;
}

function StartFightingWithLeadChar(Pawn aBossFocus)
{
    local Hero H;

    // End:0x93
    if(!IsTrailingChar())
    {
        cm("WARNING: StartFightingWithLeadChar: Hero isn't currently a trailing char.");
        // End:0x92
        foreach AllActors(Class'HGame.Hero', H)
        {
            // End:0x91
            if(H.IsLeadChar())
            {
                H.AddTrailingChar(self);
                // End:0x92
                break;
            }            
        }        
    }
    LeadChar.OnTrailingCharJoinsFight(self, aBossFocus);
    LeadChar.SetVarsForCompanionFighting();
    SetVarsForCompanionFighting();
    return;
}

function SetVarsForCompanionFighting()
{
    DegreeOffsetFromBehind = DegreeOffsetFromBehindFight;
    DistanceOffset = DistanceOffsetFight;
    Target2dTolerance = Target2dToleranceFight;
    Target2dOuterToleranceDelta = Target2dOuterToleranceDeltaFight;
    TCWaitToMoveTimeOut = TCWaitToMoveTimeOutFight;
    return;
}

function SetVarsForCompanionNormal()
{
    DegreeOffsetFromBehind = DegreeOffsetFromBehindOriginal;
    DistanceOffset = DistanceOffsetOriginal;
    Target2dTolerance = Target2dToleranceOriginal;
    Target2dOuterToleranceDelta = Target2dOuterToleranceDeltaOriginal;
    TCWaitToMoveTimeOut = TCWaitToMoveTimeOutOriginal;
    return;
}

function OnTrailingCharJoinsFight(Hero TC, Pawn aBossFocus)
{
    return;
}

function StopFightingWithLeadChar()
{
    LeadChar.SetVarsForCompanionNormal();
    SetVarsForCompanionNormal();
    GotoState('PlayerWalking');
    return;
}

function Vector GetTargetLoc(int WhichTarget)
{
    local Vector vClosest;
    local float fClosest;
    local Actor A;
    local Vector vHitLocation, V, N, v1, v2;

    v1 = LeadChar.vTCTarget[WhichTarget];
    v2 = LeadChar.vTCTarget[-WhichTarget + 1];
    v1 = ModifyTCTarget(v1, v2);
    fClosest = 100000.0000000;
    J0x5A:

    A = Trace2(vHitLocation, N, v1, LeadChar.vLCLocation, false, Vec(CollisionRadius, CollisionRadius, CollisionHeight * 0.5000000));
    // End:0xB9
    if(A == none)
    {
        vClosest = v1;        
    }
    else
    {
        fClosest = VSize2D(vHitLocation - v1);
        vClosest = vHitLocation;
        V = LeadChar.vLCLocation + ((v1 - v2) / byte(2));
        A = Trace2(vHitLocation, N, V, LeadChar.vLCLocation, false, Vec(CollisionRadius, CollisionRadius, CollisionHeight * 0.5000000));
        // End:0x196
        if(A != none)
        {
            // End:0x193
            if(VSize2D(vHitLocation - v1) < fClosest)
            {
                fClosest = VSize2D(vHitLocation - v1);
                vClosest = vHitLocation;
            }            
        }
        else
        {
            A = Trace2(vHitLocation, N, v1, V, false, Vec(CollisionRadius, CollisionRadius, CollisionHeight * 0.5000000));
            // End:0x1EC
            if(A == none)
            {
                vClosest = v1;
                // [Explicit Continue]
                goto J0x356;
            }
            // End:0x22B
            if(VSize2D(vHitLocation - v1) < fClosest)
            {
                fClosest = VSize2D(vHitLocation - v1);
                vClosest = vHitLocation;
            }
        }
        V = (v1 + v2) / byte(2);
        A = Trace2(vHitLocation, N, V, LeadChar.vLCLocation, false, Vec(CollisionRadius, CollisionRadius, CollisionHeight * 0.5000000));
        // End:0x2D5
        if(A != none)
        {
            // End:0x2D2
            if(VSize2D(vHitLocation - v1) < fClosest)
            {
                fClosest = VSize2D(vHitLocation - v1);
                vClosest = vHitLocation;
            }            
        }
        else
        {
            A = Trace2(vHitLocation, N, v1, V, false, Vec(CollisionRadius, CollisionRadius, CollisionHeight * 0.5000000));
            // End:0x32B
            if(A == none)
            {
                vClosest = v1;
                // [Explicit Continue]
                goto J0x356;
            }
            // End:0x352
            if(VSize2D(vHitLocation - v1) < fClosest)
            {
                vClosest = vHitLocation;
            }
        }
        // End:0x5A
        if(!(true))
            goto J0x5A;
    }
    J0x356:

    // End:0x390
    if(LeadChar.vTargetLocator[WhichTarget] != none)
    {
        LeadChar.vTargetLocator[WhichTarget].SetLocation(vClosest);
    }
    return vClosest;
    return;
}

function Vector ModifyTCTarget(Vector v1, Vector v2)
{
    return v1;
    return;
}

function Actor Trace2(out Vector HitLocation, out Vector HitNormal, Vector TraceEnd, Vector TraceStart, optional bool bTraceActors, optional Vector Extent)
{
    local BlockMonstersLedge HitActor;
    local float D, CR;

    // End:0xD0
    foreach TraceActors(Class'Engine.BlockMonstersLedge', HitActor, HitLocation, HitNormal, TraceEnd, TraceStart, Extent)
    {
        // End:0xCF
        if(HitActor.__NFUN_303__('BlockMonstersLedge'))
        {
            // End:0xC8
            if(Extent.X > byte(0))
            {
                D = VSize2D(HitLocation - TraceStart);
                CR = Extent.X - 1.5000000;
                // End:0x9A
                if(D <= CR)
                {
                    HitLocation = TraceStart;                    
                }
                else
                {
                    HitLocation = TraceStart + ((HitLocation - TraceStart) * ((D - CR) / D));
                }
            }            
            return HitActor;
        }        
    }    
    return Trace(HitLocation, HitNormal, TraceEnd, TraceStart, bTraceActors, Extent);
    return;
}

function HandleIdleKeyboard()
{
    return;
}

function HandleActiveKeyboard()
{
    return;
}

function SetTargetLocations()
{
    local float d1toA, d1toB, d2toA, d2toB;
    local Rotator R;
    local Hero A;

    R.Yaw = Rotation.Yaw;
    R.Yaw += bool(byte(32767) + ((DegreeOffsetFromBehind * byte(65536)) / byte(360)));
    vTCTarget[0] = Location + (int(R) * DistanceOffset);
    R.Yaw = Rotation.Yaw;
    R.Yaw += bool(byte(32767) - ((DegreeOffsetFromBehind * byte(65536)) / byte(360)));
    vTCTarget[1] = Location + (int(R) * DistanceOffset);
    // End:0x1ED
    if((TrailingChar[0] != none) && TrailingChar[1] != none)
    {
        d1toA = VSize2D(TrailingChar[0].Location - vTCTarget[0]);
        d1toB = VSize2D(TrailingChar[0].Location - vTCTarget[1]);
        d2toA = VSize2D(TrailingChar[1].Location - vTCTarget[0]);
        d2toB = VSize2D(TrailingChar[1].Location - vTCTarget[1]);
        // End:0x1C6
        if(((d1toA * d1toA) + (d2toB * d2toB)) < ((d1toB * d1toB) + (d2toA * d2toA)))
        {
            TrailingChar[0].iWhichTarget = 0;
            TrailingChar[1].iWhichTarget = 1;            
        }
        else
        {
            TrailingChar[0].iWhichTarget = 1;
            TrailingChar[1].iWhichTarget = 0;
        }        
    }
    else
    {
        // End:0x20A
        if(TrailingChar[0] != none)
        {
            A = TrailingChar[0];            
        }
        else
        {
            // End:0x224
            if(TrailingChar[1] != none)
            {
                A = TrailingChar[1];
            }
        }
        // End:0x2A7
        if(A != none)
        {
            d1toA = VSize2D(A.Location - vTCTarget[0]);
            d1toB = VSize2D(A.Location - vTCTarget[1]);
            // End:0x297
            if(d1toA < d1toB)
            {
                A.iWhichTarget = 0;                
            }
            else
            {
                A.iWhichTarget = 1;
            }
        }
    }
    vLCLocation = Location;
    // End:0x2D5
    if(TrailingChar[0] != none)
    {
        TrailingChar[0].vLCLocation = Location;
    }
    // End:0x2F8
    if(TrailingChar[1] != none)
    {
        TrailingChar[1].vLCLocation = Location;
    }
    return;
}

function JumpToLeadCharLoc(bool bLeadCharIsClimbing, Vector MountDelta)
{
    local Rotator R;

    vLeadCharSaveLoc1 = LeadChar.vLastGroundPosition;
    vLeadCharSaveLoc2 = LeadChar.Location;
    vLeadCharMountDir = Normal(MountDelta * vect(1.0000000, 1.0000000, 0.0000000));
    bReadyToJump = false;
    // End:0xFF
    if(VSize2D(vLeadCharSaveLoc1 - vLeadCharSaveLoc2) < byte(20))
    {
        cm("******* Jump straight up... " $ string(MountDelta.Z));
        R.Yaw = vYawAtLastGroundPosition;
        vLeadCharSaveLoc1 = ((vLeadCharSaveLoc2 * vect(1.0000000, 1.0000000, 0.0000000)) + (Normal((vLeadCharSaveLoc1 - vLeadCharSaveLoc2) * vect(1.0000000, 1.0000000, 0.0000000)) * byte(20))) + (vLeadCharSaveLoc1 * vect(0.0000000, 0.0000000, 1.0000000));
    }
    GotoState('stateTCWaitToMoveToJumpLoc');
    return;
}

event Possess()
{
    super.Possess();
    // End:0x20
    if(Director != none)
    {
        Director.OnPlayerPossessed();
    }
    return;
}

function DisablePlayerInput()
{
    SendPlayerCaptureMessages(true);
    SetHeroCaptured(true);
    myHUD.StartCutScene();
    bKeepStationary = true;
    return;
}

function EnablePlayerInput()
{
    SetHeroCaptured(false);
    myHUD.EndCutScene();
    bKeepStationary = false;
    SendPlayerCaptureMessages(false);
    return;
}

function bool InputIsDisabled()
{
    return bKeepStationary;
    return;
}

function OnEvent(name EventName)
{
    // End:0x39
    if((EventName == 'LumosOff') && Weapon != none)
    {
        baseWand(Weapon).TheLumosLight.TurnOff();
    }
    super(Pawn).OnEvent(EventName);
    return;
}

function PlayPeevesHack()
{
    return;
}

function AddToSpellBook(Class<baseSpell> spellClass)
{
    AddToSpellBookByType(spellClass.default.SpellType);
    return;
}

function AddToSpellBookByType(Actor.ESpellType SpellType)
{
    // End:0x42
    if((bool(SpellType) < 32) && SpellBook[bool(SpellType)] == none)
    {
        SpellBook[bool(SpellType)] = Class'HGame.baseWand'.static.GetClassFromSpellType(SpellType);
    }
    return;
}

function bool IsInSpellBook(Actor.ESpellType ESpellType)
{
    // End:0x0F
    if(bool(ESpellType) >= 32)
    {
        return false;
    }
    // End:0x1A
    if(bNoSpellBookCheck)
    {
        return true;
    }
    return SpellBook[bool(ESpellType)] != none;
    return;
}

function AddAllSpellsToSpellBook()
{
    AddToSpellBookByType(13);
    AddToSpellBookByType(4);
    AddToSpellBookByType(1);
    AddToSpellBookByType(21);
    AddToSpellBookByType(23);
    AddToSpellBookByType(20);
    AddToSpellBookByType(22);
    AddToSpellBookByType(15);
    AddToSpellBookByType(16);
    return;
}

function AddToSpellBookByString(string SpellName)
{
    AddToSpellBook(baseWand(Weapon).GetClassFromSpellName(SpellName));
    return;
}

function ClearSpellBook()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x2D [Loop If]
    if(I < (32 - 1))
    {
        SpellBook[I] = none;
        ++I;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function SetNewCameraRotation(float CurYaw, float oldYaw)
{
    local Rotator newCamRot;
    local float deltaYaw;

    deltaYaw = CurYaw - oldYaw;
    newCamRot.Pitch = Cam.Rotation.Pitch;
    newCamRot.Yaw = bool(byte(Cam.rDestRotation.Yaw) + deltaYaw);
    newCamRot.Roll = Cam.Rotation.Roll;
    Cam.rDestRotation.Yaw = newCamRot.Yaw & 65535;
    Cam.rDestRotation.Pitch = newCamRot.Pitch;
    Cam.rDestRotation.Roll = newCamRot.Roll;
    Cam.rCurrRotation = Cam.rDestRotation;
    Cam.DesiredRotation = Cam.rDestRotation;
    Cam.SetRotation(Cam.DesiredRotation);
    return;
}

function TurnOnDuelingMode(HPawn PawnOpponent)
{
    local Rotator R;
    local int nMaxHealth;

    bDuelIsOver = false;
    bInDuelingMode = true;
    DuelOpponent = PawnOpponent;
    Cam.SetCameraMode(Cam.7);
    Cam.SetYaw(0.0000000);
    Cam.SetPitch(-3500.0000000);
    Cam.SetFOV(50.0000000);
    R = Rotation;
    R.Yaw = 0;
    SetRotation(R);
    DesiredRotation = R;
    nHealthSave = managerStatus.GetHealthCount();
    nMaxHealth = managerStatus.GetHealthPotentialCount();
    managerStatus.SetHealthCount(nMaxHealth);
    DuelOpponent.Health = nMaxHealth;
    HeroAnimSet = 5;
    SpellCursor.bInvisibleCursor = true;
    baseWand(Weapon).StartGlowingWand(DuelSpells[CurrentDuelSpell]);
    return;
}

function TurnOffDuelingMode()
{
    bInDuelingMode = false;
    DuelOpponent.Health = 0;
    Cam.SetCameraMode(Cam.3);
    Cam.SetFOV(90.0000000);
    managerStatus.SetHealthCount(nHealthSave);
    HeroAnimSet = 0;
    SpellCursor.bInvisibleCursor = false;
    baseWand(Weapon).StopGlowingWand();
    return;
}

function HandleDuelPlayerInput()
{
    // End:0x17
    if(bool(bDuelCycleSpell) == 1)
    {
        bSpellCyclePressed = true;        
    }
    else
    {
        // End:0x6E
        if(bSpellCyclePressed)
        {
            bSpellCyclePressed = false;
            CurrentDuelSpell = CurrentDuelSpell + 1;
            // End:0x4C
            if(CurrentDuelSpell > (3 - 1))
            {
                CurrentDuelSpell = 0;
            }
            baseWand(Weapon).StartGlowingWand(DuelSpells[CurrentDuelSpell]);            
        }
        else
        {
            // End:0xA3
            if(bool(bDuelRictusempra) == 1)
            {
                CurrentDuelSpell = 0;
                baseWand(Weapon).StartGlowingWand(DuelSpells[CurrentDuelSpell]);                
            }
            else
            {
                // End:0xD8
                if(bool(bDuelMimblewimble) == 1)
                {
                    CurrentDuelSpell = 1;
                    baseWand(Weapon).StartGlowingWand(DuelSpells[CurrentDuelSpell]);                    
                }
                else
                {
                    // End:0x10B
                    if(bool(bDuelExpelliarmus) == 1)
                    {
                        CurrentDuelSpell = 2;
                        baseWand(Weapon).StartGlowingWand(DuelSpells[CurrentDuelSpell]);
                    }
                }
            }
        }
    }
    return;
}

function SleepyAnimTimerAdd(int t)
{
    // End:0x1E
    if(iSleepyAnimTimer == 0)
    {
        GroundSpeed = fSleepySpeed;
        HeroAnimSet = 2;
    }
    iSleepyAnimTimer += t;
    // End:0x44
    if(iSleepyAnimTimer > iMaxSleepyAnim)
    {
        iSleepyAnimTimer = iMaxSleepyAnim;
    }
    return;
}

function SleepyAnimTimerSub()
{
    // End:0x30
    if(iSleepyAnimTimer > 0)
    {
        // End:0x29
        if(iSleepyAnimTimer == 1)
        {
            GroundSpeed = GroundRunSpeed;
            HeroAnimSet = 0;
        }
        iSleepyAnimTimer--;
    }
    return;
}

function SetMaxSleepyAnim(float t)
{
    iMaxSleepyAnim = bool(t);
    return;
}

function WebAnimRefCountAdd()
{
    // End:0x16
    if(iWebAnimRefCount == 0)
    {
        GroundSpeed = fWebSpeed;
    }
    iWebAnimRefCount++;
    return;
}

function WebAnimRefCountSub()
{
    // End:0x31
    if(iWebAnimRefCount > 0)
    {
        // End:0x27
        if(iWebAnimRefCount == 1)
        {
            GroundSpeed = GroundRunSpeed;
            LeaveEcto();
        }
        iWebAnimRefCount--;        
    }
    else
    {
        // End:0x43
        if(iWebAnimRefCount < 0)
        {
            iWebAnimRefCount = 0;
        }
    }
    return;
}

function LeaveEcto()
{
    return;
}

function DestroyClass(string sInput)
{
    local name cname;
    local Actor Act;

    // BadToken (0x5A)
    cname = ;
    sInput
    // End:0x58
    foreach AllActors(Class'Engine.Actor', Act)
    {
        // End:0x57
        if(Act.__NFUN_303__(cname))
        {
            ClientMessage("Destroying:" $ string(Act));
            Act.Destroy();
        }        
    }    
    return;
}

function ListGroups()
{
    local name cname;
    local Actor Act;

    // End:0x33
    foreach AllActors(Class'Engine.Actor', Act)
    {
        ClientMessage((string(Act) $ " ") $ string(Act.Group));        
    }    
    return;
}

event PreSaveGame()
{
    PreviousLevelName = "";
    SloMo(1.0000000);
    CopyAllStatusFromManagerToHero();
    return;
}

event PostSaveGame()
{
    bShowLoadingScreen = false;
    return;
}

function LoadLevel(string LevelName)
{
    local Characters A;

    StopAllMusic(1.0000000);
    // End:0x164
    foreach AllActors(Class'HGame.Characters', A)
    {
        // End:0x163
        if(A.bPersistent)
        {
            A.PersistentState = A.GetStateName();
            A.PersistentLeadingActor = A.LeadingActor.Name;
            A.PersistentNavPName = A.navP.Name;
            LogInternal((((("*!* " $ string(A)) $ " P_SAVING: PersistentState: ") $ string(A.PersistentState)) $ " for ") $ string(A));
            LogInternal((((((("*!* " $ string(A)) $ " P_SAVING: LeadingActor: ") $ string(A.PersistentLeadingActor)) $ " AnimSequence: ") $ string(A.AnimSequence)) $ " navP:") $ string(A.navP));
        }        
    }    
    ConsoleCommand("SavePActors");
    HPConsole(Player.Console).ChangeLevel(LevelName, true);
    // End:0x229
    if(InStr(Caps(LevelName), "STARTUP") > -1)
    {
        HPConsole(Player.Console).menuBook.bGamePlaying = false;
        HPConsole(Player.Console).menuBook.OpenBook("Main");
        HPConsole(Player.Console).LaunchUWindow();
    }
    return;
}

event PreClientTravel()
{
    local string TS;
    local int TI;

    TS = Level.GetLocalURL();
    TS = Caps(TS);
    TI = InStr(TS, ".UNR");
    // End:0x56
    if(TI > -1)
    {
        TS = Left(TS, TI);
    }
    TI = InStr(Level.LevelEnterText, ".");
    // End:0x95
    if(TI == -1)
    {
        TS = Level.LevelEnterText;        
    }
    else
    {
        TS = Left(Level.LevelEnterText, TI);
    }
    LogInternal("PreClientTravel: Cur Level Name:" $ Level.LevelEnterText);
    // End:0x16E
    if(!bQueuedToSaveGame)
    {
        LogInternal("PreClientTravel: Setting Previous Level Name:" $ PreviousLevelName);
        cm("PreClientTravel: Setting Previous Level Name:" $ PreviousLevelName);
        PreviousLevelName = TS;
    }
    ClearNonTravelStatus();
    CopyAllStatusFromManagerToHero();
    // End:0x20E
    if(bHeroKilled && (GetHealthCount()) < iMinHealthAfterDeath)
    {
        cm(("***Setting health to iMinHealthAfterDeath(" $ string(iMinHealthAfterDeath)) $ ") because Hero died before we loaded this level.");
        SetHealth(iMinHealthAfterDeath);
    }
    bHeroKilled = false;
    return;
}

event TravelPostAccept()
{
    local SmartStart StartPoint;
    local Characters Ch;
    local bool bFoundSmartStart;

    super.TravelPostAccept();
    CreateWeapon();
    CopyAllStatusFromHeroToManager();
    // End:0x2C
    if(Director != none)
    {
        Director.OnPlayerTravelPostAccept();
    }
    // End:0xAF
    if((HPConsole(Player.Console).menuBook != none) && HPConsole(Player.Console).menuBook.ClickablePage != none)
    {
        FEClickablePage(HPConsole(Player.Console).menuBook.ClickablePage).SetClickablePageDirector();
    }
    // End:0xCF
    foreach AllActors(Class'HGame.Characters', Ch)
    {
        Ch.SetEverythingForTheDuel();        
    }    
    // End:0x1CD
    if(PreviousLevelName != "")
    {
        bFoundSmartStart = false;
        // End:0x1CC
        foreach AllActors(Class'HGame.SmartStart', StartPoint)
        {
            // End:0x1CB
            if((StartPoint.PreviousLevelName != "") && StartPoint.PreviousLevelName ~= PreviousLevelName)
            {
                SetLocation(StartPoint.Location);
                SetRotation(StartPoint.Rotation);
                // End:0x174
                if(StartPoint.bDoLevelSave)
                {
                    Hero(Level.PlayerHeroActor).SaveGame();
                }
                cm("***Found SmartStart from:" $ PreviousLevelName);
                LogInternal("***Found SmartStart from:" $ PreviousLevelName);
                bFoundSmartStart = true;
                // End:0x1CC
                break;
            }            
        }        
    }
    // End:0x236
    if(!bFoundSmartStart)
    {
        cm("***Failed to find SmartStart from:" $ PreviousLevelName);
        LogInternal("***Failed to find SmartStart from:" $ PreviousLevelName);
    }
    // End:0x324
    if(bQueuedToSaveGame)
    {
        cm(" *-*-* Keep the loading screen ON because we *ARE* QueuedToSaveGame. At least until we are done saving.");
        LogInternal(" *-*-* Keep the loading screen ON because we *ARE* QueuedToSaveGame. At least until we are done saving.");
        bShowLoadingScreen = true;        
    }
    else
    {
        cm(" *-*-* Turn OFF the loading screen because we are *NOT* QueuedToSaveGame.");
        LogInternal(" *-*-* Turn OFF the loading screen because we are *NOT* QueuedToSaveGame.");
        bShowLoadingScreen = false;
    }
    return;
}

function CreateWeapon()
{
    local Weapon weap;

    LogInternal("weapon is" $ string(Weapon));
    // End:0x8B
    if(Inventory == none)
    {
        weap = __NFUN_278__(Class'HGame.baseWand', self);
        weap.BecomeItem();
        AddInventory(weap);
        weap.WeaponSet(self);
        weap.GiveAmmo(self);
        LogInternal((string(self) $ " spawning weap ") $ string(weap));        
    }
    else
    {
        LogInternal("not spawning weap");
    }
    return;
}

function CopyAllStatusFromHeroToManager()
{
    ClientMessage(string(self) $ " In CopyAllStatusFromHeroToManager*******************************");
    CopyGenericStatusFromHeroToManager();
    CopySpecialStatusFromHeroToManager();
    return;
}

function CopyGenericStatusFromHeroToManager()
{
    local StatusItem siCurr;
    local int nStatusIdx;

    nStatusIdx = 0;
    J0x07:

    // End:0xC8 [Loop If]
    if(nStatusIdx < 30)
    {
        // End:0x2C
        if(StatusSave[nStatusIdx].classGroup == none)
        {
            // [Explicit Break]
            goto J0xC8;
        }
        siCurr = managerStatus.GetStatusItem(StatusSave[nStatusIdx].classGroup, StatusSave[nStatusIdx].classItem);
        siCurr.nCount = StatusSave[nStatusIdx].nCount;
        siCurr.nCurrCountPotential = StatusSave[nStatusIdx].nPotential;
        siCurr.nMaxCount = StatusSave[nStatusIdx].nMaxCount;
        nStatusIdx++;
        // [Loop Continue]
        goto J0x07;
    }
    J0xC8:

    return;
}

function CopySpecialStatusFromHeroToManager()
{
    return;
}

function int getnumHousePointsHero()
{
    return numHousePointsHero;
    return;
}

function int getLastHousePointsHero()
{
    return numLastHousePointsHero;
    return;
}

function int getNumHousePointsGryffindor()
{
    return numHousePointsGryffindor;
    return;
}

function int getNumHousePointsSlytherin()
{
    return numHousePointsSlytherin;
    return;
}

function int getNumHousePointsHufflePuff()
{
    return numHousePointsHufflepuff;
    return;
}

function int getNumHousePointsRavenclaw()
{
    return numHousePointsRavenclaw;
    return;
}

function SaveStateName()
{
    ClientMessage((("Hero state " $ string(GetStateName())) $ " ") $ string(LastState));
    // End:0x3C
    if(GetStateName() != 'PickingUpWizardCard')
    {
        LastState = GetStateName();
    }
    return;
}

function RestoreStateName()
{
    GotoState(LastState);
    return;
}

function SetCarryingActor(Actor A, optional name nameBone)
{
    // End:0x1A
    if(nameBone == 'None')
    {
        nameBone = 'WeaponRight';
    }
    CarryingActor = A;
    // End:0x9C
    if(CarryingActor != none)
    {
        // End:0x50
        if(nameBone == 'WeaponRight')
        {
            Weapon.bHidden = true;
        }
        HeroAnimType = 1;
        CarryingActor.SetCollision(false, false, false);
        CarryingActor.SetOwner(self);
        CarryingActor.AttachToOwner(nameBone);
        CarryingActor.bRotateToDesired = false;        
    }
    else
    {
        ClientMessage("******* Dont allow this case   SetCarryingActor *******");
        Weapon.bHidden = false;
    }
    bThrow = false;
    return;
}

function bool InFrontOfHero(Actor A)
{
    local Vector cdir, adir;
    local float Cos, cdirsize, adirsize;

    // End:0x24
    if(VSize(Location - A.Location) > byte(512))
    {
        return false;
    }
    // End:0x4F
    if(Abs(Location.Z - A.Location.Z) > byte(128))
    {
        return false;
    }
    cdir = Cam.vForward;
    cdir.Z = 0.0000000;
    adir = A.Location - Location;
    adir.Z = 0.0000000;
    cdirsize = VSize2D(cdir);
    adirsize = VSize2D(adir);
    Cos = (cdir Dot adir) / (cdirsize * adirsize);
    // End:0xF1
    if(Cos > 0.5000000)
    {
        return true;
    }
    return false;
    return;
}

function Actor FindClosestTargetPoint()
{
    local TargetPoint ClosestTP, CurrTP;
    local float fClosestDist, fDist;

    ClosestTP = none;
    fClosestDist = 999999.0000000;
    // End:0x73
    foreach AllActors(Class'HGame.TargetPoint', CurrTP)
    {
        // End:0x72
        if(InFrontOfHero(CurrTP))
        {
            fDist = VSize(CurrTP.Location - Location);
            // End:0x72
            if(fDist < fClosestDist)
            {
                ClosestTP = CurrTP;
                fClosestDist = fDist;
            }
        }        
    }    
    return ClosestTP;
    return;
}

function Actor AccurateThrowing(Actor A)
{
    local Actor Target;

    // End:0x1B
    if(!HPawn(A).bAccurateThrowing)
    {
        return none;
    }
    Target = FindClosestTargetPoint();
    return Target;
    return;
}

function HeroAccurateThrowObject(Actor A, Actor Target, bool bCollideActors, bool bCollideWorld)
{
    local Vector Vel;

    A.SetPhysics(2);
    A.SetCollision(bCollideActors);
    A.bCollideWorld = bCollideWorld;
    Vel = ComputeTrajectoryByTime(A.Location, Target.Location, 0.5000000);
    A.Velocity = Vel;
    A.GotoState('stateBeingThrown');
    return;
}

function ThrowCarryingActor()
{
    local Vector V, v2;
    local Rotator R;
    local Actor A, Target;
    local float ThrowVelocity;

    // End:0xED
    if(bThrow && CarryingActor != none)
    {
        bThrow = false;
        A = CarryingActor;
        DropCarryingActor(true);
        Target = AccurateThrowing(A);
        // End:0x61
        if(Target != none)
        {
            HeroAccurateThrowObject(A, Target, true, true);            
        }
        else
        {
            V = Normal(Cam.vForward + vect(0.0000000, 0.0000000, 0.5000000));
            // End:0xC2
            if(HPawn(A) != none)
            {
                ThrowVelocity = HPawn(A).fThrowVelocity;
                A.GotoState('stateBeingThrown');                
            }
            else
            {
                ThrowVelocity = 400.0000000;
            }
            V *= ThrowVelocity;
            A.Velocity = V;
        }
    }
    return;
}

function AttachCarryActor(optional name nameBone)
{
    // End:0x1E
    if(ActorToCarry != none)
    {
        SetCarryingActor(ActorToCarry, nameBone);        
    }
    else
    {
        DropCarryingActor();
    }
    return;
}

function PickupActor(Actor Other)
{
    // End:0x8A
    if((((((bool(Physics) == bool(1)) && IsInState('PlayerWalking')) && CarryingActor == none) && HPawn(Other) != none) && HPawn(Other).bObjectCanBePickedUp) && HeroAnimChannel.CanPickSomethingUp())
    {
        ClientMessage("Do Pickup");
        ActorToCarry = Other;
        GotoState('statePickupItem');
    }
    return;
}

function DropCarryingActor(optional bool bLatentDrop)
{
    ClientMessage("** DropCarryingActor");
    // End:0x95
    if(CarryingActor != none)
    {
        CarryingActor.SetPhysics(2);
        CarryingActor.SetOwner(none);
        CarryingActor.Velocity = vect(0.0000000, 0.0000000, 125.0000000);
        CarryingActor.Instigator = self;
        CarryingActor.bRotateToDesired = true;
        CarryingActor.SetCollision(true, true, true);
        CarryingActor = none;
    }
    // End:0xA7
    if(IsInState('statePickupItem'))
    {
        GotoState('PlayerWalking');
    }
    // End:0xCA
    if(!bLatentDrop)
    {
        HeroAnimChannel.GotoState('stateIdle');
        HeroAnimType = 0;
    }
    Weapon.bHidden = false;
    return;
}

function bool IsMixingPotion()
{
    return false;
    return;
}

function GotoLocation(Vector newLoc)
{
    newLoc.Z = newLoc.Z + CollisionHeight;
    SetLocation(newLoc);
    fHighestZ = Location.Z;
    return;
}

function GotoShortcut(int Num)
{
    local navShortcut SC;
    local int Count;
    local Vector newLoc;

    // End:0x18
    if(Num < 0)
    {
        Num = ShortCutNum++;
    }
    Count = 0;
    // End:0x8E
    foreach AllActors(Class'HGame.navShortcut', SC)
    {
        // End:0x86
        if(Count == Num)
        {
            newLoc = SC.Location;
            newLoc.Z = newLoc.Z + CollisionHeight;
            SetLocation(newLoc);
            fHighestZ = Location.Z;
        }
        Count++;        
    }    
    // End:0xA5
    if(ShortCutNum >= Count)
    {
        ShortCutNum = 0;
    }
    return;
}

function int FindNearestSavePointID()
{
    local Actor SavePointInstance;
    local int ReturnID;
    local string Str;
    local int SearchStrLen;

    ReturnID = -1;
    SearchStrLen = Len("savepoint");
    // End:0xE6
    foreach __NFUN_310__(Class'Engine.Actor', SavePointInstance, 50.0000000, Location)
    {
        LogInternal("Found Actor In Radius = " $ string(SavePointInstance.Name));
        // End:0xE5
        if(SavePointInstance.__NFUN_303__('savepoint'))
        {
            LogInternal("Found Savepoint = " $ string(SavePointInstance.Name));
            Str = Mid(string(SavePointInstance.Name), SearchStrLen);
            LogInternal("Found ID Str = " $ Str);
            ReturnID = int(Str);
            // End:0xE6
            break;
        }        
    }    
    return ReturnID;
    return;
}

function KillHero(bool bImmediateDeath)
{
    ClientMessage("argghhh I'm Dead!!!!   in KillHero");
    // End:0x44
    if(Director != none)
    {
        Director.OnPlayerDying();
    }
    // End:0x5A
    if(baseBoss(BossTarget) != none)
    {
        StopBossEncounter();
    }
    // End:0xA0
    if((baseBoss(BossTarget) != none) && baseBoss(BossTarget).TrigEventWhenVictor != 'None')
    {
        baseBoss(BossTarget).SendVictoriousTrigger();        
    }
    else
    {
        bAllowHeroToDie = bImmediateDeath;
        GotoState('StateDead');
    }
    return;
}

function KillHeroWithClub(bool bImmediateDeath, Actor A)
{
    local int Yaw;
    local Rotator R;

    bClubDeath = true;
    KillHero(bImmediateDeath);
    Yaw = A.Rotation.Yaw;
    Yaw += (65536 / 4);
    R = Rotation;
    R.Yaw = Yaw;
    SetRotation(R);
    DesiredRotation = R;
    return;
}

function Died(Pawn Killer, name DamageType, Vector HitLocation)
{
    cm(("Hero 'Died' function called by '" $ string(Killer)) $ "' routing to TakeDamage...");
    TakeDamage(10000, none, Location, vect(0.0000000, 0.0000000, 0.0000000), 'Crushed');
    return;
}

function StatusItem GetHealthStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupHealth', Class'HGame.StatusItemHealth');
    return;
}

function SetHealth(int iHealth)
{
    local StatusItem siHealth;

    siHealth = GetHealthStatusItem();
    // End:0x2E
    if(siHealth != none)
    {
        siHealth.SetCount(iHealth);        
    }
    else
    {
        LogInternal("Error getting health status item");
    }
    return;
}

function AddHealth(int iHealth)
{
    local StatusItem siHealth;

    siHealth = GetHealthStatusItem();
    // End:0x2E
    if(siHealth != none)
    {
        siHealth.IncrementCount(iHealth);        
    }
    else
    {
        LogInternal("Error getting health status item");
    }
    return;
}

function int GetHealthCount()
{
    local StatusItem siHealth;

    siHealth = GetHealthStatusItem();
    // End:0x29
    if(siHealth != none)
    {
        return siHealth.nCount;        
    }
    else
    {
        LogInternal("Error getting health status item");
        return 0;
    }
    return;
}

function float GetHealth()
{
    return GetHealthStatusItem().GetCountToCurrPotentialRatio();
    return;
}

function AddGryffindorPoints(int iPoints)
{
    managerStatus.IncrementCount(StatusGroupHousePointsClass, StatusItemGryffindorPtsClass, iPoints);
    return;
}

function int JellyBeansCount()
{
    local StatusGroup sg;
    local int Count;

    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupJellybeans');
    Count = sg.GetStatusItem(Class'HGame.StatusItemJellybeans').nCount;
    return Count;
    return;
}

function int PotionsCount()
{
    local StatusGroup sg;
    local int Count;

    sg = managerStatus.GetStatusGroup(StatusGroupPotionsClass);
    Count = sg.GetStatusItem(StatusItemWiggenWellClass).nCount;
    return Count;
    return;
}

function managerStatus_PickupItem(HProp Item)
{
    // End:0x7B
    if(Item.__NFUN_303__('Jellybean') && TriggerToSendOnFirstBean != 'None')
    {
        ClientMessage("slkdjflsdkj sdlkfj sldkfj sldkj fsldkf jsdlkf jsdlfk j");
        TriggerEvent(TriggerToSendOnFirstBean, self, self);
        TriggerToSendOnFirstBean = 'None';
    }
    managerStatus.PickupItem(Item);
    return;
}

function AddJellyBeansPoints(int iPoints)
{
    ClientMessage("ajbp:" $ string(iPoints));
    // End:0x22
    if(iPoints == 0)
    {
        return;
    }
    // End:0x3D
    if((iPoints < 0) && (JellyBeansCount()) == 0)
    {
        return;
    }
    managerStatus.IncrementCount(Class'HGame.StatusGroupJellybeans', Class'HGame.StatusItemJellybeans', iPoints);
    return;
}

function AddPotionsPoints(int iPoints)
{
    // End:0x0D
    if(iPoints == 0)
    {
        return;
    }
    // End:0x28
    if((iPoints < 0) && (PotionsCount()) == 0)
    {
        return;
    }
    managerStatus.IncrementCount(StatusGroupPotionsClass, StatusItemWiggenWellClass, iPoints);
    return;
}

function forceHeroLook(Actor Other)
{
    focusActor = Other;
    GotoState('LookAtActor');
    return;
}

function forceHerowing(Actor Other)
{
    focusActor = Other;
    SetPhysics(5);
    GotoState('wingspell');
    return;
}

function freeHero()
{
    GotoState('PlayerWalking');
    return;
}

function MovementMode(bool bLockTarget)
{
    // End:0x24
    if(bLockTarget)
    {
        bStrafe = 1;
        bLook = 1;
        bLockedOnTarget = true;        
    }
    else
    {
        bStrafe = 0;
        bLook = 0;
        bLockedOnTarget = false;
    }
    return;
}

function KeyDownEvent(int Key)
{
    local Characters Chars;

    // End:0x24
    if(!HPConsole(Player.Console).bDebugMode)
    {
        return;
    }
    // End:0x60
    if(((Level.TimeSeconds - _LastKeyPressTime) > 1.0000000) || _iCurrentStringChar > 20)
    {
        _iCurrentStringChar = 0;
        _CurrentString = "";
    }
    _LastKeyPressTime = Level.TimeSeconds;
    _CurrentString = _CurrentString $ Chr(Key);
    _iCurrentStringChar++;
    // End:0xAB
    if(_CurrentString ~= "ChadModeOn")
    {
        TurnDebugModeOn();
    }
    // End:0xDC
    if(_CurrentString ~= "EricGetsFullHealth")
    {
        GetHealthStatusItem().SetCountToMaxPotential();        
    }
    else
    {
        // End:0x120
        if(_CurrentString ~= "EliJump")
        {
            DoJump(0.0000000);
            Velocity = (int(Rotation) + vect(0.0000000, 0.0000000, 1.0000000)) * byte(800);            
        }
        else
        {
            // End:0x169
            if(_CurrentString ~= "PhillipsJump")
            {
                DoJump(0.0000000);
                Velocity = (int(Rotation) + vect(0.0000000, 0.0000000, 1.0000000)) * byte(500);                
            }
            else
            {
                // End:0x1E4
                if(_CurrentString ~= "MelanieSword")
                {
                    ToggleUseSword();
                    // End:0x1B2
                    if(bHeroUsingSword)
                    {
                        bMSword = true;
                        makeTarget();
                        SpellCursor.bSpellCursorAlwaysOn = true;                        
                    }
                    else
                    {
                        bMSword = false;
                        SpellCursor.bSpellCursorAlwaysOn = false;
                        SpellCursor.EnableEmission(false);
                        TurnOffSpellCursor();
                    }                    
                }
                else
                {
                    // End:0x213
                    if(_CurrentString ~= "GoyleMode")
                    {
                        ConsoleCommand("GoyleMode");
                        Fatness = 128;
                    }
                }
            }
        }
    }
    // End:0x270
    if(_CurrentString ~= "ChrisMode")
    {
        // End:0x245
        if(Opacity == 1.0000000)
        {
            Opacity = 0.5000000;            
        }
        else
        {
            // End:0x262
            if(Opacity == 0.5000000)
            {
                Opacity = 0.0000000;                
            }
            else
            {
                Opacity = 1.0000000;
            }
        }        
    }
    else
    {
        // End:0x30E
        if(_CurrentString ~= "FraserMode")
        {
            bFraserMode = !bFraserMode;
            // End:0x2D2
            if(bFraserMode)
            {
                ClientMessage("The spirits grant you immunity from harm.");                
            }
            else
            {
                ClientMessage("The protection of the spirits has been withdrawn.");
            }            
        }
        else
        {
            // End:0x339
            if(_CurrentString ~= "BeatBoss")
            {
                baseBoss(BossTarget).BeatBoss();                
            }
            else
            {
                // End:0x356
                if(_CurrentString ~= "Quit")
                {
                    ConsoleCommand("exit");
                }
            }
        }
    }
    return;
}

function SpawnAndAttach(name Bone)
{
    local Actor E;

    E = __NFUN_278__(Class'HPParticle.TorchFire03', self);
    E.AttachToOwner(Bone);
    return;
}

function StartBossEncounter(baseBoss Boss, bool in_bHeroShouldLockOntoBoss, bool in_bReverseInput, bool in_bKeepHeroFixed, bool in_bCanCast, Vector in_vFixedFaceDirection, Actor.ESpellType ForceSpellType, bool in_bExtendedTargetting, bool in_bDontShowBossMeter, bool in_bDontUseBossCam)
{
    BossTarget = Boss;
    bLockedOnTarget = in_bHeroShouldLockOntoBoss;
    // End:0x64
    if(((in_vFixedFaceDirection.X != byte(0)) || in_vFixedFaceDirection.Y != byte(0)) || in_vFixedFaceDirection.Z != byte(0))
    {
        bFixedFaceDirection = true;
        vFixedFaceDirection = Normal(in_vFixedFaceDirection);
    }
    // End:0x78
    if(in_bHeroShouldLockOntoBoss)
    {
        bStrafe = 1;        
    }
    else
    {
        bStrafe = 0;
    }
    // End:0x99
    if(in_bReverseInput)
    {
        bReverseInput = true;
        bConstrainYaw = true;
    }
    // End:0xAA
    if(in_bKeepHeroFixed)
    {
        bKeepStationary = true;
    }
    bCanCast = in_bCanCast;
    bTargettingError = false;
    // End:0xFD
    if(bool(ForceSpellType) != bool(0))
    {
        baseWand(Weapon).ChooseSpell(ForceSpellType, true);
        baseWand(Weapon).bAutoSelectSpell = false;
    }
    bExtendedTargetting = in_bExtendedTargetting;
    // End:0x12A
    if(bExtendedTargetting)
    {
        SpellCursor.SetLOSDistance(1000.0000000);        
    }
    else
    {
        SpellCursor.SetLOSDistance(0.0000000);
    }
    // End:0x14A
    if(bool(bStrafe) == 0)
    {
    }
    // End:0x199
    if(in_bHeroShouldLockOntoBoss && Boss != none)
    {
        // End:0x199
        if(!Boss.SetCamMode())
        {
            // End:0x199
            if(!in_bDontUseBossCam)
            {
                Cam.SetCameraMode(Cam.9);
            }
        }
    }
    // End:0x1C1
    if(Boss != none)
    {
        Boss.StartBossEncounter();
        // End:0x1C1
        if(!in_bDontShowBossMeter)
        {            
        }
    }
    return;
}

function StopBossEncounter()
{
    BossTarget = none;
    bLockedOnTarget = false;
    bFixedFaceDirection = false;
    bStrafe = 0;
    bKeepStationary = false;
    bReverseInput = false;
    bConstrainYaw = false;
    ClientMessage("baseHero.StopBossEncounter()");
    baseWand(Weapon).ChooseSpell(0);
    baseWand(Weapon).bAutoSelectSpell = true;
    bCanCast = true;
    bCastFastSpells = false;
    bTargettingError = true;
    bExtendedTargetting = false;
    SpellCursor.SetLOSDistance(0.0000000);
    GroundRunSpeed = default.GroundRunSpeed;
    GroundSpeed = GroundRunSpeed;
    Cam.SetCameraMode(Cam.3);
    return;
}

function name HeroAtMapMarker()
{
    local MenuMapLocationMarker A;
    local name closestAtag;
    local float closestD, D;

    closestD = 1000000.0000000;
    // End:0xFC
    foreach AllActors(Class'HGame.MenuMapLocationMarker', A)
    {
        D = VSize2D(A.Location - Location);
        // End:0xFB
        if(((D < (CollisionRadius + A.CollisionRadius)) && Location.Z > ((A.Location.Z - A.CollisionHeight) - byte(80))) && Location.Z < ((A.Location.Z + A.CollisionHeight) + byte(80)))
        {
            // End:0xFB
            if(D < closestD)
            {
                closestD = D;
                closestAtag = A.Tag;
            }
        }        
    }    
    return closestAtag;
    return;
}

function InvertBroomPitch(bool Value)
{
    bInvertBroomPitch = Value;
    SaveConfig();
    return;
}

simulated function ClientPlaySound(Sound ASound, optional bool bInterrupt, optional bool bVolumeControl)
{
    local Actor SoundPlayer;
    local int Volume;

    // End:0x33
    if(b3DSound)
    {
        // End:0x29
        if(bVolumeControl && AnnouncerVolume == 0)
        {
            Volume = 0;            
        }
        else
        {
            Volume = 1;
        }        
    }
    else
    {
        // End:0x4A
        if(bVolumeControl)
        {
            Volume = AnnouncerVolume;            
        }
        else
        {
            Volume = 4;
        }
    }
    LastPlaySound = Level.TimeSeconds;
    // End:0x7F
    if(ViewTarget != none)
    {
        SoundPlayer = ViewTarget;        
    }
    else
    {
        SoundPlayer = self;
    }
    // End:0x93
    if(Volume == 0)
    {
        return;
    }
    SoundPlayer.__NFUN_264__(ASound, 0, 16.0000000, bInterrupt);
    // End:0xBE
    if(Volume == 1)
    {
        return;
    }
    SoundPlayer.__NFUN_264__(ASound, 6, 16.0000000, bInterrupt);
    // End:0xEA
    if(Volume == 2)
    {
        return;
    }
    SoundPlayer.__NFUN_264__(ASound, 1, 16.0000000, bInterrupt);
    // End:0x116
    if(Volume == 3)
    {
        return;
    }
    SoundPlayer.__NFUN_264__(ASound, 5, 16.0000000, bInterrupt);
    return;
}

function DebugState()
{
    return;
}

function TurnDebugModeOn()
{
    HPConsole(Player.Console).bDebugMode = true;
    return;
}

function PreSetMovement()
{
    bCanJump = true;
    bCanWalk = true;
    bCanSwim = true;
    bCanFly = false;
    bCanOpenDoors = true;
    bCanDoSpecial = true;
    return;
}

function HeroKnockBack()
{
    PlayHurtEmoteSound();
    // End:0x17
    if(CarryingActor != none)
    {
        DropCarryingActor();
    }
    HeroAnimChannel.DoKnockBack();
    Acceleration *= vect(0.0000000, 0.0000000, 1.0000000);
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    local Sound snd;
    local bool bPlayKnockBack, bPlayHurtSound;
    local float fFlashScale;
    local StatusItem siWiggenPotion;
    local bool bFallDamage;
    local float fDamageScaled;
    local int FinalDamage;

    // End:0x1E
    if((CarryingActor != none) && CarryingActor == InstigatedBy)
    {
        return;
    }
    bPlayHurtSound = true;
    fDamageScaled = byte(Damage);
    switch(Difficulty)
    {
        // End:0x53
        case 0:
            fDamageScaled = fDamageScaled * fDamageMultiplier_Easy;
            // End:0x8A
            break;
        // End:0x6D
        case 1:
            fDamageScaled = fDamageScaled * fDamageMultiplier_Medium;
            // End:0x8A
            break;
        // End:0x87
        case 2:
            fDamageScaled = fDamageScaled * fDamageMultiplier_Hard;
            // End:0x8A
            break;
        // End:0xFFFF
        default:
            break;
    }
    FinalDamage = bool(FMax(fDamageScaled, fMinDamageScalar));
    fFlashScale = FClamp(byte(FinalDamage), 20.0000000, 60.0000000);
    switch(DamageType)
    {
        // End:0xED
        case 'Falling':
            ClientFlash(-0.0200000 * fFlashScale, fFlashScale * vect(20.0000000, 20.0000000, 20.0000000));
            // End:0x121
            break;
        // End:0x11E
        case 'PoisonCloud':
            ClientFlash(-0.0117188 * fFlashScale, fFlashScale * vect(7.8000000, 11.7180000, 11.7180000));
            // End:0x121
            break;
        // End:0xFFFF
        default:
            break;
    }
    // End:0x2FE
    if(!HeroIsDead())
    {
        // End:0x13D
        if(CarryingActor != none)
        {
            DropCarryingActor();
        }
        bThrow = false;
        // End:0x262
        if((((DamageType == 'ZonePain') || DamageType == 'pit') || DamageType == 'Crushed') || DamageType == 'RolledOver')
        {
            bPlayHurtSound = false;
            // End:0x1C5
            if(((DamageType == 'Crushed') || DamageType == 'RolledOver') && (GetHealthCount()) > 0)
            {
                bPlayHurtSound = true;
            }
            // End:0x1ED
            if((DamageType == 'ZonePain') || DamageType == 'pit')
            {
                bInstantDeath = true;
            }
            // End:0x215
            if((DamageType == 'Crushed') || DamageType == 'RolledOver')
            {
                bClubDeath = true;
            }
            // End:0x22C
            if(DamageType == 'RolledOver')
            {
                bSlowDeath = true;
            }
            FinalDamage = 1000;
            // End:0x25F
            if((DamageType == 'ZonePain') || DamageType == 'pit')
            {
                bHidden = true;
            }            
        }
        else
        {
            // End:0x287
            if((DamageType == 'Falling') && FinalDamage > 20)
            {
                bFallDamage = true;
            }
            // End:0x2BA
            if(DamageType == 'AcidHit')
            {
                // End:0x2AF
                if(fTimeSinceLastAcidHit < 0.3330000)
                {
                    FinalDamage = 0;                    
                }
                else
                {
                    fTimeSinceLastAcidHit = 0.0000000;
                }
            }
            bPlayKnockBack = true;
            // End:0x2DA
            if(bPlayKnockBack)
            {
                HeroAnimChannel.DoKnockBack();
            }
            Acceleration *= vect(0.0000000, 0.0000000, 1.0000000);
        }
        // End:0x2FE
        if(bPlayHurtSound)
        {
            PlayHurtEmoteSound();
        }
    }
    // End:0x46E
    if(((GetHealthCount()) > 0) && !bFraserMode)
    {
        ClientMessage((((((("baseHero: argghhh I'm HIT!!!!  " $ string(FinalDamage)) $ " Difficulty:") $ string(Difficulty)) $ " Type:") $ string(DamageType)) $ " State:") $ string(GetStateName()));
        AddHealth(-FinalDamage);
        // End:0x41C
        if(byte(GetHealthCount()) <= 0.0000000)
        {
            siWiggenPotion = managerStatus.GetStatusItem(StatusGroupPotionsClass, StatusItemWiggenWellClass);
            // End:0x414
            if((((bAutoQuaff && !bFallDamage) && !bInstantDeath) && !bClubDeath) && siWiggenPotion.nCount >= 1)
            {
                AddHealth(1);
                DoDrinkWiggenwell();                
            }
            else
            {
                bHeroKilled = true;
            }
        }
        // End:0x45B
        if(BossTarget != none)
        {
            // End:0x447
            if(bHeroKilled)
            {
                BossTarget.OnEvent('HeroWasKilled');                
            }
            else
            {
                BossTarget.OnEvent('HeroWasHurt');
            }
        }
        // End:0x46B
        if(bHeroKilled)
        {
            KillHero(true);
        }        
    }
    else
    {
        ClientMessage((((("baseHero: argghhh I'm HIT!!!! (no damage) " $ string(FinalDamage)) $ " Type:") $ string(DamageType)) $ " State:") $ string(GetStateName()));
    }
    return;
}

exec function FocusOn(optional Class<Actor> aClass)
{
    // End:0x59
    if(myHUD.__NFUN_303__('DebugHUD'))
    {
        // End:0x3B
        if(aClass != none)
        {
            DebugHUD(myHUD).FocusOn(aClass);            
        }
        else
        {
            myHUD.Destroy();
            myHUD = __NFUN_278__(HUDType, self);
        }        
    }
    else
    {
        myHUD.Destroy();
        myHUD = __NFUN_278__(Class'HGame.DebugHUD', self);
        DebugHUD(myHUD).FocusOn(aClass);
    }
    return;
}

exec function Summon(string ClassName)
{
    Summon(ClassName);
    return;
}

event Landed(Vector HitNormal)
{
    GroundSpeed = GroundRunSpeed;
    return;
}

function Falling()
{
    local float S;

    S = VSize2D(Velocity);
    // End:0x33
    if(S > GroundJumpSpeed)
    {
        Velocity *= (GroundJumpSpeed / S);
    }
    GroundSpeed = GroundJumpSpeed;
    return;
}

simulated function PlayFootStep()
{
    local Sound NewStepSound;
    local Texture HitTexture;
    local bool bMakeNoise;
    local float Volume;
    local int SurfType, Flags;

    Volume = 1000.0000000;
    // End:0x41
    if(FootRegion.Zone.bWaterZone)
    {
        __NFUN_264__(WaterStep, 3, 1.0000000, false, Volume, 1.0000000);
        return;        
    }
    else
    {
        // End:0x65
        if(bool(Fatness) > 200)
        {
            ShakeView(0.2200000, 50.0000000, 50.0000000);
            return;
        }
    }
    // End:0x73
    if(iWebAnimRefCount > 0)
    {        
    }
    else
    {
        HitTexture = __NFUN_285__(Location + vect(0.0000000, 0.0000000, -128.0000000), Location, Flags);
        bMakeNoise = true;
        // End:0xC5
        if(HitTexture != none)
        {
            SurfType = bool(HitTexture.FootstepSound);            
        }
        else
        {
            // End:0xED
            if((DefaultFootstepSoundType > -1) && DefaultFootstepSoundType < 13)
            {
                SurfType = DefaultFootstepSoundType;
            }
        }
        NewStepSound = FootstepSounds[SurfType].Variants[Rand(FootstepSounds[SurfType].TotalVariations)];
    }
    // End:0x16E
    if(NewStepSound != none)
    {
        __NFUN_264__(NewStepSound, 0, 1.0000000, false, Volume, 0.9000000,,,, FootstepSoundRollOff);
        // End:0x16E
        if(bMakeNoise)
        {
            // End:0x166
            if(HearHeroRecipient != none)
            {
                HearHeroRecipient.PawnHearHeroNoise();
            }
            MakeNoise(10.0000000);
        }
    }
    return;
}

function PlayHit(float Damage, Vector HitLocation, name DamageType, Vector Momentum)
{
    return;
}

function DoJump(optional float f)
{
    local float TmpJumpZ;
    local Vector V;
    local float S;

    bPressedJump = true;
    // End:0x1E
    if(bKeepStationary || bInDuelingMode)
    {
        return;
    }
    // End:0x29
    if(bCorraledByMover)
    {
        return;
    }
    // End:0x8E
    if((bool(Cam.CameraMode) == bool(Cam.10)) || Cam.GetStateName() == 'StateTransitionToFollow')
    {
        FollowActor(Cam.FollowCamActor).DestroyFollowActor(Cam.FollowCamActor);
        return;
    }
    // End:0xC9
    if(iSleepyAnimTimer > 0)
    {
        __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Jump,, 0.1000000, HeroAnimType);
        HeroAnimChannel.DoSleepyJump();
        return;
    }
    // End:0x233
    if(bool(Physics) == bool(1))
    {
        PlayJumpEmoteSound();
        // End:0x133
        if((Level.Game != none) && bool(Level.Game.Difficulty) > 0)
        {
            MakeNoise(0.1000000 * byte(Level.Game.Difficulty));
        }
        MountDelta = Location;
        // End:0x172
        if(VSize2D(Velocity) > byte(0))
        {
            __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Jump2,, 0.1000000, HeroAnimType);            
        }
        else
        {
            __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Jump,, 0.1000000, HeroAnimType);
        }
        S = VSize2D(Velocity);
        // End:0x1C4
        if(S > GroundJumpSpeed)
        {
            Velocity *= (GroundJumpSpeed / S);
        }
        GroundSpeed = GroundJumpSpeed;
        TmpJumpZ = JumpZ;
        Velocity.Z = (Velocity.Z * 0.2000000) + TmpJumpZ;
        // End:0x22E
        if((Base != Level) && Base != none)
        {
            Velocity += Base.Velocity;
        }
        SetPhysics(2);
    }
    return;
}

function PlayHurtEmoteSound()
{
    __NFUN_264__(HurtSound[Rand(15)], 5);
    return;
}

function PlayDeathEmoteSound()
{
    __NFUN_264__(DeathEmoteSound[Rand(3)], 5, 0.7500000);
    return;
}

function PlayLandedEmoteSound()
{
    __NFUN_264__(LandedEmoteSound[Rand(5)], 5);
    return;
}

function PlayFallingPullupEmoteSound()
{
    __NFUN_264__(FallingPullupEmoteSound, 5);
    return;
}

function PlayEasyPullupEmoteSound()
{
    __NFUN_264__(EasyPullupEmoteSound, 5);
    return;
}

function PlayHardPullupEmoteSound()
{
    __NFUN_264__(HardPullupEmoteSound, 5);
    return;
}

function PlayFallDeepEmoteSound()
{
    __NFUN_264__(FallDeepEmoteSound, 5);
    return;
}

function PlayJumpEmoteSound()
{
    PlayOwnedSound(JumpSound, 5, 1.5000000, false, 1200.0000000, 1.0000000);
    return;
}

function PlayIncantationEmoteSound(Actor.ESpellType SpellType)
{
    local string SpellIncantation;

    switch(SpellType)
    {
        // End:0x82
        case 1:
            switch(Rand(3))
            {
                // End:0x35
                case 0:
                    SpellIncantation = "PC_Hry_SpellCast_01a";
                    // End:0x7F
                    break;
                // End:0x58
                case 1:
                    SpellIncantation = "PC_Hry_SpellCast_01b";
                    // End:0x7F
                    break;
                // End:0x7C
                case 2:
                    SpellIncantation = "PC_Hry_SpellCast_01c";
                    // End:0x7F
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x384
            break;
        // End:0xFD
        case 13:
            switch(Rand(3))
            {
                // End:0xB0
                case 0:
                    SpellIncantation = "PC_Hry_SpellCast_02a";
                    // End:0xFA
                    break;
                // End:0xD3
                case 1:
                    SpellIncantation = "PC_Hry_SpellCast_02b";
                    // End:0xFA
                    break;
                // End:0xF7
                case 2:
                    SpellIncantation = "PC_Hry_SpellCast_02c";
                    // End:0xFA
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x384
            break;
        // End:0x178
        case 4:
            switch(Rand(3))
            {
                // End:0x12B
                case 0:
                    SpellIncantation = "PC_Hry_SpellCast_03a";
                    // End:0x175
                    break;
                // End:0x14E
                case 1:
                    SpellIncantation = "PC_Hry_SpellCast_03b";
                    // End:0x175
                    break;
                // End:0x172
                case 2:
                    SpellIncantation = "PC_Hry_SpellCast_03c";
                    // End:0x175
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x384
            break;
        // End:0x1F3
        case 21:
            switch(Rand(3))
            {
                // End:0x1A6
                case 0:
                    SpellIncantation = "PC_Hry_SpellCast_04a";
                    // End:0x1F0
                    break;
                // End:0x1C9
                case 1:
                    SpellIncantation = "PC_Hry_SpellCast_04b";
                    // End:0x1F0
                    break;
                // End:0x1ED
                case 2:
                    SpellIncantation = "PC_Hry_SpellCast_04c";
                    // End:0x1F0
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x384
            break;
        // End:0x26E
        case 20:
            switch(Rand(3))
            {
                // End:0x221
                case 0:
                    SpellIncantation = "PC_Hry_SpellCast_05a";
                    // End:0x26B
                    break;
                // End:0x244
                case 1:
                    SpellIncantation = "PC_Hry_SpellCast_05b";
                    // End:0x26B
                    break;
                // End:0x268
                case 2:
                    SpellIncantation = "PC_Hry_SpellCast_05c";
                    // End:0x26B
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x384
            break;
        // End:0x273
        case 23:
        // End:0x2EE
        case 26:
            switch(Rand(3))
            {
                // End:0x2A1
                case 0:
                    SpellIncantation = "PC_Hry_SpellCast_06a";
                    // End:0x2EB
                    break;
                // End:0x2C4
                case 1:
                    SpellIncantation = "PC_Hry_SpellCast_06b";
                    // End:0x2EB
                    break;
                // End:0x2E8
                case 2:
                    SpellIncantation = "PC_Hry_SpellCast_06c";
                    // End:0x2EB
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x384
            break;
        // End:0x369
        case 22:
            switch(Rand(3))
            {
                // End:0x31C
                case 0:
                    SpellIncantation = "PC_Hry_SpellCast_07a";
                    // End:0x366
                    break;
                // End:0x33F
                case 1:
                    SpellIncantation = "PC_Hry_SpellCast_07b";
                    // End:0x366
                    break;
                // End:0x363
                case 2:
                    SpellIncantation = "PC_Hry_SpellCast_07c";
                    // End:0x366
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x384
            break;
        // End:0x371
        case 27:
            // End:0x384
            break;
        // End:0x381
        case 28:
            SpellIncantation = "";
            // End:0x384
            break;
        // End:0xFFFF
        default:
            break;
    }
    // End:0x3C1
    if(SpellIncantation != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ SpellIncantation, Class'Engine.Sound')), 5, 0.7500000, true,,, true);
    }
    return;
}

function PlaySpellCastSound(Actor.ESpellType SpellType)
{
    local Sound SpellSound;

    switch(SpellType)
    {
        // End:0x1A
        case 1:
            SpellSound = AlohomoraSound;
            // End:0x57
            break;
        // End:0x2D
        case 13:
            SpellSound = FlipendoSound;
            // End:0x57
            break;
        // End:0x40
        case 23:
            SpellSound = RictusempraSound;
            // End:0x57
            break;
        // End:0x45
        case 26:
        // End:0x54
        case 28:
            SpellSound = none;
            // End:0x57
            break;
        // End:0xFFFF
        default:
            break;
    }
    // End:0x6C
    if(SpellSound != none)
    {
        __NFUN_264__(SpellSound, 0);
    }
    return;
}

function PlayLandedSound()
{
    local Sound step;
    local float decision;
    local Texture HitTexture;
    local int Flags;
    local float vol;
    local Sound NewLandedSound;

    // End:0x33
    if(FootRegion.Zone.bWaterZone)
    {
        __NFUN_264__(WaterStep, 3, 1.0000000, false, 1000.0000000, 1.0000000);
        return;
    }
    HitTexture = __NFUN_285__(Location + vect(0.0000000, 0.0000000, -128.0000000), Location, Flags);
    NewLandedSound = LandedSounds[bool(HitTexture.FootstepSound)].Variants[Rand(LandedSounds[bool(HitTexture.FootstepSound)].TotalVariations)];
    NewLandedSound = none;
    // End:0x161
    if(((NewLandedSound == none) && DefaultLandedSoundType > -1) && DefaultLandedSoundType < 13)
    {
        LogInternal("Using defualt landed sound type of " $ string(DefaultLandedSoundType));
        NewLandedSound = LandedSounds[DefaultLandedSoundType].Variants[Rand(LandedSounds[DefaultLandedSoundType].TotalVariations)];
        LogInternal((("NewLandedSound: " $ string(NewLandedSound)) $ " DefaultLandedSoundType: ") $ string(DefaultLandedSoundType));
    }
    // End:0x185
    if(fTimeInAir < 1.0000000)
    {
        vol = 0.3000000 * fTimeInAir;        
    }
    else
    {
        vol = 0.3000000 + (((fTimeInAir - 1.0000000) * 0.7000000) / 0.5000000);
    }
    // End:0x1CF
    if(Location.Z < (fFallingZ - byte(40)))
    {
        vol *= byte(2);
    }
    __NFUN_264__(NewLandedSound, 3, vol, false, 1000.0000000, 0.9000000);
    // End:0x203
    if(HearHeroRecipient != none)
    {
        HearHeroRecipient.PawnHearHeroNoise();
    }
    MakeNoise(10.0000000);
    return;
}

function PlayTurning()
{
    __NFUN_259__(HeroAnims[bool(HeroAnimSet)].StrafeLeft,,, HeroAnimType);
    return;
}

function TweenToRunning(float TweenTime)
{
    local Vector X, Y, Z, Dir;

    BaseEyeHeight = default.BaseEyeHeight;
    // End:0x2E
    if((HeroAnimChannel != none) && !HeroAnimChannel.PlayHeroMovementAnims())
    {
        return;
    }
    GetAxes(Rotation, X, Y, Z);
    // End:0x67
    if(VSize2D(Velocity) > byte(5))
    {
        Dir = Normal(Velocity);        
    }
    else
    {
        Dir = Normal(Acceleration);
    }
    // End:0x149
    if(((Dir Dot X) < 0.7500000) && Dir != vect(0.0000000, 0.0000000, 0.0000000))
    {
        // End:0xE8
        if((Dir Dot X) < -0.7500000)
        {
            __NFUN_260__(HeroAnims[bool(HeroAnimSet)].WalkBack, 0.9000000, TweenTime,, HeroAnimType);
            bMovingBackwards = true;            
        }
        else
        {
            // End:0x122
            if((Dir Dot Y) > byte(0))
            {
                __NFUN_260__(HeroAnims[bool(HeroAnimSet)].StrafeRight, 1.5000000, TweenTime,, HeroAnimType);                
            }
            else
            {
                __NFUN_260__(HeroAnims[bool(HeroAnimSet)].StrafeLeft, 1.5000000, TweenTime,, HeroAnimType);
            }
        }        
    }
    else
    {
        __NFUN_260__(HeroAnims[bool(HeroAnimSet)].run, 0.9000000, TweenTime,, HeroAnimType);
        bMovingBackwards = false;
    }
    return;
}

function TweenToWalking(float TweenTime)
{
    __NFUN_260__(HeroAnims[bool(HeroAnimSet)].Walk, 1.0000000, TweenTime,, HeroAnimType);
    return;
}

function PlayRunning()
{
    TweenToRunning(0.0000000);
    return;
}

function PlayInAir()
{
    __NFUN_260__(AnimFalling,, 0.4000000,, HeroAnimType);
    ClientMessage(" animFalling = " $ string(AnimFalling));
    return;
}

function PlayDuck()
{
    BaseEyeHeight = 0.0000000;
    __NFUN_294__('SneakF', 0.2500000);
    return;
}

function PlayCrawling()
{
    BaseEyeHeight = 0.0000000;
    __NFUN_260__('SneakF');
    return;
}

function PlayIdle()
{
    // End:0x0D
    if(Mesh == none)
    {
        return;
    }
    CurrIdleAnimName = GetCurrIdleAnimName();
    __NFUN_260__(CurrIdleAnimName, 0.8000000, 0.2500000,, HeroAnimType);
    return;
}

function PlayWaiting(optional float TweenTime)
{
    // End:0x0D
    if(Mesh == none)
    {
        return;
    }
    // End:0x24
    if(TweenTime == byte(0))
    {
        TweenTime = 0.2800000;
    }
    WaitingCount++;
    // End:0x68
    if(WaitingCount < 3)
    {
        CurrIdleAnimName = GetCurrIdleAnimName();
        __NFUN_260__(CurrIdleAnimName, 0.4000000 + (0.4000000 * FRand()), TweenTime,, HeroAnimType);
        return;
    }
    // End:0xA6
    if(FRand() < 0.5000000)
    {
        CurrIdleAnimName = GetCurrIdleAnimName();
        __NFUN_260__(CurrIdleAnimName, 0.4000000 + (0.4000000 * FRand()), TweenTime,, HeroAnimType);        
    }
    else
    {
        WaitingCount = 0;
        // End:0xD3
        if(bVeryAfraid == true)
        {
            __NFUN_259__('look_frantic', 1.0000000, TweenTime, HeroAnimType);            
        }
        else
        {
            // End:0x125
            if(bool(Cam.CameraMode) == bool(Cam.10))
            {
                CurrIdleAnimName = GetCurrIdleAnimName();
                __NFUN_260__(CurrIdleAnimName, 0.4000000 + (0.4000000 * FRand()), TweenTime,, HeroAnimType);                
            }
            else
            {
                CurrFidgetAnimName = GetCurrFidgetAnimName();
                __NFUN_259__(CurrFidgetAnimName, 0.5000000 + (0.5000000 * FRand()), TweenTime, HeroAnimType);
            }
        }
    }
    return;
}

function TweenToWaiting(float TweenTime)
{
    // End:0x23
    if((HeroAnimChannel != none) && !HeroAnimChannel.PlayHeroMovementAnims())
    {
        return;
    }
    // End:0x33
    if(PlayingFidgetAnimation(AnimSequence))
    {
        return;
    }
    // End:0x44
    if(AnimSequence == 'look_frantic')
    {
        return;
    }
    CurrIdleAnimName = GetCurrIdleAnimName();
    __NFUN_260__(CurrIdleAnimName,, TweenTime,, HeroAnimType);
    return;
}

function Cast()
{
    local Actor BestTarget, HitActor;
    local Rotator defaultAngle, checkAngle;
    local Pawn hitPawn;
    local Vector objectDir;
    local int bestYaw, tempYaw, defaultYaw;
    local float bestDist, TempDist;

    // End:0x0E
    if(fTimeAfterHit > byte(0))
    {
        return;
    }
    defaultAngle = Rotation;
    defaultAngle.Pitch = 0;
    defaultYaw = defaultAngle.Yaw;
    defaultYaw = defaultYaw & 65535;
    // End:0x68
    if(defaultYaw > 32767)
    {
        defaultYaw = defaultYaw - 65536;
    }
    // End:0x7E
    if(BossTarget != none)
    {
        Target = BossTarget;
    }
    // End:0xE5
    if(!baseWand(Weapon).bAutoSelectSpell)
    {
        // End:0xB0
        if(BossTarget != none)
        {
            BestTarget = BossTarget;            
        }
        else
        {
            BestTarget = GetCastTarget();
        }
        baseWand(Weapon).CastSpell(BestTarget, vect(0.0000000, 0.0000000, 0.0000000));        
    }
    else
    {
        // End:0x15F
        if(bInDuelingMode)
        {
            baseWand(Weapon).CastSpell(DuelOpponent,, DuelSpells[CurrentDuelSpell]);
            baseWand(Weapon).LastCastedSpell.SetSpellDirection(SpellCursor.Location - baseWand(Weapon).LastCastedSpell.Location);            
        }
        else
        {
            // End:0x18F
            if(bHeroUsingSword)
            {
                baseWand(Weapon).CastSpell(none,, Class'HGame.baseWand'.default.SwordSpellClass);                
            }
            else
            {
                // End:0x1E8
                if(SpellCursor.IsLockedOn())
                {
                    baseWand(Weapon).CastSpell(SpellCursor.aCurrentTarget, SpellCursor.vTargetOffset);
                    BestTarget = SpellCursor.aCurrentTarget;                    
                }
                else
                {
                    ClientMessage((("Hero Can't cast a spell... SpellCursor.IsLockedOn = " $ string(SpellCursor.IsLockedOn())) $ " CurrentSpell = ") $ string(baseWand(Weapon).CurrentSpell));
                }
            }
        }
    }
    fTimeOfLastWeaponFire = Level.TimeSeconds;
    // End:0x2C3
    if(IsLeadChar())
    {
        // End:0x2A0
        if(TrailingChar[0] != none)
        {
            TrailingChar[0].OnLeadCharFire(BestTarget);
        }
        // End:0x2C3
        if(TrailingChar[1] != none)
        {
            TrailingChar[1].OnLeadCharFire(BestTarget);
        }
    }
    TurnOffSpellCursor();
    return;
}

function Actor GetCastTarget()
{
    return none;
    return;
}

function OnLeadCharFire(Actor aTarget)
{
    return;
}

function OnLeadCharStartAiming()
{
    return;
}

function OnLeadCharStopAiming()
{
    return;
}

function Fire(optional float f)
{
    // End:0x2A
    if((Weapon != none) && bJustFired == false)
    {
        Weapon.bPointing = true;
    }
    bJustFired = true;
    return;
}

function bool AreInClickableMode()
{
    // End:0x0D
    if(ClickablePageDir == none)
    {
        return false;
    }
    // End:0x23
    if(!ClickablePageDir.bActive)
    {
        return false;
    }
    // End:0x37
    if(ClickablePageDir.bStoryBook)
    {
        return false;
    }
    return true;
    return;
}

exec function AltFire(optional float f)
{
    local Vector V;
    local Rotator R;

    // End:0x55
    if(Cam.FollowCamActor != none)
    {
        // End:0x53
        if(bool(Cam.CameraMode) == bool(Cam.10))
        {
            FollowActor(Cam.FollowCamActor).bJump = true;
        }
        return;
    }
    // End:0xA8
    if(HeroAnimChannel.IsCarryingActor())
    {
        // End:0xA5
        if((bThrow == false) && IsInState('PlayerWalking'))
        {
            ClientMessage("Throw!");
            HeroAnimChannel.GotoStateThrow();
            bThrow = true;
        }        
    }
    else
    {
        // End:0xEA
        if(((Weapon != none) && CarryingActor == none) && !bIsAiming)
        {
            Weapon.bPointing = true;
            StartAiming(bHeroUsingSword);
        }
    }
    return;
}

event Mount(Vector Delta)
{
    local int I;

    bDoingMountThatTCsShouldFollow = false;
    // End:0x73
    if((IsLeadChar()) && bool(Physics) == bool(2))
    {
        // End:0x73
        if((TrailingChar[0] != none) || TrailingChar[1] != none)
        {
            TrailingChar[0].JumpToLeadCharLoc(true, Delta);
            TrailingChar[1].JumpToLeadCharLoc(true, Delta);
            bDoingMountThatTCsShouldFollow = true;
        }
    }
    DropCarryingActor();
    Destination = Location + Delta;
    MountBase = Base;
    I = 0;
    J0x9D:

    // End:0x127 [Loop If]
    if(I <= 2)
    {
        // End:0x11D
        if((TrailingChar[I] != none) && TrailingChar[I].bCanIdleWander)
        {
            TrailingChar[I].bCanIdleWander = false;
            // End:0x11D
            if(TrailingChar[I].GetStateName() == 'IdleWander')
            {
                TrailingChar[I].GotoState('PlayerWalking');
            }
        }
        I++;
        // [Loop Continue]
        goto J0x9D;
    }
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    GotoState('Mounting');
    return;
}

function DoCelebrateCardSet(bool bCelebrateBronzeIn)
{
    bCelebrateBronze = bCelebrateBronzeIn;
    GotoState('CelebrateCardSet');
    return;
}

function Bump(Actor Other)
{
    super(Actor).Bump(Other);
    PickupActor(Other);
    return;
}

function StartAimSoundFX()
{
    // End:0x19
    if(bInDuelingMode && CurrentDuelSpell == 2)
    {
        return;
    }
    __NFUN_264__(SpellAimSound, 1);
    __NFUN_264__(SpellLoopSound, 3);
    return;
}

function StopAimSoundFX()
{
    __NFUN_568__(SpellLoopSound, 3);
    return;
}

function StartAiming(bool in_bHeroUsingSword)
{
    return;
}

function StopAiming()
{
    // End:0x7F
    if(CarryingActor == none)
    {
        // End:0x26
        if(HeroAnimChannel != none)
        {
            HeroAnimChannel.GotoState('stateIdle');
        }
        HeroAnimType = 0;
        TurnOffCastingVars();
        TurnOffSpellCursor();
        // End:0x7F
        if(IsLeadChar())
        {
            // End:0x61
            if(TrailingChar[0] != none)
            {
                TrailingChar[0].OnLeadCharStopAiming();
            }
            // End:0x7F
            if(TrailingChar[1] != none)
            {
                TrailingChar[1].OnLeadCharStopAiming();
            }
        }
    }
    return;
}

function TurnOffCastingVars()
{
    bIsAiming = false;
    bIsAimingWithCharge = false;
    return;
}

function TurnOffSpellCursor()
{
    bIsAimingWithCharge = false;
    // End:0x27
    if(Weapon != none)
    {
        baseWand(Weapon).StopChargingSpell();
    }
    SpellCursor.TurnTargetingOff();
    GroundSpeed = GroundRunSpeed;
    return;
}

function TurnOnCastingVars(bool in_bHeroUsingSword)
{
    bIsAiming = true;
    bIsAimingWithCharge = true;
    // End:0x77
    if(bInDuelingMode)
    {
        // End:0x4E
        if(CurrentDuelSpell != 2)
        {
            baseWand(Weapon).StartChargingSpell(true, in_bHeroUsingSword, DuelSpells[CurrentDuelSpell]);            
        }
        else
        {
            baseWand(Weapon).StartChargingSpell(false, in_bHeroUsingSword, DuelSpells[CurrentDuelSpell]);
        }        
    }
    else
    {
        baseWand(Weapon).StartChargingSpell(false, in_bHeroUsingSword);
    }
    return;
}

function bool PlayerIsAiming()
{
    return bIsAiming;
    return;
}

function bool PlayerIsAimingWithCharge()
{
    return bIsAimingWithCharge;
    return;
}

function SetScreenMouseSpeed(float Speed)
{
    ScreenMouseSpeed = Speed;
    ClientMessage("ScreenMouseSpeed " $ string(ScreenMouseSpeed));
    return;
}

function UpdateScreenMousePosition(float deltaX, float deltaY)
{
    local UWindowRootWindow Root;
    local float MaxX, MaxY;

    ScreenMouseX += (deltaX * ScreenMouseSpeed);
    ScreenMouseY -= (deltaY * ScreenMouseSpeed);
    Root = HPConsole(Player.Console).Root;
    MaxX = Root.WinWidth;
    MaxY = Root.WinHeight;
    // End:0x8A
    if(ScreenMouseX >= MaxX)
    {
        ScreenMouseX = MaxX;
    }
    // End:0xA4
    if(ScreenMouseY >= MaxY)
    {
        ScreenMouseY = MaxY;
    }
    // End:0xBB
    if(ScreenMouseX <= byte(0))
    {
        ScreenMouseX = 0.0000000;
    }
    // End:0xD2
    if(ScreenMouseY <= byte(0))
    {
        ScreenMouseY = 0.0000000;
    }
    return;
}

function PlayerTick(float dtime)
{
    local Rotator R;

    // End:0x43
    if((Base == none) || !Base.__NFUN_303__('Mover') && !Base.__NFUN_303__('HVessel'))
    {
        bOnBase = false;
    }
    // End:0x13C
    if((Base != none) && Base.__NFUN_303__('Mover') || Base.__NFUN_303__('HVessel'))
    {
        // End:0xA7
        if(!bOnBase)
        {
            BaseOldYaw = byte(Base.Rotation.Yaw);
            bOnBase = true;
        }
        // End:0x122
        if((Base.__NFUN_303__('Mover') && Mover(Base).bRotatePlayer) || Base.__NFUN_303__('HVessel') && HVessel(Base).bRotatePlayer)
        {
            SetNewCameraRotation(byte(Base.Rotation.Yaw), BaseOldYaw);
        }
        BaseOldYaw = byte(Base.Rotation.Yaw);
    }
    // End:0x14D
    if(!bMadeSiblings)
    {
        MakeSiblings();
    }
    // End:0x16F
    if(IsLeadChar())
    {
        // End:0x16F
        if(VSize2D(Acceleration) > byte(5))
        {
            SetTargetLocations();
        }
    }
    // End:0x187
    if(fTimeAfterShield > byte(0))
    {
        fTimeAfterShield -= dtime;
    }
    // End:0x1EE
    if(((bInDuelingMode && Weapon != none) && fTimeAfterShield <= byte(0)) && baseWand(Weapon).fxChargeParticles.__NFUN_303__('Exep_Shield'))
    {
        baseWand(Weapon).StartGlowingWand(DuelSpells[CurrentDuelSpell]);
    }
    // End:0x206
    if(fTimeAfterHit > byte(0))
    {
        fTimeAfterHit -= dtime;
    }
    fTimeSinceLastAcidHit += dtime;
    // End:0x2DF
    if(CurrentAnimHasFootStepSounds())
    {
        // End:0x264
        if(AnimSequence != 'run')
        {
            // End:0x261
            if(((AnimFrame >= 0.5000000) && LastAnimFrame < 0.5000000) || AnimFrame < LastAnimFrame)
            {
                PlayFootStep();
            }            
        }
        else
        {
            // End:0x2DF
            if((((AnimFrame < LastAnimFrame) || (AnimFrame >= 0.2500000) && LastAnimFrame < 0.2500000) || (AnimFrame >= 0.5000000) && LastAnimFrame < 0.5000000) || (AnimFrame >= 0.7500000) && LastAnimFrame < 0.7500000)
            {
                PlayFootStep();
            }
        }
    }
    LastAnimFrame = AnimFrame;
    // End:0x30E
    if(ViewTarget != none)
    {
        ViewRotation = BaseCam(ViewTarget).rCurrRotation;
    }
    ViewShake(dtime);
    // End:0x353
    if(ViewTarget != none)
    {
        BaseCam(ViewTarget).rExtraRotation = ViewRotation - BaseCam(ViewTarget).rCurrRotation;
    }
    // End:0x36C
    if(!bDisplayedFirstErrorMessages)
    {
        bDisplayedFirstErrorMessages = true;
        DisplayFirstErrorMessages();
    }
    return;
}

function OnStartedAccelerating()
{
    return;
}

function OnStoppedAccelerating()
{
    TCWaitToMoveTimer = 0.0000000;
    return;
}

function DisplayFirstErrorMessages()
{
    local Actor A, a2;

    // End:0x18E
    if(Player != none)
    {
        // End:0x18E
        if(HPConsole(Player.Console).bDebugMode)
        {
            // End:0x18D
            foreach AllActors(Class'Engine.Actor', A)
            {
                // End:0x18C
                if((A.CutName != "") && (A.__NFUN_303__('CutScene') || A.__NFUN_303__('CutCameraPos')) || A.__NFUN_303__('CutMark'))
                {
                    // End:0x18B
                    foreach AllActors(Class'Engine.Actor', a2)
                    {
                        // End:0x18A
                        if((((a2.__NFUN_303__('CutScene') || a2.__NFUN_303__('CutCameraPos')) || a2.__NFUN_303__('CutMark')) && a2 != A) && a2.CutName ~= A.CutName)
                        {
                            ClientMessage((((("**** ERROR: Actor:" $ string(a2.Name)) $ " has same CutName as ") $ string(A.Name)) $ ".  CutName:") $ A.CutName);
                        }                        
                    }                    
                }                
            }            
        }
    }
    return;
}

function bool CurrentAnimHasFootStepSounds()
{
    switch(AnimSequence)
    {
        // End:0x0F
        case 'run':
        // End:0x17
        case 'runback':
        // End:0x1F
        case 'StrafeLeft':
        // End:0x27
        case 'StrafeRight':
        // End:0x2F
        case 'Walk':
        // End:0x37
        case 'ectowalk':
        // End:0x3F
        case 'ectowalkback':
        // End:0x47
        case 'ectostraferight':
        // End:0x4F
        case 'ectostrafeleft':
        // End:0x57
        case 'SwordRun':
        // End:0x5F
        case 'SwordRunBack':
        // End:0x67
        case 'SwordStrafeRight':
        // End:0x6F
        case 'SwordStrafeLeft':
        // End:0x77
        case 'duel_run':
        // End:0x7F
        case 'duel_runback':
        // End:0x87
        case 'duel_strafe_right':
        // End:0x91
        case 'duel_strafe_left':
            return true;
        // End:0xFFFF
        default:
            return false;
            break;
    }
    return;
}

function bool PlayingIdleAnimation(name animseqname)
{
    local string AnimName;
    local int I;
    local name nm;

    I = 1;
    J0x07:

    // End:0x54 [Loop If]
    if(I <= 16)
    {
        AnimName = "idle_" $ string(I);
        nm = StringToAnimName(AnimName);
        // End:0x4A
        if(nm == animseqname)
        {
            return true;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return false;
    return;
}

function bool PlayingFidgetAnimation(name animseqname)
{
    local string AnimName;
    local int I;
    local name nm;

    I = 1;
    J0x07:

    // End:0x56 [Loop If]
    if(I <= 16)
    {
        AnimName = "fidget_" $ string(I);
        nm = StringToAnimName(AnimName);
        // End:0x4C
        if(nm == animseqname)
        {
            return true;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return false;
    return;
}

function name MyGetAnimGroup(name animseqname)
{
    // End:0x14
    if(PlayingIdleAnimation(animseqname))
    {
        return 'Waiting';
    }
    // End:0x28
    if(PlayingFidgetAnimation(animseqname))
    {
        return 'Waiting';
    }
    // End:0x3D
    if(AnimSequence == 'look_frantic')
    {
        return 'Waiting';
    }
    return 'None';
    return;
}

function SetNewMesh()
{
    Mesh = default.Mesh;
    DrawScale = 1.0000000;
    return;
}

function SpawnParticles(Class<ParticleFX> Particles)
{
    __NFUN_278__(Particles,,, Location, rot(0, 0, 0));
    return;
}

function AutoHitAreaEffect(float fRadius)
{
    local HPawn Pawn;
    local spellTrigger Trigger;

    // End:0x108
    foreach AllActors(Class'HGame.HPawn', Pawn)
    {
        // End:0x107
        if(VSize(Pawn.Location - Location) < fRadius)
        {
            // End:0x73
            if(bool(Pawn.eVulnerableToSpell) != bool(0))
            {
                Pawn.CallHandleSpellBySpellType(Pawn.eVulnerableToSpell, Pawn.Location);
            }
            // End:0x107
            if((Pawn.Owner == none) && Pawn.__NFUN_303__('Jellybean') || Pawn.__NFUN_303__('WizardCardIcon'))
            {
                Pawn.SetPhysics(2);
                Pawn.Velocity = Vec(0.0000000, 0.0000000, 300.0000000) + ((Normal(Pawn.Location - Location) * byte(100)) * FRand());
            }
        }        
    }    
    // End:0x165
    foreach AllActors(Class'HGame.spellTrigger', Trigger)
    {
        // End:0x164
        if((bool(Trigger.eVulnerableToSpell) != bool(0)) && VSize(Trigger.Location - Location) < fRadius)
        {
            Trigger.Activate(self, self);
        }        
    }    
    return;
}

function CreateSpongifyEffects()
{
    local int I;

    return;
    // End:0x6A
    if(SpongifyFX[0] == none)
    {
        SpongifyFX[0] = __NFUN_278__(Class'HPParticle.SpellVoldTrackingFX', self);
        SpongifyFX[0].AttachToOwner('Bip01 R Foot');
        // End:0x6A
        if(SpongifyFX[1] == none)
        {
            SpongifyFX[1] = __NFUN_278__(Class'HPParticle.SpellVoldTrackingFX', self);
            SpongifyFX[1].AttachToOwner('Bip01 L Foot');
        }
    }
    I = 0;
    J0x71:

    // End:0x9E [Loop If]
    if(I < 2)
    {
        SpongifyFX[I].bEmit = true;
        I++;
        // [Loop Continue]
        goto J0x71;
    }
    return;
}

function StopSpongifyEffects()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x45 [Loop If]
    if(I < 2)
    {
        // End:0x3B
        if(SpongifyFX[I] != none)
        {
            SpongifyFX[I].bEmit = false;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function TurnHarryToFollowActor(float deltaYaw)
{
    local Vector vDir;
    local Rotator rDir;

    // End:0x16
    if(Cam.FollowCamActor == none)
    {
        return;
    }
    vDir = Cam.FollowCamActor.Location - Location;
    rDir = Rotator(vDir);
    rDir.Yaw += bool(deltaYaw);
    rDir.Roll = 0;
    rDir.Pitch = 0;
    SetRotation(rDir);
    DesiredRotation = rDir;
    return;
}

function HandleIdleWander(float DeltaTime)
{
    local float CurrentAccel;
    local name TrailingCharPendingState;
    local int I;
    local bool bGotoPlayerWalking, bGotoIdleWander, bReadyToSend;

    // End:0x0F
    if(TrailingChar[0] == none)
    {
        return;
    }
    CurrentAccel = VSize2D(Acceleration);
    // End:0x80
    if(TrailingChar[0].GetStateName() == 'IdleWander')
    {
        // End:0x7D
        if(CurrentAccel != byte(0))
        {
            IdleMonitorTime += DeltaTime;
            // End:0x7D
            if(IdleMonitorTime > AccelMonitorTimeOut)
            {
                IdleMonitorTime = 0.0000000;
                TrailingCharPendingState = 'PlayerWalking';
                bReadyToSend = true;
            }
        }        
    }
    else
    {
        // End:0xEB
        if(TrailingChar[0].GetStateName() == 'PlayerWalking')
        {
            // End:0xE0
            if(CurrentAccel == byte(0))
            {
                IdleMonitorTime += DeltaTime;
                // End:0xDD
                if(IdleMonitorTime > IdleMonitorTimeOut)
                {
                    IdleMonitorTime = 0.0000000;
                    TrailingCharPendingState = 'IdleWander';
                    bReadyToSend = true;
                }                
            }
            else
            {
                IdleMonitorTime = 0.0000000;
            }
        }
    }
    // End:0x16D
    if(bReadyToSend)
    {
        I = 0;
        J0xFB:

        // End:0x16D [Loop If]
        if(I <= 1)
        {
            // End:0x163
            if((TrailingChar[I] != none) && TrailingChar[I].bCanIdleWander)
            {
                // End:0x163
                if(TrailingChar[I].GetStateName() != TrailingCharPendingState)
                {
                    TrailingChar[I].GotoState(TrailingCharPendingState);
                }
            }
            I++;
            // [Loop Continue]
            goto J0xFB;
        }
    }
    return;
}

function UpdateRotation(float DeltaTime, float maxPitch)
{
    // End:0x39
    if(Cam.IsInState('StateStandardCam'))
    {
        DesiredRotation.Yaw = Cam.Rotation.Yaw & 65535;
    }
    return;
}

function bool LeadCharMovingTowardsMe()
{
    return (VSize2D(LeadChar.Location - Location) < LeadCharToleranceTowards) && (Normal(LeadChar.Acceleration) Dot Normal(Location - LeadChar.Location)) > 0.4000000;
    return;
}

function UpdateRotationToTarget()
{
    local Rotator R;
    local Vector V, TargetLoc;

    // End:0x43
    if(bFixedFaceDirection)
    {
        R = Rotator(vFixedFaceDirection);
        R.Pitch = 0;
        R.Roll = 0;
        SetRotation(R);
        ViewRotation = R;        
    }
    else
    {
        // End:0xCD
        if(BossTarget != none)
        {
            // End:0x7B
            if(baseBoss(BossTarget) != none)
            {
                TargetLoc = baseBoss(BossTarget).GetHeroFaceLocation();                
            }
            else
            {
                TargetLoc = BossTarget.Location;
            }
            R = Rotator(TargetLoc - Location);
            R.Pitch = Rotation.Pitch;
            ViewRotation = R;
            DesiredRotation = R;
        }
    }
    return;
}

function Vector ProcessAccel()
{
    local float D;
    local Vector V, X, Y, Z, x2, y2;

    local float xMag, yMag;
    local BossRailMove B;
    local Vector N;

    // End:0x1A
    if(aForward > fLargestAForward)
    {
        fLargestAForward = aForward;
    }
    UpdateRotationToTarget();
    // End:0x60
    if(baseBoss(BossTarget) != none)
    {
        GetAxes(Rotator(baseBoss(BossTarget).GetHeroMovementCenter() - Location), X, Y, Z);        
    }
    else
    {
        GetAxes(Rotation, X, Y, Z);
    }
    // End:0x1ED
    if(bLockedOnTarget && BossRailMove(BossTarget) != none)
    {
        B = BossRailMove(BossTarget);
        xMag = aForward;
        yMag = aStrafe;
        xMag -= (Abs(aStrafe) * 0.2500000);
        V = (xMag * X) + (yMag * Y);
        V = KeepPawnInsidePlane(V, B.v1, -B.n2);
        V = KeepPawnInsidePlane(V, B.v1, B.n1);
        V = KeepPawnInsidePlane(V, B.v2, B.n2);
        V = KeepPawnInsidePlane(V, B.v4, -B.n1);
        // End:0x1EA
        if(((V.X != byte(0)) || V.Y != byte(0)) && fLargestAForward != byte(0))
        {
            V = Normal(V) * fLargestAForward;
        }        
    }
    else
    {
        V = (aForward * X) + (aStrafe * Y);
    }
    V += vAdditionalAccel;
    vAdditionalAccel = vect(0.0000000, 0.0000000, 0.0000000);
    return V;
    return;
}

function Vector KeepPawnInsidePlane(Vector vAccel, Vector vPlanePoint, Vector vPlaneNormal)
{
    local float D;
    local Vector x2, y2;
    local float xMag, yMag;

    D = (Location - vPlanePoint) Dot vPlaneNormal;
    // End:0xAC
    if(D > byte(0))
    {
        x2 = -vPlaneNormal;
        y2 = vect(0.0000000, 0.0000000, 1.0000000) Cross x2;
        xMag = vAccel Dot x2;
        yMag = vAccel Dot y2;
        // End:0x8C
        if(xMag < byte(0))
        {
            xMag = D * byte(10);
        }
        vAccel = (x2 * xMag) + (y2 * yMag);
    }
    return vAccel;
    return;
}

function Rotator AdjustAim(float ProjSpeed, Vector projStart, int AimError, bool bLeadTarget, bool bWarnTarget)
{
    local Vector FireDir;
    local Actor BestTarget, HitActor;
    local Rotator defaultAngle, checkAngle;
    local Pawn hitPawn;
    local Vector objectDir;
    local int bestYaw, tempYaw, defaultYaw;
    local float bestZ;

    defaultAngle = Rotation;
    defaultAngle.Pitch = 0;
    defaultYaw = defaultAngle.Yaw;
    defaultYaw = defaultYaw & 65535;
    FireDir = int(defaultAngle);
    FireDir = Normal(FireDir);
    BestTarget = none;
    // End:0x185
    foreach VisibleActors(Class'Engine.Actor', HitActor)
    {
        // End:0x184
        if((HitActor.bProjTarget && PlayerPawn(HitActor) != self) && !HitActor.__NFUN_303__('BaseCam'))
        {
            objectDir = Normal(HitActor.Location - projStart);
            checkAngle = Rotator(objectDir);
            // End:0x119
            if(BestTarget == none)
            {
                bestYaw = checkAngle.Yaw;
                bestYaw = bestYaw & 65535;
                BestTarget = HitActor;
                bestZ = objectDir.Z;
                // End:0x184
                continue;
            }
            tempYaw = checkAngle.Yaw;
            tempYaw = tempYaw & 65535;
            // End:0x184
            if(Abs(byte(tempYaw - defaultYaw)) < Abs(byte(bestYaw - defaultYaw)))
            {
                bestYaw = tempYaw;
                BestTarget = HitActor;
                bestZ = objectDir.Z;
            }
        }        
    }    
    // End:0x1BB
    if(BestTarget != none)
    {
        // End:0x1BB
        if(Abs(byte(bestYaw - defaultYaw)) < byte(8000))
        {
            FireDir.Z = bestZ;
        }
    }
    defaultAngle = Rotator(FireDir);
    return defaultAngle;
    return;
}

function float TurnWhileStrafingMult()
{
    return 0.0000000;
    return;
}

function Vector GetSwordFireTargetLoc()
{
    return baseBoss(BossTarget).GetTargetLocation();
    return;
}

function Timer()
{
    SleepyAnimTimerSub();
    return;
}

function nailed(Actor caller, out int status)
{
    // End:0x27
    if(bustedBy == none)
    {
        bustedBy = caller;
        status = 1;
        GotoState('waitForDeath');        
    }
    else
    {
        status = 0;
    }
    return;
}

function displaydemoMessage()
{
    return;
}

function name GetCurrIdleAnimName()
{
    local string AnimName;
    local int Index;
    local name nm;

    // End:0x10
    if(bInDuelingMode)
    {
        IdleNums = 0;
    }
    // End:0x2D
    if(IdleNums == 0)
    {
        return HeroAnims[bool(HeroAnimSet)].Idle;
    }
    // End:0x5D
    if((bool(HeroAnimSet) == bool(2)) || bool(HeroAnimSet) == bool(3))
    {
        return HeroAnims[bool(HeroAnimSet)].Idle;
    }
    Index = 1 + Rand(IdleNums);
    AnimName = "idle_" $ string(Index);
    nm = StringToAnimName(AnimName);
    return nm;
    return;
}

function name GetCurrFidgetAnimName()
{
    local string AnimName;
    local int Index;
    local name nm;

    // End:0x10
    if(bInDuelingMode)
    {
        FidgetNums = 0;
    }
    // End:0x22
    if(FidgetNums == 0)
    {
        return GetCurrIdleAnimName();
    }
    Index = 1 + Rand(FidgetNums);
    AnimName = "fidget_" $ string(Index);
    nm = StringToAnimName(AnimName);
    return nm;
    return;
}

function ReceiveIconMessage(Texture Icon, string Message, float duration)
{
    baseHUD(myHUD).ReceiveIconMessage(Icon, Message, duration);
    return;
}

function bool HeroIsDead()
{
    return (GetHealthCount()) <= 0;
    return;
}

function startmenu()
{
    HPConsole(Player.Console).bQuickKeyEnable = false;
    HPConsole(Player.Console).LaunchUWindow();
    return;
}

event PlayerCalcView(out Actor ViewActor, out Vector CameraLocation, out Rotator CameraRotation)
{
    local Pawn PTarget;

    // End:0x3E
    if(ViewTarget != none)
    {
        ViewActor = ViewTarget;
        CameraLocation = ViewTarget.Location;
        CameraRotation = ViewTarget.Rotation;
    }
    return;
}

function makeTarget()
{
    local Vector tloc, TargetOffset;

    TargetOffset.Y = 0.0000000;
    TargetOffset.X = 50.0000000;
    TargetOffset.Z = 0.0000000;
    tloc = TargetOffset >> ViewRotation;
    tloc = tloc + Location;
    // End:0xC2
    if(SpellCursor == none)
    {
        GotoState('PlayerWalking');
        ClientMessage("failed targetspawn");
        HPConsole(Player.Console).bSpaceReleased = true;
        HPConsole(Player.Console).bSpacePressed = false;        
    }
    else
    {
        SpellCursor.TurnTargetingOn();
    }
    return;
}

function bool IsEngagedWithVendor()
{
    return false;
    return;
}

function Add60HousePointsToGryffindor()
{
    numHousePointsHero += 60;
    numHousePointsGryffindor += 60;
    numLastHousePointsHero = 60;
    // End:0x37
    if(numHousePointsSlytherin >= numHousePointsGryffindor)
    {
        numHousePointsSlytherin = numHousePointsGryffindor - 1;
    }
    return;
}

function AddHousePoints(int Num)
{
    local int temp;
    local float fTemp;

    numLastHousePointsHero = Num;
    numHousePointsHero += Num;
    numHousePointsGryffindor = numHousePointsHero;
    // End:0x48
    if(numHousePointsGryffindor < 58)
    {
        temp = (numHousePointsGryffindor + Rand(numHousePointsGryffindor)) + 1;        
    }
    else
    {
        temp = (numHousePointsGryffindor + Rand(58)) + 1;
    }
    // End:0x76
    if(numHousePointsSlytherin < temp)
    {
        numHousePointsSlytherin = temp;
    }
    fTemp = byte(numHousePointsGryffindor) * (0.5000000 + (FRand() * 0.2000000));
    // End:0xB0
    if(byte(numHousePointsHufflepuff) < fTemp)
    {
        numHousePointsHufflepuff = bool(fTemp);
    }
    fTemp = byte(numHousePointsGryffindor) * (0.7000000 + (FRand() * 0.2000000));
    // End:0xEA
    if(byte(numHousePointsRavenclaw) < fTemp)
    {
        numHousePointsRavenclaw = bool(fTemp);
    }
    LogInternal("###### House Points");
    LogInternal("added" @ string(numLastHousePointsHero));
    LogInternal("Hero total" @ string(numHousePointsHero));
    LogInternal("Gryffindor" @ string(numHousePointsGryffindor));
    LogInternal("Slytherin" @ string(numHousePointsSlytherin));
    LogInternal("Hufflepuff" @ string(numHousePointsHufflepuff));
    LogInternal("Ravenclaw" @ string(numHousePointsRavenclaw));
    return;
}

function bool CutQuestion(string question)
{
    local bool bAnswer;

    CutErrorString = "";
    // End:0x55
    if(Director != none)
    {
        bAnswer = Director.CutQuestion(question);
        // End:0x4D
        if(!CutErrorString ~= "Unanswered")
        {
            return bAnswer;
        }
        CutErrorString = "";
    }
    question = Caps(question);
    // End:0xDD
    if(InStr(question, "GSTATE") > -1)
    {
        cm((("CutQuestion about game state:" $ question) $ " CurrentGameState is:") $ CurrentGameState);
        // End:0xDB
        if(CurrentGameState ~= question)
        {
            return true;            
        }
        else
        {
            return false;
        }
    }
    // End:0xF9
    if(question ~= "EnoughBeans")
    {
        return true;        
    }
    else
    {
        // End:0x189
        if((((question ~= "IsGryffindorAhead") || question ~= "IsSlytherinAhead") || question ~= "IsHufflepuffAhead") || question ~= "IsRavenclawAhead")
        {
            return managerStatus.CutQuestion(question);            
        }
        else
        {
            // End:0x209
            if(question ~= "ReadyForTransitionE")
            {
                return ((bHub9CeremonyFlag == true) && managerStatus.GetStatusItem(StatusGroupPolyIngrClass, StatusItemBoomslangClass).nCount > 0) && managerStatus.GetStatusItem(StatusGroupPolyIngrClass, StatusItemBicornClass).nCount > 0;                
            }
            else
            {
                return super(Actor).CutQuestion(question);
            }
        }
    }
    return;
}

function SetHeroCaptured(bool bCaptured)
{
    bIsCaptured = bCaptured;
    // End:0x30
    if(IsLeadChar())
    {
        // End:0x29
        if(bIsCaptured)
        {
            SetDontBlockCameraView(none);            
        }
        else
        {
            SetDontBlockCameraView(self);
        }
    }
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, sCutName;
    local Actor A;
    local string sSayText, sSayTextID;
    local Characters CurrCharacter;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x68
    if(sActualCommand ~= "Capture")
    {
        // End:0x34
        if(HeroIsDead())
        {
            return false;
        }
        SetHeroCaptured(true);
        // End:0x55
        if(myHUD != none)
        {
            myHUD.StartCutScene();
        }
        SendPlayerCaptureMessages(true);
        GotoState('stateCutIdle');
        return true;        
    }
    else
    {
        // End:0xCB
        if(sActualCommand ~= "Release")
        {
            // End:0x95
            if(myHUD != none)
            {
                myHUD.EndCutScene();
            }
            DestroyControllers();
            SendPlayerCaptureMessages(false);
            SetHeroCaptured(false);
            GotoState('PlayerWalking');
            RotationRate = default.RotationRate;
            AirSpeed = default.AirSpeed;
            return true;            
        }
        else
        {
            // End:0xFB
            if(sActualCommand ~= "ToggleUseSword")
            {
                ToggleUseSword();
                CutCue(cue);
                return true;                
            }
            else
            {
                // End:0x1BC
                if(sActualCommand ~= "ChangeGameState")
                {
                    sActualCommand = ParseDelimitedString(Command, " ", 2, false);
                    // End:0x1AC
                    if(!SetGameState(sActualCommand))
                    {
                        CutErrorString = ("!E!R!R!O!R! GameState " $ sActualCommand) $ " is not a valid GameState in the *GameStateMasterList*!!!";
                        CutCue(cue);
                        return false;
                    }
                    CutCue(cue);
                    return true;                    
                }
                else
                {
                    // End:0x1F3
                    if(sActualCommand ~= "HideWeapon")
                    {
                        Weapon.bHidden = true;
                        CutCue(cue);
                        return true;                        
                    }
                    else
                    {
                        // End:0x22A
                        if(sActualCommand ~= "ShowWeapon")
                        {
                            Weapon.bHidden = false;
                            CutCue(cue);
                            return true;                            
                        }
                        else
                        {
                            // End:0x261
                            if(sActualCommand ~= "SetHub9CeremonyFlag")
                            {
                                bHub9CeremonyFlag = true;
                                CutCue(cue);
                                return true;                                
                            }
                            else
                            {
                                // End:0x2A3
                                if(sActualCommand ~= "GiveHermioneBicorn")
                                {
                                    managerStatus.AddBicorn(-1);
                                    CutCue(cue);
                                    return true;                                    
                                }
                                else
                                {
                                    // End:0x2E8
                                    if(sActualCommand ~= "GiveHermioneBoomslang")
                                    {
                                        managerStatus.AddBoomslang(-1);
                                        CutCue(cue);
                                        return true;                                        
                                    }
                                    else
                                    {
                                        // End:0x34A
                                        if(sActualCommand ~= "RunCredits")
                                        {
                                            menuBook = HPConsole(Player.Console).menuBook;
                                            // End:0x347
                                            if(menuBook != none)
                                            {
                                                menuBook.RunTheCredits();
                                                CutCue(cue);
                                                return true;
                                            }                                            
                                        }
                                        else
                                        {
                                            // End:0x374
                                            if(sActualCommand ~= "ResetLevel")
                                            {
                                                return CutCommand_ResetLevel(Command, cue);                                                
                                            }
                                            else
                                            {
                                                // End:0x39C
                                                if(sActualCommand ~= "QuitGame")
                                                {
                                                    return CutCommand_QuitGame(Command, cue);                                                    
                                                }
                                                else
                                                {
                                                    // End:0x3D5
                                                    if(sActualCommand ~= "PutGryffInLead")
                                                    {
                                                        managerStatus.PutGryffInLead();
                                                        CutCue(cue);
                                                        return true;                                                        
                                                    }
                                                    else
                                                    {
                                                        // End:0x428
                                                        if(sActualCommand ~= "AddHPointsG")
                                                        {
                                                            sActualCommand = ParseDelimitedString(Command, " ", 2, false);
                                                            managerStatus.AddHPointsG(int(sActualCommand));
                                                            CutCue(cue);
                                                            return true;                                                            
                                                        }
                                                        else
                                                        {
                                                            // End:0x46A
                                                            if(sActualCommand ~= "AddTrailingChar")
                                                            {
                                                                AddTrailingCharBasedOnCutName(ParseDelimitedString(Command, " ", 2, false));
                                                                CutCue(cue);
                                                                return true;                                                                
                                                            }
                                                            else
                                                            {
                                                                // End:0x4AD
                                                                if(sActualCommand ~= "DropTrailingChar")
                                                                {
                                                                    DropTrailingCharBasedOnCutName(ParseDelimitedString(Command, " ", 2, false));
                                                                    CutCue(cue);
                                                                    return true;                                                                    
                                                                }
                                                                else
                                                                {
                                                                    // End:0x4ED
                                                                    if(sActualCommand ~= "TrailingCharFightWithHero")
                                                                    {
                                                                        TrailingCharFightWithHero(Command);
                                                                        CutCue(cue);
                                                                        return true;                                                                        
                                                                    }
                                                                    else
                                                                    {
                                                                        // End:0x523
                                                                        if(sActualCommand ~= "SetVisibilityRadius")
                                                                        {
                                                                            return CutCommand_SetVisibilityRadius(Command, cue, bFastFlag);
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
        }
    }
    return super(Pawn).CutCommand(Command, cue, bFastFlag);
    return;
}

function bool CutCommand_SetVisibilityRadius(string Command, optional string cue, optional bool bFastFlag)
{
    local string sString;
    local bool bOverwrite, bLowDetail, bAllDetail;
    local int iRadius, I;

    bOverwrite = false;
    bLowDetail = false;
    bAllDetail = false;
    iRadius = 0;
    I = I;
    J0x2A:

    // End:0x1DF [Loop If]
    if(I < 10)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x62
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x1DF;
            // [Explicit Continue]
            goto J0x1D5;
        }
        // End:0xA9
        if(Left(sString, Len("radius=")) ~= "radius=")
        {
            sString = Mid(sString, Len("radius="));
            iRadius = int(sString);
            // [Explicit Continue]
            goto J0x1D5;
        }
        // End:0x146
        if(Left(sString, Len("detail=")) ~= "detail=")
        {
            sString = Mid(sString, Len("detail="));
            sString = Caps(sString);
            switch(sString)
            {
                // End:0x109
                case "HIGH":
                    bLowDetail = false;
                    // End:0x143
                    break;
                // End:0x11C
                case "LOW":
                    bLowDetail = true;
                    // End:0x143
                    break;
                // End:0x130
                case "BOTH":
                    bAllDetail = true;
                    // End:0x143
                    break;
                // End:0xFFFF
                default:
                    bLowDetail = false;
                    bAllDetail = true;
                    break;
            }
            // [Explicit Continue]
            goto J0x1D5;
        }
        // End:0x175
        if(Left(sString, Len("overwrite")) ~= "overwrite")
        {
            bOverwrite = true;
            // [Explicit Continue]
            goto J0x1D5;
        }
        cm(((("***** ERROR:" $ string(self)) $ ":SetVisibilityRadius option '") $ sString) $ "' not recognised.  Ignoring.");
        J0x1D5:

        I++;
        // [Loop Continue]
        goto J0x2A;
    }
    J0x1DF:

    // End:0x232
    if((bLowDetail == IsLowerDetail()) || bAllDetail)
    {
        SetVisibilityRadius(Class'HGame.HPawn', iRadius, bOverwrite);
        SetVisibilityRadius(Class'Engine.Emitter', iRadius, bOverwrite);
        ResetVisibilityRadiusDefault(iRadius);
    }
    CutCue(cue);
    return true;
    return;
}

function bool SetGameState(string strNewGameState)
{
    local bool bRet;
    local int nNewGameState;

    bRet = super.SetGameState(strNewGameState);
    // End:0x27
    if(bRet)
    {
        nNewGameState = ConvertGameStateToNumber();
    }
    return bRet;
    return;
}

function SendPlayerCaptureMessages(bool bCapture)
{
    // End:0x3F
    if(bCapture)
    {
        ++nPlayerCaptureCount;
        // End:0x3C
        if(nPlayerCaptureCount == 1)
        {
            // End:0x3B
            foreach AllActors(Class'HGame.HPawn', foreachActor)
            {
                foreachActor.PlayerCutCapture();                
            }            
        }        
    }
    else
    {
        --nPlayerCaptureCount;
        // End:0x79
        if(nPlayerCaptureCount <= 0)
        {
            nPlayerCaptureCount = 0;
            // End:0x78
            foreach AllActors(Class'HGame.HPawn', foreachActor)
            {
                foreachActor.PlayerCutRelease();                
            }            
        }
    }
    return;
}

function bool CutCommand_ResetLevel(string Command, optional string cue)
{
    local Characters A;

    // End:0x34
    foreach AllActors(Class'HGame.Characters', A)
    {
        // End:0x33
        if(A.SavedFirstNavP != none)
        {
            A.RestartPatrol();
        }        
    }    
    CutCue(cue);
    return true;
    return;
}

function bool CutCommand_QuitGame(string Command, optional string cue)
{
    ClientMessage((((string(self) $ " CutCommand:") $ Command) $ " Cue:") $ cue);
    HPConsole(Player.Console).Root.DoQuitGame(true);
    CutCue(cue);
    return true;
    return;
}

function ToggleUseSword()
{
    bHeroUsingSword = !bHeroUsingSword;
    // End:0x23
    if(bHeroUsingSword)
    {
        HeroAnimSet = 3;        
    }
    else
    {
        HeroAnimSet = 0;
    }
    baseWand(Weapon).ToggleUseSword();
    return;
}

function bool MoveWhileCasting()
{
    // End:0x11
    if(bool(bAltFire) == 0)
    {
        return true;        
    }
    else
    {
        return bMoveWhileCasting;
    }
    return;
}

event PlayerInput(float DeltaTime)
{
    // End:0xA8
    if(bE3DemoLockout)
    {
        // End:0x3A
        if(myHUD.MainMenu != none)
        {
            myHUD.MainMenu.MenuTick(DeltaTime);
        }
        bEdgeForward = false;
        bEdgeBack = false;
        bEdgeLeft = false;
        bEdgeRight = false;
        bWasForward = false;
        bWasBack = false;
        bWasLeft = false;
        bWasRight = false;
        aStrafe = 0.0000000;
        aTurn = 0.0000000;
        aForward = 0.0000000;
        aLookUp = 0.0000000;
        return;
    }
    // End:0xB9
    if(bInDuelingMode)
    {
        bStrafe = 1;
    }
    UpdateScreenMousePosition(aMouseX, aMouseY);
    super.PlayerInput(DeltaTime);
    // End:0x117
    if(HPHUD(myHUD).bCutSceneMode)
    {
        // End:0x114
        if(bool(bSkipCutScene) == 1)
        {
            HPConsole(Player.Console).StartFastForward();
        }        
    }
    else
    {
        // End:0x146
        if(bInDuelingMode)
        {
            // End:0x143
            if(!baseWand(Weapon).ChargingLevel() > byte(0))
            {
                HandleDuelPlayerInput();
            }            
        }
        else
        {
            // End:0x181
            if(bool(bAltFire) > 0)
            {
                // End:0x179
                if((__NFUN_330__(1) || __NFUN_330__(2)) || __NFUN_330__(4))
                {
                    bMoveWhileCasting = true;                    
                }
                else
                {
                    bMoveWhileCasting = false;
                }
            }
            // End:0x1A5
            if((bool(bOpenMap) == 1) && !bMapQuickLook)
            {
                bMapQuickLook = true;                
            }
            else
            {
                // End:0x202
                if((bool(bOpenMap) == 0) && bMapQuickLook)
                {
                    cm("FEBook ToggleMap");
                    HPConsole(Player.Console).menuBook.ToggleMap();
                    bMapQuickLook = false;
                }
            }
            // End:0x268
            if(((((bool(bDrinkWiggenwell) == 1) && IsInState('PlayerWalking')) && bool(Physics) == bool(1)) && !__NFUN_303__('BroomHero')) || ((bool(bDrinkWiggenwell) == 1) && IsInState('PlayerWalking')) && __NFUN_303__('BroomHero'))
            {
                DoDrinkWiggenwell();
            }
        }
    }
    return;
}

function DoDrinkWiggenwell()
{
    local StatusItem siWiggenPotion;
    local StatusGroup sgPotions;

    // End:0x19
    if(HPHUD(myHUD).bCutSceneMode)
    {
        return;
    }
    // End:0x3E
    if(managerStatus.GetHealthCount() == managerStatus.GetHealthPotentialCount())
    {
        return;
    }
    // End:0x54
    if(HeroAnimChannel.IsInState('stateDrinkWiggenwell'))
    {
        return;
    }
    siWiggenPotion = managerStatus.GetStatusItem(StatusGroupPotionsClass, StatusItemWiggenWellClass);
    // End:0xA3
    if(siWiggenPotion.nCount >= 1)
    {
        StopAiming();
        DropCarryingActor(false);
        HeroAnimChannel.DoDrinkWiggenwell();
    }
    return;
}

function CopyAllStatusFromManagerToHero()
{
    ClientMessage(string(self) $ " In CopyAllStatusFromManagerToHero*******************************");
    LogInternal(string(self) $ " In CopyAllStatusFromManagerToHero*******************************");
    CopyGenericStatusFromManagerToHero();
    CopySpecialStatusFromManagerToHero();
    return;
}

function CopyGenericStatusFromManagerToHero()
{
    local StatusGroup sgLoop;
    local StatusItem siLoop;
    local int nStatusIdx;

    nStatusIdx = 0;
    sgLoop = managerStatus.sgList;
    J0x1B:

    // End:0x156 [Loop If]
    if(sgLoop != none)
    {
        siLoop = sgLoop.siList;
        J0x3A:

        // End:0x13F [Loop If]
        if(siLoop != none)
        {
            // End:0x86
            if(nStatusIdx >= 30)
            {
                ClientMessage("ERROR:  Need to increase StatusSaveSize");
                // [Explicit Break]
                goto J0x13F;                
            }
            else
            {
                StatusSave[nStatusIdx].classGroup = sgLoop.Class;
                StatusSave[nStatusIdx].classItem = siLoop.Class;
                StatusSave[nStatusIdx].nPotential = siLoop.nCurrCountPotential;
                StatusSave[nStatusIdx].nCount = siLoop.nCount;
                StatusSave[nStatusIdx].nMaxCount = siLoop.nMaxCount;
                nStatusIdx++;
            }
            siLoop = siLoop.siNext;
            // [Loop Continue]
            goto J0x3A;
        }
        J0x13F:

        sgLoop = sgLoop.sgNext;
        // [Loop Continue]
        goto J0x1B;
    }
    nStatusIdx = nStatusIdx;
    J0x161:

    // End:0x1D1 [Loop If]
    if(nStatusIdx < 30)
    {
        StatusSave[nStatusIdx].classGroup = none;
        StatusSave[nStatusIdx].classItem = none;
        StatusSave[nStatusIdx].nPotential = 0;
        StatusSave[nStatusIdx].nCount = 0;
        StatusSave[nStatusIdx].nMaxCount = 0;
        nStatusIdx++;
        // [Loop Continue]
        goto J0x161;
    }
    return;
}

function CopySpecialStatusFromManagerToHero()
{
    return;
}

function ClearNonTravelStatus()
{
    local StatusGroup sgLoop;
    local StatusItem siLoop;
    local int nStatusIdx;

    nStatusIdx = 0;
    sgLoop = managerStatus.sgList;
    J0x1B:

    // End:0xB7 [Loop If]
    if(sgLoop != none)
    {
        siLoop = sgLoop.siList;
        J0x3A:

        // End:0xA0 [Loop If]
        if(siLoop != none)
        {
            // End:0x89
            if(!siLoop.bTravelStatus)
            {
                siLoop.nCount = 0;
                siLoop.nMaxCount = 0;
                siLoop.nCurrCountPotential = 0;
            }
            siLoop = siLoop.siNext;
            // [Loop Continue]
            goto J0x3A;
        }
        sgLoop = sgLoop.sgNext;
        // [Loop Continue]
        goto J0x1B;
    }
    return;
}

function HandleSpellIncantationSound(Actor.ESpellType SpellType)
{
    PlayIncantationEmoteSound(SpellType);
    PlaySpellCastSound(SpellType);
    return;
}

function bool HandleSpellDuelRictusempra(optional baseSpell spell, optional Vector vHitLocation)
{
    return true;
    return;
}

function bool HandleSpellDuelMimblewimble(optional baseSpell spell, optional Vector vHitLocation)
{
    return true;
    return;
}

function bool HandleSpellDuelExpelliarmus(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function SetObjectiveTextId(string strId)
{
    strObjectiveId = strId;
    return;
}

function bool HaveObjectiveText()
{
    return strObjectiveId != "";
    return;
}

function int ConvertGameStateToNumber()
{
    local string Num;

    Num = Right(CurrentGameState, 3);
    ClientMessage((("*********Converting gameState: " $ CurrentGameState) $ " - ") $ Num);
    return int(Num);
    return;
}

function UpdateDuelingRanks(bool bWon)
{
    // End:0x38
    if(bWon)
    {
        // End:0x38
        if(DuelRankHero == DuelRankOppon)
        {
            DuelRankHero++;
            curWizardDuelRank--;
            // End:0x38
            if(curWizardDuelRank < 0)
            {
                curWizardDuelRank = 0;
            }
        }
    }
    return;
}

function UpdateChallengeScores(string strLevelURL, int nHighScore, int nMaxScore)
{
    local int nIdx;

    strLevelURL = Caps(strLevelURL);
    // End:0x38
    if(InStr(strLevelURL, "CH1RICTUSEMPRA") != -1)
    {
        nIdx = 0;        
    }
    else
    {
        // End:0x5E
        if(InStr(strLevelURL, "CH2SKURGE") != -1)
        {
            nIdx = 1;            
        }
        else
        {
            // End:0x87
            if(InStr(strLevelURL, "CH3DIFFINDO") != -1)
            {
                nIdx = 2;                
            }
            else
            {
                // End:0xB0
                if(InStr(strLevelURL, "CH4SPONGIFY") != -1)
                {
                    nIdx = 3;                    
                }
                else
                {
                    ClientMessage("ERROR: Invalid Challenge Level URL passed in" $ strLevelURL);
                    return;
                }
            }
        }
    }
    // End:0x134
    if((nIdx < 0) || nIdx >= 4)
    {
        ClientMessage("ERROR: Unrecognized challenge level");        
    }
    else
    {
        // End:0x164
        if(nHighScore > ChallengeScores[nIdx].nHighScore)
        {
            ChallengeScores[nIdx].nHighScore = nHighScore;
        }
        ChallengeScores[nIdx].nMaxScore = nMaxScore;
    }
    return;
}

function GetRictusempraChallengeScore(out int nHighScore, out int nMaxScore)
{
    nHighScore = ChallengeScores[0].nHighScore;
    nMaxScore = ChallengeScores[0].nMaxScore;
    return;
}

function GetSkurgeChallengeScore(out int nHighScore, out int nMaxScore)
{
    nHighScore = ChallengeScores[1].nHighScore;
    nMaxScore = ChallengeScores[1].nMaxScore;
    return;
}

function GetDiffindoChallengeScore(out int nHighScore, out int nMaxScore)
{
    nHighScore = ChallengeScores[2].nHighScore;
    nMaxScore = ChallengeScores[2].nMaxScore;
    return;
}

function GetSpongifyChallengeScore(out int nHighScore, out int nMaxScore)
{
    nHighScore = ChallengeScores[3].nHighScore;
    nMaxScore = ChallengeScores[3].nMaxScore;
    return;
}

event ViewFlash(float DeltaTime)
{
    // End:0x4B
    if(bForceBlackScreen)
    {
        FlashFog.W = 0.0000000;
        FlashFog.X = 0.0000000;
        FlashFog.Y = 0.0000000;
        FlashFog.Z = 0.0000000;
        return;
    }
    super.ViewFlash(DeltaTime);
    return;
}

state stateTCWaitToMoveToJumpLoc
{Begin:

    fGenericTimer = Level.TimeSeconds;
    // End:0x2A
    if(iWhichTrailingChar == 0)
    {
        Sleep(0.2000000);        
    }
    else
    {
        J0x2A:

        // End:0x5F [Loop If]
        if(!bReadyToJump && (Level.TimeSeconds - fGenericTimer) < byte(3))
        {
            Sleep(0.1000000);
            // [Loop Continue]
            goto J0x2A;
        }
    }
    DoRunTo(vLeadCharSaveLoc1,,,,,,, 'stateTCJumpFromJumpLoc');
    stop;        
}

state stateTCJumpFromJumpLoc
{
    function Landed(Vector HitNormal)
    {
        GotoState('PlayerWalking');
        // End:0x33
        if((iWhichTrailingChar == 0) && OtherTrailingChar != none)
        {
            OtherTrailingChar.bReadyToJump = true;            
        }
        else
        {
            // End:0x7E
            if((((iWhichTrailingChar == 0) && OtherTrailingChar == none) || iWhichTrailingChar == 1) && LeadChar.IsInState('WalkForwardAfterMount2'))
            {
                LeadChar.GotoState('PlayerWalking');
            }
        }
        return;
    }

    function Tick(float dtime)
    {
        DesiredRotation.Pitch = 0;
        PlayerTick(dtime);
        return;
    }
Begin:

    // End:0x3D
    if((RotationDir(Rotation.Yaw, Rotator(vLeadCharSaveLoc2 - Location).Yaw)) < 0)
    {
        __NFUN_260__('PivotLeft', 1.5000000, 1.0000000);        
    }
    else
    {
        __NFUN_260__('PivotRight', 1.5000000, 1.0000000);
    }
    FinishRotation(vLeadCharSaveLoc2);
    __NFUN_260__('Idle', 1.0000000, 1.0000000);
    fGenericTimer = Level.TimeSeconds;
    J0x7D:

    // End:0xB2 [Loop If]
    if(!bReadyToJump && (Level.TimeSeconds - fGenericTimer) < byte(3))
    {
        Sleep(0.1000000);
        // [Loop Continue]
        goto J0x7D;
    }
    StateToGotoAfterMount = 'stateTCDoneWithClimb';
    DoJump(0.0000000);
    // End:0x133
    if(vLeadCharSaveLoc2.Z > Location.Z)
    {
        Velocity = ComputeTrajectoryByTime(Location, vLeadCharSaveLoc2, Sqrt((-2.0000000 * (vLeadCharSaveLoc2.Z - Location.Z)) / Region.Zone.ZoneGravity.Z));        
    }
    else
    {
        Velocity = ComputeTrajectoryByTime(Location, vLeadCharSaveLoc2, VSize2D(Location - vLeadCharSaveLoc2) / byte(130));
    }
    DesiredRotation.Yaw = Rotator(vLeadCharMountDir).Yaw;
    Sleep(1.0000000);
    GotoState('stateTCDoneWithClimb');
    stop;        
}

state stateTCDoneWithClimb
{Begin:

    cm("*****  Other tc can now JUMP!!!!!!!!!");
    LeadChar.TrailingChar[iWhichTrailingChar + 1].bReadyToJump = true;
    // End:0x9B
    if((((iWhichTrailingChar == 0) && OtherTrailingChar == none) || iWhichTrailingChar == 1) && LeadChar.IsInState('WalkForwardAfterMount2'))
    {
        LeadChar.GotoState('PlayerWalking');
    }
    LeadChar.SetTargetLocations();
    TCMoveToTargetLocTimer = 0.6600000;
    GotoState('PlayerWalking');
    stop;            
}

state statePickupItem
{
    function BeginState()
    {
        Velocity *= vect(0.0000000, 0.0000000, 1.0000000);
        Acceleration *= vect(0.0000000, 0.0000000, 1.0000000);
        return;
    }
Begin:

    CurrIdleAnimName = GetCurrIdleAnimName();
    __NFUN_259__(CurrIdleAnimName,, 0.4000000, HeroAnimType);
    // End:0x62
    if(ActorToCarry != none)
    {
        FinishRotation((ActorToCarry.Location * vect(1.0000000, 1.0000000, 0.0000000)) + (Location * vect(0.0000000, 0.0000000, 1.0000000)));
    }
    HeroAnimType = 1;
    HeroAnimChannel.GotoState('statePickupItem');
    __NFUN_259__('Pickup', 1.0000000, 0.1500000, HeroAnimType);
    FinishAnim();
    Sleep(0.5000000);
    GotoState('PlayerWalking');
    stop;                
}

state StateDead
{
    ignores TakeDamage, AltFire, Fire;

    function BeginState()
    {
        local float fAnimRate;

        // End:0x1A
        if(Director != none)
        {
            Director.OnPlayersDeath();
        }
        fAnimRate = 1.0000000;
        // End:0x39
        if(bClubDeath)
        {
            fAnimRate = 1.5000000;
        }
        Velocity.X = 0.0000000;
        Velocity.Y = 0.0000000;
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        __NFUN_259__('faint', fAnimRate, 0.2000000);
        // End:0x99
        if(bClubDeath)
        {
            AnimFrame = 36.0000000 / 151.0000000;
        }
        return;
    }

    function Vector FindFaintLocation()
    {
        local float D;
        local Vector N, V, vLast, vSave, vDest;

        local float CheckDist;

        CheckDist = 70.0000000;
        D = CheckDist;
        vSave = Location;
        N = -int(Rotation);
        vDest = Location + (N * CheckDist);
        V = Location;
        J0x53:

        vLast = V;
        V += (N * byte(10));
        MoveSmooth(N * byte(10));
        // End:0x99
        if(Location != V)
        {
            V = vLast;            
        }
        else
        {
            D -= byte(10);
            // End:0x53
            if(!(D <= byte(0)))
                goto J0x53;
        }
        // End:0xD1
        if(D <= byte(0))
        {
            D = 0.0000000;
            V = vDest;
        }
        SetLocation(vSave);
        // End:0xF1
        if(D < byte(20))
        {
            D = 20.0000000;
        }
        N = -N;
        V = Location;
        J0x109:

        vLast = V;
        V += (N * byte(10));
        MoveSmooth(N * byte(10));
        // End:0x14F
        if(Location != V)
        {
            V = vLast;            
        }
        else
        {
            MoveSmooth(vect(0.0000000, 0.0000000, -20.0000000));
            // End:0x18B
            if((V.Z - Location.Z) > byte(19))
            {
                V = vLast;                
            }
            else
            {
                SetLocation(V);
                D -= byte(10);
                // End:0x109
                if(!(D <= byte(0)))
                    goto J0x109;
            }
        }
        SetLocation(vSave);
        return V;
        return;
    }
Begin:

    RotationRate.Yaw = 0;
    AccelRate = 70.0000000;
    // End:0x39
    if(!bInstantDeath)
    {
        PlayDeathEmoteSound();
        Sleep(0.6660000);
        MoveTo(FindFaintLocation());
    }
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    // End:0x73
    if(bInstantDeath)
    {
        Sleep(0.5000000);        
    }
    else
    {
        FinishAnim();
        Sleep(0.5000000);
    }
    // End:0x8F
    if(bSlowDeath)
    {
        Sleep(1.5000000);
    }
Loop:


    // End:0xB0
    if(bAllowHeroToDie)
    {
        Level.Game.RestartGame();
    }
    Sleep(0.1000000);
    goto 'Loop';
    stop;    
}

state stateInactive
{    stop;
}

state LookAtActor
{Begin:

    Enable('Tick');
    CurrIdleAnimName = GetCurrIdleAnimName();
    __NFUN_260__(CurrIdleAnimName);
Loop:


    Sleep(0.1000000);
    goto 'Loop';
    stop;        
}

state wingspell
{
    function Tick(float DeltaTime)
    {
        return;
    }

    exec function AltFire(optional float f)
    {
        // End:0x2F
        if(!HProp(focusActor).lockSpell)
        {
            HProp(focusActor).bStopLevitating = true;
        }
        return;
    }

    function Fire(optional float f)
    {
        // End:0x2F
        if(!HProp(focusActor).lockSpell)
        {
            HProp(focusActor).bStopLevitating = true;
        }
        return;
    }

    function EndState()
    {
        HProp(focusActor).bStopLevitating = true;
        return;
    }
Begin:

    Enable('Tick');
    CurrIdleAnimName = GetCurrIdleAnimName();
    __NFUN_260__(CurrIdleAnimName);
    SetPhysics(5);
    Sleep(0.1000000);
Loop:


    lookhere = focusActor.Location;
    lookhere.Z = Location.Z;
    FinishRotation(lookhere);
    ViewRotation = Rotation;
    // End:0x83
    if(bSkipKeyPressed)
    {
        HProp(focusActor).bStopLevitating = true;
    }
    __NFUN_259__('Cast');
    Sleep(0.3000000);
    goto 'Loop';
    stop;        
}

state Mounting
{
    function BeginState()
    {
        DebugState();
        super.BeginState();
        return;
    }
    stop;
}

state MountFinish
{
    function BeginState()
    {
        DebugState();
        super.BeginState();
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

    function EndState()
    {
        local int I;

        super.EndState();
        I = 0;
        J0x0D:

        // End:0x5F [Loop If]
        if(I <= 2)
        {
            // End:0x55
            if(TrailingChar[I] != none)
            {
                TrailingChar[I].bCanIdleWander = TrailingChar[I].default.bCanIdleWander;
            }
            I++;
            // [Loop Continue]
            goto J0x0D;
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
    CurrIdleAnimName = GetCurrIdleAnimName();
    __NFUN_259__(CurrIdleAnimName, 1.0000000, 0.2000000);
    OnEvent('ClimbDone');
    // End:0xA6
    if(((IsLeadChar()) && TrailingChar[0] != none) && bDoingMountThatTCsShouldFollow)
    {
        StateToGotoAfterMount = 'WalkForwardAfterMount';
        TrailingChar[0].bReadyToJump = true;
    }
    GotoNextState();
    stop;            
}

state WalkForwardAfterMount
{Begin:

    DoRunTo(Location + ((int(Rotation) * DistanceOffset) * 0.8500000),,,,,,, 'WalkForwardAfterMount2');
    stop;            
}

state WalkForwardAfterMount2
{Begin:

    GotoState('PlayerWalking');
    stop;                
}

state statePickBitOfGoyle
{Begin:

    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    StopAllMusic(0.0000000);
    PlayMusic("sm_Ingredient_Success_Music", 0.0000000);
    __NFUN_259__('PickBitOfGoyle', 1.0000000, 0.2000000);
    FinishAnim();
    bFinishPickBitOfGoyle = true;
    GotoState('PlayerWalking');
    stop;        
}

state ChessDeath
{Begin:

    DebugState();
    KillHero(true);
    stop;        
}

state CelebrateCardSet
{
    event BeginState()
    {
        nCelebrateProgress = 0;
        return;
    }

    event EndState()
    {
        // End:0x40
        if(nCelebrateProgress < 1)
        {
            // End:0x40
            if(bCelebrateBronze)
            {
                __NFUN_264__(HealthBoostSound);
                GetHealthStatusItem().IncrementCountPotential(StatusItemHealth(GetHealthStatusItem()).nUnitsPerIcon);
            }
        }
        // End:0x66
        if(nCelebrateProgress < 2)
        {
            Cam.SetCameraMode(Cam.2);
        }
        return;
    }
Begin:

    Cam.SetCameraMode(Cam.8);
    Cam.CamTarget.SetAttachedTo(self);
    Cam.SetSyncPosWithTarget(true);
    Cam.SetSyncRotWithTarget(false);
    Cam.SetZOffset(25.0000000);
    Cam.SetPitch(-6000.0000000);
    Cam.SetDistance(100.0000000);
    Cam.SetRotStepYaw(-12288.0000000);
    __NFUN_259__('celebrate', 1.0000000, 0.2000000);
    // End:0xF2
    if(bCelebrateBronze)
    {
        Sleep(1.5000000);
        __NFUN_264__(HealthBoostSound);
        GetHealthStatusItem().IncrementCountPotential(StatusItemHealth(GetHealthStatusItem()).nUnitsPerIcon);
    }
    nCelebrateProgress = 1;
    FinishAnim();
    Cam.SetCameraMode(Cam.2);
    nCelebrateProgress = 2;
    J0x11E:

    // End:0x149 [Loop If]
    if(bool(Cam.CameraMode) == bool(Cam.8))
    {
        Sleep(0.1000000);
        // [Loop Continue]
        goto J0x11E;
    }
    GotoState('PlayerWalking');
    stop;            
}

state IdleWander
{
    function BeginState()
    {
        // End:0x17
        if(WanderGroundSpeed > byte(0))
        {
            GroundSpeed = WanderGroundSpeed;
        }
        bCanJump = false;
        RotationRate.Yaw = bool(byte(default.RotationRate.Yaw) * IdleRotationRateScale);
        return;
    }

    function Tick(float DeltaTime)
    {
        // End:0x2E
        if((LeadChar.GetStateName() == 'Mounting') || !ActorReachable(LeadChar))
        {
            GotoState('PlayerWalking');
            return;
        }
        super(Actor).Tick(DeltaTime);
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        StopMoving();
        GotoState('IdleWander', 'AbortTurn');
        return;
    }

    function Bump(Actor Other)
    {
        StopMoving();
        GotoState('IdleWander', 'AbortTurn');
        return;
    }

    function SetTurn()
    {
        local float YawErr;
        local Actor HitActor;
        local Vector HitNormal, HitLocation, RandomDir;

        RandomDir = VRand();
        RandomDir.Z = 0.0000000;
        // End:0x69
        if(VSize(LeadChar.Location - Destination) > IdleWanderRadius)
        {
            Destination = Location + (WanderTowardsLeadCharDistance * Normal(LeadChar.Location - Location));
            return;            
        }
        else
        {
            Destination = Location + (WanderDistance * RandomDir);
        }
        DesiredRotation = Rotator(Destination - Location);
        DesiredRotation.Yaw = DesiredRotation.Yaw & 65535;
        YawErr = byte(bool(byte(DesiredRotation.Yaw - (Rotation.Yaw & 65535))) & 65535);
        // End:0x185
        if((YawErr > byte(16384)) && YawErr < byte(49151))
        {
            // End:0x12F
            if(YawErr > byte(32768))
            {
                DesiredRotation.Yaw = DesiredRotation.Yaw + 16384;                
            }
            else
            {
                DesiredRotation.Yaw = DesiredRotation.Yaw - 16384;
            }
            Destination = Location + (WanderDistance * int(DesiredRotation));
            HitActor = Trace(HitLocation, HitNormal, Destination, Location);            
        }
        else
        {
            HitActor = Trace(HitLocation, HitNormal, Destination, Location, true);
        }
        // End:0x210
        if(((HitActor != none) || VSize(Destination - LeadChar.Location) < byte(48)) || !PointReachable(Destination))
        {
            DesiredRotation.Yaw = Rotation.Yaw;
            PlayWaiting(IdleWanderTweenTime);
            StopMoving();
            GotoState('IdleWander', 'AbortTurn');
        }
        return;
    }

    function EndState()
    {
        bCanJump = true;
        JumpZ = default.JumpZ;
        RotationRate = default.RotationRate;
        GroundSpeed = default.GroundSpeed;
        return;
    }

    function OnIdleWanderGotToMoveDest()
    {
        return;
    }
AbortTurn:

    PlayWaiting(IdleWanderTweenTime);
    Sleep(0.2500000);
    goto 'Turn';
Begin:


    SetPhysics(1);
WanderLoop:


    goto 'Turn';
Moving:


    TweenToWalking(1.5000000);
    Enable('Bump');
    MoveTo(Destination);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    OnIdleWanderGotToMoveDest();
    goto 'WanderLoop';
Turn:


    PlayWaiting(IdleWanderTweenTime);
    // End:0xA0
    if(FRand() < WanderPauseOdds)
    {
        PlayWaiting(IdleWanderTweenTime);
        StopMoving();
        Sleep(WanderPauseDuration);
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    }
    SetTurn();
    // End:0x12E
    if(bUseStepTurnAnims)
    {
        // End:0xF0
        if((RotationDir(Rotation.Yaw, Rotator(vLeadCharSaveLoc2 - Location).Yaw)) < -5000)
        {
            __NFUN_260__('PivotLeft', 1.0000000, 1.0000000);            
        }
        else
        {
            // End:0x12E
            if((RotationDir(Rotation.Yaw, Rotator(vLeadCharSaveLoc2 - Location).Yaw)) > 5000)
            {
                __NFUN_260__('PivotRight', 1.0000000, 1.0000000);
            }
        }
    }
    FinishRotation(Destination);
    goto 'Moving';
    stop;            
}

state PlayerWalking
{
    ignores PlayerTick, Landed, TakeDamage, HitWall, Bump, UnTouch, 
	    Touch;

    function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x1E
        if(NewZone.bWaterZone)
        {
            SetPhysics(3);
            GotoState('PlayerSwimming');
        }
        return;
    }

    function AnimEnd()
    {
        local name MyAnimGroup;

        bAnimTransition = false;
        bJustFired = false;
        bJustAltFired = false;
        // End:0x125
        if(bool(Physics) == bool(1))
        {
            MyAnimGroup = MyGetAnimGroup(AnimSequence);
            // End:0x9E
            if(((Velocity.X * Velocity.X) + (Velocity.Y * Velocity.Y)) < byte(1000))
            {
                // End:0x88
                if(MyAnimGroup == 'Waiting')
                {
                    PlayWaiting();                    
                }
                else
                {
                    bAnimTransition = true;
                    TweenToWaiting(0.4000000);
                }                
            }
            else
            {
                // End:0xE6
                if(bIsWalking)
                {
                    // End:0xDD
                    if((MyAnimGroup == 'Waiting') || MyAnimGroup == 'Landing')
                    {
                        TweenToWalking(0.4000000);
                        bAnimTransition = true;                        
                    }
                    else
                    {
                        PlayWalking();
                    }                    
                }
                else
                {
                    // End:0x11C
                    if((MyAnimGroup == 'Waiting') || MyAnimGroup == 'Landing')
                    {
                        bAnimTransition = true;
                        TweenToRunning(0.4000000);                        
                    }
                    else
                    {
                        PlayRunning();
                    }
                }
            }            
        }
        else
        {
            PlayInAir();
        }
        return;
    }

    function StartAiming(bool in_bHeroUsingSword)
    {
        local Actor FActor;

        // End:0x1A
        if(AreInClickableMode())
        {
            ClickablePageDir.OnMouseClick();
            return;
        }
        // End:0x54
        if((bool(Cam.CameraMode) == bool(Cam.10)) || Cam.GetStateName() == 'StateTransitionToFollow')
        {
            return;
        }
        // End:0x140
        if(!bIsAiming && CarryingActor == none)
        {
            TurnOnCastingVars(in_bHeroUsingSword);
            bJustFired = false;
            bJustAltFired = false;
            HPConsole(Player.Console).bSpaceReleased = false;
            HPConsole(Player.Console).bSpacePressed = false;
            // End:0xD2
            if(in_bHeroUsingSword)
            {                
            }
            else
            {
                StartAimSoundFX();
                makeTarget();
            }
            HeroAnimChannel.GotoStateCasting(in_bHeroUsingSword);
            HeroAnimType = 1;
            // End:0x140
            if(IsLeadChar())
            {
                // End:0x122
                if(TrailingChar[0] != none)
                {
                    TrailingChar[0].OnLeadCharStartAiming();
                }
                // End:0x140
                if(TrailingChar[1] != none)
                {
                    TrailingChar[1].OnLeadCharStartAiming();
                }
            }
        }
        return;
    }

    function Tick(float dtime)
    {
        // End:0x54
        if(LeadChar != none)
        {
            // End:0x49
            if(bool(Physics) == bool(2))
            {
                Velocity -= ((Normal(Velocity * vect(1.0000000, 1.0000000, 0.0000000)) * byte(300)) * dtime);                
            }
            else
            {
                TickTCMovement(dtime);
            }
        }
        PlayerTick(dtime);
        SetTCYaw();
        return;
    }

    function TickTCMovement(float dtime)
    {
        local float D;
        local bool bMove;
        local float tolerance;
        local bool bMoveTowards;
        local float fDistFromLeadChar, fDistFromTargetLoc;

        vTargetLoc = GetTargetLoc(iWhichTarget);
        fDistFromLeadChar = VSize2D(LeadChar.Location - Location);
        fDistFromTargetLoc = VSize2D(vTargetLoc - Location);
        // End:0xE3
        if(bUseDistFromLeadCharForMovement)
        {
            D = fDistFromLeadChar;
            // End:0xE0
            if((DistanceOffset - Target2dTolerance) > byte(10 * 2))
            {
                cm("******** BAD BAD. Make sure DistanceOffset is smaller than Target2dTolerance by at least 10 units.");
            }            
        }
        else
        {
            D = fDistFromTargetLoc;
        }
        tolerance = Target2dTolerance;
        // End:0x116
        if(LeadCharToleranceTowards > byte(0))
        {
            // End:0x116
            if(LeadCharMovingTowardsMe())
            {
                bMoveTowards = true;
            }
        }
        bOutsideOfTolerance = D > tolerance;
        // End:0x195
        if((bOutsideOfTolerance || bMoveTowards) || TCMoveToTargetLocTimer > byte(0))
        {
            bTCWantsToMove = true;
            TCWaitToMoveTimer += dtime;
            // End:0x179
            if(TCWaitToMoveTimer < TCWaitToMoveTimeOut)
            {
                bMove = false;                
            }
            else
            {
                bMove = true;
            }
            // End:0x192
            if(bMoveTowards)
            {
                bMove = true;
            }            
        }
        else
        {
            bTCWantsToMove = false;
        }
        // End:0x1D9
        if(bMove && fDistFromTargetLoc > byte(10))
        {
            SetMovementVars(bMoveTowards, fDistFromLeadChar);
            SetGroundSpeed(D, tolerance);            
        }
        else
        {
            aForward = 0.0000000;
            aStrafe = 0.0000000;
        }
        TCMoveToTargetLocTimer -= dtime;
        // End:0x221
        if((TCMoveToTargetLocTimer <= byte(0)) || D <= byte(10))
        {
            TCMoveToTargetLocTimer = 0.0000000;
        }
        DontFaceMoveDirTimer -= dtime;
        // End:0x244
        if(DontFaceMoveDirTimer <= byte(0))
        {
            DontFaceMoveDirTimer = 0.0000000;
        }
        return;
    }

    function SetTCYaw()
    {
        // End:0x0F
        if(DontFaceMoveDirTimer > byte(0))
        {            
        }
        else
        {
            // End:0x4C
            if(LeadChar.OnlyOneTrailingChar())
            {
                // End:0x49
                if(VSize2D(Velocity) > byte(1))
                {
                    DesiredRotation.Yaw = Rotator(Velocity).Yaw;
                }                
            }
            else
            {
                DesiredRotation.Yaw = Rotator(LeadChar.Location - ((LeadChar.TrailingChar[0].vTargetLoc + LeadChar.TrailingChar[1].vTargetLoc) / byte(2))).Yaw;
            }
        }
        return;
    }

    function SetGroundSpeed(float D, float tolerance)
    {
        local bool bLeadCharMovingTowardsTarget;

        bLeadCharMovingTowardsTarget = (Normal(LeadChar.Velocity) Dot Normal(vTargetLoc - LeadChar.Location)) > 0.7000000;
        // End:0x10F
        if(((D > (tolerance + Target2dOuterToleranceDelta)) || (((vTargetLoc - Location) * vect(1.0000000, 1.0000000, 0.0000000)) Dot ((LeadChar.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000))) < byte(0)) || bLeadCharMovingTowardsTarget)
        {
            GroundSpeed = default.GroundRunSpeed * __NFUN_1033__(1.1000000, 1.2000000);
            // End:0xD3
            if(bLeadCharMovingTowardsTarget)
            {
                GroundSpeed *= 1.3000000;
            }
            // End:0x10C
            if(D > (tolerance + Target2dOuterToleranceDelta))
            {
                GroundSpeed *= (byte(1) + ((D - (tolerance + Target2dOuterToleranceDelta)) / byte(150)));
            }            
        }
        else
        {
            // End:0x150
            if(D < (tolerance + byte(5)))
            {
                GroundSpeed = default.GroundRunSpeed * __NFUN_1033__(0.8500000, 0.9000000);
                Target2dOuterToleranceDelta = __NFUN_1033__(12.0000000, 20.0000000);
            }
        }
        return;
    }

    function float FClampScale(float f, float c1, float c2, float s1, float S2)
    {
        return (((FClamp(f, c1, c2) - c1) / (c2 - c1)) * (S2 - s1)) + s1;
        return;
    }

    function SetMovementVars(bool bMoveTowards, float fDistFromLeadChar)
    {
        local Vector vToTargetN, vToTargetSide, vForward, vSide;
        local float f;
        local Vector vAccel;
        local float D;

        // End:0x93
        if(bMoveTowards)
        {
            vToTargetN = Normal(LeadChar.Acceleration);
            vToTargetSide = Normal(vToTargetN Cross (Location - LeadChar.Location)) Cross vToTargetN;
            D = FClampScale(fDistFromLeadChar, 30.0000000, 70.0000000, 3.0000000, 0.2500000);
            vAccel = ((vToTargetN * D) + vToTargetSide) * byte(10000);            
        }
        else
        {
            vToTargetN = Normal((vTargetLoc - Location) * vect(1.0000000, 1.0000000, 0.0000000));
            vToTargetSide = vToTargetN Cross vect(0.0000000, 0.0000000, 1.0000000);
            vAccel = vToTargetN * byte(10000);
            fCharDodgeDistInner = (LeadChar.CollisionRadius + CollisionRadius) - 0.1000000;
            fCharDodgeDistOuter = fCharDodgeDistInner + byte(20);
            D = VSize2D(LeadChar.Location - Location);
            // End:0x17D
            if((D > fCharDodgeDistInner) && D < fCharDodgeDistOuter)
            {
                vAccel += (GetAccelForCharDodge(vTargetLoc, vAccel, D, fCharDodgeDistInner, fCharDodgeDistOuter));
            }
        }
        vAccel += (GetAccelForObstructionDodge(vAccel));
        vForward = Normal(int(Rotation) * vect(1.0000000, 1.0000000, 0.0000000));
        vSide = vForward Cross vect(0.0000000, 0.0000000, 1.0000000);
        aForward = vAccel Dot vForward;
        aStrafe = vAccel Dot -vSide;
        return;
    }

    function Vector GetAccelForCharDodge(Vector vTarget, Vector vAccel, float DistFromChar, float fInner, float fOuter)
    {
        local Vector V, v2;
        local float f;
        local Vector vnToTarget;

        V = Normal((LeadChar.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000));
        vnToTarget = Normal((vTarget - Location) * vect(1.0000000, 1.0000000, 0.0000000));
        f = vnToTarget Dot V;
        v2 = Normal(vnToTarget Cross V);
        v2 = -v2 Cross V;
        v2 *= f;
        v2 *= (Square(DistFromChar - fOuter) / (DistFromChar - fInner));
        v2 *= byte(100);
        return v2;
        return;
    }

    function Vector GetAccelForObstructionDodge(Vector vAccel)
    {
        local Vector v2, vHitLocation;
        local Actor A;
        local Vector vHitNormal;
        local float f1, f2, D;

        A = Trace2(vHitLocation, vHitNormal, vTargetLoc, Location, false, Vec(CollisionRadius, CollisionRadius, CollisionHeight));
        D = VSize2D(vHitLocation - Location);
        f1 = -0.1000000;
        f2 = f1 + byte(15);
        // End:0xE7
        if((A != none) && D < f2)
        {
            v2 = vHitNormal Cross vect(0.0000000, 0.0000000, 1.0000000);
            // End:0xB7
            if(iWhichTarget == 1)
            {
                v2 = -v2;
            }
            v2 *= (Square(D - f2) / (D - f1));
            v2 *= byte(100);            
        }
        else
        {
            v2 = vect(0.0000000, 0.0000000, 0.0000000);
        }
        return v2;
        return;
    }

    function ProcessFalling(float DeltaTime)
    {
        local float fLastTimeInAir;

        // End:0xDC
        if(bool(Physics) == bool(2))
        {
            // End:0x3F
            if(bool(eLastPhysState) != bool(2))
            {
                fFallingZ = Location.Z;
                fHighestZ = Location.Z;                
            }
            else
            {
                // End:0x63
                if(fHighestZ < Location.Z)
                {
                    fHighestZ = Location.Z;
                }
            }
            fLastTimeInAir = fTimeInAir;
            fTimeInAir += DeltaTime;
            // End:0xB3
            if(!bPlayedFallSound && fTimeInAir > 1.5000000)
            {
                bPlayedFallSound = true;
                // End:0xB3
                if(AnimFalling != SpongifyFallAnim)
                {
                    PlayFallDeepEmoteSound();
                }
            }
            // End:0xD9
            if((fLastTimeInAir <= 0.3500000) && fTimeInAir > 0.3500000)
            {
                PlayInAir();
            }            
        }
        else
        {
            bPlayedFallSound = false;
            fTimeInAir = 0.0000000;
            vLastGroundPosition = Location;
            vYawAtLastGroundPosition = Rotation.Yaw;
        }
        eLastPhysState = Physics;
        return;
    }

    function JumpOffPawn()
    {
        fTimeInAir = 0.0000000;
        super(PlayerPawn).JumpOffPawn();
        return;
    }

    function PlayerMove(float DeltaTime)
    {
        local Vector X, Y, Z, NewAccel;
        local Actor.EDodgeDir OldDodge, DodgeMove;
        local Rotator OldRotation, CamRot;
        local float Speed2D;
        local bool bSaveJump;
        local name AnimGroupName;

        // End:0x35
        if(bReverseInput)
        {
            aForward = Abs(aForward * byte(2));
            aTurn = -aTurn;
            aStrafe = -aStrafe;
        }
        aForward *= 0.0800000;
        // End:0x7F
        if(((bool(Physics) == bool(2)) || bLockedOnTarget) || bFixedFaceDirection)
        {
            aStrafe *= 0.0800000;
            aTurn = 0.0000000;            
        }
        else
        {
            aStrafe *= 0.0800000;
            aTurn *= 0.2400000;
        }
        aLookUp *= byte(0);
        aSideMove *= 0.1000000;
        // End:0xCB
        if(bKeepStationary)
        {
            aForward = 0.0000000;
            aStrafe = 0.0000000;
        }
        // End:0xEE
        if(bLockedOnTarget || bFixedFaceDirection)
        {
            NewAccel = ProcessAccel();            
        }
        else
        {
            GetAxes(Rotation, X, Y, Z);
            // End:0x197
            if(bScreenRelativeMovement)
            {
                GetAxes(Cam.Rotation, X, Y, Z);
                NewAccel = (aForward * X) + (aSideMove * Y);
                // End:0x194
                if(NewAccel != vect(0.0000000, 0.0000000, 0.0000000))
                {
                    CamRot = Cam.Rotation;
                    CamRot.Pitch = 0;
                    ScreenRelativeMovementYaw = Rotator(NewAccel).Yaw;
                }                
            }
            else
            {
                NewAccel = (aForward * X) + (aStrafe * Y);
                // End:0x23C
                if(bool(Cam.CameraMode) == bool(Cam.10))
                {
                    NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
                    TurnHarryToFollowActor(0.0000000);
                    FollowActor(Cam.FollowCamActor).aForward = aForward;
                    FollowActor(Cam.FollowCamActor).aStrafe = aStrafe;                    
                }
                else
                {
                    // End:0x2B7
                    if(Cam.GetStateName() == 'StateTransitionToFollow')
                    {
                        NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
                        TurnHarryToFollowActor(0.0000000);
                        FollowActor(Cam.FollowCamActor).aForward = 0.0000000;
                        FollowActor(Cam.FollowCamActor).aStrafe = 0.0000000;                        
                    }
                    else
                    {
                        FollowActor(Cam.FollowCamActor).aForward = 0.0000000;
                        FollowActor(Cam.FollowCamActor).aStrafe = 0.0000000;
                    }
                }
                // End:0x311
                if(bInDuelingMode)
                {
                    NewAccel *= byte(1000000);
                }
            }
        }
        // End:0x349
        if(bHeroUsingSword)
        {
            GroundSpeed = GroundRunSpeed * (1.0000000 - (0.9000000 * baseWand(Weapon).ChargingLevel()));
        }
        // End:0x36D
        if((aForward != byte(0)) && !bIsAiming)
        {
            bHeroMovingNotAiming = true;            
        }
        else
        {
            bHeroMovingNotAiming = false;
        }
        NewAccel.Z = 0.0000000;
        AnimGroupName = __NFUN_293__(AnimSequence);
        OldRotation = Rotation;
        ProcessMove(DeltaTime, NewAccel, DodgeMove, OldRotation - Rotation);
        // End:0x418
        if(Cam.IsInState('StateStandardCam'))
        {
            // End:0x418
            if((bHeroMovingNotAiming && bAutoCenterCamera) && !bInDuelingMode)
            {
                // End:0x418
                if(AnimFalling != SpongifyFallAnim)
                {
                    Cam.SetPitch(-1500.0000000);
                }
            }
        }
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        local Vector OldAccel;
        local float Speed;

        OldAccel = Acceleration;
        Acceleration = NewAccel;
        bIsTurning = Abs(byte(DeltaRot.Yaw) / DeltaTime) > byte(5000);
        // End:0xB8
        if(bJustAltFired || bJustFired)
        {
            cm(((" SETTING VELOCITY TO ZERO !!! bJustAltFired " $ string(bJustAltFired)) $ " bJustFired ") $ string(bJustFired));
            Velocity = vect(0.0000000, 0.0000000, 0.0000000);
            return;
        }
        // End:0xCF
        if(bPressedJump)
        {
            DoJump();
            bPressedJump = false;
        }
        // End:0x1BF
        if(bool(Physics) == bool(1))
        {
            Speed = VSize2D(Velocity);
            // End:0x1BF
            if((!bAnimTransition || AnimFrame > byte(0)) && !(AnimSequence == HeroAnims[bool(HeroAnimSet)].Land) && (Speed < byte(5)) || VSize2D(Acceleration) == byte(0))
            {
                // End:0x1AC
                if(((Acceleration != vect(0.0000000, 0.0000000, 0.0000000)) && Speed > byte(1)) || (Acceleration == vect(0.0000000, 0.0000000, 0.0000000)) && Speed > byte(25))
                {
                    bAnimTransition = true;
                    TweenToRunning(0.4000000);                    
                }
                else
                {
                    bAnimTransition = true;
                    TweenToWaiting(0.4000000);
                }
            }
        }
        return;
    }

    function BeginState()
    {
        DebugState();
        // End:0x17
        if(Mesh == none)
        {
            SetMesh();
        }
        WalkBob = vect(0.0000000, 0.0000000, 0.0000000);
        DodgeDir = 0;
        bIsCrouching = false;
        bIsTurning = false;
        bPressedJump = false;
        // End:0x5D
        if(bool(Physics) != bool(2))
        {
            SetPhysics(1);
        }
        // End:0x6B
        if(!__NFUN_282__())
        {
            PlayWaiting();
        }
        return;
    }

    function EndState()
    {
        WalkBob = vect(0.0000000, 0.0000000, 0.0000000);
        bIsCrouching = false;
        StopAiming();
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        Velocity *= vect(0.0000000, 0.0000000, 1.0000000);
        CurrIdleAnimName = GetCurrIdleAnimName();
        __NFUN_260__(CurrIdleAnimName,, 0.4000000,, HeroAnimType);
        return;
    }
    stop;
}

state GameEnded
{
    ignores Died, TakeDamage, KilledBy;
    stop;
}

state waitForDeath
{Begin:

    DebugState();
Loop:


    // End:0x50
    if(Abs(VSize(Location - bustedBy.Location)) < byte(150))
    {
        MoveTo(Location);
        CurrFidgetAnimName = GetCurrFidgetAnimName();
        __NFUN_259__(CurrFidgetAnimName, 1.0000000, 0.2000000);        
    }
    else
    {
        MoveToward(bustedBy);
        __NFUN_260__(HeroAnims[bool(HeroAnimSet)].run);
    }
    goto 'Loop';
    stop;    
}

state exittoMenu
{Begin:

    Level.Game.RestartGame();
    GotoState('Herofrozen');
    stop;                
}

state Herofrozen
{
    ignores AltFire, Fire;

    function BeginState()
    {
        return;
    }

    function EndState()
    {
        return;
    }
    stop;
}

state stateCutIdle
{
    function BeginState()
    {
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        CurrIdleAnimName = GetCurrIdleAnimName();
        __NFUN_260__(CurrIdleAnimName, 1.0000000, 0.2000000);
        return;
    }
    stop;
}

defaultproperties
{
    HeroLandAnimRate=1.0000000
    SiblingOffset(0)=(X=-70.0000000,Y=50.0000000,Z=-40.0000000)
    SiblingOffset(1)=(X=-70.0000000,Y=-40.0000000,Z=0.0000000)
    DegreeOffsetFromBehind=30.0000000
    DegreeOffsetFromBehindFight=80.0000000
    DistanceOffset=65.0000000
    DistanceOffsetFight=105.0000000
    Target2dTolerance=10.0000000
    Target2dOuterToleranceDelta=15.0000000
    Target2dToleranceFight=10.0000000
    Target2dOuterToleranceDeltaFight=5.0000000
    IdleMonitorTimeOut=2.0000000
    AccelMonitorTimeOut=1.0000000
    IdleWanderRadius=96.0000000
    WanderGroundSpeed=45.0000000
    WanderPauseOdds=0.4000000
    WanderPauseDuration=5.0000000
    WanderDistance=72.0000000
    WanderTowardsLeadCharDistance=16.0000000
    IdleRotationRateScale=0.7500000
    bAutoQuaff=true
    ShadowClass=Class'HGame.HeroShadow'
    eaid="xa37dd45ffe100bfffcc9753aabac325f07cb3fa231144fe2e33ae4783feead2b8a73ff021fac326df0ef9753ab9cdf6573ddff0312fab0b0ff39779eaff312x"
    turnRate=1000.0000000
    CastAimAnimRate=1.0000000
    CastAimAnimTween=0.2000000
    CastAnimRate=2.0000000
    maxPointsPerHouse=150
    HeroMultipleForGryffindor=3
    DuelRankHero=1
    VisRadiusDefault=3600
    fDamageMultiplier_Easy=1.0000000
    fDamageMultiplier_Medium=2.0000000
    fDamageMultiplier_Hard=3.0000000
    fMinDamageScalar=1.0000000
    CamClass=Class'HGame.BaseCam'
    bTargettingError=true
    bCanCast=true
    SpongifyFallAnim="spongify"
    AnimFalling="'"
    HeroAnims(0)=()
    HeroAnims(1)=()
    HeroAnims(2)=()
    HeroAnims(3)=()
    HeroAnims(4)=()
    HeroAnims(5)=()
    bAllowHeroToDie=true
    ConstrainYawVariance=5500
    iMaxSleepyAnim=6
    fSleepySpeed=50.0000000
    fWebSpeed=145.0000000
    FootOffsetZ=-34.0000000
    bFraserMode=true
    fHighestZ=-999999.0000000
    quidGameResults(0)=()
    quidGameResults(1)=()
    quidGameResults(2)=()
    quidGameResults(3)=()
    quidGameResults(4)=()
    quidGameResults(5)=()
    curWizardDuelRank=10
    lastUnlockedDuelist=8
    iMinHealthAfterDeath=41
    ScreenMouseSpeed=0.0050000
    DesiredSpeed=1.0000000
    Climb32Anim="Climb32"
    Climb64Anim="Climb64"
    Climb96Anim="Climb96"
    Climb96EndAnim="Climb96End"
    GroundSpeed=210.0000000
    GroundJumpSpeed=200.0000000
    AirSpeed=400.0000000
    AccelRate=1024.0000000
    JumpZ=245.0000000
    MaxMountHeight=96.5000000
    AirControl=0.2500000
    BaseEyeHeight=40.7500000
    EyeHeight=40.7500000
    MenuName="Hero"
    bDoEyeBlinks=true
    DefaultFootstepSoundType=2
    DrawType=2
    AmbientGlow=65
    CollisionRadius=15.0000000
    CollisionHeight=42.0000000
    Buoyancy=118.8000000
    RotationRate=(Pitch=0,Yaw=70000,Roll=3072)
}