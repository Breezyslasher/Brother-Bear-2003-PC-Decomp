class CutScript extends Actor
    placeable;

const MAX_CUES = 210;
const MAX_CAPTURED_ACTORS = 30;

var(Script) string Script;
var int curScriptPosition;
var string aCues[210];
var string aPendingCues[210];
var int nPendingCues;
var int nCues;
var int lastCueNum;
var string pendingTimerCue;
var Actor aCapturedActors[30];
var bool bPlaying;
var CutScene parentCutScene;
var int threadNum;
var string sThreadName;
var bool bFastForward;
var string lastCommand;
var bool bScriptAdvancing;
var bool bUsingBaseCam;

function bool KillActor(string actName)
{
    local int I;
    local Actor Act;

    // End:0x54
    foreach AllActors(Class'Engine.Actor', Act)
    {
        // End:0x53
        if(Act.CutName ~= actName)
        {
            CutLog("KILLING ACTOR: " $ string(Act));
            Act.Destroy();
        }        
    }    
    // End:0x98
    if(Act == none)
    {
        CutError(("Can't Kill Actor " $ actName) $ ". Actor not found.");
        return false;
    }
    CutError(("Failed to Capture " $ actName) $ ". Too many captured actors.");
    return false;
    return;
}

function bool CaptureActor(string actName)
{
    local int I;
    local Actor Act;

    // End:0x2C
    foreach AllActors(Class'Engine.Actor', Act)
    {
        // End:0x2B
        if(Act.CutName ~= actName)
        {
            // End:0x2C
            break;
        }        
    }    
    // End:0x6D
    if(Act == none)
    {
        CutError(("Can't Capture " $ actName) $ ". Actor not found.");
        return false;
    }
    // End:0x225
    if(Act.CutNotifyActor != none)
    {
        // End:0x137
        if((Act.CutNotifyActor == Act) && Act.IsInState('DoingBumpLine'))
        {
            Act.CutCue("");
            // End:0x134
            if(Act.CutNotifyActor != none)
            {
                CutError(((("Bump/Capture Hack Failed. " $ actName) $ ". Actor already captured by") $ string(Act.CutNotifyActor)) $ ".");
                return false;
            }            
        }
        else
        {
            CutError(((("Can't Capture " $ actName) $ ". Actor already captured by") $ string(Act.CutNotifyActor)) $ ".");
            // End:0x223
            if(Act.__NFUN_303__('CutScriptDisk'))
            {
                CutError((((((((actName $ " is associated with ") $ string(self)) $ " with CutName ") $ CutName) $ " and ParentCutscene is ") $ string(parentCutScene)) $ " with FileName ") $ parentCutScene.Filename);
            }
            return false;
        }
    }
    I = 0;
    J0x22C:

    // End:0x2F7 [Loop If]
    if(I < 30)
    {
        // End:0x2ED
        if(aCapturedActors[I] == none)
        {
            // End:0x2AE
            if(Act.CutCommand("CAPTURE"))
            {
                Act.CutNotifyActor = self;
                aCapturedActors[I] = Act;
                // End:0x2A9
                if(Act.__NFUN_303__('BaseCam'))
                {
                    Act.TickParent2 = self;
                }
                return true;
                // [Explicit Continue]
                goto J0x2ED;
            }
            CutError(("Failed to Capture " $ actName) $ ". Actor refused capture.");
            return false;
        }
        J0x2ED:

        I++;
        // [Loop Continue]
        goto J0x22C;
    }
    CutError(("Failed to Capture " $ actName) $ ". Too many captured actors.");
    return false;
    return;
}

function bool ReCaptureActor(string actName)
{
    local int I;
    local Actor Act;

    // End:0x2C
    foreach AllActors(Class'Engine.Actor', Act)
    {
        // End:0x2B
        if(Act.CutName ~= actName)
        {
            // End:0x2C
            break;
        }        
    }    
    // End:0x6F
    if(Act == none)
    {
        CutError(("Can't ReCapture " $ actName) $ ". Actor not found.");
        return false;
    }
    // End:0xC5
    if(Act.CutNotifyActor == none)
    {
        CutError(("Can't ReCapture " $ actName) $ ". Actor not already captured.");
        return false;
    }
    I = 0;
    J0xCC:

    // End:0x13A [Loop If]
    if(I < 30)
    {
        // End:0x130
        if(aCapturedActors[I] == none)
        {
            Act.CutNotifyActor = self;
            aCapturedActors[I] = Act;
            // End:0x12E
            if(Act.__NFUN_303__('BaseCam'))
            {
                Act.TickParent2 = self;
            }
            return true;
        }
        I++;
        // [Loop Continue]
        goto J0xCC;
    }
    CutError(("Failed to ReCapture " $ actName) $ ". Too many captured actors.");
    return false;
    return;
}

function bool ReleaseActor(string actName)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x142 [Loop If]
    if(I < 30)
    {
        // End:0x138
        if((aCapturedActors[I] != none) && aCapturedActors[I].CutName ~= actName)
        {
            // End:0xF2
            if(aCapturedActors[I].CutCommand("RELEASE"))
            {
                // End:0xCA
                if(aCapturedActors[I].CutNotifyActor != self)
                {
                    CutError(("Failed to Release " $ actName) $ ". Actor Notify doesn't match!?!?!?!.");
                    return false;
                }
                aCapturedActors[I].CutNotifyActor = none;
                aCapturedActors[I] = none;
                return true;
                // [Explicit Continue]
                goto J0x138;
            }
            CutError(("Failed to Release " $ actName) $ ". Actor refused Release!?!?!?!.");
            return false;
        }
        J0x138:

        I++;
        // [Loop Continue]
        goto J0x07;
    }
    CutError(("Failed to Release " $ actName) $ ". Actor not captured.");
    return false;
    return;
}

function Actor FindCutSubject(string subjectName)
{
    local int I;

    // End:0x38
    if(subjectName ~= "baseCam")
    {
        bUsingBaseCam = true;
        return Hero(Level.PlayerHeroActor).Cam;
    }
    I = 0;
    J0x3F:

    // End:0x92 [Loop If]
    if(I < 30)
    {
        // End:0x88
        if((aCapturedActors[I] != none) && aCapturedActors[I].CutName ~= subjectName)
        {
            return aCapturedActors[I];
        }
        I++;
        // [Loop Continue]
        goto J0x3F;
    }
    CutError(("Failed to find " $ subjectName) $ ". Actor not captured.");
    return none;
    return;
}

function CutLog(string Str)
{
    Level.PlayerHeroActor.ClientMessage((("CutLog:" $ sThreadName) $ "->") $ Str);
    // End:0x4B
    if(!Class'HGame.Version'.default.bDebugEnabled)
    {
        return;
    }
    LogInternal((("CutLog:" $ sThreadName) $ "->") $ Str);
    return;
}

function CutError(string Str)
{
    local string sWhoIam;

    Level.PlayerHeroActor.ClientMessage("*********************************************************");
    Level.PlayerHeroActor.ClientMessage("**** CutError:" $ sThreadName);
    Level.PlayerHeroActor.ClientMessage("**** CutError:" $ Str);
    Level.PlayerHeroActor.ClientMessage("*********************************************************");
    LogInternal("*********************************************************");
    LogInternal("**** CutError:" $ sThreadName);
    LogInternal("**** CutError:" $ Str);
    LogInternal("*********************************************************");
    return;
}

function bool GetNextLine(out string Line)
{
    local int eolIndex;
    local string TempStr;

    // End:0x13
    if(curScriptPosition >= Len(Script))
    {
        return false;
    }
    TempStr = Mid(Script, curScriptPosition);
    eolIndex = InStr(TempStr, Chr(13));
    // End:0x4E
    if(eolIndex < 0)
    {
        eolIndex = Len(TempStr);
    }
    curScriptPosition += (eolIndex + 2);
    Line = Left(TempStr, eolIndex);
    return true;
    return;
}

function bool GetNextCommand(out string Command)
{
    local string Line;
    local int commentIndex, OtherCommentIndex;

    // End:0x12
    if(!GetNextLine(Line))
    {
        return false;
    }
    commentIndex = InStr(Line, ";");
    OtherCommentIndex = InStr(Line, "/");
    // End:0x68
    if(OtherCommentIndex > -1)
    {
        // End:0x68
        if((commentIndex < 0) || OtherCommentIndex < commentIndex)
        {
            commentIndex = OtherCommentIndex;
        }
    }
    // End:0x8C
    if(commentIndex > -1)
    {
        Command = Left(Line, commentIndex);        
    }
    else
    {
        Command = Line;
    }
    return true;
    return;
}

function CutCue(string cue)
{
    local int I;

    // End:0x23
    if(cue == "")
    {
        CutError("Error blank cue");
    }
    aCues[nCues] = cue;
    nCues++;
    // End:0x72
    if(nCues > 210)
    {
        CutError("Failed to CutCue. Exceeded MAX_CUES");
    }
    // End:0xFD
    if(nPendingCues > 0)
    {
        I = 0;
        J0x84:

        // End:0xFD [Loop If]
        if(I < nPendingCues)
        {
            // End:0xF3
            if(aPendingCues[I] ~= cue)
            {
                // End:0xD2
                if((nPendingCues - 1) == I)
                {
                    aPendingCues[I] = "";
                    nPendingCues--;
                    // [Explicit Continue]
                    goto J0xF3;
                }
                aPendingCues[I] = aPendingCues[nPendingCues - 1];
                nPendingCues--;
            }
            J0xF3:

            I++;
            // [Loop Continue]
            goto J0x84;
        }
    }
    return;
}

function AddPendingCue(string cue)
{
    local int I;

    // End:0x2B
    if(cue == "")
    {
        CutError("Error blank Pending cue");
    }
    I = 0;
    J0x32:

    // End:0x62 [Loop If]
    if(I < nCues)
    {
        // End:0x58
        if(aCues[I] ~= cue)
        {
            return;
        }
        I++;
        // [Loop Continue]
        goto J0x32;
    }
    aPendingCues[nPendingCues] = cue;
    nPendingCues++;
    // End:0xC0
    if(nPendingCues > 210)
    {
        CutError("Failed to AddPendingCue. Exceeded Pending MAX_CUES");
    }
    return;
}

function string GenerateUniqueCue()
{
    default.lastCueNum++;
    return ("_" $ string(default.lastCueNum)) $ "UniqueCue";
    return;
}

function bool ParseCommand(string Command)
{
    local string subjectPart, actionPart, untilCue;
    local Actor subjectActor;
    local BossEncounterTrigger aTrigger;
    local int Index, eow, I;
    local float timerDuration;
    local string questionString;
    local TimedCue tcue;
    local name N;

    subjectPart = ParseDelimitedString(Command, " ", 1, false);
    // End:0x25
    if(Len(subjectPart) == 0)
    {
        return true;
    }
    // End:0xE7
    if(subjectPart ~= "IF")
    {
        questionString = ParseDelimitedString(Command, " ", 2, false);
        // End:0xAC
        if(!Level.PlayerHeroActor.CutQuestion(questionString))
        {
            // End:0xA7
            if(Level.PlayerHeroActor.CutErrorString != "")
            {
                CutError(Level.PlayerHeroActor.CutErrorString);
            }
            return true;            
        }
        else
        {
            Command = Mid(Command, (InStr(Command, questionString) + Len(questionString)) + 1);
            subjectPart = ParseDelimitedString(Command, " ", 1, false);
        }
    }
    // End:0x1AA
    if(subjectPart ~= "IFNOT")
    {
        questionString = ParseDelimitedString(Command, " ", 2, false);
        // End:0x16F
        if(Level.PlayerHeroActor.CutQuestion(questionString))
        {
            // End:0x16A
            if(Level.PlayerHeroActor.CutErrorString != "")
            {
                CutError(Level.PlayerHeroActor.CutErrorString);
            }
            return true;            
        }
        else
        {
            Command = Mid(Command, (InStr(Command, questionString) + Len(questionString)) + 1);
            subjectPart = ParseDelimitedString(Command, " ", 1, false);
        }
    }
    switch(subjectPart)
    {
        // End:0x206
        case "CUE":
            CutLog("Issuing: CUE:" $ (ParseDelimitedString(Command, " ", 2, false)));
            parentCutScene.CutCue(ParseDelimitedString(Command, " ", 2, false));
            return true;
            // End:0x96E
            break;
        // End:0x25A
        case "WAITFOR":
            CutLog("Issuing: WAITFOR:" $ (ParseDelimitedString(Command, " ", 2, false)));
            AddPendingCue(ParseDelimitedString(Command, " ", 2, false));
            return true;
            // End:0x96E
            break;
        // End:0x349
        case "SLEEP":
            // End:0x26F
            if(bFastForward)
            {
                return true;
            }
            CutLog("Issuing: SLEEP:" $ (ParseDelimitedString(Command, " ", 2, false)));
            pendingTimerCue = GenerateUniqueCue();
            timerDuration = float(ParseDelimitedString(Command, " ", 2, false));
            // End:0x31D
            if((timerDuration > byte(0)) && timerDuration < byte(100))
            {
                tcue = __NFUN_278__(Class'Engine.TimedCue');
                tcue.CutNotifyActor = self;
                tcue.SetupTimer(timerDuration, pendingTimerCue);
                AddPendingCue(pendingTimerCue);                
            }
            else
            {
                CutError("Invalid SLEEP duration:" $ string(timerDuration));
            }
            return true;
            // End:0x96E
            break;
        // End:0x3A1
        case "KILLACTOR":
            CutLog("Issuing: KILLACTOR " $ (ParseDelimitedString(Command, " ", 2, false)));
            KillActor(ParseDelimitedString(Command, " ", 2, false));
            return true;
            // End:0x96E
            break;
        // End:0x3F5
        case "CAPTURE":
            CutLog("Issuing: CAPTURE " $ (ParseDelimitedString(Command, " ", 2, false)));
            CaptureActor(ParseDelimitedString(Command, " ", 2, false));
            return true;
            // End:0x96E
            break;
        // End:0x44D
        case "RECAPTURE":
            CutLog("Issuing: RECAPTURE " $ (ParseDelimitedString(Command, " ", 2, false)));
            ReCaptureActor(ParseDelimitedString(Command, " ", 2, false));
            return true;
            // End:0x96E
            break;
        // End:0x4A1
        case "RELEASE":
            CutLog("Issuing: RELEASE " $ (ParseDelimitedString(Command, " ", 2, false)));
            ReleaseActor(ParseDelimitedString(Command, " ", 2, false));
            return true;
            // End:0x96E
            break;
        // End:0x50A
        case "TRIGGER":
            CutLog("Issuing: TRIGGER " $ (ParseDelimitedString(Command, " ", 2, false)));
            // BadToken (0x5A)
            TriggerEvent(, ParseDelimitedString(Command, " ", 2, false), self, Hero(Level.PlayerHeroActor));
            return true;
            // End:0x96E
            break;
        // End:0x577
        case "UNTRIGGER":
            CutLog("Issuing: UNTRIGGER " $ (ParseDelimitedString(Command, " ", 2, false)));
            // BadToken (0x5A)
            UntriggerEvent(, ParseDelimitedString(Command, " ", 2, false), self, Hero(Level.PlayerHeroActor));
            return true;
            // End:0x96E
            break;
        // End:0x5D3
        case "CAMERASHAKE":
            CutLog("Issuing: CameraShake " $ (ParseDelimitedString(Command, " ", 2, false)));
            CutCommand_CameraShake(ParseDelimitedString(Command, " ", 2, false));
            return true;
            // End:0x96E
            break;
        // End:0x62F
        case "DISABLEPLAYERINPUT":
            CutLog("Issuing: DisablePlayerInput");
            Hero(Level.PlayerHeroActor).DisablePlayerInput();
            return true;
            // End:0x96E
            break;
        // End:0x689
        case "ENABLEPLAYERINPUT":
            CutLog("Issuing: EnablePlayerInput");
            Hero(Level.PlayerHeroActor).EnablePlayerInput();
            return true;
            // End:0x96E
            break;
        // End:0x6B1
        case "MESSAGE":
            CutLog(ParseDelimitedString(Command, " ", 2, true));
            return true;
            // End:0x96E
            break;
        // End:0x725
        case "COMMENT":
            questionString = Localize("all", ParseDelimitedString(Command, " ", 2, true), "HPMenu");
            HPHUD(Hero(Level.PlayerHeroActor).myHUD).managerCutScene.SetCutCommentText(questionString);
            return true;
            // End:0x96E
            break;
        // End:0x78F
        case "SLOMO":
            Hero(Level.PlayerHeroActor).SloMo(float(ParseDelimitedString(Command, " ", 2, true)));
            CutLog("Issuing: SloMo " $ string(float(ParseDelimitedString(Command, " ", 2, true))));
            return true;
            // End:0x96E
            break;
        // End:0x7D5
        case "SAVEGAME":
            Hero(Level.PlayerHeroActor).SaveGame();
            CutLog("Issuing: SaveGame ");
            return true;
        // End:0x812
        case "FORCEFINISH":
            parentCutScene.ForceFinish();
            CutLog("Issuing: FORCEFINISH");
            return true;
        // End:0x8FA
        case "CHANGEGAMESTATE":
            CutLog("Issuing: SetGameState " $ (ParseDelimitedString(Command, " ", 2, true)));
            // End:0x8F8
            if(!Hero(Level.PlayerHeroActor).SetGameState(ParseDelimitedString(Command, " ", 2, true)))
            {
                CutError(("!E!R!R!O!R! GameState " $ (ParseDelimitedString(Command, " ", 2, true))) $ " is not a valid GameState in the *GameStateMasterList*!!!");
            }
            return true;
        // End:0x908
        case "PLAYMUSIC":
        // End:0x968
        case "STOPMUSIC":
            CutLog("Issuing: PlayMusic " $ (ParseDelimitedString(Command, " ", 2, true)));
            Hero(Level.PlayerHeroActor).CutCommand(Command);
            return true;
        // End:0xFFFF
        default:
            // End:0x96E
            break;
            break;
    }
    // End:0x9B8
    if(subjectPart ~= "SetObjectiveId")
    {
        Hero(Level.PlayerHeroActor).SetObjectiveTextId(ParseDelimitedString(Command, " ", 2, false));
        return true;
    }
    subjectActor = FindCutSubject(subjectPart);
    // End:0xA15
    if(subjectActor == none)
    {
        CutError(("Failed to Parse Command:" $ Command) $ ". Can't find subject");
        return false;
    }
    actionPart = ParseDelimitedString(Command, " ", 2, true);
    Index = InStr(actionPart, "*");
    // End:0xA61
    if(Index < 0)
    {
        untilCue = GenerateUniqueCue();
        AddPendingCue(untilCue);        
    }
    else
    {
        untilCue = ParseDelimitedString(Mid(actionPart, Index + 1), " ", 1, false);
        // End:0xA9A
        if(Len(untilCue) == 0)
        {
            untilCue = GenerateUniqueCue();
        }
        actionPart = Left(actionPart, Index);
    }
    J0xAAC:

    // End:0xAEA [Loop If]
    if((Asc(Right(actionPart, 1)) == 32) || Asc(Right(actionPart, 1)) == 9)
    {
        actionPart = Left(actionPart, Len(actionPart) - 1);
        // [Loop Continue]
        goto J0xAAC;
    }
    J0xAEA:

    // End:0xB28 [Loop If]
    if((Asc(Right(untilCue, 1)) == 32) || Asc(Right(untilCue, 1)) == 9)
    {
        untilCue = Left(untilCue, Len(untilCue) - 1);
        // [Loop Continue]
        goto J0xAEA;
    }
    // End:0xBD2
    if((subjectActor.sCutNotifyCue != "") && !subjectActor.__NFUN_303__('BaseCam'))
    {
        CutError((("Trying to issue command to:" $ string(subjectActor)) $ " when previous CutCommand hasnt finished yet!!!!! PreviousCue:") $ subjectActor.sCutNotifyCue);
    }
    // End:0xC41
    if(subjectActor.CutNotifyActor != self)
    {
        CutError((("Trying to issue command to:" $ string(subjectActor)) $ " when actor is captured by:") $ string(subjectActor.CutNotifyActor));
    }
    CutLog((((("Issuing to " $ subjectActor.CutName) $ ":") $ actionPart) $ " Cue:") $ untilCue);
    // End:0xCED
    if(!subjectActor.CutCommand(actionPart, untilCue, bFastForward))
    {
        CutError((("Command Error:" $ subjectActor.CutErrorString) $ " From:") $ string(subjectActor));
        subjectActor.CutErrorString = "";
    }
    return;
}

function bool CutCommand_CameraShake(string Command)
{
    local Actor A;
    local string sString;
    local int I;
    local float magnitude, Time;

    magnitude = 100.0000000;
    Time = 0.5000000;
    I = 2;
    I = I;
    J0x29:

    // End:0xBA [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x61
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xBA;
            // [Explicit Continue]
            goto J0xB0;
        }
        // End:0x7D
        if(float(sString) > byte(0))
        {
            magnitude = float(sString);
            // [Explicit Continue]
            goto J0xB0;
        }
        // End:0xB0
        if(Left(sString, Len("time=")) ~= "time=")
        {
            Time = float(Mid(sString, Len("time=")));
        }
        J0xB0:

        I++;
        // [Loop Continue]
        goto J0x29;
    }
    J0xBA:

    Hero(Level.PlayerHeroActor).ShakeView(Time, magnitude, magnitude);
    return true;
    return;
}

function Play()
{
    GotoState('Running');
    return;
}

function Pause()
{
    GotoState('Idle');
    return;
}

function FastForward()
{
    local TimedCue TC;
    local Actor Act;
    local int I;

    CutLog("***Starting fastforward:");
    // End:0x54
    foreach AllActors(Class'Engine.TimedCue', TC)
    {
        // End:0x53
        if(TC.CutNotifyActor == self)
        {
            TC.Timer();
        }        
    }    
    I = 0;
    J0x5C:

    // End:0xAD [Loop If]
    if(I < 30)
    {
        // End:0xA3
        if(aCapturedActors[I] != none)
        {
            aCapturedActors[I].CutBypass();
            aCapturedActors[I].GlobalCutBypass();
        }
        I++;
        // [Loop Continue]
        goto J0x5C;
    }
    bFastForward = true;
    return;
}

function Reset()
{
    return;
}

function DumpCurState()
{
    CutLog("*****************************************************************************");
    CutLog("*CutDump" $ string(self));
    CutLog((((("*bPlaying:" $ string(bPlaying)) $ "*bFastForward:") $ string(bFastForward)) $ "*bScriptAdvancing:") $ string(bScriptAdvancing));
    CutLog("*Pending Cues:" $ string(nPendingCues));
    CutLog("*Last Command:" $ lastCommand);
    CutLog("*****************************************************************************");
    return;
}

auto state Idle
{Begin:

    bPlaying = false;
    stop;            
}

state Running
{
    function BeginState()
    {
        bPlaying = true;
        bFastForward = false;
        bUsingBaseCam = false;
        // End:0x57
        if(parentCutScene.Filename != "")
        {
            sThreadName = (("<" $ parentCutScene.Filename) $ ">.") $ string(threadNum);            
        }
        else
        {
            sThreadName = (string(parentCutScene) $ ".") $ string(threadNum);
        }
        CutLog("***CutScript Starting");
        return;
    }

    event Tick(float DeltaTime)
    {
        local string Command;

        bScriptAdvancing = false;
        J0x08:

        // End:0x7B [Loop If]
        if(nPendingCues == 0)
        {
            // End:0x4A
            if(!GetNextCommand(Command))
            {
                CutLog("***CutScript Finishing");
                GotoState('Finished');
                return;
            }
            lastCommand = Command;
            bScriptAdvancing = true;
            // End:0x6D
            if(!ParseCommand(Command))
            {
            }
            // End:0x78
            if(bFastForward)
            {
                return;
            }
            // [Loop Continue]
            goto J0x08;
        }
        return;
    }
    stop;
}

state Finished
{Begin:

    bPlaying = false;
    stop;            
}

defaultproperties
{
    bHidden=true
}