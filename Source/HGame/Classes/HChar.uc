class HChar extends HPawn
    config;

const WATCH_FOR_Hero_ARRAY_SIZE = 3;

enum EEnemyBar
{
    EnemyBar_Aragog,                // 0
    EnemyBar_Basilisk,              // 1
    EnemyBar_Duellist,              // 2
    EnemyBar_Peeves,                // 3
    EnemyBar_Seeker,                // 4
    EnemyBar_None                   // 5
};

var(EnemyHealth) HChar.EEnemyBar EnemyHealthBar;
var name SavedState;
var(Movement) float RunSpeed;
var(SpellEffects) bool bFlipPushable;
var(SpellEffects) float fFlipPushForceXY;
var(SpellEffects) float fFlipPushForceZ;
var Actor aHolding;
var(Fidgets) bool bPlayFidgetAnims;
var name CurrFidgetAnimName;
var name CurrIdleAnimName;
var int FidgetNums;
var int IdleNums;
var(Fidgets) int iMinIdleSeconds;
var(Fidgets) int iMaxIdleSeconds;
var(BumpLines) bool bUseBumpLine;
var(BumpLines) bool bBumpCaptureHero;
var(BumpLines) string BumpLineSet;
var(BumpLines) string BumpLineSetPrefix;
var(BumpLines) bool bDoRandomBumpLine;
var(BumpLines) bool bTurnWhenBumped;
var(BumpLines) bool bContinueCurrentAnimation;
var(BumpLines) bool bHeadTrackWhenBumped;
var int lastRandomBumpLine;
var int curBumpLine;
var name SavedPreBumpState;
var Rotator SavedPreBumpRot;
var float LastBumpTime;
var Sound soundFalling[10];
var() float fFallSoundDist;
var Sound soundCurrFalling;
var Sound ObjectPickupSound;
var(WatchForHero) bool bCouldWatchForHero;
var int HowManyBaseAnims;
var int HowManyBaseSounds;
var int HowManyAlarmAnims;
var int HowManyAlarmSounds;
var float fCurrTime;
var float fDuration;
var Vector vTemp;
var int iCanSeeHeroCounter;
var bool bTempDontLookForHero;
var Vector vLastPosition;
var int iStuckCounter;
var bool bDoStuckChecking;
var(WatchForHero) name BaseWatchAnim[3];
var(WatchForHero) string BaseWatchSound[3];
var(WatchForHero) name BaseAlarmAnim[3];
var(WatchForHero) string BaseAlarmSound[3];
var(WatchForHero) float fWatchForHeroDist;
var(WatchForHero) float fCutSceneTime;
var(WatchForHero) float fNotifyOthersHearDistance;
var(WatchForHero) name EventName;
var Actor aListenToMe;
var bool bCapturedFromStateIdle;

function bool ShouldStartLookingForHero()
{
    return true;
    return;
}

function bool IsHuntingHero()
{
    return false;
    return;
}

function bool CanSeeHero(optional bool bLookingForHero, optional bool bDontCareAboutFOV)
{
    local Vector V;
    local float f;

    // End:0x14
    if(playerHero.bIsGoyle)
    {
        return false;
    }
    V = playerHero.Location - Location;
    f = VSize(V);
    // End:0x58
    if(!bLookingForHero)
    {
        // End:0x58
        if(f > fWatchForHeroDist)
        {
            return false;
        }
    }
    // End:0x7B
    if(bLookingForHero && f < byte(350))
    {
        bDontCareAboutFOV = true;
    }
    // End:0xC3
    if(!bDontCareAboutFOV && (Normal((playerHero.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000)) Dot int(Rotation)) < -0.7000000)
    {
        return false;
    }
    V = Normal(V Cross vect(0.0000000, 0.0000000, 1.0000000));
    // End:0x115
    if(!FastTrace(playerHero.Location + ((V * playerHero.CollisionRadius) * 0.5000000)))
    {
        return false;
    }
    // End:0x14B
    if(!FastTrace(playerHero.Location - ((V * playerHero.CollisionRadius) * 0.5000000)))
    {
        return false;
    }
    return true;
    return;
}

function float PlayRandomSoundAndAnimFirstTime()
{
    local int randNumber;
    local float duration;

    // End:0x38
    if(HowManyBaseSounds > 0)
    {
        randNumber = Rand(HowManyBaseSounds);
        duration = DeliverLocalizedDialog(BaseWatchSound[randNumber], true, 0.0000000);        
    }
    else
    {
        duration = 0.0100000;
    }
    // End:0x59
    if(HowManyBaseAnims == 0)
    {
        __NFUN_259__('Idle');        
    }
    else
    {
        randNumber = Rand(HowManyBaseAnims);
        __NFUN_259__(BaseWatchAnim[randNumber]);
    }
    return duration;
    return;
}

function float PlayRandomSoundAndAnimSecondTime()
{
    local int randNumber;
    local float duration;

    // End:0x38
    if(HowManyAlarmSounds > 0)
    {
        randNumber = Rand(HowManyAlarmSounds);
        duration = DeliverLocalizedDialog(BaseAlarmSound[randNumber], true, 0.0000000);        
    }
    else
    {
        duration = 0.0100000;
    }
    // End:0x69
    if(HowManyAlarmAnims > 0)
    {
        randNumber = Rand(HowManyAlarmAnims);
        __NFUN_259__(BaseAlarmAnim[randNumber]);
    }
    return duration;
    return;
}

function NotifyOthersOfHero()
{
    local HChar A;

    // End:0x71
    foreach AllActors(Class'HGame.HChar', A)
    {
        // End:0x70
        if((A.bCouldWatchForHero && VSize(Location - A.Location) < fNotifyOthersHearDistance) && A.ShouldStartLookingForHero())
        {
            aListenToMe = self;
            A.GotoState('StartFollowingHero');
        }        
    }    
    return;
}

function Tick(float DeltaTime)
{
    super.Tick(DeltaTime);
    // End:0x38
    if(ActorToLinkToWeapBone != none)
    {
        ActorToLinkToWeapBone.SetLocation(WeaponLoc);
        ActorToLinkToWeapBone.SetRotation(WeaponRot);
    }
    // End:0x4B
    if(soundFalling[0] != none)
    {
        HandleFallSounds();
    }
    // End:0x58
    if(!bCouldWatchForHero)
    {
        return;
    }
    fCurrTime += DeltaTime;
    // End:0x75
    if(fCurrTime < 1.0000000)
    {
        return;
    }
    fCurrTime = 0.0000000;
    // End:0xA6
    if(!IsHuntingHero() && CanSeeHero(false))
    {
        SaveState();
        GotoState('SaySomethingFirstTime');
        return;
    }
    return;
}

function PreBeginPlay()
{
    local string AnimName;
    local int I;
    local name nm;

    super.PreBeginPlay();
    FidgetNums = 0;
    I = 1;
    J0x14:

    // End:0x72 [Loop If]
    if(I <= 16)
    {
        AnimName = "fidget_" $ string(I);
        nm = StringToAnimName(AnimName);
        // End:0x68
        if(nm == 'None')
        {
            FidgetNums = I - 1;
            // [Explicit Break]
            goto J0x72;
        }
        I++;
        // [Loop Continue]
        goto J0x14;
    }
    J0x72:

    IdleNums = 0;
    I = 1;
    J0x80:

    // End:0xDC [Loop If]
    if(I <= 16)
    {
        AnimName = "idle_" $ string(I);
        nm = StringToAnimName(AnimName);
        // End:0xD2
        if(nm == 'None')
        {
            IdleNums = I - 1;
            // [Explicit Break]
            goto J0xDC;
        }
        I++;
        // [Loop Continue]
        goto J0x80;
    }
    J0xDC:

    HowManyBaseAnims = 0;
    HowManyBaseSounds = 0;
    HowManyAlarmAnims = 0;
    HowManyAlarmSounds = 0;
    // End:0x105
    if(!bCouldWatchForHero)
    {
        return;
    }
    I = 0;
    J0x10C:

    // End:0x13A [Loop If]
    if(I < 3)
    {
        // End:0x130
        if(BaseWatchAnim[I] == 'None')
        {
            // [Explicit Break]
            goto J0x13A;
        }
        I++;
        // [Loop Continue]
        goto J0x10C;
    }
    J0x13A:

    HowManyBaseAnims = I;
    I = 0;
    J0x14C:

    // End:0x177 [Loop If]
    if(I < 3)
    {
        // End:0x16D
        if(BaseWatchSound[I] == "")
        {
            // [Explicit Break]
            goto J0x177;
        }
        I++;
        // [Loop Continue]
        goto J0x14C;
    }
    J0x177:

    HowManyBaseSounds = I;
    I = 0;
    J0x189:

    // End:0x1B7 [Loop If]
    if(I < 3)
    {
        // End:0x1AD
        if(BaseAlarmAnim[I] == 'None')
        {
            // [Explicit Break]
            goto J0x1B7;
        }
        I++;
        // [Loop Continue]
        goto J0x189;
    }
    J0x1B7:

    HowManyAlarmAnims = I;
    I = 0;
    J0x1C9:

    // End:0x1F4 [Loop If]
    if(I < 3)
    {
        // End:0x1EA
        if(BaseAlarmSound[I] == "")
        {
            // [Explicit Break]
            goto J0x1F4;
        }
        I++;
        // [Loop Continue]
        goto J0x1C9;
    }
    J0x1F4:

    HowManyAlarmSounds = I;
    // End:0x222
    if(bool(playerHero.Difficulty) == 1)
    {
        GroundRunSpeed = 240.0000000;        
    }
    else
    {
        // End:0x243
        if(bool(playerHero.Difficulty) == 2)
        {
            GroundRunSpeed = 270.0000000;
        }
    }
    return;
}

function name GetCurrFidgetAnimName()
{
    local string AnimName;
    local int Index;
    local name nm;

    // End:0x11
    if(FidgetNums == 0)
    {
        return IdleAnimName;
    }
    Index = 1 + Rand(FidgetNums);
    AnimName = "fidget_" $ string(Index);
    nm = StringToAnimName(AnimName);
    return nm;
    return;
}

function name GetCurrIdleAnimName()
{
    local string AnimName;
    local int Index;
    local name nm;

    // End:0x11
    if(IdleNums == 0)
    {
        return IdleAnimName;
    }
    Index = Rand(IdleNums + 1);
    // End:0x3B
    if(Index == 0)
    {
        AnimName = "idle";        
    }
    else
    {
        AnimName = "idle_" $ string(Index);
    }
    nm = StringToAnimName(AnimName);
    return nm;
    return;
}

event Bump(Actor Other)
{
    local HChar A;
    local bool bDoBump;

    // End:0xB7
    if((Other.__NFUN_303__('Hero') && bCouldWatchForHero) && !playerHero.bIsGoyle)
    {
        // End:0xB5
        if((EventName != 'None') && !HPHUD(playerHero.myHUD).bCutSceneMode)
        {
            playerHero.ClientMessage("Trigger Event................" $ string(EventName));
            playerHero.GotoState('stateCutIdle');
            GotoState('CaughtHero');
        }
        return;
    }
    // End:0x145
    if(bUseBumpLine && Other == Level.PlayerHeroActor)
    {
        bDoBump = true;
        // End:0x112
        foreach AllActors(Class'HGame.HChar', A)
        {
            // End:0x111
            if(A.IsInState('DoingBumpLine'))
            {
                bDoBump = false;
                // End:0x112
                break;
            }            
        }        
        // End:0x143
        if(bDoBump && (Level.TimeSeconds - LastBumpTime) > 0.7500000)
        {
            DoBumpLine();
        }
        return;
    }
    super(Actor).Bump(Other);
    return;
}

function DoBumpLine(optional bool bJustTalk, optional string AlternateBumpLineSet)
{
    local string sSetID, sSayTextID, sSayText;
    local Sound dlgSound;
    local float sndLen;
    local TimedCue tcue;
    local int ri, rm;

    // End:0x1A
    if(!bUseBumpLine && !bJustTalk)
    {
        return;
    }
    // End:0x49
    if(HPHUD(playerHero.myHUD).bCutSceneMode && !bJustTalk)
    {
        return;
    }
    // End:0xAA
    if((BumpLineSet == "") && AlternateBumpLineSet == "")
    {
        Level.PlayerHeroActor.ClientMessage(("ERROR BUMPLINES:" $ string(self)) $ " has no BumpLineSet");
        return;
    }
    // End:0x151
    if(AlternateBumpLineSet != "")
    {
        sSetID = AlternateBumpLineSet;
        Level.PlayerHeroActor.ClientMessage((("BUMPLINES:" $ string(self)) $ " looking for BumpLineSet:") $ sSetID);
        sSayTextID = Localize(sSetID, "line" $ string(Rand(int(Localize(sSetID, "Count", "BumpSet")))), "BumpSet");        
    }
    else
    {
        // End:0x177
        if(BumpLineSetPrefix != "")
        {
            sSetID = (BumpLineSetPrefix $ "_") $ BumpLineSet;            
        }
        else
        {
            sSetID = BumpLineSet;
        }
        Level.PlayerHeroActor.ClientMessage((("BUMPLINES:" $ string(self)) $ " looking for BumpLineSet:") $ BumpLineSet);
        // End:0x263
        if(bDoRandomBumpLine)
        {
            rm = int(Localize(sSetID, "Count", "BumpSet"));
            ri = Rand(rm);
            // End:0x22D
            if(ri == lastRandomBumpLine)
            {
                ri = bool(byte(ri + 1) % byte(rm));
            }
            lastRandomBumpLine = ri;
            sSayTextID = Localize(sSetID, "line" $ string(ri), "BumpSet");            
        }
        else
        {
            sSayTextID = Localize(sSetID, "line" $ string(curBumpLine), "BumpSet");
            curBumpLine++;
            // End:0x2D5
            if(InStr(sSayTextID, "<") > -1)
            {
                curBumpLine = 0;
                sSayTextID = Localize(sSetID, "line" $ string(curBumpLine), "BumpSet");
            }
        }
        // End:0x33F
        if(InStr(sSayTextID, "<") > -1)
        {
            Level.PlayerHeroActor.ClientMessage((("ERROR BUMPLINES:" $ string(self)) $ " couldn't find BumpLineSet:") $ BumpLineSet);
            return;
        }
    }
    Level.PlayerHeroActor.ClientMessage((("BUMPLINES:" $ string(self)) $ " looking for BumpLine ID:") $ sSayTextID);
    sSayText = Localize("all", sSayTextID, "BumpDialog");
    // End:0x435
    if(InStr(sSayText, "<?") > -1)
    {
        Level.PlayerHeroActor.ClientMessage((((("ERROR BUMPLINES:" $ string(self)) $ " couldn't find BumpLine ID:") $ sSayTextID) $ " from BumpLineSet:") $ BumpLineSet);
        return;
    }
    SavedPreBumpState = GetStateName();
    SavedPreBumpRot = Rotation;
    // End:0x4AB
    if(bBumpCaptureHero && Level.PlayerHeroActor.CutNotifyActor != none)
    {
        Level.PlayerHeroActor.CutNotifyActor = self;
        Level.PlayerHeroActor.CutCommand("capture");
    }
    CutNotifyActor = self;
    dlgSound = Sound(DynamicLoadObject("AllDialog." $ sSayTextID, Class'Engine.Sound'));
    // End:0x511
    if(dlgSound != none)
    {
        sndLen = GetSoundDuration(dlgSound);
        __NFUN_264__(dlgSound, 5, 1.4000000,, 100000.0000000,, true);        
    }
    else
    {
        sndLen = (byte(Len(sSayText)) * 0.0100000) + 3.0000000;
    }
    sSayText = HandleFacialExpression(sSayText, bool(sndLen));
    // End:0x596
    if(!bJustTalk)
    {
        tcue = __NFUN_278__(Class'Engine.TimedCue');
        tcue.CutNotifyActor = self;
        tcue.SetupTimer(sndLen + 0.5000000, "_BumpLineCue");
    }
    Level.PlayerHeroActor.myHUD.SetSubtitleText(sSayText, sndLen);
    // End:0x5D3
    if(!bJustTalk)
    {
        GotoState('DoingBumpLine');
    }
    return;
}

function bool ObjectPickup(Actor obj, name nHoldingBone)
{
    // End:0x5E
    if(obj.Owner != none)
    {
        playerHero.ClientMessage((" ERROR when " $ string(Name)) $ " is trying to pickup an object!");
        return false;
    }
    aHolding = obj;
    aHolding.SetOwner(self);
    aHolding.AttachToOwner(nHoldingBone);
    aHolding.SetCollision(false, false, false);
    __NFUN_264__(ObjectPickupSound);
    return true;
    return;
}

function ObjectThrow(Vector vThrow, bool bCollideActors, bool bCollideWorld)
{
    // End:0x54
    if(aHolding == none)
    {
        playerHero.ClientMessage((" ERROR when " $ string(Name)) $ " is trying to throw an object!");
        return;
    }
    aHolding.SetPhysics(2);
    aHolding.AnimBone = 0;
    aHolding.SetCollision(bCollideActors);
    aHolding.bCollideWorld = bCollideWorld;
    aHolding.Velocity = vThrow;
    aHolding.SetOwner(none);
    aHolding = none;
    return;
}

function bool HandleSpellFlipendo(optional baseSpell spell, optional Vector vHitLocation)
{
    super.HandleSpellFlipendo(spell, vHitLocation);
    // End:0x55
    if(bFlipPushable == true)
    {
        SetPhysics(2);
        Velocity = Normal(Location - playerHero.Location) * fFlipPushForceXY;
        Velocity.Z = fFlipPushForceZ;
    }
    return true;
    return;
}

function Landed(Vector HitNormal)
{
    super(Pawn).Landed(HitNormal);
    ClientMessage("HChar Landed");
    // End:0x56
    if(bFlipPushable == true)
    {
        SetPhysics(1);
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    }
    return;
}

function DoPickup(Actor A)
{
    return;
}

function DoAttack(name AttackType)
{
    return;
}

function DoAction(name Action)
{
    return;
}

function DoPossess()
{
    return;
}

function DoUnPossess()
{
    return;
}

function CanAttack()
{
    return;
}

function OnTouch()
{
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

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, sCutName;
    local Actor A;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x46
    if(sActualCommand ~= "Capture")
    {
        // End:0x43
        if(IsInState('stateIdle'))
        {
            bCapturedFromStateIdle = true;
            GotoState('stateCutCapture');
        }        
    }
    else
    {
        // End:0x76
        if(sActualCommand ~= "Release")
        {
            // End:0x76
            if(bCapturedFromStateIdle && IsInState('stateCutCapture'))
            {
                GotoState('stateIdle');
            }
        }
    }
    // End:0x9C
    if(sActualCommand ~= "Set")
    {
        return CutCommand_HandleSet(Command, cue, bFastFlag);
    }
    return super.CutCommand(Command, cue, bFastFlag);
    return;
}

function bool CutCommand_HandleSet(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sVarName, sVarValue;
    local int I;

    sVarName = ParseDelimitedString(Command, " ", 2, false);
    sVarValue = ParseDelimitedString(Command, " ", 3, false);
    sVarName = Caps(sVarName);
    switch(sVarName)
    {
        // End:0x87
        case "BUMPSET":
            cm((string(self) $ " Setting BumpLineSet to:") $ sVarValue);
            BumpLineSet = sVarValue;
            // End:0xD8
            break;
        // End:0xD5
        case "BUMPPREFIX":
            cm((string(self) $ " Setting BumpLineSetPrefix to:") $ sVarValue);
            BumpLineSetPrefix = sVarValue;
            // End:0xD8
            break;
        // End:0xFFFF
        default:
            break;
    }
    CutCue(cue);
    return true;
    return;
}

function SaveState()
{
    SavedState = GetStateName();
    return;
}

function RestoreState()
{
    GotoState(SavedState);
    return;
}

function float GetHealth()
{
    return byte(Health);
    return;
}

function Sound GetRandomFallSound()
{
    local int nActualSounds;

    nActualSounds = 0;
    J0x07:

    // End:0x31 [Loop If]
    if(nActualSounds < 10)
    {
        // End:0x27
        if(soundFalling[nActualSounds] == none)
        {
            // [Explicit Break]
            goto J0x31;
        }
        nActualSounds++;
        // [Loop Continue]
        goto J0x07;
    }
    J0x31:

    // End:0x4D
    if(nActualSounds > 0)
    {
        return soundFalling[Rand(nActualSounds)];        
    }
    else
    {
        return none;
    }
    return;
}

function HandleFallSounds()
{
    local Vector vUnderLocation;

    // End:0x0F
    if(soundFalling[0] == none)
    {
        return;
    }
    // End:0x75
    if(bool(Physics) == bool(2))
    {
        // End:0x72
        if(soundCurrFalling == none)
        {
            vUnderLocation = Location + Vec(0.0000000, 0.0000000, -fFallSoundDist);
            // End:0x72
            if(FastTrace(vUnderLocation, Location))
            {
                soundCurrFalling = GetRandomFallSound();
                __NFUN_264__(soundCurrFalling, 0);
            }
        }        
    }
    else
    {
        // End:0x91
        if(soundCurrFalling != none)
        {
            __NFUN_568__(soundCurrFalling, 0);
            soundCurrFalling = none;
        }
    }
    return;
}

state StartFollowingHero
{
    function bool ShouldStartLookingForHero()
    {
        return false;
        return;
    }

    function bool IsHuntingHero()
    {
        return true;
        return;
    }
Begin:

    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    __NFUN_260__(IdleAnimName, __NFUN_1033__(0.8000000, 1.2000000), 0.2000000);
    Sleep(__NFUN_1033__(1.5000000, 3.0000000));
    fDuration = PlayRandomSoundAndAnimFirstTime();
    fDuration -= 1.5000000;
    Sleep(fDuration);
    GotoState('followHero');
    stop;                
}

state followHero
{
    function bool ShouldStartLookingForHero()
    {
        return false;
        return;
    }

    function bool IsHuntingHero()
    {
        return true;
        return;
    }

    function BeginState()
    {
        vLastPosition = vect(0.0000000, 0.0000000, 0.0000000);
        iStuckCounter = 0;
        iCanSeeHeroCounter = 0;
        TriggerEvent('SilenceTwo', none, none);
        TriggerEvent('ChaseMusic', none, none);
        return;
    }

    function Tick(float dtime)
    {
        // End:0x3E
        if(VSize2D(Location - vLastPosition) < byte(1))
        {
            iStuckCounter++;
            // End:0x3B
            if(iStuckCounter > 4)
            {
                bTempDontLookForHero = true;
                GotoState('RandomLookForHero');
            }            
        }
        else
        {
            iStuckCounter = 0;
        }
        vLastPosition = Location;
        return;
    }
Begin:

    GroundSpeed = GroundRunSpeed + byte(175);
    __NFUN_260__(RunAnimName,, 0.7500000);
    vTemp = playerHero.Location - Location;
    vTemp = Location + ((byte(2) * vTemp) / VSize(vTemp));
    MoveTo(vTemp);
    DesiredRotation.Yaw = Rotator(playerHero.Location - Location).Yaw;
    // End:0xAE
    if(!CanSeeHero(true, true))
    {
        iCanSeeHeroCounter++;
        // End:0xAE
        if(iCanSeeHeroCounter > 2)
        {
            GotoState('RandomLookForHero');
        }
    }
    GotoState('followHero');
    stop;        
}

state RandomLookForHero
{
    function bool ShouldStartLookingForHero()
    {
        return false;
        return;
    }

    function bool IsHuntingHero()
    {
        return true;
        return;
    }

    function BeginState()
    {
        vLastPosition = vect(0.0000000, 0.0000000, 0.0000000);
        iStuckCounter = 0;
        bDoStuckChecking = true;
        iCanSeeHeroCounter = 0;
        bPlayRunAnim = true;
        FindNewVTempBasedOnNormal((playerHero.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000));
        return;
    }

    function EndState()
    {
        bTempDontLookForHero = false;
        return;
    }

    function HitWall(Vector HitNormal, Actor HitWall)
    {
        FindNewVTempBasedOnNormal(HitNormal);
        GotoState('RandomLookForHero');
        return;
    }

    function FindNewVTempBasedOnNormal(Vector HitNormal)
    {
        local Rotator R;

        R.Yaw = Rotator(HitNormal).Yaw;
        R.Yaw = bool(byte(R.Yaw) + __NFUN_1033__(-15000.0000000, 15000.0000000)) & 65535;
        vTemp = Location + (int(R) * byte(75));
        return;
    }
Begin:

    // End:0x2A
    if(bPlayRunAnim)
    {
        GroundSpeed = GroundRunSpeed + byte(175);
        __NFUN_260__(RunAnimName,, 0.7500000);        
    }
    else
    {
        GroundSpeed = GroundWalkSpeed;
        __NFUN_260__(WalkAnimName,, 0.7500000);
    }
    MoveTo(vTemp);
    bTempDontLookForHero = false;
    bDoStuckChecking = false;
    DesiredRotation.Yaw = Rotation.Yaw + Rand(65536);
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    __NFUN_260__(IdleAnimName, __NFUN_1033__(0.8000000, 1.2000000), 0.2500000);
    Sleep(__NFUN_1033__(0.7500000, 1.5000000));
    FindNewVTempBasedOnNormal((playerHero.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000));
    FinishRotation(vTemp);
    bDoStuckChecking = true;
    iStuckCounter = 0;
    iCanSeeHeroCounter++;
    // End:0x126
    if(iCanSeeHeroCounter > 2)
    {
        bPlayRunAnim = false;
    }
    // End:0x13B
    if(CanSeeHero(true, true))
    {
        GotoState('followHero');        
    }
    else
    {
        GotoState('RandomLookForHero');
    }
    stop;    
}

state LookForHeroIdle
{
    function bool IsHuntingHero()
    {
        return true;
        return;
    }

    function bool ShouldStartLookingForHero()
    {
        return false;
        return;
    }
Begin:

    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    __NFUN_260__(IdleAnimName, __NFUN_1033__(0.8000000, 1.2000000), 0.2000000);
    stop;            
}

state CaughtHero
{
    function bool ShouldStartLookingForHero()
    {
        return false;
        return;
    }

    function bool IsHuntingHero()
    {
        return true;
        return;
    }

    function BeginState()
    {
        local Characters A;

        // End:0x40
        foreach AllActors(Class'HGame.Characters', A)
        {
            // End:0x3F
            if((A != self) && A.bCouldWatchForHero)
            {
                A.GotoState('LookForHeroIdle');
            }            
        }        
        return;
    }
Begin:

    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    __NFUN_260__(IdleAnimName, __NFUN_1033__(0.8000000, 1.2000000), 0.2000000);
    FinishRotation(playerHero.Location);
    playerHero.ClientMessage("Start to say something second time................" $ string(self));
    fDuration = PlayRandomSoundAndAnimSecondTime();
    Sleep(fDuration);
    playerHero.ClientMessage("End   to say something second time................" $ string(self));
    // End:0x145
    if(EventName != 'None')
    {
        playerHero.ClientMessage("Trigger Event................" $ string(EventName));
        TriggerEvent(EventName, none, none);
    }
    stop;        
}

state SaySomethingFirstTime
{
    function bool ShouldStartLookingForHero()
    {
        return false;
        return;
    }

    function bool IsHuntingHero()
    {
        return true;
        return;
    }

    function BeginState()
    {
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        return;
    }
Begin:

    playerHero.ClientMessage("Start to say something first time................." $ string(self));
    fDuration = PlayRandomSoundAndAnimFirstTime();
    fDuration -= 1.5000000;
    Sleep(fDuration * 0.2000000);
    NotifyOthersOfHero();
    Sleep(fDuration * 0.8000000);
    playerHero.ClientMessage("End   to say something first time................." $ string(self));
    GotoState('followHero');
    stop;        
}

state DoingBumpLine
{
    function BeginState()
    {
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        // End:0x43
        if(!bContinueCurrentAnimation)
        {
            __NFUN_259__('Idle', 1.0000000, 0.5000000);
        }
        return;
    }

    function EndState()
    {
        // End:0x0F
        if(bHeadTrackWhenBumped)
        {
            StopHeadLook();
        }
        return;
    }

    event Bump(Actor Other)
    {
        super(Actor).Bump(Other);
        return;
    }

    function CutCue(string cue)
    {
        // End:0x43
        if(bBumpCaptureHero)
        {
            Level.PlayerHeroActor.CutCommand("release");
            Level.PlayerHeroActor.CutNotifyActor = none;
        }
        CutNotifyActor = none;
        // End:0x68
        if(AnimTurnLeft != 'None')
        {
            GotoState('DoingBumpLine', 'TurnBack');            
        }
        else
        {
            GotoState(SavedPreBumpState);
            DesiredRotation = SavedPreBumpRot;
            bRotateToDesired = true;
            LastBumpTime = Level.TimeSeconds;
        }
        return;
    }
TurnBack:

    // End:0x2F
    if(!bContinueCurrentAnimation)
    {
        // End:0x26
        if(AnimTurnLeft != 'None')
        {
            PlayTurnAnim(int(SavedPreBumpRot));
        }
        FinishRotation(int(SavedPreBumpRot));
    }
    GotoState(SavedPreBumpState);
    DesiredRotation = SavedPreBumpRot;
    LastBumpTime = Level.TimeSeconds;
    bRotateToDesired = true;
Begin:


    DesiredRotation = Rotation;
    // End:0x85
    if(bHeadTrackWhenBumped)
    {
        MakeHeadWatchActor(Level.PlayerHeroActor);
    }
    // End:0x150
    if(bTurnWhenBumped)
    {
        // End:0x114
        if(NeedToTurn(playerHero.Location))
        {
            RotationRate.Yaw = 20000;
            // End:0xFA
            if(((AnimTurnLeft != 'None') && AnimSequence != AnimTurnLeft) && AnimSequence != AnimTurnRight)
            {
                PlayTurnAnim(playerHero.Location);
            }
            FinishRotation(LocationSameZ(playerHero.Location));            
        }
        else
        {
            // End:0x142
            if((AnimSequence == AnimTurnLeft) || AnimSequence == AnimTurnRight)
            {
                __NFUN_260__('Idle',, 0.1200000);
            }
        }
        Sleep(0.0000000);
        goto 'Begin';
    }
    stop;            
}

auto state patrol
{    stop;
}

state stateIdle
{Begin:

    // End:0xB6
    if(bPlayFidgetAnims)
    {
        CurrFidgetAnimName = GetCurrFidgetAnimName();
        CurrIdleAnimName = GetCurrIdleAnimName();
        // End:0x7B
        if(FidgetNums != 0)
        {
            __NFUN_260__(CurrIdleAnimName, __NFUN_1033__(0.8000000, 1.2000000), 0.5000000);
            Sleep(__NFUN_1033__(byte(iMinIdleSeconds), byte(iMaxIdleSeconds)));
            FinishAnim();
            __NFUN_259__(CurrFidgetAnimName, __NFUN_1033__(0.8000000, 1.2000000), 0.2000000);
            FinishAnim();            
        }
        else
        {
            // End:0xAE
            if(__NFUN_263__(CurrIdleAnimName))
            {
                __NFUN_259__(CurrIdleAnimName, __NFUN_1033__(0.8000000, 1.2000000), 0.2000000);
                FinishAnim();
                Sleep(0.0100000);                
            }
            else
            {
                Sleep(0.1000000);
            }
        }
    }
    Sleep(0.0001000);
    goto 'Begin';
    stop;            
}

state stateCutCapture
{    stop;
}

defaultproperties
{
    EnemyHealthBar=5
    fFlipPushForceXY=200.0000000
    fFlipPushForceZ=250.0000000
    bPlayFidgetAnims=true
    iMinIdleSeconds=5
    iMaxIdleSeconds=10
    bDoRandomBumpLine=true
    bTurnWhenBumped=true
    lastRandomBumpLine=99
    fFallSoundDist=100.0000000
    fWatchForHeroDist=512.0000000
    fCutSceneTime=10.0000000
    fNotifyOthersHearDistance=600.0000000
    EventName="CallSnape"
    ShadowClass=Class'Engine.ActorShadow'
    bCantStandOnMe=true
    bCanWalk=true
    GroundSpeed=200.0000000
    AirSpeed=100.0000000
    AccelRate=1024.0000000
    SightRadius=1000.0000000
    PeripheralVision=0.8500000
    BaseEyeHeight=40.7500000
    EyeHeight=40.7500000
    DefaultFootstepSoundType=2
    Physics=1
    bGestureFaceHorizOnly=false
    Buoyancy=118.8000000
}