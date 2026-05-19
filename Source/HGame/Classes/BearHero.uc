class BearHero extends Hero
    config(User);

const FALL_DAMAGE_DISTANCE = 1600;

enum eThrowKodaDirection
{
    ThrowKoda_Forward,              // 0
    ThrowKoda_Back,                 // 1
    ThrowKoda_Right,                // 2
    ThrowKoda_Left                  // 3
};

struct STotemSaveData
{
    var int nTotemId;
    var int bPickedUp;
};

var int FailedPathCount;
var Vector ClimbDestination;
var float ClimbRate;
var Vector LastValidLocation;
var name RespawnTag;
var bool bPathToGoal;
var bool bIsMoving;
var bool bStartMove;
var bool bForwardArrowDown;
var bool bBackArrowDown;
var bool bRightArrowDown;
var bool bLeftArrowDown;
var bool bSpecialNavMode;
var Vector SpecialMoveLocation;
var Actor SpecialMoveActor;
var bool bWaitForLeadChar;
var float CheckReachTime;
var bool bWet;
var int TotalRoarSounds;
var Sound RoarSound[9];
var Sound UseCharmSound;
var int TotalGruntSounds;
var Sound GruntSound[9];
var float ReachTime;
var bool bDebugPath;
var name CurrentLabel;
var string BearHurtSound;
var string BearFallHurtSound;
var string BearSpearHurtSound;
var string BearFallDeadSound;
var string BearHitObstacleSound;
var string BearEasyPullupSound;
var string BearHardPullupSound;
var string BearSpongifySound;
var float fScreenMouseSpeed3D;
var float fScreenMouseSpeed2D;
var bool bFallingDeath;
var input float aMouseW;
var input byte bRoaring;
var input byte bSummonSibling;
var input byte bActionButton;
var Actor SwipableObject;
var name SwipeObjectAnim;
var Actor CachedGoalActor;
var Class<Actor> GatherItemClass;
var name GatherItemTag;
var byte RunMode;
var Vector vNextLocation;
var Vector vPrevLocation;
var AttachedToTargetController MyAttachedController;
var IceRunController MyIceRunController;
var SalmonRunController MySalmonRunController;
var SalmonController MySalmonController;
var float WolfTimer;
var bool bWolfMode;
var(Eagle) Class<ParticleFX> BearToEagleParticleClass[3];
var(Eagle) Class<ParticleFX> EagleToBearParticleClass[3];
var(Eagle) Sound BearToEagleSound;
var(Eagle) Sound EagleToBearSound;
var Class<ParticleFX> TransformParticleClass[3];
var Sound TransformSound;
var(Eagle) float fTransformRotateTime;
var float fTransformRotateTimer;
var(Eagle) float fTransformRotateSpeed;
var Rotator TransformPrevRotation;
var Actor.EPhysics eTransformPrevPhysics;
var Mesh TransformMesh;
var Animation TransformSkelAnim;
var name TransformNextState;
var(Eagle) name EagleTransformAnim;
var(Eagle) name BearTransformAnim;
var name TransformAnim;
var(Eagle) float EagleScale;
var float TransformScale;
var(Eagle) float EagleFlyingSpeed;
var(Eagle) bool bNoEagleClimb;
var(Eagle) name SavedMusicTriggerTag;
var(Eagle) string EagleMusicSong;
var Vector LastNewAccel;
var(Eagle) Vector KenaiOffsetFromEagle;
var(Eagle) Vector KodaOffsetFromEagle;
var GenBear3 ExtraBear;
var(Eagle) float fFlyingHeightOffset;
var(Eagle) float fFlyingLookAtDistance;
var float fOrigCamLookAtDistance;
var float fFlyingHeight;
var bool bInitialHeightSet;
var float fPrevGroundHeight;
var Vector WaterSurf;
var bool bGatheringItems;
var float TempTimer;
var BearsCombatDirector CombatDirector;
var float MaxFallSpeedBeforeDeath;
var name JumpSuperAnim;
var name JumpLoopAnim;
var name JumpStartAnim;
var name JumpEndAnim;
var int SingleFootSplash;
var int iSalmonInMouth;
var Salmon SalmonInMouth[3];
var bool bStepSoundOne;
var bool bInFishRace;
var float fSaveZVelocity;
var bool bSavedByCharm;
var NewMusicTrigger NewMusicTrigger;
var travel STotemSaveData SpiritTotemSave[6];
var BearHero.eThrowKodaDirection TossKodaDir;
var float TimeToPlayEagleEmote;
var float EagleEmoteStartTime;

function bool IsLeftArrowDown()
{
    return bLeftArrowDown;
    return;
}

function bool IsRightArrowDown()
{
    return bRightArrowDown;
    return;
}

function bool IsUpArrowDown()
{
    return bForwardArrowDown;
    return;
}

function bool IsDownArrowDown()
{
    return bBackArrowDown;
    return;
}

event PreBeginPlay()
{
    super.PreBeginPlay();
    TurnOffSpellCursor();
    return;
}

function PostBeginPlay()
{
    // End:0x41
    if((Director != none) && Director.__NFUN_303__('BearsCombatDirector'))
    {
        CombatDirector = BearsCombatDirector(Director);
        CombatDirector.Initfor(self);
    }
    super.PostBeginPlay();
    IdleNums = 1;
    return;
}

exec function ToggleLedgeCheck()
{
    bExtraLedgeCheck = !bExtraLedgeCheck;
    cm("Extra Ledge Checking is Now: " $ string(bExtraLedgeCheck));
    return;
}

function HandleActionButton()
{
    // End:0xA0
    if((Director == none) || !Director.__NFUN_303__('BearsCombatDirector'))
    {
        // End:0x9D
        if(GetStateName() != 'StateFlyLikeAnEagle')
        {
            cm("BearHero HandleActionButton called SwipeTestSavePoint................");
            SwipeTestSavePoint();
            // End:0x9D
            if(Director != none)
            {
                Director.OnActionKeyPressed();
            }
        }        
    }
    else
    {
        // End:0x106
        if(Director != none)
        {
            cm("BearHero HandleActionButton called With Director.................");
            Director.OnActionKeyPressed();            
        }
        else
        {
            // End:0x11A
            if(GetStateName() != 'StateAttachedToTarget')
            {
                GotoState('Swiping');
            }
        }
    }
    return;
}

event PlayerInput(float DeltaTime)
{
    local float W;

    W = aMouseW;
    BearsCam(Cam).MouseWheelZoom(W, DeltaTime);
    bBackArrowDown = aBaseY < byte(0);
    bForwardArrowDown = aBaseY > byte(0);
    bLeftArrowDown = aBaseX < byte(0);
    bRightArrowDown = aBaseX > byte(0);
    // End:0x7B
    if(bool(bActionButton) == 1)
    {
        HandleActionButton();
    }
    // End:0x117
    if(__NFUN_330__(1) && HPConsole(Player.Console).bDialogBox == true)
    {
        // End:0xDE
        if(BearHud(myHUD).IceRunManager != none)
        {
            BearHud(myHUD).IceRunManager.GetDialogBoxInput();
        }
        // End:0x114
        if(BearHud(myHUD).SalmonRunManager != none)
        {
            BearHud(myHUD).SalmonRunManager.GetDialogBoxInput();
        }        
    }
    else
    {
        // End:0x145
        if(baseConsole(Player.Console).bDebugMode == false)
        {
            super.PlayerInput(DeltaTime);
        }
    }
    // End:0x37D
    if(baseConsole(Player.Console).bDebugMode == true)
    {
        // End:0x17D
        if(bool(bSummonSibling) == 1)
        {
            SummonSibling();            
        }
        else
        {
            // End:0x1CC
            if(__NFUN_330__(49))
            {
                // End:0x1C9
                if((MySalmonRunController != none) && GetStateName() == 'StateAttachedToTarget')
                {
                    // End:0x1C9
                    if(MySalmonRunController == MyAttachedController)
                    {
                        BearsCam(Cam).SetModeByString("chase");
                    }
                }                
            }
            else
            {
                // End:0x21A
                if(__NFUN_330__(50))
                {
                    // End:0x217
                    if((MySalmonRunController != none) && GetStateName() == 'StateAttachedToTarget')
                    {
                        // End:0x217
                        if(MySalmonRunController == MyAttachedController)
                        {
                            BearsCam(Cam).SetModeByString("side");
                        }
                    }                    
                }
                else
                {
                    // End:0x269
                    if(__NFUN_330__(51))
                    {
                        // End:0x266
                        if((MySalmonRunController != none) && GetStateName() == 'StateAttachedToTarget')
                        {
                            // End:0x266
                            if(MySalmonRunController == MyAttachedController)
                            {
                                BearsCam(Cam).SetModeByString("front");
                            }
                        }                        
                    }
                    else
                    {
                        // End:0x2BF
                        if(__NFUN_330__(52))
                        {
                            // End:0x2BC
                            if((MySalmonRunController != none) && GetStateName() == 'StateAttachedToTarget')
                            {
                                // End:0x2BC
                                if(MySalmonRunController == MyAttachedController)
                                {
                                    BearsCam(Cam).SetModeByString("leftshoulder");
                                }
                            }                            
                        }
                        else
                        {
                            // End:0x316
                            if(__NFUN_330__(53))
                            {
                                // End:0x313
                                if((MySalmonRunController != none) && GetStateName() == 'StateAttachedToTarget')
                                {
                                    // End:0x313
                                    if(MySalmonRunController == MyAttachedController)
                                    {
                                        BearsCam(Cam).SetModeByString("rightshoulder");
                                    }
                                }                                
                            }
                            else
                            {
                                // End:0x34A
                                if(__NFUN_330__(71))
                                {
                                    // End:0x347
                                    if(GetStateName() != 'Transform')
                                    {
                                        // End:0x341
                                        if(GetStateName() != 'StateFlyLikeAnEagle')
                                        {
                                            TransformToEagle();                                            
                                        }
                                        else
                                        {
                                            TransformToBear();
                                        }
                                    }                                    
                                }
                                else
                                {
                                    // End:0x372
                                    if(__NFUN_330__(55))
                                    {
                                        BearHero(Level.PlayerHeroActor).SaveBearsGame();                                        
                                    }
                                    else
                                    {
                                        super.PlayerInput(DeltaTime);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return;
}

function bool OkayToSave()
{
    // End:0x45
    if((GetStateName() == 'PlayerWalking') && bool(Physics) == bool(1))
    {
        // End:0x45
        if(((GetHealthCount()) > 0) && !IsInState('StateDead'))
        {
            // End:0x45
            if(!bHeroKilled)
            {
                return true;
            }
        }
    }
    return false;
    return;
}

function CreatePowerRing()
{
    local Rotator ProjRotation2;
    local float ProjRotation;
    local Denahi D;
    local PowerDirectionalRoar MySoundWave;

    D = GetDenahi();
    // End:0x3C
    if(D != none)
    {
        ProjRotation = byte(Rotator(Normal(GetDenahi().Location - Location)).Pitch);
    }
    ProjRotation2 = Rotation;
    // End:0x63
    if(D != none)
    {
        ProjRotation2.Pitch = bool(ProjRotation);
    }
    __NFUN_278__(Class'HGame.BearSoundWave', self,, Location, ProjRotation2);
    MySoundWave = __NFUN_278__(Class'HGame.PowerDirectionalRoar', self,, Location + vect(0.0000000, 0.0000000, 90.0000000), ProjRotation2);
    // End:0xBA
    if(!IsLowerDetail())
    {
        MySoundWave.Timer();
    }
    return;
}

function Denahi GetDenahi()
{
    local Denahi D;

    // End:0x18
    foreach AllActors(Class'HGame.Denahi', D)
    {        
        return D;        
    }    
    return;
}

function RoarRadius()
{
    local Actor A;

    // End:0x20
    if(Director != none)
    {
        BearsCombatDirector(Director).EventRoared(self);
    }
    // End:0x9C
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x65
        if(A.__NFUN_303__('AmbientBugs_Butterfly') && LineOfSightTo(A))
        {
            AmbientBugs_Butterfly(A).ReactToRoar();
        }
        // End:0x9B
        if(A.__NFUN_303__('Chipmunk') && CanSee(A))
        {
            Chipmunk(A).ReactToRoar(self);
        }        
    }    
    return;
}

exec function CamTest()
{
    local BearsCam C;

    // End:0x25
    foreach AllActors(Class'HGame.BearsCam', C)
    {
        C.SetRotTightness(11.0000000);        
    }    
    return;
}

function NotifyRoar()
{
    // End:0x20
    if((CombatDirector != none) && GetStateName() != 'StateTransform')
    {
        CreatePowerRing();
    }
    return;
}

exec function SummonSibling()
{
    return;
}

function Bump(Actor Other)
{
    super.Bump(Other);
    // End:0x1D
    if(HPawn(Other) == none)
    {
        return;
    }
    // End:0x38
    if(!HPawn(Other).bSwipable)
    {
        return;
    }
    // End:0x47
    if(GetStateName() == 'SwipingObject')
    {
        return;
    }
    SwipableObject = Other;
    SwipeObjectAnim = 'swipe';
    GotoState('SwipingObject');
    return;
}

function PlayGruntSound()
{
    local int Index;

    Index = Rand(TotalGruntSounds);
    __NFUN_264__(GruntSound[Index], 5);
    return;
}

function PlayHitObstacleSound()
{
    // End:0x34
    if(BearHitObstacleSound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearHitObstacleSound, Class'Engine.Sound')), 5);
    }
    return;
}

function PlayHurtSound()
{
    // End:0x34
    if(BearHurtSound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearHurtSound, Class'Engine.Sound')), 5);
    }
    return;
}

function PlayFallHurtSound()
{
    // End:0x34
    if(BearFallHurtSound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearFallHurtSound, Class'Engine.Sound')), 5);
    }
    return;
}

function PlayFallDeadSound()
{
    // End:0x34
    if(BearFallDeadSound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearFallDeadSound, Class'Engine.Sound')), 5);
    }
    return;
}

function PlaySpearHurtSound()
{
    // End:0x34
    if(BearSpearHurtSound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearSpearHurtSound, Class'Engine.Sound')), 5);
    }
    return;
}

function PlayRoarSound()
{
    local int Index;

    Index = Rand(TotalRoarSounds);
    __NFUN_264__(RoarSound[Index]);
    return;
}

function bool CurrentAnimHasFootStepSounds()
{
    return false;
    return;
}

function AttachToLeftPaw(Salmon S)
{
    S.SetOwner(self);
    S.AttachToOwner('Body_FLFoot');
    S.rTrailerRotationOffset.Yaw = 12000;
    S.bTrailerSameRotation = true;
    S.bTrailerPrePivot = true;
    S.PrePivot = Vec(0.0000000, 0.0000000, 0.0000000);
    return;
}

function AttachToMouth(Salmon S)
{
    S.SetOwner(self);
    S.AttachToOwner('Body_jaw_control');
    S.bTrailerSameRotation = true;
    S.bTrailerPrePivot = true;
    S.rTrailerRotationOffset.Yaw = 12000;
    S.PrePivot = Vec(-6.0000000, -4.0000000, 5.0000000);
    // End:0xD2
    if((AnimSequence == 'swimEat') || AnimSequence == 'swimstroke')
    {
        S.rTrailerRotationOffset.Yaw = 14500;
        S.rTrailerRotationOffset.Roll = -8000;
    }
    AddSalmon(S);
    return;
}

function bool AddSalmon(Salmon S)
{
    // End:0xAA
    if((iSalmonInMouth < 3) && S != none)
    {
        // End:0x6E
        if(((SalmonInMouth[0] != S) && SalmonInMouth[1] != S) && SalmonInMouth[2] != S)
        {
            SalmonInMouth[iSalmonInMouth] = S;
            iSalmonInMouth++;
            return true;            
        }
        else
        {
            LogInternal(" BearHero AddSalmon() SALMON ALREADY IN MOUTH!! " $ string(S));
        }
    }
    return false;
    return;
}

function Salmon RemoveSalmon()
{
    local Salmon S;

    // End:0x3C
    if(iSalmonInMouth > 0)
    {
        S = SalmonInMouth[iSalmonInMouth - 1];
        SalmonInMouth[iSalmonInMouth - 1] = none;
        iSalmonInMouth--;
        return S;
    }
    return none;
    return;
}

function StatusItem GetCrowTotemStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupCrowTotemPower', Class'HGame.StatusItemCrowTotemPower');
    return;
}

function SetCrowTotemAmount(int iTotem)
{
    local StatusItem siCrowTotem;

    siCrowTotem = GetCrowTotemStatusItem();
    // End:0x2E
    if(siCrowTotem != none)
    {
        siCrowTotem.SetCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting crow totem status item");
    }
    return;
}

function AddCrowTotemAmount(int iTotem)
{
    local StatusItem siCrowTotem;

    siCrowTotem = GetCrowTotemStatusItem();
    // End:0x2E
    if(siCrowTotem != none)
    {
        siCrowTotem.IncrementCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting crow totem status item");
    }
    return;
}

function int GetCrowTotemAmount()
{
    local StatusItem siCrowTotem;

    siCrowTotem = GetCrowTotemStatusItem();
    // End:0x40
    if(siCrowTotem != none)
    {
        return bool(byte(siCrowTotem.nCount) * StatusItemCrowTotemPower(siCrowTotem).fAddTotemPower);        
    }
    else
    {
        LogInternal("Error getting crow totem status item");
        return 0;
    }
    return;
}

function StatusItem GetEagleTotemStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupEagleTotemPower', Class'HGame.StatusItemEagleTotemPower');
    return;
}

function SetEagleTotemAmount(int iTotem)
{
    local StatusItem siEagleTotem;

    siEagleTotem = GetEagleTotemStatusItem();
    // End:0x2E
    if(siEagleTotem != none)
    {
        siEagleTotem.SetCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting Eagle totem status item");
    }
    return;
}

function AddEagleTotemAmount(int iTotem)
{
    local StatusItem siEagleTotem;

    siEagleTotem = GetEagleTotemStatusItem();
    // End:0x2E
    if(siEagleTotem != none)
    {
        siEagleTotem.IncrementCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting Eagle totem status item");
    }
    return;
}

function int GetEagleTotemAmount()
{
    local StatusItem siEagleTotem;

    siEagleTotem = GetEagleTotemStatusItem();
    // End:0x40
    if(siEagleTotem != none)
    {
        return bool(byte(siEagleTotem.nCount) * StatusItemEagleTotemPower(siEagleTotem).fAddTotemPower);        
    }
    else
    {
        LogInternal("Error getting Eagle totem status item");
        return 0;
    }
    return;
}

function StatusItem GetWolfTotemStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupWolfTotemPower', Class'HGame.StatusItemWolfTotemPower');
    return;
}

function SetWolfTotemAmount(int iTotem)
{
    local StatusItem siWolfTotem;

    siWolfTotem = GetWolfTotemStatusItem();
    // End:0x2E
    if(siWolfTotem != none)
    {
        siWolfTotem.SetCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting Wolf totem status item");
    }
    return;
}

function AddWolfTotemAmount(int iTotem)
{
    local StatusItem siWolfTotem;

    siWolfTotem = GetWolfTotemStatusItem();
    // End:0x2E
    if(siWolfTotem != none)
    {
        siWolfTotem.IncrementCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting Wolf totem status item");
    }
    return;
}

function int GetWolfTotemAmount()
{
    local StatusItem siWolfTotem;

    siWolfTotem = GetWolfTotemStatusItem();
    // End:0x40
    if(siWolfTotem != none)
    {
        return bool(byte(siWolfTotem.nCount) * StatusItemWolfTotemPower(siWolfTotem).fAddTotemPower);        
    }
    else
    {
        LogInternal("Error getting Wolf totem status item");
        return 0;
    }
    return;
}

function StartPowerUp()
{
    // End:0x36
    if(BearHud(myHUD).IceRunManager != none)
    {
        BearHud(myHUD).IceRunManager.StartPowerUpCountDown();
    }
    return;
}

function bool IsTurboOn()
{
    // End:0x37
    if(BearHud(myHUD).IceRunManager != none)
    {
        return BearHud(myHUD).IceRunManager.bPowerUp;
    }
    return;
}

function StatusItem GetPowerUpStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupSpeedBoost', Class'HGame.StatusItemSpeedBoost');
    return;
}

function AddPowerUpAmount(int iPower)
{
    local StatusItem siPowerUp;

    siPowerUp = GetPowerUpStatusItem();
    // End:0x2E
    if(siPowerUp != none)
    {
        siPowerUp.IncrementCount(iPower);        
    }
    else
    {
        LogInternal("Error getting power up status item");
    }
    return;
}

function int GetPowerUpAmount()
{
    local StatusItem siPowerUp;

    siPowerUp = GetPowerUpStatusItem();
    // End:0x29
    if(siPowerUp != none)
    {
        return siPowerUp.nCount;        
    }
    else
    {
        LogInternal("Error getting power up status item");
        return 0;
    }
    return;
}

function StatusItem GetSalmonPointsStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupSalmonPoints', Class'HGame.StatusItemSalmonPoints');
    return;
}

function SetSalmonRunScore(int iScore)
{
    local StatusItem siScore;
    local int newCount;

    siScore = GetSalmonPointsStatusItem();
    // End:0x2E
    if(siScore != none)
    {
        siScore.SetCount(iScore);        
    }
    else
    {
        LogInternal("Error getting salmon point status item");
    }
    return;
}

function int GetSalmonAmount()
{
    local StatusItem siScore;

    siScore = GetSalmonPointsStatusItem();
    // End:0x29
    if(siScore != none)
    {
        return siScore.nCount;        
    }
    else
    {
        LogInternal("Error getting salmon point status item");
        return 0;
    }
    return;
}

function StatusItem GetCharmStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupTananasCharm', Class'HGame.StatusItemTananasCharm');
    return;
}

function SetCharmAmount(int iCharm)
{
    local StatusItem siCharm;

    siCharm = GetCharmStatusItem();
    // End:0x2B
    if(siCharm != none)
    {
        siCharm.SetCount(iCharm);
    }
    return;
}

function bool HasCharm()
{
    local StatusItem siCharm;

    // End:0x0D
    if(CombatDirector != none)
    {
        return false;
    }
    siCharm = GetCharmStatusItem();
    // End:0x3F
    if(siCharm != none)
    {
        // End:0x3D
        if(siCharm.nCount > 0)
        {
            return true;            
        }
        else
        {
            return false;
        }
    }
    return;
}

function StatusItem GetHoneycombStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupHoneycomb', Class'HGame.StatusItemHoneycomb');
    return;
}

function SetHoneycombAmount(int Count)
{
    local StatusItem si;

    si = GetHoneycombStatusItem();
    // End:0x2E
    if(si != none)
    {
        si.SetCount(Count);        
    }
    else
    {
        LogInternal("Error getting honeycomb status item");
    }
    return;
}

function int GetHoneycombAmount()
{
    local StatusItem si;

    si = GetHoneycombStatusItem();
    // End:0x29
    if(si != none)
    {
        return si.nCount;        
    }
    else
    {
        LogInternal("Error getting honeycomb status item");
        return 0;
    }
    return;
}

function StatusItem GetBearTotemStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupBearTotemPower', Class'HGame.StatusItemBearTotemPower');
    return;
}

function SetBearTotemAmount(int iTotem)
{
    local StatusItem siTotem;

    siTotem = GetBearTotemStatusItem();
    // End:0x2E
    if(siTotem != none)
    {
        siTotem.SetCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting bear golden totem status item OR you don't have a bear totem");
    }
    return;
}

function bool HasBearTotem()
{
    local StatusItem siTotem;

    siTotem = GetBearTotemStatusItem();
    // End:0x80
    if(siTotem != none)
    {
        // End:0x30
        if(siTotem.nCount > 0)
        {
            return true;            
        }
        else
        {
            LogInternal("Error getting bear golden totem status item OR you don't have a bear totem");
            return false;
        }
    }
    return;
}

function StatusItem GetTigerTotemStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupTIgerTotemPower', Class'HGame.StatusItemTigerTotemPower');
    return;
}

function SetTigerTotemAmount(int iTotem)
{
    local StatusItem siTotem;

    siTotem = GetTigerTotemStatusItem();
    // End:0x2E
    if(siTotem != none)
    {
        siTotem.SetCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting tiger golden totem status item OR you don't have a tiger totem");
    }
    return;
}

function bool HasTigerTotem()
{
    local StatusItem siTotem;

    siTotem = GetTigerTotemStatusItem();
    // End:0x82
    if(siTotem != none)
    {
        // End:0x30
        if(siTotem.nCount > 0)
        {
            return true;            
        }
        else
        {
            LogInternal("Error getting tiger golden totem status item OR you don't have a tiger totem");
            return false;
        }
    }
    return;
}

function StatusItem GetSalmonTotemStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupSalmonTotemPower', Class'HGame.StatusItemSalmonTotemPower');
    return;
}

function SetSalmonTotemAmount(int iTotem)
{
    local StatusItem siTotem;

    siTotem = GetSalmonTotemStatusItem();
    // End:0x2E
    if(siTotem != none)
    {
        siTotem.SetCount(iTotem);        
    }
    else
    {
        LogInternal("Error getting salmon golden totem status item OR you don't have a salmon totem");
    }
    return;
}

function bool HasSalmonTotem()
{
    local StatusItem siTotem;

    siTotem = GetSalmonTotemStatusItem();
    // End:0x84
    if(siTotem != none)
    {
        // End:0x30
        if(siTotem.nCount > 0)
        {
            return true;            
        }
        else
        {
            LogInternal("Error getting salmon golden totem status item OR you don't have a salmon totem");
            return false;
        }
    }
    return;
}

function StatusItem GetDenahiHealthStatusItem()
{
    return managerStatus.GetStatusItem(Class'HGame.StatusGroupDenahiHealth', Class'HGame.StatusItemDenahiHealth');
    return;
}

function AddDenahiHealthAmount(int iHealth)
{
    local StatusItem siDHealth;

    siDHealth = GetDenahiHealthStatusItem();
    // End:0x2E
    if(siDHealth != none)
    {
        siDHealth.IncrementCount(iHealth);        
    }
    else
    {
        LogInternal("Error getting denahi's health status item");
    }
    return;
}

function int GetDenahiHealthAmount()
{
    local StatusItem siDHealth;

    siDHealth = GetDenahiHealthStatusItem();
    // End:0x29
    if(siDHealth != none)
    {
        return siDHealth.nCount;        
    }
    else
    {
        LogInternal("Error getting denahi's health status item");
        return 0;
    }
    return;
}

exec function LeaveState()
{
    GotoState('Empty');
    return;
}

function CopySpecialStatusFromHeroToManager()
{
    local StatusGroupSpiritTotems sgTotems;
    local StatusItemSpiritTotems siTotems;
    local int I;

    sgTotems = StatusGroupSpiritTotems(managerStatus.GetStatusGroup(Class'HGame.StatusGroupSpiritTotems'));
    siTotems = StatusItemSpiritTotems(sgTotems.GetStatusItem(Class'HGame.StatusItemSpiritTotems'));
    I = 0;
    J0x45:

    // End:0x8F [Loop If]
    if(I < 6)
    {
        siTotems.SetTotemData(I, SpiritTotemSave[I].nTotemId, SpiritTotemSave[I].bPickedUp);
        I++;
        // [Loop Continue]
        goto J0x45;
    }
    sgTotems.RemovePickedUpTotemsFromLevel(none);
    return;
}

function CopySpecialStatusFromManagerToHero()
{
    local StatusGroupSpiritTotems sgTotems;
    local StatusItemSpiritTotems siTotems;
    local int I, nId, bPickedUp;

    sgTotems = StatusGroupSpiritTotems(managerStatus.GetStatusGroup(Class'HGame.StatusGroupSpiritTotems'));
    siTotems = StatusItemSpiritTotems(sgTotems.GetStatusItem(Class'HGame.StatusItemSpiritTotems'));
    I = 0;
    J0x45:

    // End:0xA5 [Loop If]
    if(I < 6)
    {
        siTotems.GetTotemData(I, nId, bPickedUp);
        SpiritTotemSave[I].nTotemId = nId;
        SpiritTotemSave[I].bPickedUp = bPickedUp;
        I++;
        // [Loop Continue]
        goto J0x45;
    }
    return;
}

function string getcurrentmap()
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
    return TS;
    return;
}

function PlayBigSplashSound()
{
    switch(Rand(4))
    {
        // End:0x15
        case 0:
            __NFUN_264__(Sound'HPSounds.Events.SR_bear_splash1');
            // End:0x47
            break;
        // End:0x24
        case 1:
            __NFUN_264__(Sound'HPSounds.Events.SR_bear_splash2');
            // End:0x47
            break;
        // End:0x34
        case 2:
            __NFUN_264__(Sound'HPSounds.Events.SR_bear_splash3');
            // End:0x47
            break;
        // End:0x44
        case 3:
            __NFUN_264__(Sound'HPSounds.Events.SR_bear_splash4');
            // End:0x47
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function bool FindBestPathTo(Vector Desired)
{
    local Actor Path;
    local bool bSuccess;

    SetCollisionSize(18.0000000, 39.0000000);
    Path = none;
    Path = FindPathTo(Desired);
    bSuccess = Path != none;
    SetCollisionSize(default.CollisionRadius, default.CollisionHeight);
    // End:0x6D
    if(bSuccess)
    {
        MoveTarget = Path;
        Destination = Path.Location;
        return bSuccess;
    }
    return;
}

function UpdateRotation(float DeltaTime, float maxPitch)
{
    local float fDeltaX;

    fDeltaX = aBaseX * DeltaTime;
    fDeltaX = Cam.LimitMouseDeltaX(fDeltaX);
    DesiredRotation.Yaw += bool(fDeltaX * Cam.CurrentSet.fRotSpeed);
    ViewShake(DeltaTime);
    ViewRotation = DesiredRotation;
    BearsCam(Cam).fBaseX = aBaseX;
    return;
}

function OnClickFocusedActor(Actor clickedActor)
{
    local float Distance, MinDist;

    CachedGoalActor = clickedActor;
    // End:0x110
    if(GetStateName() == 'PlayerWalking')
    {
        Distance = VSize(clickedActor.Location - Location);
        // End:0x57
        if(clickedActor.__NFUN_303__('BearVines'))
        {
            MinDist = 200.0000000;            
        }
        else
        {
            MinDist = 120.0000000;
        }
        // End:0x97
        if((Distance < MinDist) && LineOfSightTo(clickedActor))
        {
            SpecialMoveActor = clickedActor;
            GotoState('PlayerWalking', 'SpecialTurnToActor');
            return;
        }
        bCanJump = false;
        // End:0xD8
        if(ActorReachable(clickedActor))
        {
            SpecialMoveLocation = clickedActor.Location;
            SpecialMoveActor = clickedActor;
            GotoState('PlayerWalking', 'SpecialMoveToActor');            
        }
        else
        {
            SpecialMoveActor = clickedActor;
            SpecialMoveLocation = SpecialMoveActor.Location;
            GotoState('PlayerWalking', 'SpecialPathToActor');
        }
        bCanJump = default.bCanJump;
    }
    return;
}

function OnClickLevel(Vector FocusedHitLocation, Vector FocusedHitNormal)
{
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
        TweenTime = 0.1500000;
    }
    // End:0x3B
    if(TweenTime == byte(0))
    {
        TweenTime = 0.1500000;
    }
    CurrIdleAnimName = GetCurrIdleAnimName();
    // End:0x60
    if(bool(Physics) == bool(3))
    {
        __NFUN_260__('swim');        
    }
    else
    {
        __NFUN_260__(CurrIdleAnimName, 0.4000000 + (0.4000000 * FRand()), TweenTime,, HeroAnimType);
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
    // End:0x3B
    if(__NFUN_282__() && PlayingFidgetAnimation(AnimSequence))
    {
        return;
    }
    CurrIdleAnimName = 'idle_1';
    // End:0x71
    if((AnimSequence == 'runbackRight') || AnimSequence == 'runbackLeft')
    {
        TweenTime = 0.6000000;
    }
    // End:0x8A
    if(bool(Physics) == bool(3))
    {
        __NFUN_260__('swim');        
    }
    else
    {
        __NFUN_260__(CurrIdleAnimName,, TweenTime,, HeroAnimType);
    }
    return;
}

function HandleFallingDeath()
{
    // End:0x36
    if(!HasCharm())
    {
        SetPhysics(0);
        TakeDamage(1000, self, Location, vect(0.0000000, 0.0000000, 0.0000000), 'InfiniteFallingDamage');        
    }
    else
    {
        fTimeInAir = 0.0000000;
        Velocity *= byte(0);
        bFallingDeath = false;
        UseTananasCharm();
    }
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
    // End:0x4F
    if(Region.Zone.bWaterZone)
    {
        __NFUN_260__('swim');
        return;
    }
    GetAxes(Rotation, X, Y, Z);
    // End:0x88
    if(VSize2D(Velocity) > byte(5))
    {
        Dir = Normal(Velocity);        
    }
    else
    {
        Dir = Normal(Acceleration);
    }
    // End:0x1B5
    if((((IsLeadChar()) && (Dir Dot X) < 0.7500000) && Dir != vect(0.0000000, 0.0000000, 0.0000000)) && AnimSequence != JumpEndAnim)
    {
        // End:0x154
        if((Dir Dot X) < -0.7500000)
        {
            // End:0x149
            if((AnimSequence != 'runbackLeft') && AnimSequence != 'runbackRight')
            {
                // End:0x137
                if(FRand() < 0.5000000)
                {
                    __NFUN_260__('runbackLeft', 1.9000000, 1.2000000);                    
                }
                else
                {
                    __NFUN_260__('runbackRight', 1.9000000, 1.2000000);
                }
            }
            bMovingBackwards = true;            
        }
        else
        {
            // End:0x18E
            if((Dir Dot Y) > byte(0))
            {
                __NFUN_260__(HeroAnims[bool(HeroAnimSet)].StrafeRight, 1.9000000, TweenTime,, HeroAnimType);                
            }
            else
            {
                __NFUN_260__(HeroAnims[bool(HeroAnimSet)].StrafeLeft, 1.9000000, TweenTime,, HeroAnimType);
            }
        }        
    }
    else
    {
        // End:0x241
        if((AnimSequence != JumpEndAnim) || !__NFUN_282__())
        {
            // End:0x1F9
            if((AnimSequence == 'runbackRight') || AnimSequence == 'runbackLeft')
            {
                TweenTime = 1.2000000;
            }
            // End:0x227
            if((bool(RunMode) == 0) || !bIsMainPlayer)
            {
                __NFUN_260__('run', 1.2000000, TweenTime);                
            }
            else
            {
                __NFUN_260__('run2', 1.2000000, TweenTime);
            }
            bMovingBackwards = false;
        }
    }
    return;
}

function TweenToWalking(float TweenTime)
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
            __NFUN_260__(HeroAnims[bool(HeroAnimSet)].WalkBack, 0.9000000, 1.2000000,, HeroAnimType);
            bMovingBackwards = true;            
        }
        else
        {
            // End:0x122
            if((Dir Dot Y) > byte(0))
            {
                __NFUN_260__(HeroAnims[bool(HeroAnimSet)].StrafeRight, 1.0000000, TweenTime,, HeroAnimType);                
            }
            else
            {
                __NFUN_260__(HeroAnims[bool(HeroAnimSet)].StrafeLeft, 1.0000000, TweenTime,, HeroAnimType);
            }
        }        
    }
    else
    {
        __NFUN_260__('Walk', 1.0000000, TweenTime,, HeroAnimType);
        bMovingBackwards = false;
    }
    return;
}

exec function Box(int I)
{
    local Pawn p, KodaPawn;

    p = Level.PawnList;
    J0x14:

    // End:0x58 [Loop If]
    if(p != none)
    {
        // End:0x41
        if(p.__NFUN_303__('Koda'))
        {
            KodaPawn = p;
            // [Explicit Break]
            goto J0x58;
        }
        p = p.nextPawn;
        // [Loop Continue]
        goto J0x14;
    }
    J0x58:

    // End:0xAC
    if(I == 1)
    {
        CollideType = 2;
        SetCollisionSize(61.0000000, 34.0000000, 25.0000000);
        KodaPawn.CollideType = 2;
        KodaPawn.SetCollisionSize(29.0000000, 26.0000000, 11.0000000);        
    }
    else
    {
        CollideType = default.CollideType;
        SetCollisionSize(default.CollisionRadius, default.CollisionHeight, 0.0000000);
        KodaPawn.CollideType = default.CollideType;
        KodaPawn.SetCollisionSize(KodaPawn.default.CollisionRadius, KodaPawn.default.CollisionHeight, 0.0000000);
    }
    return;
}

function PlayHurtEmoteSound()
{
    return;
}

function PlayDeathEmoteSound()
{
    return;
}

function PlayLandedEmoteSound()
{
    return;
}

function PlayFallingPullupEmoteSound()
{
    // End:0x36
    if(BearHardPullupSound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearHardPullupSound, Class'Engine.Sound')), 5,, true);
    }
    return;
}

function PlayEasyPullupEmoteSound()
{
    // End:0x36
    if(BearEasyPullupSound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearEasyPullupSound, Class'Engine.Sound')), 5,, true);
    }
    return;
}

function PlayHardPullupEmoteSound()
{
    // End:0x36
    if(BearHardPullupSound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearHardPullupSound, Class'Engine.Sound')), 5,, true);
    }
    return;
}

function PlaySpongifyEmoteSound()
{
    // End:0x36
    if(BearSpongifySound != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ BearSpongifySound, Class'Engine.Sound')), 5,, true);
    }
    return;
}

function PlayTurboEmoteSound()
{
    return;
}

function PlayFallDeepEmoteSound()
{
    return;
}

function PlayJumpEmoteSound()
{
    return;
}

function PlayIncantationEmoteSound(Actor.ESpellType SpellType)
{
    return;
}

function PlaySpellCastSound(Actor.ESpellType SpellType)
{
    return;
}

function PlayBumpSoundEmote()
{
    return;
}

function PlayBearIceSlideEmoteSound()
{
    return;
}

function PlayBearEagleEmoteSound()
{
    return;
}

function MakeSiblings()
{
    // End:0x23
    if((CombatDirector != none) && !CombatDirector.bInactive)
    {
        return;
    }
    HPConsole(Player.Console).bScreenShotsAllowed = true;
    super.MakeSiblings();
    // End:0x6B
    if(TrailingChar[0] != none)
    {
        TrailingChar[0].Tag = 'Koda';
    }
    return;
}

function AnimNotifyJump()
{
    DoJump();
    return;
}

function PreJump()
{
    // End:0x43
    if(((AnimSequence != JumpStartAnim) && AnimSequence != JumpLoopAnim) && AnimSequence != JumpEndAnim)
    {
        __NFUN_259__(JumpStartAnim, 0.7500000, 0.2500000);
    }
    return;
}

function FakeSpongify()
{
    local SpongifyPad S, LastS;
    local BearSpongifyPad CheckPad;
    local Actor HitActor;
    local Vector HitLocation, HitNormal;

    HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -128.0000000), Location, true);
    // End:0x51
    if(HitActor.__NFUN_303__('BearSpongifyPad'))
    {
        HitSpongifyPad = SpongifyPad(HitActor);
    }
    // End:0xF6
    if(HitSpongifyPad != none)
    {
        // End:0xF6
        if((!HitSpongifyPad.__NFUN_303__('BearSpongifyPad') || self.__NFUN_303__('Koda')) || BearSpongifyPad(HitSpongifyPad).bKodaOnly == false)
        {
            // End:0xBA
            if(IsLeadChar())
            {
                __NFUN_260__(JumpSuperAnim,, 0.1200000);                
            }
            else
            {
                __NFUN_260__('iceSlideRoll',, 0.1200000);
            }
            PlaySpongifyEmoteSound();
            HitSpongifyPad.OnBounce(self);
            AnimFalling = SpongifyFallAnim;
            CreateSpongifyEffects();
            GotoState('FallingState');
        }
    }
    return;
}

exec function splash()
{
    local Vector HitLocation, HitNormal, WaterSurf;

    __NFUN_667__(WaterSurf, Location + (int(Rotation) * byte(96)), (Location + (int(Rotation) * byte(96))) + vect(0.0000000, 0.0000000, -500.0000000));
    TrailingChar[0].SetPhysics(0);
    TrailingChar[0].DrawScale = 5.0000000;
    TrailingChar[0].GotoState('None');
    TrailingChar[0].SetCollision(false, false, false);
    TrailingChar[0].SetLocation(WaterSurf);
    return;
}

function BigJump(Actor JumpDest)
{
    SetPhysics(2);
    Velocity = ComputeTrajectoryByTime(Location, JumpDest.Location, JumpTime);
    // End:0x60
    if(self.__NFUN_303__('Koda') && Koda(self).bPendingWaitMode)
    {
        Koda(self).bWaitMode = true;
    }
    NextState = GetStateName();
    MoveTarget = none;
    GotoState('FallingState', 'Waiting');
    return;
}

exec function Stop()
{
    TrailingChar[0].StopMoving();
    TrailingChar[0].GotoState('Stopped');
    return;
}

exec function Start()
{
    TrailingChar[0].GotoState('PlayerWalking');
    return;
}

exec function PathKenai()
{
    Koda(TrailingChar[0]).bWaitMode = false;
    BearHero(TrailingChar[0]).HandlePathToLeadChar();
    return;
}

exec function Path()
{
    TrailingChar[0].bPathToGoal = true;
    TrailingChar[0].PathActorTag = 'KodaGoal1';
    TrailingChar[0].GotoState('Pathing');
    return;
}

function DoJump(optional float f)
{
    local float S, TmpJumpZ;
    local Vector V;
    local Actor HitActor;
    local Vector HitNormal, HitLocation;

    // End:0x10
    if(bool(Physics) == bool(2))
    {
        return;
    }
    S = VSize2D(Velocity);
    // End:0x4E
    if(!bWolfMode)
    {
        // End:0x4E
        if(S > GroundJumpSpeed)
        {
            Velocity *= (GroundJumpSpeed / S);
        }
    }
    // End:0x64
    if(!bWolfMode)
    {
        GroundSpeed = GroundJumpSpeed;
    }
    // End:0x95
    if(!bWolfMode)
    {
        Velocity.Z = (Velocity.Z * 0.2000000) + JumpZ;        
    }
    else
    {
        Velocity.Z += JumpZ;
    }
    // End:0xD7
    if((Base != Level) && Base != none)
    {
        Velocity += Base.Velocity;
    }
    SetPhysics(2);
    // End:0x11B
    if(HitActor.__NFUN_303__('SpongifyPad'))
    {
        // End:0x10A
        if(IsLeadChar())
        {
            __NFUN_260__(JumpSuperAnim,, 0.1200000);            
        }
        else
        {
            __NFUN_260__(JumpLoopAnim,, 0.1200000);
        }        
    }
    else
    {
        __NFUN_260__(JumpLoopAnim,, 0.1200000);
    }
    return;
}

exec function Summon(string ClassName)
{
    local Class<Actor> NewClass;

    NewClass = Class<Actor>(DynamicLoadObject(ClassName, Class'Core.Class'));
    // End:0x59
    if(NewClass != none)
    {
        __NFUN_278__(NewClass,,, (Location + (byte(72) * int(Rotation))) + (vect(0.0000000, 0.0000000, 1.0000000) * byte(15)));        
    }
    else
    {
        NewClass = Class<Actor>(DynamicLoadObject("HGame." $ ClassName, Class'Core.Class'));
        // End:0xB9
        if(NewClass != none)
        {
            __NFUN_278__(NewClass,,, (Location + (byte(72) * int(Rotation))) + (vect(0.0000000, 0.0000000, 1.0000000) * byte(15)));
        }
    }
    return;
}

function StartSalmonRun(bool bShowPawn)
{
    LogInternal(string(self) $ " StartSalmonRun");
    // End:0xB6
    if(__NFUN_303__('Kenai'))
    {
        // End:0x96
        if(MySalmonRunController == none)
        {
            MySalmonRunController = __NFUN_278__(Class'HGame.SalmonRunControllerBear',, Class'HGame.SalmonRunControllerBear'.default.Tag, Location + Vec(0.0000000, 0.0000000, 450.0000000));
            MySalmonRunController.Init(self);
            LogInternal((string(self) $ " StartSalmonRun ") $ string(MySalmonRunController));
        }
        MyAttachedController = MySalmonRunController;
        MyAttachedController.Start(bShowPawn);
    }
    return;
}

function EndSalmonRun()
{
    return;
}

function StartIceRun(bool bShowPawn)
{
    managerStatus.ResetSnowballs();
    managerStatus.ResetTurbo();
    // End:0xAE
    if(MyIceRunController == none)
    {
        // End:0x72
        if(TrailingChar[0] != none)
        {
            MyIceRunController = __NFUN_278__(Class'HGame.IceRunControllerBear',, Class'HGame.IceRunControllerBear'.default.Tag, Location + Vec(0.0000000, 0.0000000, 450.0000000));            
        }
        else
        {
            MyIceRunController = __NFUN_278__(Class'HGame.IceRunControllerKoda',,, Location + Vec(0.0000000, 0.0000000, 550.0000000));
        }
        MyIceRunController.Init(self);
    }
    MyAttachedController = MyIceRunController;
    MyAttachedController.Start(bShowPawn);
    return;
}

function EndIceRun()
{
    return;
}

function GetOffPath()
{
    // End:0x1A
    if(MyAttachedController != none)
    {
        MyAttachedController.OnGetOffPath();
    }
    return;
}

function FinishedInterpolation(InterpolationPoint IP)
{
    // End:0x1F
    if(MyAttachedController != none)
    {
        MyAttachedController.FinishedInterpolation(IP);
    }
    // End:0x3E
    if(MyAttachedController == MyIceRunController)
    {
        EndIceRun();
        MyAttachedController = none;        
    }
    else
    {
        // End:0x5A
        if(MyAttachedController == MySalmonRunController)
        {
            EndSalmonRun();
            MyAttachedController = none;
        }
    }
    return;
}

function ArrivedAtPathPoint(InterpolationPoint IP)
{
    // End:0x1F
    if(MyAttachedController != none)
    {
        MyAttachedController.OnArrivedAtPathPoint(IP);
    }
    return;
}

event Mount(Vector Delta)
{
    local int I;

    bDoingMountThatTCsShouldFollow = false;
    // End:0x134
    if((IsLeadChar()) && bool(Physics) == bool(2))
    {
        // End:0x134
        if(((((TrailingChar[0].GetStateName() != 'Mounting') && !TrailingChar[0].bIsCaptured) && !Koda(TrailingChar[0]).bWaitMode) && TrailingChar[0].GetStateName() != 'Pathing') && TrailingChar[0].GetStateName() != 'MountFinish')
        {
            // End:0x134
            if((TrailingChar[0] != none) && TrailingChar[0].GetStateName() != 'Stopped')
            {
                // End:0x134
                if(((TrailingChar[0].GetStateName() != 'Pathing') && TrailingChar[0].NextState != 'PathToKenai') && !TrailingChar[0].bPathToGoal)
                {
                    TrailingChar[0].JumpToLeadCharLoc(true, Delta);
                    bDoingMountThatTCsShouldFollow = true;
                }
            }
        }
    }
    ClimbDestination = Location + Delta;
    MountBase = Base;
    I = 0;
    J0x158:

    // End:0x1E2 [Loop If]
    if(I <= 2)
    {
        // End:0x1D8
        if((TrailingChar[I] != none) && TrailingChar[I].bCanIdleWander)
        {
            TrailingChar[I].bCanIdleWander = false;
            // End:0x1D8
            if(TrailingChar[I].GetStateName() == 'IdleWander')
            {
                TrailingChar[I].GotoState('PlayerWalking');
            }
        }
        I++;
        // [Loop Continue]
        goto J0x158;
    }
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    GotoState('Mounting');
    return;
}

function DisableWolfMode()
{
    GroundSpeed = default.GroundSpeed;
    GroundRunSpeed = GroundSpeed;
    bWolfMode = false;
    WolfTimer = 0.0000000;
    return;
}

function HandleWolfTotem()
{
    bWolfMode = true;
    GroundSpeed = default.GroundSpeed * 2.5000000;
    GroundRunSpeed = GroundSpeed;
    // End:0x34
    if(IsLeadChar())
    {
        WolfTest();
    }
    // End:0x57
    if(TrailingChar[0] != none)
    {
        BearHero(TrailingChar[0]).HandleWolfTotem();
    }
    // End:0x67
    if(IsLeadChar())
    {
        GotoState('Waiting');
    }
    return;
}

function TransformToEagle(optional Rotator RT, optional bool bNoClimb, optional float FlyHeight)
{
    // End:0xEA
    if(Mesh != SkeletalMesh'HPModels.skEagleMesh')
    {
        LogInternal("TransformToEagle()");
        TransformParticleClass[0] = BearToEagleParticleClass[0];
        TransformParticleClass[1] = BearToEagleParticleClass[1];
        TransformParticleClass[2] = BearToEagleParticleClass[2];
        TransformSound = BearToEagleSound;
        TransformMesh = SkeletalMesh'HPModels.skEagleMesh';
        TransformSkelAnim = Animation'HPModels.skEagleAnims';
        TransformNextState = 'StateFlyLikeAnEagle';
        TransformAnim = BearTransformAnim;
        TransformScale = EagleScale;
        bNoEagleClimb = bNoClimb;
        // End:0xBA
        if(FlyHeight != byte(0))
        {
            fFlyingHeightOffset = FlyHeight;
        }
        // End:0xD8
        if(RT.Yaw != 0)
        {
            TransformPrevRotation = RT;            
        }
        else
        {
            TransformPrevRotation = Rotation;
        }
        GotoState('StateTransform');
    }
    return;
}

function bool TransformToBear(optional Rotator RT)
{
    // End:0xE7
    if(Mesh != default.Mesh)
    {
        // End:0x32
        if(TrailingChar[0] != none)
        {
            Koda(TrailingChar[0]).TransformToBear();
        }
        TransformParticleClass[0] = EagleToBearParticleClass[0];
        TransformParticleClass[1] = EagleToBearParticleClass[1];
        TransformParticleClass[2] = EagleToBearParticleClass[2];
        TransformSound = EagleToBearSound;
        TransformMesh = default.Mesh;
        TransformSkelAnim = default.SkelAnim;
        TransformNextState = 'PlayerWalking';
        TransformAnim = EagleTransformAnim;
        TransformScale = 1.0000000;
        Acceleration *= byte(0);
        Velocity *= byte(0);
        // End:0xD3
        if(RT.Yaw != 0)
        {
            TransformPrevRotation = RT;            
        }
        else
        {
            TransformPrevRotation = Rotation;
        }
        GotoState('StateTransform');
        return true;
    }
    return false;
    return;
}

function HandlePathToLeadChar()
{
    return;
}

function SetGatherItemClass(Class<Actor> NewActor)
{
    GatherItemClass = NewActor;
    return;
}

function SetGatherItemTag(name NewTag)
{
    GatherItemTag = NewTag;
    return;
}

simulated function PlayFootStep()
{
    local Sound NewStepSound;
    local Texture HitTexture;
    local bool bMakeNoise;
    local float Volume;
    local int SurfType, Flags;
    local float NewHeight;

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
        // End:0xDC
        if((HitTexture != none) && bool(HitTexture.FootstepSound) > 0)
        {
            SurfType = bool(HitTexture.FootstepSound);            
        }
        else
        {
            // End:0x104
            if((DefaultFootstepSoundType > -1) && DefaultFootstepSoundType < 13)
            {
                SurfType = DefaultFootstepSoundType;
            }
        }
        // End:0x18E
        if(SurfType == 5)
        {
            NewHeight = CollisionHeight * 0.5000000;
            // End:0x152
            if(SingleFootSplash == 0)
            {
                __NFUN_278__(Class'HPParticle.WaterSplashSmall',,, Location + (vect(0.0000000, 0.0000000, 1.0000000) * NewHeight));
            }
            SingleFootSplash++;
            // End:0x179
            if((SingleFootSplash == 4) || !IsLowerDetail())
            {
                SingleFootSplash = 0;
            }
            // End:0x18E
            if(fTimeInAir > 0.1000000)
            {
                PlayBigSplashSound();
            }
        }
        NewStepSound = FootstepSounds[SurfType].Variants[Rand(FootstepSounds[SurfType].TotalVariations)];
    }
    // End:0x260
    if(NewStepSound != none)
    {
        // End:0x1DE
        if(fTimeInAir > 0.5000000)
        {
            __NFUN_264__(Sound'HPSounds.Events.land_from_jump', 0);            
        }
        else
        {
            // End:0x208
            if(bStepSoundOne)
            {
                __NFUN_264__(NewStepSound, 1, 10000.0000000, false, 1024.0000000,, true,,, FootstepSoundRollOff);                
            }
            else
            {
                __NFUN_264__(NewStepSound, 0, 10000.0000000, false, 1024.0000000,, true,,, FootstepSoundRollOff);
            }
        }
        bStepSoundOne = !bStepSoundOne;
        // End:0x260
        if(bMakeNoise)
        {
            // End:0x258
            if(HearHeroRecipient != none)
            {
                HearHeroRecipient.PawnHearHeroNoise();
            }
            MakeNoise(10.0000000);
        }
    }
    return;
}

exec function DamageDenahi(int Amount)
{
    local Denahi D;

    // End:0x64
    foreach AllActors(Class'HGame.Denahi', D)
    {
        CombatDirector.EventDenahiHit();
        CombatDirector.CurrentDenahi.HandleSwiped(int(Rotation));
        cm("NEW HEALTH: " $ string(D.GetHealthCount()));        
    }    
    return;
}

function TriggeredDamage(name NewRespawnTag, int Damage, Actor Instigator, Vector HitLocation, Vector Momentum, name DamageType)
{
    // End:0x48
    if(!bSavedByCharm)
    {
        // End:0x2D
        if((DamageType == 'TriggeredRespawnDeath') && HasCharm())
        {
            HandleFallingDeath();
            return;
        }
        TakeDamage(Damage, none, HitLocation, Momentum, DamageType);
    }
    return;
}

function HideOtherFeathers()
{
    local TananasCharmPickup t;

    // End:0x45
    foreach AllActors(Class'HGame.TananasCharmPickup', t)
    {
        // End:0x44
        if(!t.bHidden)
        {
            t.bHidden = true;
            t.SetCollision(false, false, false);
        }        
    }    
    return;
}

function UnHideOtherFeathers()
{
    local TananasCharmPickup t;

    // End:0x6D
    foreach AllActors(Class'HGame.TananasCharmPickup', t)
    {
        // End:0x6C
        if(t.bHidden)
        {
            t.bHidden = false;
            t.SetCollision(t.default.bCollideActors, t.default.bBlockActors, t.default.bBlockPlayers);
        }        
    }    
    return;
}

function UseTananasCharm()
{
    fTimeInAir = 0.0000000;
    Velocity *= byte(0);
    SetCollision(false, false, false);
    bSavedByCharm = true;
    SetCharmAmount(0);
    SetLocation(LastValidLocation);
    ClientFadeIn(Vec(0.0000000, 0.0000000, 0.0000000), 1.0000000);
    __NFUN_264__(UseCharmSound);
    SetPhysics(2);
    SetCollision(default.bCollideActors, default.bBlockActors, default.bBlockPlayers);
    GotoState('PlayerWalking');
    UnHideOtherFeathers();
    // End:0xD4
    if((TrailingChar[0].GetStateName() != 'Pathing') && (TrailingChar[0].GetStateName() != 'FallingState') || TrailingChar[0].NextState != 'Pathing')
    {
        SummonSibling();
    }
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
    local NavigationPoint SpawnPoint;
    local StatusItemHealth HeroHealth;
    local int currentHealth;
    local Vector X, Y, Z;

    bPlayHurtSound = true;
    // End:0x26
    if((DamageType == 'Falling') && CombatDirector != none)
    {
        return;
    }
    currentHealth = GetHealthCount();
    fDamageScaled = byte(Damage);
    switch(Difficulty)
    {
        // End:0x5F
        case 0:
            fDamageScaled = fDamageScaled * fDamageMultiplier_Easy;
            // End:0x96
            break;
        // End:0x79
        case 1:
            fDamageScaled = fDamageScaled * fDamageMultiplier_Medium;
            // End:0x96
            break;
        // End:0x93
        case 2:
            fDamageScaled = fDamageScaled * fDamageMultiplier_Hard;
            // End:0x96
            break;
        // End:0xFFFF
        default:
            break;
    }
    FinalDamage = bool(FMax(fDamageScaled, fMinDamageScalar));
    fFlashScale = FClamp(byte(FinalDamage), 20.0000000, 60.0000000);
    switch(DamageType)
    {
        // End:0x104
        case 'Falling':
            // End:0x101
            if(CombatDirector != none)
            {
                ClientFlash(-0.0200000 * fFlashScale, fFlashScale * vect(20.0000000, 20.0000000, 20.0000000));
            }
            // End:0x178
            break;
        // End:0x135
        case 'PoisonCloud':
            ClientFlash(-0.0117188 * fFlashScale, fFlashScale * vect(7.8000000, 11.7180000, 11.7180000));
            // End:0x178
            break;
        // End:0x175
        case 'ItchyCloud':
            HeroAnimChannel.DoHeadShake();
            ClientFlash(-0.0117188 * fFlashScale, fFlashScale * vect(7.8000000, 11.7180000, 11.7180000));
            // End:0x178
            break;
        // End:0xFFFF
        default:
            break;
    }
    // End:0x35D
    if(!HeroIsDead())
    {
        // End:0x194
        if(CarryingActor != none)
        {
            DropCarryingActor();
        }
        bThrow = false;
        // End:0x2A8
        if(((DamageType == 'ZonePain') || DamageType == 'pit') || DamageType == 'RolledOver')
        {
            bPlayHurtSound = false;
            // End:0x20B
            if(((DamageType == 'Crushed') || DamageType == 'RolledOver') && (GetHealthCount()) > 0)
            {
                bPlayHurtSound = true;
            }
            // End:0x233
            if((DamageType == 'ZonePain') || DamageType == 'pit')
            {
                bInstantDeath = true;
            }
            // End:0x25B
            if((DamageType == 'Crushed') || DamageType == 'RolledOver')
            {
                bClubDeath = true;
            }
            // End:0x272
            if(DamageType == 'RolledOver')
            {
                bSlowDeath = true;
            }
            FinalDamage = 1000;
            // End:0x2A5
            if((DamageType == 'ZonePain') || DamageType == 'pit')
            {
                bHidden = true;
            }            
        }
        else
        {
            // End:0x31B
            if(DamageType == 'Geyser')
            {
                GetAxes(Rotation, X, Y, Z);
                SetPhysics(2);
                Acceleration = Vec(0.0000000, 0.0000000, 5.0000000);
                Velocity = ComputeTrajectoryByTime(Location, Location + (-Normal(X) * byte(150)), 0.5000000);                
            }
            else
            {
                // End:0x340
                if((DamageType == 'Falling') && FinalDamage > 20)
                {
                    bFallDamage = false;
                }
                bPlayKnockBack = true;
                Acceleration *= vect(0.0000000, 0.0000000, 1.0000000);
            }
        }
    }
    // End:0x680
    if(((GetHealthCount()) > 0) && !bFraserMode)
    {
        ClientMessage((((((("baseHero: argghhh I'm HIT!!!!  " $ string(FinalDamage)) $ " Difficulty:") $ string(Difficulty)) $ " Type:") $ string(DamageType)) $ " State:") $ string(GetStateName()));
        AddHealth(-FinalDamage);
        // End:0x5F8
        if(byte(GetHealthCount()) <= 0.0000000)
        {
            // End:0x464
            if(((DamageType != 'SpearImpact') && DamageType != 'ItchyCloud') && HasCharm())
            {
                SetHealth(currentHealth);
                bFallingDeath = false;
                bInstantDeath = false;
                bClubDeath = false;
                bSlowDeath = false;
                bHidden = false;
                UseTananasCharm();
                return;
            }
            // End:0x4AC
            if((IsLeadChar()) && HasSalmonTotem())
            {
                SetSalmonTotemAmount(0);
                SetHealth(300);
                __NFUN_278__(Class'HPParticle.UseSalmonTotem',,, Location);
                __NFUN_264__(EagleToBearSound, 3);
                GotoState('PlayerWalking');
                return;
            }
            // End:0x4D1
            if((IsLeadChar()) && CombatDirector != none)
            {
                CombatDirector.NotifyPlayerDead();
            }
            // End:0x5BD
            if(((RespawnTag != 'None') || Region.Zone.RespawnTag != 'None') && IsLeadChar())
            {
                // End:0x540
                if(Region.Zone.RespawnTag != 'None')
                {
                    RespawnTag = Region.Zone.RespawnTag;
                }
                // End:0x5BA
                if(RespawnTag != 'None')
                {
                    // End:0x5B9
                    foreach AllActors(Class'Engine.NavigationPoint', SpawnPoint, RespawnTag)
                    {
                        SetHealth(currentHealth);
                        SetCharmAmount(0);
                        SetLocation(SpawnPoint.Location);
                        TrailingChar[0].SetHealth(300);
                        SummonSibling();
                        RespawnTag = 'None';
                        GotoState('PlayerWalking');                        
                        return;                        
                    }                    
                }                
            }
            else
            {
                // End:0x5D8
                if(!IsLeadChar())
                {
                    SetHealth(300);
                    return;                    
                }
                else
                {
                    // End:0x5ED
                    if(DamageType == 'Falling')
                    {
                        PlayFallDeadSound();
                    }
                    bHeroKilled = true;
                }
            }            
        }
        else
        {
            // End:0x610
            if(DamageType == 'Falling')
            {
                PlayFallHurtSound();                
            }
            else
            {
                // End:0x628
                if(DamageType == 'SpearImpact')
                {
                    PlaySpearHurtSound();                    
                }
                else
                {
                    PlayHurtSound();
                }
            }
        }
        // End:0x66D
        if(BossTarget != none)
        {
            // End:0x659
            if(bHeroKilled)
            {
                BossTarget.OnEvent('HeroWasKilled');                
            }
            else
            {
                BossTarget.OnEvent('HeroWasHurt');
            }
        }
        // End:0x67D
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

function KillHero(bool bImmediateDeath)
{
    // End:0x1A
    if(MyAttachedController == none)
    {
        super.KillHero(bImmediateDeath);        
    }
    else
    {
        MyAttachedController.KillHero(bImmediateDeath);
    }
    return;
}

function GotoLocation(Vector newLoc)
{
    super.GotoLocation(newLoc);
    // End:0x1A
    if(IsLeadChar())
    {
        SummonSibling();
    }
    return;
}

function GotoShortcut(int Num)
{
    super.GotoShortcut(Num);
    // End:0x1A
    if(IsLeadChar())
    {
        SummonSibling();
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
    checkpoint = (Location + vect(0.0000000, 0.0000000, 12.0000000)) + ((CollisionRadius * 0.5000000) * checkNorm);
    Extent = (CollisionRadius * 0.5000000) * vect(1.0000000, 1.0000000, 0.0000000);
    Extent.Z = CollisionHeight * 3.0000000;
    HitActor = Trace(HitLocation, HitNormal, (Location + vect(0.0000000, 0.0000000, 12.0000000)) + (int(Rotation) * byte(72)), Location, true);
    // End:0x194
    if(HitActor.__NFUN_303__('LevelInfo') && Pawn(HitActor) == none)
    {
        WallNormal = byte(-1) * HitNormal;
        Start = Location + vect(0.0000000, 0.0000000, 12.0000000);
        Start.Z += ((1.1000000 * MaxStepHeight) * 1.5000000);
        checkpoint = Start + ((CollisionRadius * 0.5000000) * checkNorm);
        HitActor = Trace(HitLocation, HitNormal, checkpoint, Start, true);
        // End:0x194
        if(HitActor == none)
        {
            return true;
        }
    }
    return false;
    return;
}

exec function DumpSpecial()
{
    local Pawn p;
    local int I;

    LogInternal("================== DUMP SPECIAL =========================");
    p = Level.SpecialPawnList;
    J0x51:

    // End:0x98 [Loop If]
    if(p != none)
    {
        // End:0x81
        if(p != none)
        {
            LogInternal("Found: " $ string(p));
            I++;
        }
        p = p.nextSpecialPawn;
        // [Loop Continue]
        goto J0x51;
    }
    LogInternal("**** SPECIAL PAWNS: " $ string(I));
    I = 0;
    // End:0x11D
    foreach AllActors(Class'Engine.Pawn', p)
    {
        // End:0x11C
        if(HPawn(p).bClickableHPawn || p.__NFUN_303__('Totem'))
        {
            I++;
            LogInternal("IsClickable: " $ string(p));
        }        
    }    
    LogInternal("**** NON SPECIAL CLICKABLE: " $ string(I));
    return;
}

exec function ToggleClimb()
{
    bClimbSpecial = !bClimbSpecial;
    // End:0x42
    if(bClimbSpecial)
    {
        cm("Climbing is now more forgiving.");        
    }
    else
    {
        cm("Climbing is now less forgiving.");
    }
    return;
}

exec function StopCommentary()
{
    local BearsDialogManager BDM;
    local KodaInterestManager KIM;

    // End:0x1D
    foreach AllActors(Class'HGame.BearsDialogManager', BDM)
    {
        BDM.Destroy();        
    }    
    // End:0x3B
    foreach AllActors(Class'HGame.KodaInterestManager', KIM)
    {
        KIM.Destroy();        
    }    
    return;
}

exec function WolfTest()
{
    __NFUN_278__(Class'HGame.WolfTotemEffectController', self,, Location, Rotation);
    return;
}

function MovingToInit()
{
    local float AnimScale;
    local name AnimName;

    AnimScale = 1.0000000;
    // End:0x1E
    if(bool(Physics) == bool(6))
    {
        SetPhysics(1);
    }
    // End:0x84
    if(bDoingWalk)
    {
        // End:0x5F
        if(fMoveToSpeed != byte(0))
        {
            GroundSpeed = fMoveToSpeed;
            // End:0x5C
            if(GroundWalkSpeed != byte(0))
            {
                AnimScale = fMoveToSpeed / GroundWalkSpeed;
            }            
        }
        else
        {
            // End:0x76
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
        // End:0xC7
        if(fMoveToSpeed != byte(0))
        {
            GroundSpeed = fMoveToSpeed;
            // End:0xC4
            if(GroundRunSpeed != byte(0))
            {
                AnimScale = fMoveToSpeed / GroundRunSpeed;
            }            
        }
        else
        {
            // End:0xDE
            if(GroundRunSpeed != byte(0))
            {
                GroundSpeed = GroundRunSpeed;
            }
        }
        AnimName = RunAnimName;
    }
    AirSpeed = GroundSpeed;
    // End:0x129
    if((AnimName == 'run') || AnimName == 'run2')
    {
        __NFUN_260__(AnimName, 1.2000000, 1.4000000);        
    }
    else
    {
        __NFUN_260__(AnimName, AnimScale, 1.4000000);
    }
    return;
}

exec function ExecTrigger(name EventName)
{
    cm("Triggering Event: " $ string(EventName));
    TriggerEvent(EventName, self, self);
    return;
}

function DrawDebugInfo(Canvas Canvas)
{
    local float YSize;
    local int I;

    super(Actor).DrawDebugInfo(Canvas);
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6200000);
    Canvas.__NFUN_465__("Sequence...." $ string(AnimSequence));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6400000);
    Canvas.__NFUN_465__("NextState......." $ string(NextState));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6600000);
    Canvas.__NFUN_465__("Last......" $ string(LastValidLocation));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6800000);
    Canvas.__NFUN_465__("Location.." $ string(Location));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.7000000);
    Canvas.__NFUN_465__("Base......" $ string(Base));
    return;
}

function SetCameraFocus(Actor NewFocusActor)
{
    local BaseCam BearsCamera;

    // End:0x96
    foreach AllActors(Class'HGame.BaseCam', BearsCamera)
    {
        // End:0x3B
        if(BearsCamera.aTargetActor == NewFocusActor)
        {
            BearsCamera.aTargetActor = self;            
        }
        else
        {
            BearsCamera.aTargetActor = NewFocusActor;
        }
        cm(("< NEW CAMERA FOCUS: " $ string(BearsCamera.aTargetActor)) $ " >");
        BearsCamera.GotoState('StateStartup');
        // End:0x96
        break;        
    }    
    return;
}

exec function KodaCam()
{
    // End:0x1A
    if(TrailingChar[0] != none)
    {
        SetCameraFocus(TrailingChar[0]);
    }
    return;
}

exec function DenahiCam()
{
    local Denahi D;

    // End:0x1C
    foreach AllActors(Class'HGame.Denahi', D)
    {
        SetCameraFocus(D);        
    }    
    return;
}

exec function WatchTest(bool B)
{
    // End:0x19
    if(B)
    {
        MakeHeadWatchActor(TrailingChar[0]);        
    }
    else
    {
        StopHeadLook();
    }
    return;
}

function HandlePain()
{
    local name CurrentState;

    CurrentState = GetStateName();
    // End:0x4F
    if(((((GetHealthCount()) > 0) && CurrentState != 'Mounting') && CurrentState != 'MountFinish') && CurrentState != 'Pain')
    {
        GotoState('Pain');
    }
    return;
}

function bool IsLeadChar()
{
    return bIsMainPlayer;
    return;
}

exec function TestDam(int Amount)
{
    TakeDamage(Amount, self, Location, vect(0.0000000, 0.0000000, 0.0000000), 'TestDam');
    return;
}

exec function EndCombat()
{
    local BearsCombatDirector C;

    // End:0x20
    foreach AllActors(Class'HGame.BearsCombatDirector', C)
    {
        C.EventDenahiKilled();        
    }    
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, sCutName;
    local Actor A;
    local string sSayText, sSayTextID;
    local Characters CurrCharacter;
    local bool bReturnStatus;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x53
    if(sActualCommand ~= "GiveRamFlower")
    {
        managerStatus.AddRamFlower(-2);
        CutCue(cue);
        return true;        
    }
    else
    {
        // End:0x84
        if(sActualCommand ~= "HasCharm")
        {
            // End:0x74
            if(!HasCharm())
            {
                return false;
            }
            CutCue(cue);
            return true;            
        }
        else
        {
            // End:0xF2
            if(sActualCommand ~= "StartFishRace")
            {
                // End:0xDA
                if((TrailingChar[0] != none) && !TrailingChar[0].bDeleteMe)
                {
                    bInFishRace = true;
                    CutCue(cue);
                    return true;                    
                }
                else
                {
                    bInFishRace = false;
                    CutCue(cue);
                    return false;
                }                
            }
            else
            {
                // End:0x121
                if(sActualCommand ~= "EndFishRace")
                {
                    bInFishRace = false;
                    CutCue(cue);
                    return true;                    
                }
                else
                {
                    // End:0x14E
                    if(sActualCommand ~= "CutJump")
                    {
                        return CutCommand_CutJump(Command, cue, bFastFlag);                        
                    }
                    else
                    {
                        // End:0x1A5
                        if(sActualCommand ~= "TakeItchyDamage")
                        {
                            // End:0x184
                            if((GetHealthCount()) > 37)
                            {
                                AddHealth(-37);                                
                            }
                            else
                            {
                                AddHealth(-(GetHealthCount()) - 1);
                            }
                            CutCue(cue);
                            return true;                            
                        }
                        else
                        {
                            // End:0x1D7
                            if(sActualCommand ~= "ResetHoneycombs")
                            {
                                SetHoneycombAmount(0);
                                CutCue(cue);
                                return true;                                
                            }
                            else
                            {
                                // End:0x203
                                if(sActualCommand ~= "PowerRing")
                                {
                                    return CutCommand_PowerRing(Command, cue, bFastFlag);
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

function bool CutCommand_CutJump(string Command, optional string cue, optional bool bFastFlag)
{
    sCutNotifyCue = cue;
    GotoState('CutJump');
    return true;
    return;
}

function bool CutQuestion(string question)
{
    // End:0x29
    if(question ~= "HasAnySecretCaveTotems")
    {
        return CollectedAnySecretCaveTotems();
    }
    // End:0x53
    if(question ~= "HasNoSecretCaveTotems")
    {
        return !CollectedAnySecretCaveTotems();
    }
    // End:0x7C
    if(question ~= "HasAllSecretCaveTotems")
    {
        return CollectedAllSecretCaveTotems();
    }
    // End:0xAF
    if(question ~= "DoesNotHaveAllSecretCaveTotems")
    {
        return !CollectedAllSecretCaveTotems();
    }
    // End:0xD3
    if(question ~= "JumpKeyIsRemapped")
    {
        return IsJumpKeyRemapped();
    }
    // End:0xF9
    if(question ~= "ActionKeyIsRemapped")
    {
        return IsActionKeyRemapped();
    }
    // End:0x122
    if(question ~= "JumpKeyIsNotRemapped")
    {
        return !IsJumpKeyRemapped();
    }
    // End:0x150
    if(question ~= "ActionKeyIsNotRemapped")
    {
        return !IsActionKeyRemapped();        
    }
    else
    {
        return super.CutQuestion(question);
    }
    return;
}

function bool IsJumpKeyRemapped()
{
    return !IsCommandBoundToKeys("JUMP", 2, 17);
    return;
}

function bool IsActionKeyRemapped()
{
    return !IsCommandBoundToKeys("ACTIONBUTTON", 1, 13);
    return;
}

function bool IsCommandBoundToKeys(string keyAlias, int key1, int key2)
{
    local int BoundKey1, BoundKey2, I;
    local string KeyName, Alias;

    BoundKey1 = 0;
    BoundKey2 = 0;
    I = 0;
    J0x15:

    // End:0xD3 [Loop If]
    if(I < 255)
    {
        KeyName = ConsoleCommand("KEYNAME " $ string(I));
        // End:0xC9
        if(KeyName != "")
        {
            Alias = ConsoleCommand("KEYBINDING " $ KeyName);
            // End:0xC9
            if(Alias != "")
            {
                Alias = Caps(Alias);
                // End:0xC9
                if(InStr(Alias, keyAlias) != -1)
                {
                    // End:0xB3
                    if(BoundKey1 == 0)
                    {
                        BoundKey1 = I;
                        // [Explicit Continue]
                        goto J0xC9;
                    }
                    // End:0xC9
                    if(BoundKey2 == 0)
                    {
                        BoundKey2 = I;
                    }
                }
            }
        }
        J0xC9:

        I++;
        // [Loop Continue]
        goto J0x15;
    }
    // End:0xF5
    if((key1 == BoundKey1) && key2 == BoundKey2)
    {
        return true;
    }
    // End:0x117
    if((key1 == BoundKey2) && key2 == BoundKey1)
    {
        return true;
    }
    return false;
    return;
}

function bool CollectedAllSecretCaveTotems()
{
    local StatusGroupSpiritTotems sgTotems;
    local StatusItemSpiritTotems siTotem;

    sgTotems = StatusGroupSpiritTotems(managerStatus.GetStatusGroup(Class'HGame.StatusGroupSpiritTotems'));
    siTotem = StatusItemSpiritTotems(sgTotems.GetStatusItem(Class'HGame.StatusItemSpiritTotems'));
    return siTotem.AllSpiritTotemsPickedUp();
    return;
}

function bool CollectedAnySecretCaveTotems()
{
    local StatusGroupSpiritTotems sgTotems;
    local StatusItemSpiritTotems siTotem;

    sgTotems = StatusGroupSpiritTotems(managerStatus.GetStatusGroup(Class'HGame.StatusGroupSpiritTotems'));
    siTotem = StatusItemSpiritTotems(sgTotems.GetStatusItem(Class'HGame.StatusItemSpiritTotems'));
    return siTotem.AnySpiritTotemsPickedUp();
    return;
}

function SwipeTestSavePoint()
{
    local Actor A;

    // End:0x91
    foreach __NFUN_310__(Class'Engine.Actor', A, 150.0000000)
    {
        // End:0x90
        if(A.__NFUN_303__('SavePointUnsaved') && SavePointUnsaved(A).bFirstSave == false)
        {
            cm("SwipeTestSavePoint called OnSaveGame...........");
            SavePointUnsaved(A).OnSaveGame();
        }        
    }    
    return;
}

function SaveGame()
{
    SaveBearsGame();
    return;
}

event OnResolveGameState()
{
    // End:0x0F
    if(HasCharm())
    {
        HideOtherFeathers();
    }
    RestartMusicAfterLoadGame();
    super(Actor).OnResolveGameState();
    return;
}

function RestartMusicAfterLoadGame()
{
    Transition = 3;
    // End:0x22
    if(NewMusicTrigger != none)
    {
        NewMusicTrigger.ProcessTrigger();
    }
    return;
}

function SaveBearsGame(optional string OptionBMP)
{
    bHaveBeenSaved = true;
    OptionSaveScreenBMP = OptionBMP;
    cm("Going to save game " $ OptionSaveScreenBMP);
    bQueuedToSaveGame = true;
    LogInternal(" SaveBearsGame StopSounds ");
    __NFUN_568__(none, 0);
    __NFUN_568__(none, 1);
    __NFUN_568__(none, 2);
    __NFUN_568__(none, 3);
    __NFUN_568__(none, 4);
    __NFUN_568__(none, 5);
    __NFUN_568__(none, 6);
    // End:0x109
    if(TrailingChar[0] != none)
    {
        TrailingChar[0].__NFUN_568__(none, 0);
        TrailingChar[0].__NFUN_568__(none, 1);
        TrailingChar[0].__NFUN_568__(none, 2);
        TrailingChar[0].__NFUN_568__(none, 3);
        TrailingChar[0].__NFUN_568__(none, 4);
        TrailingChar[0].__NFUN_568__(none, 5);
        TrailingChar[0].__NFUN_568__(none, 6);
    }
    return;
}

function HandleWolfBounce()
{
    // End:0x14
    if(IsLeadChar())
    {
        __NFUN_260__(JumpSuperAnim);        
    }
    else
    {
        __NFUN_260__('iceSlideRoll',, 0.1200000);
    }
    AnimFalling = SpongifyFallAnim;
    HitSpongifyPad = none;
    return;
}

function CopyGenericStatusFromHeroToManager()
{
    local StatusItem siCurr;
    local int nStatusIdx;

    nStatusIdx = 0;
    J0x07:

    // End:0xDE [Loop If]
    if(nStatusIdx < 30)
    {
        // End:0x2C
        if(StatusSave[nStatusIdx].classGroup == none)
        {
            // [Explicit Break]
            goto J0xDE;
        }
        siCurr = managerStatus.GetStatusItem(StatusSave[nStatusIdx].classGroup, StatusSave[nStatusIdx].classItem);
        // End:0xD4
        if(!siCurr.__NFUN_303__('StatusItemDenahiHealth'))
        {
            siCurr.nCount = StatusSave[nStatusIdx].nCount;
            siCurr.nCurrCountPotential = StatusSave[nStatusIdx].nPotential;
            siCurr.nMaxCount = StatusSave[nStatusIdx].nMaxCount;
        }
        nStatusIdx++;
        // [Loop Continue]
        goto J0x07;
    }
    J0xDE:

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

    // End:0x16C [Loop If]
    if(sgLoop != none)
    {
        siLoop = sgLoop.siList;
        J0x3A:

        // End:0x155 [Loop If]
        if(siLoop != none)
        {
            // End:0x86
            if(nStatusIdx >= 30)
            {
                ClientMessage("ERROR:  Need to increase StatusSaveSize");
                // [Explicit Break]
                goto J0x155;                
            }
            else
            {
                // End:0x13E
                if(!siLoop.__NFUN_303__('StatusItemDenahiHealth'))
                {
                    StatusSave[nStatusIdx].classGroup = sgLoop.Class;
                    StatusSave[nStatusIdx].classItem = siLoop.Class;
                    StatusSave[nStatusIdx].nPotential = siLoop.nCurrCountPotential;
                    StatusSave[nStatusIdx].nCount = siLoop.nCount;
                    StatusSave[nStatusIdx].nMaxCount = siLoop.nMaxCount;
                    nStatusIdx++;
                }
            }
            siLoop = siLoop.siNext;
            // [Loop Continue]
            goto J0x3A;
        }
        J0x155:

        sgLoop = sgLoop.sgNext;
        // [Loop Continue]
        goto J0x1B;
    }
    nStatusIdx = nStatusIdx;
    J0x177:

    // End:0x1E7 [Loop If]
    if(nStatusIdx < 30)
    {
        StatusSave[nStatusIdx].classGroup = none;
        StatusSave[nStatusIdx].classItem = none;
        StatusSave[nStatusIdx].nPotential = 0;
        StatusSave[nStatusIdx].nCount = 0;
        StatusSave[nStatusIdx].nMaxCount = 0;
        nStatusIdx++;
        // [Loop Continue]
        goto J0x177;
    }
    return;
}

function bool CutCommand_PowerRing(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local name BoneName;
    local string sString;
    local int I;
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
    // End:0x9B
    if(A == none)
    {
        CutErrorString = ("No actor with Tag '" $ sCutName) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;        
    }
    else
    {
        __NFUN_278__(Class'HGame.PowerRingController',,, A.Location, A.Rotation);
    }
    CutCue(cue);
    return true;
    return;
}

exec function SetMaxFall(float NewValue)
{
    MaxFallSpeedBeforeDeath = Abs(NewValue) * byte(-1);
    cm((("NEW MAX FALL SPEED BEFORE DEATH FOR " $ string(self)) $ " IS : ") $ string(MaxFallSpeedBeforeDeath));
    return;
}

state Empty
{    stop;
}

state StateDead
{
    function bool HasSavedGame()
    {
        local bool SavedGameExists;
        local SavePointUnsaved A;

        SavedGameExists = false;
        // End:0x36
        foreach AllActors(Class'HGame.SavePointUnsaved', A)
        {
            // End:0x35
            if(A.bFirstSave == false)
            {
                SavedGameExists = true;
            }            
        }        
        return SavedGameExists;
        return;
    }
Begin:

    // End:0x1F
    if(HasSavedGame())
    {
        ConsoleCommand("LoadGame 0");        
    }
    else
    {
        Level.Game.RestartGame();
    }
    stop;                
}

state PlayerWalking
{
    ignores PlayerTick;

    function HandleIdleKeyboard()
    {
        // End:0x12
        if(CombatDirector == none)
        {
            GotoState('Sitting');
        }
        return;
    }

    event Landed(Vector HitNormal)
    {
        Enable('OnLedge');
        AnimFalling = 'None';
        PlayFootStep();
        // End:0x47
        if((Acceleration.X != byte(0)) || Acceleration.Y != byte(0))
        {
            HeroLandAnimRate = 3.5000000;
        }
        super.Landed(HitNormal);
        HeroLandAnimRate = default.HeroLandAnimRate;
        return;
    }

    function AnimEnd()
    {
        // End:0x72
        if(bIsMainPlayer)
        {
            // End:0x3F
            if(((AnimSequence == 'run2') && FRand() < 0.2500000) && bool(RunMode) != 0)
            {
                RunMode = 0;                
            }
            else
            {
                // End:0x72
                if(((AnimSequence == 'run') && FRand() < 0.2500000) && bool(RunMode) == 0)
                {
                    RunMode = 1;
                }
            }
        }
        // End:0x8C
        if(AnimSequence == JumpEndAnim)
        {
            TweenToWaiting(0.1200000);
        }
        return;
    }

    function ZoneChange(ZoneInfo NewZone)
    {
        // End:0x46
        if(NewZone.bWaterZone)
        {
            // End:0x27
            if(fTimeInAir > 0.1000000)
            {
                PlayBigSplashSound();
            }
            fTimeInAir = 0.0000000;
            SetPhysics(3);
            __NFUN_278__(Class'HPParticle.WaterSplashSmall');
            GotoState('BearSwimming');
        }
        return;
    }

    function ProcessFalling(float DeltaTime)
    {
        local TargetPoint TestCrown;
        local Actor HitActor;
        local Vector HitNormal, HitLocation, WaterSurfaceLocation;

        // End:0x10A
        if((((!Region.Zone.bWaterZone && AnimFalling != SpongifyFallAnim) && HitSpongifyPad == none) && !bNoFallingDamage) && NoFallingDamageTimer == byte(0))
        {
            // End:0x107
            if(Velocity.Z < MaxFallSpeedBeforeDeath)
            {
                HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -50000.0000000), Location);
                TestCrown = __NFUN_278__(Class'HGame.TargetPoint',,, HitLocation);
                TestCrown.bHidden = true;
                // End:0xF0
                if(!TestCrown.Region.Zone.bWaterZone)
                {
                    bFallingDeath = true;
                    fTimeInAir = 0.0000000;                    
                }
                else
                {
                    fTimeInAir = 0.0000000;
                }
                TestCrown.Destroy();
            }            
        }
        else
        {
            fTimeInAir = 0.0000000;
        }
        super.ProcessFalling(DeltaTime);
        return;
    }

    function Tick(float DeltaTime)
    {
        // End:0x26
        if((LeadChar == none) || bool(LeadChar.Physics) == bool(2))
        {
            return;
        }
        // End:0xCA
        if((((((GetStateName() != 'Pathing') && bool(LeadChar.Physics) != bool(2)) && bool(LeadChar.Physics) != bool(3)) && bool(LeadChar.Physics) != bool(4)) && !ActorReachable(LeadChar)) && FindBestPathToward(LeadChar))
        {
            ReachTime += DeltaTime;
            ReachTime = 0.0000000;
            CheckReachTime = 0.0000000;
            HandlePathToLeadChar();
            return;            
        }
        else
        {
            ReachTime = 0.0000000;
        }
        super.Tick(DeltaTime);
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

        // End:0x437
        if(BearsCam(Cam).bUseBearYaw)
        {
            // End:0x4C
            if(bReverseInput)
            {
                aForward = Abs(aForward * byte(2));
                aTurn = -aTurn;
                aStrafe = -aStrafe;
            }
            aForward *= 0.0800000;
            // End:0x96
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
            // End:0xE2
            if(bKeepStationary)
            {
                aForward = 0.0000000;
                aStrafe = 0.0000000;
            }
            // End:0x105
            if(bLockedOnTarget || bFixedFaceDirection)
            {
                NewAccel = ProcessAccel();                
            }
            else
            {
                GetAxes(Rotation, X, Y, Z);
                // End:0x1AE
                if(bScreenRelativeMovement)
                {
                    GetAxes(Cam.Rotation, X, Y, Z);
                    NewAccel = (aForward * X) + (aSideMove * Y);
                    // End:0x1AB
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
                    // End:0x253
                    if(bool(Cam.CameraMode) == bool(Cam.10))
                    {
                        NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
                        TurnHarryToFollowActor(0.0000000);
                        FollowActor(Cam.FollowCamActor).aForward = aForward;
                        FollowActor(Cam.FollowCamActor).aStrafe = aStrafe;                        
                    }
                    else
                    {
                        // End:0x2CE
                        if(Cam.GetStateName() == 'StateTransitionToFollow')
                        {
                            NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
                            TurnHarryToFollowActor(0.0000000);
                            FollowActor(Cam.FollowCamActor).aForward = 0.0000000;
                            FollowActor(Cam.FollowCamActor).aStrafe = 0.0000000;                            
                        }
                        else
                        {
                            // End:0x326
                            if(Cam.FollowCamActor != none)
                            {
                                FollowActor(Cam.FollowCamActor).aForward = 0.0000000;
                                FollowActor(Cam.FollowCamActor).aStrafe = 0.0000000;
                            }
                        }
                    }
                    // End:0x33C
                    if(bInDuelingMode)
                    {
                        NewAccel *= byte(1000000);
                    }
                }
            }
            // End:0x360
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
            UpdateRotation(DeltaTime, 1.0000000);
            // End:0x3BA
            if(VSize(NewAccel) != byte(0))
            {
                LastNewAccel = NewAccel;
            }
            ProcessMove(DeltaTime, NewAccel, DodgeMove, OldRotation - Rotation);
            // End:0x434
            if(Cam.IsInState('StateStandardCam'))
            {
                // End:0x434
                if((bHeroMovingNotAiming && bAutoCenterCamera) && !bInDuelingMode)
                {
                    // End:0x434
                    if(AnimFalling != SpongifyFallAnim)
                    {
                        Cam.SetPitch(-1500.0000000);
                    }
                }
            }            
        }
        else
        {
            super.PlayerMove(DeltaTime);
        }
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
            DesiredRotation = Rotator(LeadChar.Location - Location);
        }
        TCMoveToTargetLocTimer -= dtime;
        // End:0x23D
        if((TCMoveToTargetLocTimer <= byte(0)) || D <= byte(10))
        {
            TCMoveToTargetLocTimer = 0.0000000;
        }
        DontFaceMoveDirTimer -= dtime;
        // End:0x260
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
            // End:0xE0
            if(bool(Physics) != bool(3))
            {
                // End:0x86
                if(LeadChar.OnlyOneTrailingChar())
                {
                    // End:0x83
                    if((VSize2D(Velocity) > byte(1)) && ((bool(Physics) == bool(4)) || aForward != byte(0)) || aStrafe != byte(0))
                    {
                        DesiredRotation.Yaw = Rotator(Velocity).Yaw;
                    }                    
                }
                else
                {
                    DesiredRotation.Yaw = Rotator(LeadChar.Location - ((LeadChar.TrailingChar[0].vTargetLoc + LeadChar.TrailingChar[1].vTargetLoc) / byte(2))).Yaw;
                }
            }
        }
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        local Vector OldAccel;
        local float Speed;

        // End:0x2C2
        if(BearsCam(Cam).bUseBearYaw)
        {
            OldAccel = Acceleration;
            Acceleration = NewAccel;
            bIsTurning = Abs(byte(DeltaRot.Yaw) / DeltaTime) > byte(5000);
            bIsMoving = VSize2D(Acceleration) != byte(0);
            bStartMove = (VSize2D(OldAccel) == byte(0)) && bIsMoving;
            // End:0xB0
            if(bJustAltFired || bJustFired)
            {
                Velocity = vect(0.0000000, 0.0000000, 0.0000000);
                return;
            }
            // End:0xD9
            if(bPressedJump)
            {
                // End:0xCB
                if(IsUpArrowDown())
                {
                    AnimNotifyJump();                    
                }
                else
                {
                    PreJump();
                }
                bPressedJump = false;
            }
            Speed = VSize2D(Velocity);
            // End:0x2BF
            if(AnimSequence != JumpStartAnim)
            {
                // End:0x21B
                if(((((bool(Physics) != bool(2)) && !bForwardArrowDown) && !bBackArrowDown) && Speed < 1.0000000) && Acceleration == vect(0.0000000, 0.0000000, 0.0000000))
                {
                    // End:0x178
                    if(IsLeftArrowDown())
                    {
                        // End:0x175
                        if(AnimSequence != 'turnleft')
                        {
                            __NFUN_260__('turnleft', 1.5000000, 0.1200000);
                        }                        
                    }
                    else
                    {
                        // End:0x1A5
                        if(IsRightArrowDown())
                        {
                            // End:0x1A2
                            if(AnimSequence != 'turnright')
                            {
                                __NFUN_260__('turnright', 1.5000000, 0.1200000);
                            }                            
                        }
                        else
                        {
                            // End:0x218
                            if(((bool(Physics) != bool(2)) && bool(Physics) != bool(4)) && GetStateName() != 'StateTransform')
                            {
                                // End:0x218
                                if((AnimSequence != 'EndJump') && !__NFUN_282__() || (AnimSequence == 'turnleft') || AnimSequence == 'turnright')
                                {
                                    TweenToWaiting(0.1200000);
                                }
                            }
                        }
                    }                    
                }
                else
                {
                    // End:0x2BF
                    if((bool(Physics) == bool(1)) && AnimSequence != JumpStartAnim)
                    {
                        // End:0x29D
                        if(((Acceleration != vect(0.0000000, 0.0000000, 0.0000000)) && Speed > byte(1)) || (Acceleration == vect(0.0000000, 0.0000000, 0.0000000)) && Speed > byte(25))
                        {
                            bAnimTransition = true;
                            TweenToRunning(0.1500000);                            
                        }
                        else
                        {
                            // End:0x2BF
                            if(AnimSequence != JumpEndAnim)
                            {
                                bAnimTransition = true;
                                TweenToWaiting(0.1200000);
                            }
                        }
                    }
                }
            }            
        }
        else
        {
            super.ProcessMove(DeltaTime, NewAccel, DodgeMove, DeltaRot);
        }
        return;
    }

    function StartAiming(bool in_bHeroUsingSword)
    {
        return;
    }

    function BeginState()
    {
        // End:0x35
        if((Director != none) && Director.__NFUN_303__('BearsCombatDirector'))
        {
            BearsCombatDirector(Director).OnBeginState();
        }
        // End:0x78
        if((!IsLeadChar() && PathToActor != none) && VSize(PathToActor.Location - Location) > byte(350))
        {
            GotoState('Pathing');
        }
        // End:0x8E
        if(self.__NFUN_303__('Koda'))
        {
            SetCollision(true, true, false);
        }
        // End:0x9F
        if(Mesh == none)
        {
            SetMesh();
        }
        WalkBob = vect(0.0000000, 0.0000000, 0.0000000);
        DodgeDir = 0;
        bIsCrouching = false;
        bIsTurning = false;
        bPressedJump = false;
        // End:0xF5
        if((bool(Physics) != bool(2)) && bool(Physics) != bool(4))
        {
            SetPhysics(1);
        }
        // End:0x136
        if(((!__NFUN_282__() || AnimSequence == 'Walk') || AnimSequence == 'run') || AnimSequence == 'run2')
        {
            PlayWaiting();
        }
        return;
    }
SpecialTurnToActor:

    __NFUN_510__(SpecialMoveActor);
    SpecialMoveActor.Bump(self);
    goto 'End';
SpecialMoveToActor:


    RotationRate.Yaw = bool(byte(default.RotationRate.Yaw) * 0.2300000);
    TweenToRunning(0.1200000);
    bMovingBackwards = false;
    MoveTo(SpecialMoveActor.Location);
    goto 'End';
SpecialPathToActor:


    RotationRate.Yaw = bool(byte(default.RotationRate.Yaw) * 0.2300000);
    TweenToRunning(0.1200000);
    // End:0xA2
    if(!FindBestPathToward(SpecialMoveActor))
    {        
    }
    else
    {
        MoveTo(Destination);
        // End:0xD2
        if(VSize(SpecialMoveActor.Location - Location) < byte(32))
        {
            goto 'End';            
        }
        else
        {
            // End:0xE6
            if(ActorReachable(SpecialMoveActor))
            {
                goto 'SpecialMoveToActor';                
            }
            else
            {
                goto 'SpecialPathToActor';
            }
        }
    }
    J0xEC:

    RotationRate.Yaw = default.RotationRate.Yaw;
    StopMoving();
    GotoState('PlayerWalking');
    stop;    
}

state Tumbling
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        StopMoving();
        GotoState('Tumbling', 'EndRoll');
        return;
    }
Begin:

    __NFUN_259__('iceSlideRoll', 2.5000000);
    MoveTo(Location + (int(Rotation) * byte(96)), 2.5000000);
    FinishAnim();
EndRoll:


    __NFUN_259__('look_stand',, 0.3700000);
    FinishAnim();
    // End:0x54
    if(NextState != 'None')
    {
        GotoState(NextState);        
    }
    else
    {
        GotoState('PlayerWalking');
    }
    stop;                
}

state JumpTriggered
{
    function Bump(Actor Other)
    {
        // End:0x34
        if(Other.__NFUN_303__('Hero') && Hero(Other).IsLeadChar())
        {
            GotoState('PlayerWalking');
        }
        return;
    }

    event Landed(Vector HitNormal)
    {
        super(Hero).Landed(HitNormal);
        AnimFalling = 'None';
        __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Land,, 0.1000000, HeroAnimType);
        // End:0x4A
        if(bJumpAfterLand)
        {
            GotoState('JumpTriggered', 'RepeatJump');
        }
        return;
    }

    event MayFall()
    {
        bCanJump = false;
        GotoState('JumpTriggered', 'BigJump');
        return;
    }

    function bool CheckFloorInFront()
    {
        local Actor HitActor;
        local Vector HitNormal, HitLocation, OutVector;

        OutVector = Location + (int(Rotation) * byte(16));
        HitActor = Trace(HitNormal, HitLocation, OutVector + vect(0.0000000, 0.0000000, -64.0000000), OutVector, true);
        // End:0x55
        if(HitActor != none)
        {
            return false;            
        }
        else
        {
            return true;
        }
        return;
    }
WaitForLanding:

    // End:0x33
    if(bool(Physics) == bool(2))
    {
        WaitForLanding();
        __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Land,, 0.1000000, HeroAnimType);
        FinishAnim();
    }
    goto 'Begin';
RepeatJump:


    FinishAnim();
    bJumpAfterLand = false;
    PendingJumpTrigger.Touch(self);
    GotoState('PlayerWalking');
BigJump:


    __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Jump,, 0.1000000, HeroAnimType);
    bCanJump = true;
    BigJump(JumpDest);
Begin:


    __NFUN_510__(JumpDest);
    bCanJump = true;
    cm("jump triggered");
    // End:0x104
    if(JumpDest.bNoLedge)
    {
        __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Jump,, 0.1000000, HeroAnimType);
        bCanJump = true;
        BigJump(JumpDest);
        WaitForLanding();
        GotoState('None');        
    }
    else
    {
        // End:0x136
        if(!CheckFloorInFront())
        {
            TweenToRunning(0.1200000);
            bCanJump = true;
            MoveTo(JumpDest.Location);            
        }
        else
        {
            // End:0x14A
            if(bool(Physics) != bool(2))
            {
                MayFall();
            }
        }
    }
    stop;    
}

state FallingState
{
    ignores WarnTarget;

    event Landed(Vector HitNormal)
    {
        AnimFalling = 'None';
        StopMoving();
        __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Land,, 0.1000000, HeroAnimType);
        GotoState('FallingState', 'AfterLanded');
        super(Hero).Landed(HitNormal);
        return;
    }

    function adjustJump()
    {
        local float velZ;
        local Vector FullVel;

        velZ = Velocity.Z;
        FullVel = Normal(Velocity) * GroundSpeed;
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        // End:0xC1
        if(Location.Z > ((Destination.Z + CollisionHeight) + (byte(2) * MaxStepHeight)))
        {
            Velocity = FullVel;
            Velocity.Z = velZ;
            Velocity = __NFUN_523__();
            Velocity.Z = 0.0000000;
            // End:0xC1
            if(VSize(Velocity) < (0.9000000 * GroundSpeed))
            {
                Velocity.Z = velZ;
                return;
            }
        }
        Velocity = FullVel;
        Velocity.Z = default.JumpZ + velZ;
        Velocity = __NFUN_523__();
        return;
    }

    function bool CheckMoreSpongify()
    {
        local BearSpongifyPad CheckPad;
        local Actor HitActor;
        local Vector HitLocation, HitNormal;

        HitActor = Trace(HitLocation, HitNormal, Location + vect(0.0000000, 0.0000000, -128.0000000), Location, true);
        // End:0x43
        if(HitActor.__NFUN_303__('BearSpongifyPad'))
        {
            return true;
        }
        return;
    }

    function BeginState()
    {
        SetCollision(true, true, false);
        return;
    }

    function EndState()
    {
        SetCollision(default.bCollideActors, default.bBlockActors, default.bBlockPlayers);
        // End:0x2B
        if(self.__NFUN_303__('Koda'))
        {
            SetCollision(true, true, false);
        }
        return;
    }
Waiting:

    __NFUN_260__(JumpLoopAnim);
    bPendingBigJump = false;
    SetPhysics(2);
    WaitForLanding();
AfterLanded:


    __NFUN_259__(HeroAnims[bool(HeroAnimSet)].Land,, 0.1000000, HeroAnimType);
    StopMoving();
    // End:0x55
    if(CheckMoreSpongify())
    {
        FakeSpongify();
        WaitForLanding();
        StopMoving();
    }
    __NFUN_259__(JumpEndAnim, 1.5000000);
    FinishAnim();
    TweenToWaiting(0.1200000);
    // End:0x89
    if(NextState != 'None')
    {
        GotoState(NextState);        
    }
    else
    {
        StopMoving();
        GotoState('PlayerWalking');
    }
    stop;    
}

state OutOfBreath
{
    function SayOutOfBreath()
    {
        local BearsDialogManager BDM;

        // End:0x23
        foreach AllActors(Class'HGame.BearsDialogManager', BDM)
        {
            BDM.SayHereICome();
            // End:0x23
            break;            
        }        
        return;
    }
Begin:

    StopMoving();
    __NFUN_260__('OutOfBreath',, 0.1200000);
    Sleep(5.0000000);
    SayOutOfBreath();
    GotoState(NextState);
    stop;        
}

state stateTCJumpFromJumpLoc
{Begin:

    FinishRotation(vLeadCharSaveLoc2);
    fGenericTimer = Level.TimeSeconds;
    J0x1C:

    // End:0x51 [Loop If]
    if(!bReadyToJump && (Level.TimeSeconds - fGenericTimer) < byte(3))
    {
        Sleep(0.1000000);
        // [Loop Continue]
        goto J0x1C;
    }
    StateToGotoAfterMount = 'stateTCDoneWithClimb';
    SetPhysics(2);
    Velocity = ComputeTrajectoryByTime(vLeadCharSaveLoc1, vLeadCharSaveLoc2, VSize2D(vLeadCharSaveLoc1 - vLeadCharSaveLoc2) / byte(200));
    DesiredRotation.Yaw = Rotator(vLeadCharMountDir).Yaw;
    Sleep(5.0000000);
    GotoState('stateTCDoneWithClimb');
    stop;                
}

state Stopped
{    stop;
}

state MountFinish
{
    event PlayerTick(float DeltaTime)
    {
        super.PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }

    function BeginState()
    {
        ReduceCollisionSize();
        return;
    }

    function EndState()
    {
        local Vector vForward, vSide, vUp;

        GetAxes(Rotation, vForward, vSide, vUp);
        vForward *= byte(20);
        Acceleration = Vec(-vForward.X, -vForward.Y, 20.0000000);
        RestoreCollisionSize();
        StateToGotoAfterMount = 'None';
        return;
    }

    function ReduceCollisionSize()
    {
        SetCollisionSize(default.CollisionRadius * 0.5000000, default.CollisionHeight * 0.5000000, default.CollisionHeight * 0.5000000);
        PrePivot.Z -= (default.CollisionHeight * 0.5000000);
        return;
    }

    function RestoreCollisionSize()
    {
        PrePivot.Z += (default.CollisionHeight * 0.5000000);
        SetCollisionSize(default.CollisionRadius, default.CollisionHeight, 0.0000000);
        return;
    }
Begin:

    // End:0x38
    if(AnimSequence == 'climb96start')
    {
        MountDelta *= 0.5000000;
        FinishAnim();
        __NFUN_259__('Climb96End', ClimbRate,,, 'Move');
        PlayHardPullupEmoteSound();
    }
    FinishAnim();
    SetPhysics(1);
    CurrIdleAnimName = GetCurrIdleAnimName();
    __NFUN_259__(CurrIdleAnimName, 1.0000000, 0.2000000);
    OnEvent('ClimbDone');
    // End:0x82
    if(StateToGotoAfterMount != 'None')
    {
        GotoState(StateToGotoAfterMount);        
    }
    else
    {
        GotoState('PlayerWalking');
    }
    stop;        
}

state WalkForwardAfterMount
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    GotoState('PlayerWalking');
    stop;                
}

state WalkForwardAfterMount2
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    GotoState('PlayerWalking');
    stop;                
}

state stateTCDoneWithClimb
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    LeadChar.TrailingChar[0].bReadyToJump = true;
    // End:0x67
    if((((iWhichTrailingChar == 0) && OtherTrailingChar == none) || iWhichTrailingChar == 1) && LeadChar.IsInState('WalkForwardAfterMount2'))
    {
        LeadChar.GotoState('PlayerWalking');
    }
    LeadChar.SetTargetLocations();
    TCMoveToTargetLocTimer = 0.6600000;
    GotoState('PlayerWalking');
    stop;            
}

state Mounting
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    DesiredRotation.Yaw = Rotator(Vec(ClimbDestination.X, ClimbDestination.Y, Location.Z) - Location).Yaw;
    DesiredRotation.Pitch = 0;
    MountDelta = ClimbDestination - Location;
    MountDelta -= (Normal(MountDelta * vect(1.0000000, 1.0000000, 0.0000000)) * byte(30));
    // End:0xFE
    if(bFallingMount && MountDelta.Z >= (byte(80) * DrawScale))
    {
        MountDelta.Z -= (byte(82) * DrawScale);
        __NFUN_259__('Climb96', ClimbRate, 0.2000000,, 'Move');
        PlayFallingPullupEmoteSound();        
    }
    else
    {
        // End:0x14A
        if(MountDelta.Z < (byte(48) * DrawScale))
        {
            MountDelta.Z -= (byte(32) * DrawScale);
            __NFUN_259__('Climb32', ClimbRate,,, 'Move');
            PlayEasyPullupEmoteSound();            
        }
        else
        {
            // End:0x196
            if(MountDelta.Z < (byte(80) * DrawScale))
            {
                MountDelta.Z -= (byte(64) * DrawScale);
                __NFUN_259__('Climb64', ClimbRate,,, 'Move');
                PlayHardPullupEmoteSound();                
            }
            else
            {
                MountDelta.Z -= (byte(96) * DrawScale);
                __NFUN_259__('Climb96', ClimbRate,,, 'Move');
                PlayHardPullupEmoteSound();
            }
        }
    }
    GotoState('MountFinish');
    stop;        
}

state StateAttachedToTarget
{
    function BeginState()
    {
        MyAttachedController.OnBeginState();
        return;
    }

    function EndState()
    {
        MyAttachedController.OnEndState();
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        MyAttachedController.OnPlayerTick(DeltaTime);
        return;
    }

    function Tick(float DeltaTime)
    {
        MyAttachedController.OnTick(DeltaTime);
        return;
    }

    function Landed(Vector HitNormal)
    {
        LogInternal(string(self) $ " StateAttachedToTarget Landed");
        super(Hero).Landed(HitNormal);
        MyAttachedController.OnLanded(HitNormal);
        return;
    }

    function Falling()
    {
        LogInternal(string(self) $ " StateAttachedToTarget Falling");
        super(Hero).Falling();
        Velocity.Z = fSaveZVelocity;
        return;
    }

    function Bump(Actor Other)
    {
        super(Hero).Bump(Other);
        MyAttachedController.OnBump(Other);
        return;
    }

    function Touch(Actor Other)
    {
        super(Actor).Touch(Other);
        MyAttachedController.OnTouch(Other);
        return;
    }

    function AnimEnd()
    {
        super(Actor).AnimEnd();
        MyAttachedController.OnAnimEnd();
        return;
    }

    event HitWall(Vector HitNormal, Actor HitWall)
    {
        LogInternal((string(self) $ " **** HIT WALL ") $ string(HitWall));
        super(Actor).HitWall(HitNormal, HitWall);
        MyAttachedController.OnHitWall(HitNormal, HitWall);
        return;
    }
Begin:

    Sleep(MyAttachedController.fStartTimeDelay);
    stop;        
}

state BearSwimming extends PlayerWalking
{
    function BeginState()
    {
        Disable('Timer');
        // End:0x1A
        if(!__NFUN_282__())
        {
            TweenToWaiting(0.3000000);
        }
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
            // End:0xC7
            if((bool(Physics) != bool(3)) && bool(Physics) != bool(2))
            {
                // End:0x6A
                if(LeadChar.OnlyOneTrailingChar())
                {
                    // End:0x67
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
            else
            {
                DesiredRotation = Rotator(LeadChar.Location - Location);
            }
        }
        return;
    }

    function SetGroundSpeed(float D, float tolerance)
    {
        local bool bLeadCharMovingTowardsTarget;

        CurrentLabel = 'SetGroundSpeed';
        bLeadCharMovingTowardsTarget = (Normal(LeadChar.Velocity) Dot Normal(vTargetLoc - LeadChar.Location)) > 0.7000000;
        // End:0x11A
        if(((D > (tolerance + Target2dOuterToleranceDelta)) || (((vTargetLoc - Location) * vect(1.0000000, 1.0000000, 0.0000000)) Dot ((LeadChar.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000))) < byte(0)) || bLeadCharMovingTowardsTarget)
        {
            GroundSpeed = default.GroundRunSpeed * __NFUN_1033__(1.1000000, 1.2000000);
            // End:0xDE
            if(bLeadCharMovingTowardsTarget)
            {
                GroundSpeed *= 1.3000000;
            }
            // End:0x117
            if(D > (tolerance + Target2dOuterToleranceDelta))
            {
                GroundSpeed *= (byte(1) + ((D - (tolerance + Target2dOuterToleranceDelta)) / byte(150)));
            }            
        }
        else
        {
            // End:0x15B
            if(D < (tolerance + byte(5)))
            {
                GroundSpeed = default.GroundRunSpeed * __NFUN_1033__(0.8500000, 0.9000000);
                Target2dOuterToleranceDelta = __NFUN_1033__(12.0000000, 20.0000000);
            }
        }
        WaterSpeed = GroundSpeed;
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

    function TweenToWalking(float TweenTime)
    {
        __NFUN_260__('swim');
        return;
    }

    function TweenToRunning(float TweenTime)
    {
        __NFUN_260__('swim');
        return;
    }

    function EndState()
    {
        bWet = true;
        Disable('Timer');
        return;
    }

    event UpdateEyeHeight(float DeltaTime)
    {
        return;
    }

    function Landed(Vector HitNormal)
    {
        // End:0x29
        if(!bUpdating)
        {
            PlayLanded(Velocity.Z);
            TakeFallingDamage();
            bJustLanded = true;
        }
        // End:0x48
        if(Region.Zone.bWaterZone)
        {
            SetPhysics(3);            
        }
        else
        {
            GotoState('PlayerWalking');
            AnimEnd();
        }
        return;
    }

    function AnimEnd()
    {
        local Vector X, Y, Z;

        GetAxes(Rotation, X, Y, Z);
        // End:0x5A
        if((Acceleration Dot X) <= byte(0))
        {
            // End:0x51
            if(__NFUN_293__(AnimSequence) == 'TakeHit')
            {
                bAnimTransition = true;
                TweenToWaiting(0.2000000);                
            }
            else
            {
                PlayWaiting();
            }            
        }
        else
        {
            // End:0x82
            if(__NFUN_293__(AnimSequence) == 'TakeHit')
            {
                bAnimTransition = true;
                TweenToSwimming(0.2000000);                
            }
            else
            {
                PlaySwimming();
            }
        }
        return;
    }

    function ZoneChange(ZoneInfo NewZone)
    {
        local Actor HitActor;
        local Vector HitLocation, HitNormal, checkpoint;

        // End:0x13B
        if(!NewZone.bWaterZone)
        {
            // End:0x58
            if(bUpAndOut && CheckWaterJump(HitNormal))
            {
                SetPhysics(2);
                Velocity.Z = 160.0000000 + (byte(2) * CollisionRadius);
                GotoState('PlayerWalking');                
            }
            else
            {
                // End:0x94
                if(!FootRegion.Zone.bWaterZone || Velocity.Z > byte(160))
                {
                    SetPhysics(2);
                    GotoState('PlayerWalking');                    
                }
                else
                {
                    checkpoint = Location;
                    // End:0xC3
                    if(IsLeadChar())
                    {
                        checkpoint.Z -= (CollisionHeight + 6.0000000);                        
                    }
                    else
                    {
                        checkpoint.Z -= (LeadChar.CollisionHeight + 6.0000000);
                    }
                    HitActor = Trace(HitLocation, HitNormal, checkpoint, Location, false);
                    // End:0x12F
                    if(HitActor != none)
                    {
                        GotoState('PlayerWalking');
                        TrailingChar[0].GotoState('PlayerWalking');
                        AnimEnd();                        
                    }
                    else
                    {
                        // End:0x138
                        if(IsLeadChar())
                        {
                        }
                    }
                }
            }            
        }
        else
        {
            Disable('Timer');
            SetPhysics(3);
        }
        return;
    }

    function Tick(float DeltaTime)
    {
        local Vector X, Y, Z;
        local float Speed2D;

        GetAxes(Rotation, X, Y, Z);
        super.Tick(DeltaTime);
        return;
    }

    function ProcessMove(float DeltaTime, Vector NewAccel, Actor.EDodgeDir DodgeMove, Rotator DeltaRot)
    {
        local Vector OldAccel;
        local float Speed;
        local Vector X, Y, Z, HitNormal;

        GetAxes(Rotation, X, Y, Z);
        // End:0x59
        if(bUpAndOut && CheckWaterJump(HitNormal))
        {
            SetPhysics(2);
            Velocity.Z = 160.0000000 + (byte(2) * CollisionRadius);
            GotoState('PlayerWalking');
            return;
        }
        OldAccel = Acceleration;
        Acceleration = NewAccel;
        bIsTurning = Abs(byte(DeltaRot.Yaw) / DeltaTime) > byte(5000);
        bUpAndOut = (X Dot Acceleration) > byte(0);
        // End:0xD2
        if(bJustAltFired || bJustFired)
        {
            Velocity = vect(0.0000000, 0.0000000, 0.0000000);
            return;
        }
        // End:0xE9
        if(bPressedJump)
        {
            DoJump();
            bPressedJump = false;
        }
        // End:0x1E9
        if((bool(Physics) == bool(1)) || bool(Physics) == bool(3))
        {
            Speed = VSize2D(Velocity);
            // End:0x1E9
            if((!bAnimTransition || AnimFrame > byte(0)) && !(AnimSequence == HeroAnims[bool(HeroAnimSet)].Land) && (Speed < byte(5)) || VSize2D(Acceleration) == byte(0))
            {
                // End:0x1D6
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

    function PlayerMove(float DeltaTime)
    {
        local float Speed2D;
        local Vector X, Y, Z, NewAccel;

        GetAxes(Rotation, X, Y, Z);
        super.PlayerMove(DeltaTime);
        // End:0xE9
        if(!bShowMenu)
        {
            Speed2D = Sqrt((Velocity.X * Velocity.X) + (Velocity.Y * Velocity.Y));
            // End:0x79
            if(Speed2D == byte(0))
            {
                Speed2D = 1020.0000000;
            }
            WalkBob = (((Y * Bob) * 0.5000000) * Speed2D) * Sin(4.0000000 * Level.TimeSeconds);
            WalkBob.Z = ((Bob * 1.5000000) * Speed2D) * Sin(8.0000000 * Level.TimeSeconds);
        }
        return;
    }
    stop;
}

state StateTransform extends PlayerWalking
{
    function BeginState()
    {
        LogInternal("StateTransform BeginState() for " $ string(self));
        fTransformRotateTimer = 0.0000000;
        eTransformPrevPhysics = Physics;
        SetPhysics(5);
        bFixedRotationDir = true;
        bRotateToDesired = false;
        RotationRate.Pitch = 0;
        RotationRate.Yaw = bool(fTransformRotateSpeed);
        RotationRate.Roll = 0;
        PlayParticles();
        // End:0x97
        if(TransformSound != none)
        {
            __NFUN_264__(TransformSound, 1);
        }
        return;
    }

    function PlayParticles()
    {
        // End:0x1E
        if(TransformParticleClass[0] != none)
        {
            __NFUN_278__(TransformParticleClass[0],,, Location);
        }
        // End:0x3C
        if(TransformParticleClass[1] != none)
        {
            __NFUN_278__(TransformParticleClass[1],,, Location);
        }
        // End:0x5C
        if(TransformParticleClass[2] != none)
        {
            __NFUN_278__(TransformParticleClass[2],,, Location);
        }
        return;
    }

    function EndState()
    {
        local float fFlashScale;

        fFlashScale = 60.0000000;
        SetPhysics(eTransformPrevPhysics);
        bFixedRotationDir = default.bFixedRotationDir;
        bRotateToDesired = default.bRotateToDesired;
        RotationRate.Pitch = default.RotationRate.Pitch;
        RotationRate.Yaw = default.RotationRate.Yaw;
        RotationRate.Roll = default.RotationRate.Roll;
        Mesh = TransformMesh;
        SkelAnim = TransformSkelAnim;
        DrawScale = default.DrawScale;
        PlayParticles();
        SetPhysics(2);
        Acceleration *= byte(0);
        Velocity *= byte(0);
        RemoveCarriedBear();
        ClientFlash(-0.0200000 * fFlashScale, fFlashScale * vect(20.0000000, 20.0000000, 20.0000000));
        return;
    }

    function RemoveCarriedBear()
    {
        // End:0x2B
        if(ExtraBear != none)
        {
            ExtraBear.SetOwner(none);
            ExtraBear.Destroy();
            ExtraBear = none;
        }
        return;
    }

    function bool IsLookingInRightDirection()
    {
        local float Max, angle;

        Max = fTransformRotateSpeed / 6.0000000;
        angle = byte(BearsCam(Cam).GetShortestSignedAngle(Rotation.Yaw, TransformPrevRotation.Yaw));
        angle = byte(bool(angle) & 65535);
        return (angle < Max) && angle > -Max;
        return;
    }

    function Tick(float DeltaTime)
    {
        // End:0x0B
        if(IsLeadChar())
        {
            return;
        }
        fTransformRotateTimer += DeltaTime;
        // End:0x38
        if((fTransformRotateTimer > fTransformRotateTime) && IsLookingInRightDirection())
        {
            GotoState(TransformNextState);
        }
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        super.PlayerTick(DeltaTime);
        fTransformRotateTimer += DeltaTime;
        // End:0x38
        if((fTransformRotateTimer > fTransformRotateTime) && IsLookingInRightDirection())
        {
            GotoState(TransformNextState);
        }
        return;
    }
Begin:

    // End:0x17
    if(TransformAnim != 'None')
    {
        __NFUN_260__(TransformAnim);
    }
    stop;                
}

state StateFlyLikeAnEagle extends PlayerWalking
{
    function BeginState()
    {
        super.BeginState();
        LogInternal("StateFlyLikeAnEagle BeginState()");
        bInitialHeightSet = false;
        vPrevLocation = Location;
        AirSpeed = EagleFlyingSpeed;
        fOrigCamLookAtDistance = Cam.CurrentSet.fLookAtDistance;
        Cam.CurrentSet.fLookAtDistance = fFlyingLookAtDistance;
        TweenAlpha = 1.0000000;
        SetPhysics(4);
        CarryBear();
        // End:0xD5
        if(IsLeadChar())
        {
            // End:0xB8
            if(NewMusicTrigger != none)
            {
                SavedMusicTriggerTag = NewMusicTrigger.Tag;
            }
            TriggerEvent('silence', self, none);
            PlayMusic(EagleMusicSong, 0.5000000);
        }
        EagleEmoteStartTime = Level.TimeSeconds;
        TimeToPlayEagleEmote = byte(Rand(12) + 4);
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        local Vector vNextLocation;

        LogInternal(" StateFlyLikeAnEagle HitWall");
        // End:0x57
        if(bInitialHeightSet && bNoEagleClimb)
        {
            vNextLocation = Location;
            vNextLocation.Z = fFlyingHeight;
            SetLocation(vNextLocation);
        }
        return;
    }

    function HandleIdleKeyboard()
    {
        return;
    }

    function ZoneChange(ZoneInfo NewZone)
    {
        return;
    }

    function EndState()
    {
        LogInternal(" StateFlyLikeAnEagle EndState() called next state is " $ string(GetStateName()));
        AirSpeed = default.AirSpeed;
        Cam.CurrentSet.fLookAtDistance = fOrigCamLookAtDistance;
        RemoveCarriedBear();
        TriggerEvent('silence', self, none);
        TriggerEvent(SavedMusicTriggerTag, self, none);
        super.EndState();
        return;
    }

    function RemoveCarriedBear()
    {
        local Vector X, Y, Z, ThrowVelocity;

        GetAxes(Rotation, X, Y, Z);
        switch(TossKodaDir)
        {
            // End:0x35
            case 0:
                ThrowVelocity = X * byte(196);
                // End:0x99
                break;
            // End:0x50
            case 1:
                ThrowVelocity = X * byte(-196);
                // End:0x99
                break;
            // End:0x68
            case 2:
                ThrowVelocity = Y * byte(196);
                // End:0x99
                break;
            // End:0x83
            case 3:
                ThrowVelocity = Y * byte(-196);
                // End:0x99
                break;
            // End:0xFFFF
            default:
                ThrowVelocity = X * byte(-196);
                break;
        }
        Koda(TrailingChar[0]).SetPhysics(2);
        Koda(TrailingChar[0]).AddVelocity(ThrowVelocity);
        Koda(TrailingChar[0]).GotoState('FallAfterEagle');
        Koda(TrailingChar[0]).DrawScale = Koda(TrailingChar[0]).default.DrawScale;
        return;
    }

    function CarryBear()
    {
        // End:0xD1
        if(ExtraBear == none)
        {
            ExtraBear = GenBear3(FancySpawn(Class'HGame.GenBear3',,, Location + Vec(0.0000000, 0.0000000, 200.0000000),, true));
            ExtraBear.SetLocation(Location);
            LogInternal((string(self) $ " Spawned ExtraBear ") $ string(ExtraBear));
            ExtraBear.Mesh = SkeletalMesh'HPModels.skKenaiMesh';
            ExtraBear.SkelAnim = Animation'HPModels.skKenaiAnims';
            ExtraBear.DrawScale = EagleScale;
            ExtraBear.SetCollision(false, false, false);
            ExtraBear.bAlignBottomAlways = true;
        }
        ExtraBear.GotoState('stateInactive');
        ExtraBear.SetOwner(self);
        ExtraBear.SetRotation(self.Rotation);
        ExtraBear.SetPhysics(11);
        ExtraBear.rTrailerRotationOffset.Yaw = 0;
        ExtraBear.bTrailerSameRotation = true;
        ExtraBear.bTrailerPrePivot = true;
        // End:0x16A
        if(__NFUN_329__())
        {
            KenaiOffsetFromEagle = Vec(-5.0000000, 0.0000000, -26.0000000);
        }
        ExtraBear.PrePivot = KenaiOffsetFromEagle;
        ExtraBear.__NFUN_260__('eaglecarry');
        ExtraBear.bHidden = false;
        Koda(TrailingChar[0]).DrawScale = Koda(TrailingChar[0]).EagleScale;
        Koda(TrailingChar[0]).GotoState('StateCarriedByEagle');
        Koda(TrailingChar[0]).SetOwner(self);
        Koda(TrailingChar[0]).SetRotation(self.Rotation);
        Koda(TrailingChar[0]).SetPhysics(11);
        Koda(TrailingChar[0]).rTrailerRotationOffset.Yaw = 0;
        Koda(TrailingChar[0]).bTrailerSameRotation = true;
        Koda(TrailingChar[0]).bTrailerPrePivot = true;
        Koda(TrailingChar[0]).PrePivot = KodaOffsetFromEagle;
        Koda(TrailingChar[0]).__NFUN_260__('Ridingeagle');
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        super.PlayerTick(DeltaTime);
        SetPhysics(4);
        SetNewPosition(DeltaTime);
        // End:0x3A
        if(ExtraBear != none)
        {
            ExtraBear.PrePivot = KenaiOffsetFromEagle;
        }
        // End:0xA8
        if((Level.TimeSeconds - EagleEmoteStartTime) > TimeToPlayEagleEmote)
        {
            // End:0x6C
            if(Rand(2) == 0)
            {
                PlayBearEagleEmoteSound();                
            }
            else
            {
                Koda(TrailingChar[0]).PlayBearEagleEmoteSound();
            }
            EagleEmoteStartTime = Level.TimeSeconds;
            TimeToPlayEagleEmote = 10.0000000 + byte(Rand(30));
        }
        return;
    }

    function SetNewPosition(float DeltaTime)
    {
        local Vector TLocation;
        local float fCurrentGroundHeight;
        local bool bTraceSucceeded;
        local Vector vHitLocation, vHitNormal, vTraceEnd, vTraceStart, vForward, vSide,
	        vUp;

        local Actor HitActor;
        local float fTemp;

        GetAxes(Rotation, vForward, vSide, vUp);
        vTraceEnd = Location - (byte(9999) * vUp);
        vTraceStart = Location + (byte(16) * vForward);
        HitActor = Trace(vHitLocation, vHitNormal, vTraceEnd, Location);
        // End:0xD7
        if(!bInitialHeightSet)
        {
            // End:0xA8
            if(HitActor == Level)
            {
                fPrevGroundHeight = vHitLocation.Z;
                fFlyingHeight = vHitLocation.Z + fFlyingHeightOffset;                
            }
            else
            {
                fPrevGroundHeight = Location.Z;
                fFlyingHeight = Location.Z + fFlyingHeightOffset;
            }
            bInitialHeightSet = true;
        }
        // End:0x172
        if(HitActor == Level)
        {
            // End:0x172
            if((vHitLocation.Z > fPrevGroundHeight) && !bNoEagleClimb)
            {
                fTemp = (vHitLocation.Z + fFlyingHeightOffset) - fFlyingHeight;
                fFlyingHeight = vHitLocation.Z + fFlyingHeightOffset;
                fPrevGroundHeight = vHitLocation.Z;
                LogInternal("StateFlyLikeAnEagle EAGLE CLIMBING");
            }
        }
        TLocation.X = Location.X;
        TLocation.Y = Location.Y;
        TLocation.Z = fFlyingHeight;
        vNextLocation = vPrevLocation + ((TLocation - vPrevLocation) * 0.8000000);
        // End:0x1E5
        if(bNoEagleClimb)
        {
            vNextLocation.Z = fFlyingHeight;
        }
        vPrevLocation = vNextLocation;
        SetLocation(vNextLocation);
        return;
    }
Begin:

    // End:0x11
    if(IsLeadChar())
    {
        __NFUN_260__('carry');
    }
    stop;        
}

state PathToGoal
{
    function BigJump(Actor JumpDest)
    {
        SetPhysics(2);
        Velocity = ComputeTrajectoryByTime(Location, JumpDest.Location, JumpTime);
        NextState = GetStateName();
        MoveTarget = none;
        // End:0x70
        if(self.__NFUN_303__('Koda') && Koda(self).bPendingWaitMode)
        {
            Koda(self).bWaitMode = true;
        }
        GotoState('FallingState', 'Waiting');
        return;
    }
    stop;
}

state Pathing
{
    function bool ShouldWait()
    {
        local int I;

        // End:0x0F
        if(!LineOfSightTo(LeadChar))
        {
            return false;
        }
        // End:0x33
        if(VSize(Location - LeadChar.Location) > byte(312))
        {
            return true;
        }
        // End:0xCC
        if(VSize(Location - LeadChar.Location) > byte(312))
        {
            // End:0xCA
            if(FindBestPathToward(PathToActor))
            {
                I = 0;
                J0x6A:

                // End:0xCA [Loop If]
                if(I <= 15)
                {
                    // End:0xC0
                    if(VSize(RouteCache[I].Location - Location) > VSize(RouteCache[I].Location - LeadChar.Location))
                    {
                        return false;
                    }
                    I++;
                    // [Loop Continue]
                    goto J0x6A;
                }
            }
            return true;
        }
        return false;
        return;
    }

    function HandleSpecialPause()
    {
        StopMoving();
        GotoState('Pathing', 'SpecialPause');
        return;
    }

    function Timer()
    {
        BigJump(MoveTarget);
        return;
    }

    function BeginState()
    {
        SetPathActor();
        bIgnoreWaterWhenFalling = true;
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

        LogInternal(string(self) $ " SetPathActor");
        // End:0xE0
        if(GatherItemClass != none)
        {
            // End:0xBF
            foreach AllActors(Class'Engine.Actor', A, GatherItemTag)
            {
                // End:0xBE
                if(((A.GetStateName() != 'PickupProp') && (A.Class == GatherItemClass) || ClassIsChildOf(A.Class, GatherItemClass)) && ActorReachable(A) || FindBestPathToward(A))
                {
                    bGatheringItems = true;
                    PathToActor = A;
                    StateToGotoAfterMount = 'Pathing';
                    // End:0xBF
                    break;
                }                
            }            
            // End:0xDD
            if(PathToActor == none)
            {
                StateToGotoAfterMount = 'PlayerWalking';
                GotoState('PlayerWalking');
            }            
        }
        else
        {
            // End:0x13D
            foreach AllActors(Class'Engine.Actor', A, PathActorTag)
            {
                // End:0x13C
                if(!A.__NFUN_303__('Mover') && !A.__NFUN_303__('LoopMover'))
                {
                    PathToActor = A;
                    StateToGotoAfterMount = 'Pathing';
                    // End:0x13D
                    break;
                }                
            }            
        }
        return;
    }

    function EndState()
    {
        FailedPathCount = 0;
        bIgnoreWaterWhenFalling = false;
        return;
    }

    function Tick(float DeltaTime)
    {
        // End:0x6C
        if(bGatheringItems)
        {
            // End:0x5D
            if(((TempTimer > 1.0000000) && PathToActor == none) || PathToActor.GetStateName() == 'PickupProp')
            {
                TempTimer = 0.0000000;
                PathToActor = none;
                GotoState('Pathing', 'startPath');
                return;
            }
            TempTimer += DeltaTime;            
        }
        else
        {
            super(Actor).Tick(DeltaTime);
        }
        return;
    }

    event Landed(Vector HitNormal)
    {
        // End:0x1D
        if(VSize2D(Velocity) > byte(0))
        {
            TweenToRunning(0.1200000);
        }
        super(Hero).Landed(HitNormal);
        PlayLandedEmoteSound();
        return;
    }
WaitForLeadChar:

    TweenToWaiting(0.1200000);
    __NFUN_510__(LeadChar);
    Sleep(0.1000000);
    // End:0x5B
    if((VSize(LeadChar.Location - Location) <= byte(312)) && !ShouldWait())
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


    // End:0xAD
    if(AnimSequence == 'standloop')
    {
        __NFUN_259__('standend',, 0.1200000);
        FinishAnim();
        TweenToWaiting(0.1200000);
        Sleep(0.1200000);
    }
    StopMoving();
    SetPathActor();
Begin:


    // End:0xCA
    if(bHidden)
    {
        bHidden = false;
    }
    // End:0xFD
    if(AnimSequence == 'standloop')
    {
        __NFUN_259__('standend',, 0.1200000);
        FinishAnim();
        TweenToWaiting(0.1200000);
        Sleep(0.1200000);
    }
    Sleep(0.0000000);
    SetPathActor();
    TweenToRunning(0.1200000);
    // End:0x175
    if((bWaitForLeadChar && ShouldWait()) && VSize(LeadChar.Location - Location) > byte(312))
    {
        TweenToWaiting(0.1200000);
        StopMoving();
        __NFUN_510__(LeadChar);
        Sleep(0.0000000);
        goto 'WaitForLeadChar';
    }
    // End:0x21D
    if((!PathToActor.__NFUN_303__('NavigationPoint') && LineOfSightTo(PathToActor)) && ActorReachable(PathToActor))
    {
        LastMoveTarget = none;
        // End:0x1CB
        if(PathToActor.__NFUN_303__('Kenai'))
        {
            MoveToward(PathToActor);            
        }
        else
        {
            MoveTo(PathToActor.Location);
        }
        // End:0x20C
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
        // End:0x2CD
        if(!FindBestPathToward(PathToActor))
        {
            FailedPathCount++;
            TweenToWaiting(0.1200000);
            // End:0x269
            if(FailedPathCount > 15)
            {
                SetLocation(PathToActor.Location);
                FailedPathCount = 0;
                goto 'Reached';
            }
            // End:0x27D
            if(bPendingBigJump)
            {
                Sleep(2.0000000);                
            }
            else
            {
                // End:0x2A8
                if((PathToActor == LeadChar) && bool(PathToActor.Physics) != bool(2))
                {                    
                }
                else
                {
                    // End:0x2BC
                    if(PathToActor != none)
                    {
                        goto 'Begin';                        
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
            // End:0x32C
            if((CachedNavPoint == MoveTarget) && VSize2D(CachedNavPoint.Location - Location) > VSize2D(CachedNavPoint.Location - LeadChar.Location))
            {
                GotoState('PlayerWalking');                
            }
            else
            {
                CachedNavPoint = MoveTarget;
                // End:0x353
                if(Region.Zone.bWaterZone)
                {
                    SetPhysics(3);
                }
                MoveTo(Destination);
                // End:0x383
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
    J0x389:

    // End:0x3D0
    if(self.__NFUN_303__('Koda') && Koda(self).bPendingWaitMode)
    {
        StopMoving();
        Koda(self).bWaitMode = true;
        GotoState('Waiting');        
    }
    else
    {
        StopMoving();
        // End:0x3E7
        if(bDebugPath)
        {
            Sleep(100.0000000);
        }
        TweenToWaiting(0.1200000);
        __NFUN_510__(LeadChar);
        // End:0x40E
        if(GatherItemClass != none)
        {
            goto 'Begin';            
        }
        else
        {
            HitSpongifyPad = none;
            bPendingBigJump = false;
            bPathToGoal = false;
            NextState = 'None';
            StopMoving();
            // End:0x448
            if(bWaitUntilLeadCatchesUp)
            {
                goto 'WaitForKenai';                
            }
            else
            {
                GotoState('PlayerWalking');
            }
        }
    }
    J0x44F:

    // End:0x497
    if((LeadChar != none) && VSize(LeadChar.Location - Location) > byte(96))
    {
        TweenToWaiting(0.1200000);
        Sleep(0.1000000);
        goto 'WaitForKenai';        
    }
    else
    {
        bWaitUntilLeadCatchesUp = false;
        HitSpongifyPad = none;
        bPendingBigJump = false;
        bPathToGoal = false;
        NextState = 'None';
        StopMoving();
        GotoState('PlayerWalking');
    }
    stop;    
}

state Waiting
{
    ignores TakeDamage;

    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
Begin:

    StateToGotoWhenDone = 'Waiting';
    StopMoving();
    TweenToWaiting(0.1200000);
    stop;            
}

state stateIdle
{
    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }
    stop;
}

state CutJump
{
    function CutBypass()
    {
        GotoState('CutJump', 'WaitForLand');
        return;
    }

    function FootZoneChange(ZoneInfo NewZone)
    {
        // End:0x1A
        if(NewZone.bWaterZone)
        {
            __NFUN_278__(Class'HPParticle.WaterSplash');
        }
        return;
    }

    event Landed(Vector HitNormal)
    {
        OnEvent('ActionDone');
        DoCutCueNotify();
        return;
    }

    function AnimNotifyJump()
    {
        return;
    }

    event PlayerTick(float DeltaTime)
    {
        super(Hero).PlayerTick(DeltaTime);
        BearsCam(Cam).SetRotationYaw(Cam.CamTarget.Rotation.Yaw);
        return;
    }

    event MayFall()
    {
        bCanJump = true;
        return;
    }

    function AnimEnd()
    {
        return;
    }

    function EndState()
    {
        bAvoidLedges = default.bAvoidLedges;
        bStopAtLedges = default.bStopAtLedges;
        return;
    }
WaitForLand:

    // End:0x47
    if(bool(Physics) != bool(2))
    {
        SetPhysics(2);
        __NFUN_260__(JumpLoopAnim);
        DesiredRotation = Rotation;
        Velocity = int(Rotation) * byte(96);
        Velocity.Z = 300.0000000;
    }
    WaitForLanding();
    OnEvent('ActionDone');
    DoCutCueNotify();
Begin:


    bAvoidLedges = false;
    bStopAtLedges = false;
    __NFUN_259__(JumpStartAnim,, 0.1200000);
    FinishAnim();
    SetPhysics(2);
    __NFUN_260__(JumpLoopAnim);
    DesiredRotation = Rotation;
    Velocity = int(Rotation) * byte(96);
    Velocity.Z = 300.0000000;
    OnEvent('ActionDone');
    DoCutCueNotify();
    GotoState('stateIdle');
FastDrop:


    SetPhysics(2);
    __NFUN_260__(JumpLoopAnim);
    DesiredRotation = Rotation;
    Velocity = int(Rotation) * byte(96);
    Velocity.Z = 300.0000000;
    stop;    
}

defaultproperties
{
    ClimbRate=1.0000000
    TotalRoarSounds=6
    UseCharmSound=Sound'HPSounds.Events.All_Charm_Use'
    fScreenMouseSpeed3D=0.0010000
    fScreenMouseSpeed2D=0.0050000
    BearToEagleParticleClass=Class'HPParticle.Lapf_hit'
    EagleToBearParticleClass=Class'HPParticle.Lapf_hit'
    EagleToBearSound=Sound'HPSounds.Items.eagle_power_up_ends'
    fTransformRotateTime=1.0000000
    fTransformRotateSpeed=40000.0000000
    EagleTransformAnim="Fly"
    BearTransformAnim="roar"
    EagleScale=0.7500000
    EagleFlyingSpeed=400.0000000
    EagleMusicSong="Secret_Cave_loop"
    KenaiOffsetFromEagle=(X=-15.0000000,Y=0.0000000,Z=-26.0000000)
    KodaOffsetFromEagle=(X=-2.0000000,Y=0.0000000,Z=1.0000000)
    fFlyingHeightOffset=160.0000000
    fFlyingLookAtDistance=210.0000000
    MaxFallSpeedBeforeDeath=-1000.0000000
    JumpSuperAnim="superjump"
    JumpLoopAnim="jumploop"
    JumpStartAnim="StartJump"
    JumpEndAnim="EndJump"
    HeroLandAnimRate=1.5000000
    bNoHeroAnimChannel=true
    IdleMonitorTimeOut=2.5000000
    CamClass=Class'HGame.BearsCam'
    SpongifyFallAnim="superjump"
    bFraserMode=false
    ScreenMouseSpeed=0.0010000
    HUDType=Class'HGame.BearHud'
    TotalGameStateTokens=14
    GameStateMasterList="GSTATE000,GSTATE010,GSTATE020,GSTATE030,GSTATE040,GSTATE050,GSTATE060,GSTATE070,GSTATE090,GSTATE100,GSTATE900,GSTATE910,GSTATE920,GSTATE930"
    HeadRootBoneName="Body_Neck1"
    bClimbSpecial=true
    AirControl=0.0000000
    bMinimalBuoyancy=true
    AutoJumpThreshold=128.0000000
    MinAutoJumpCos=0.1200000
    bAutoJumpWaterCheck=true
    FootstepSounds(5)=()
    FootstepSounds(6)=()
    FootstepSounds(8)=()
    FootstepSounds(9)=()
    FootstepSounds(10)=()
    FootstepSounds(11)=()
    FootstepSounds(12)=()
    DefaultFootstepSoundType=9
    DefaultLandedSoundType=-1
    FootstepSoundRollOff=0.7000000
    RunAnimRate=2.3000000
    Mesh=SkeletalMesh'HPModels.skKenaiMesh'
    TransientSoundRadius=10000.0000000
    CutName="Kenai"
}