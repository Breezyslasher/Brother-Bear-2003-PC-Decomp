class CutScene extends Actor
    notplaceable;

const MAX_THREADS = 20;

var() string aThreadScripts[20];
var CutScript aThreads[20];
var bool bHasBeenDisabled;
var bool Saved_bBumpStarts;
var bool Saved_bTriggerStarts;
var bool Saved_bDoImmediateStart;
var() bool bBumpStarts;
var() bool bTriggerStarts;
var() bool bLevelLoadStarts;
var() string Filename;
var() bool bPlayOnce;
var() bool bDelayLevelFadeIn;
var() bool bTriggerTogglesBumpStart;
var() bool bSkipAllowed;
var bool bDoImmediateStart;
var bool bPlaying;
var int numScriptsPlaying;
var int nPlayedCount;
var bool bFastForwarding;
var int safetyLoopCount;

function CutSceneLog(string Str)
{
    Level.PlayerHeroActor.ClientMessage((("CutSceneLog:<" $ Filename) $ ">") $ Str);
    LogInternal((("CutSceneLog:<" $ Filename) $ ">") $ Str);
    return;
}

function OpenCutConsole()
{
    HPConsole(Level.PlayerHeroActor.Player.Console).ShowCutConsole(true);
    return;
}

function CutCue(string cue)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x48 [Loop If]
    if(I < 20)
    {
        // End:0x3E
        if(aThreads[I] != none)
        {
            aThreads[I].CutCue(cue);
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

event OnResolveGameState()
{
    // End:0x78
    if(!bInCurrentGameState)
    {
        GotoState('Disabled');
        LogInternal((("*** " $ string(self)) $ " is NOT in the current GameState. CurrentGameState = ") $ Hero(Level.PlayerHeroActor).CurrentGameState);        
    }
    else
    {
        GotoState('Idle');
        LogInternal((("*** " $ string(self)) $ " is *IN* the current GameState. CurrentGameState = ") $ Hero(Level.PlayerHeroActor).CurrentGameState);
        // End:0x131
        if(bDelayLevelFadeIn && bLevelLoadStarts)
        {
            // End:0x10F
            if(bPlayOnce && nPlayedCount > 0)
            {
                return;                
            }
            else
            {
                Hero(Level.PlayerHeroActor).FadeRate = 0.0000000;
            }
        }
    }
    return;
}

event PostBeginPlay()
{
    // End:0x11
    if(bLevelLoadStarts)
    {
        bDoImmediateStart = true;
    }
    return;
}

function CreateThreads()
{
    local int I, t;
    local string Line;

    // End:0x110
    if(Filename != "")
    {
        t = 0;
        J0x13:

        // End:0x10D [Loop If]
        if(t < 20)
        {
            Line = Localize("thread_" $ string(t), "line_0", "Cutscenes\\" $ Filename);
            // End:0x103
            if(InStr(Line, "<?") == -1)
            {
                aThreads[t] = __NFUN_278__(Class'HGame.CutScriptDisk');
                CutScriptDisk(aThreads[t]).load("thread_" $ string(t), "Cutscenes\\" $ Filename);
                aThreads[t].parentCutScene = self;
                aThreads[t].threadNum = t;
                aThreads[t].Play();
            }
            t++;
            // [Loop Continue]
            goto J0x13;
        }        
    }
    else
    {
        I = 0;
        J0x117:

        // End:0x1B9 [Loop If]
        if(I < 20)
        {
            // End:0x1AF
            if(Len(aThreadScripts[I]) > 0)
            {
                aThreads[I] = __NFUN_278__(Class'HGame.CutScript');
                aThreads[I].Script = aThreadScripts[I];
                aThreads[I].parentCutScene = self;
                aThreads[t].threadNum = t;
                aThreads[I].Play();
            }
            I++;
            // [Loop Continue]
            goto J0x117;
        }
    }
    return;
}

function DeleteThreads()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x40 [Loop If]
    if(I < 20)
    {
        // End:0x36
        if(aThreads[I] != none)
        {
            aThreads[I].Destroy();
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function ForceFinish()
{
    local int I;

    CutSceneLog("***Force Finishing");
    I = 0;
    J0x21:

    // End:0x78 [Loop If]
    if(I < 20)
    {
        // End:0x6E
        if((aThreads[I] != none) && aThreads[I].bPlaying)
        {
            aThreads[I].GotoState('Finished');
        }
        I++;
        // [Loop Continue]
        goto J0x21;
    }
    return;
}

function bool CheckFinished()
{
    local int I;
    local bool bStillRunning;

    bStillRunning = false;
    I = 0;
    J0x0F:

    // End:0x58 [Loop If]
    if(I < 20)
    {
        // End:0x4E
        if((aThreads[I] != none) && aThreads[I].bPlaying)
        {
            bStillRunning = true;
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    return !bStillRunning;
    return;
}

function bool CheckAdvancing()
{
    local int I;
    local bool bStillAdvancing;

    bStillAdvancing = false;
    I = 0;
    J0x0F:

    // End:0x72 [Loop If]
    if(I < 20)
    {
        // End:0x68
        if(((aThreads[I] != none) && aThreads[I].bPlaying) && aThreads[I].bScriptAdvancing)
        {
            bStillAdvancing = true;
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    return bStillAdvancing;
    return;
}

function FastForward()
{
    // End:0x66
    if(bPlaying || bFastForwarding)
    {
        CutSceneLog("***Error. Global FastForward called! StateName" $ string(GetStateName()));
        ForceFinish();
        bPlaying = false;
        bFastForwarding = false;
    }
    return;
}

function DumpCurState()
{
    local int I;

    CutSceneLog("*****************************************************************************");
    CutSceneLog("*****************************************************************************");
    CutSceneLog((("*CutScript Dump:" $ Filename) $ "->") $ string(self));
    CutSceneLog(((((((((((((("*CutScene Flags:" $ " bBumpStarts:") $ string(bBumpStarts)) $ " bTriggerStarts:") $ string(bTriggerStarts)) $ " bLevelLoadStarts:") $ string(bLevelLoadStarts)) $ " bPlayOnce:") $ string(bPlayOnce)) $ " bSkipAllowed:") $ string(bSkipAllowed)) $ " bDoImmediateStart:") $ string(bDoImmediateStart)) $ " BumpStarts:") $ string(bBumpStarts));
    CutSceneLog("*CutScene State:" $ string(GetStateName()));
    CutSceneLog(((((((("*CutScene Status:" $ " bPlaying:") $ string(bPlaying)) $ " bFastForwarding:") $ string(bFastForwarding)) $ " safetyLoopCount:") $ string(safetyLoopCount)) $ " nPlayedCount:") $ string(nPlayedCount));
    CutSceneLog("*****************************************************************************");
    I = 0;
    J0x2AC:

    // End:0x302 [Loop If]
    if(I < 20)
    {
        // End:0x2F8
        if((aThreads[I] != none) && aThreads[I].bPlaying)
        {
            aThreads[I].DumpCurState();
        }
        I++;
        // [Loop Continue]
        goto J0x2AC;
    }
    CutSceneLog("*****************************************************************************");
    CutSceneLog("*****************************************************************************");
    return;
}

function Play()
{
    // End:0x0B
    if(bPlaying)
    {
        return;
    }
    // End:0x23
    if(bPlayOnce && nPlayedCount > 0)
    {
        return;
    }
    nPlayedCount++;
    CutSceneLog((" starting for the " $ string(nPlayedCount)) $ " time");
    CreateThreads();
    GotoState('Running');
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, targetName;
    local Actor TempActor;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x2E
    if(sActualCommand ~= "Capture")
    {
        return true;        
    }
    else
    {
        // End:0x43
        if(sActualCommand ~= "Release")
        {
            return true;
        }
    }
    return super.CutCommand(Command, cue, bFastFlag);
    return;
}

auto state Disabled
{
    event BeginState()
    {
        Hero(Level.PlayerHeroActor).ClientMessage(string(self) $ " Entering DISABLED state");
        // End:0xAA
        if(bPlaying || bFastForwarding)
        {
            CutSceneLog("Error. Entering disabled while still running. Forceing finish");
            ForceFinish();
            bPlaying = false;
            bFastForwarding = false;
        }
        // End:0xF7
        if(bInCurrentGameState)
        {
            Hero(Level.PlayerHeroActor).ClientMessage(string(self) $ " Changing to ENABLED state");
            GotoState('Idle');
        }
        return;
    }

    event Touch(Actor Other)
    {
        return;
    }

    event Trigger(Actor Other, Pawn EventInstigator)
    {
        return;
    }

    function Play()
    {
        return;
    }
    stop;
}

state Idle
{
    event BeginState()
    {
        Hero(Level.PlayerHeroActor).ClientMessage(string(self) $ " Entering ENABLED state");
        // End:0x8A
        if(!bInCurrentGameState)
        {
            Hero(Level.PlayerHeroActor).ClientMessage(string(self) $ " Changing to DISABLED state");
            GotoState('Disabled');
        }
        return;
    }

    event Touch(Actor Other)
    {
        // End:0x8B
        if((Hero(Other) != none) && Hero(Other).bIsMainPlayer)
        {
            Hero(Other).ClientMessage((string(self) $ " Bumped. bBumpStarts=") $ string(bBumpStarts));
            // End:0x8B
            if(bBumpStarts && !Hero(Other).HeroIsDead())
            {
                Play();
            }
        }
        return;
    }

    event Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x19
        if(Hero(Other).HeroIsDead())
        {
            return;
        }
        // End:0xA1
        if(bTriggerTogglesBumpStart)
        {
            bBumpStarts = !bBumpStarts;
            Hero(Level.PlayerHeroActor).ClientMessage((string(self) $ "+++++++++++++++++++ Triggered bTriggerTogglesBumpStart. bBumpStarts=") $ string(bBumpStarts));
        }
        // End:0xCC
        if(bInCurrentGameState && bTriggerStarts)
        {
            // End:0xC6
            if(bPlayOnce)
            {
                bTriggerStarts = false;
            }
            Play();
        }
        return;
    }
Begin:

    bPlaying = false;
    // End:0x27
    if(bDoImmediateStart)
    {
        bDoImmediateStart = false;
        Sleep(0.2000000);
        Play();
    }
    stop;                
}

state Running
{
    event Tick(float Time)
    {
        return;
    }

    function FastForward()
    {
        // End:0x2F
        if(bSkipAllowed)
        {
            CutSceneLog("Starting Fastforward");
            GotoState('FastForwarding');            
        }
        else
        {
            CutSceneLog("Refusing Fastforward: bSkipAllowed==false");
        }
        return;
    }
Begin:

    bPlaying = true;
    default.numScriptsPlaying++;
Loop:


    // End:0x1F
    if(CheckFinished())
    {
        GotoState('Finished');
    }
    Sleep(0.5000000);
    goto 'Loop';
    stop;        
}

state FastForwarding
{
    event BeginState()
    {
        Hero(Level.PlayerHeroActor).DisablePlayerInput();
        safetyLoopCount = 0;
        bFastForwarding = true;
        Hero(Level.PlayerHeroActor).ClientMessage(string(self) $ " FastForwarding");
        return;
    }

    function StartThreadsFF()
    {
        local int I;

        I = 0;
        J0x07:

        // End:0x5D [Loop If]
        if(I < 20)
        {
            // End:0x53
            if((aThreads[I] != none) && aThreads[I].bPlaying)
            {
                aThreads[I].FastForward();
            }
            I++;
            // [Loop Continue]
            goto J0x07;
        }
        return;
    }

    function FastForward()
    {
        CutSceneLog("***Fastforward called while already fastforwarding");
        return;
    }
Begin:

    Sleep(0.2000000);
    StartThreadsFF();
Loop:


    // End:0x20
    if(!CheckAdvancing())
    {
        safetyLoopCount++;
    }
    // End:0xBE
    if((CheckFinished()) || safetyLoopCount > 15)
    {
        // End:0x9B
        if(safetyLoopCount > 15)
        {
            CutSceneLog(((("***CUTERROR:SKIP ERROR:" $ string(self)) $ " failed to advance after ") $ string(safetyLoopCount)) $ " loops");
            DumpCurState();
        }
        CutSceneLog(string(self) $ " skipped");
        bFastForwarding = false;
        GotoState('Finished');
    }
    Sleep(0.1000000);
    goto 'Loop';
    stop;            
}

state Finished
{Begin:

    Hero(Level.PlayerHeroActor).EnablePlayerInput();
    bPlaying = false;
    default.numScriptsPlaying--;
    DeleteThreads();
Loop:


    // End:0x44
    if(!bPlayOnce)
    {
        GotoState('Idle');
    }
    stop;            
}

defaultproperties
{
    bBumpStarts=true
    bPlayOnce=true
    bSkipAllowed=true
    bHidden=true
    Texture=Texture'HPEdit.Icons.CutS'
    Mesh=SkeletalMesh'HProps.skCutSceneMarkerMesh'
    AmbientGlow=75
    bCollideActors=true
}