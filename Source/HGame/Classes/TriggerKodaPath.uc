class TriggerKodaPath extends Trigger;

var() bool bOnlyKodaCanTrigger;
var() name PathActorTag;
var() bool bWaitForLeadChar;
var() bool bReturnToPlayerWalking;
var() Class<Actor> GatherItemClass;
var() name GatherItemTag;
var() name RaceControllerTag;
var() bool bStopKoda;
var() bool bWaitUntilLeadCatchesUp;
var bool bDisabled;
var() float TimeDelay;
var bool bCountDown;
var float CountDownSeconds;
var() bool bResumePath;
var() bool bWaitWhenDone;
var() bool bDestroyWhenTriggered;
var bool bKodaFalling;
var bool bKodaMounting;
var() bool bForceSummon;
var() bool bTeleportKoda;
var() name TeleportTag;
var() bool bDisabledUntilTouch;
var() name TeleportEvent;

function Trigger(Actor Other, Pawn EventInstigator)
{
    LogInternal((string(self) $ " Triggered bDisabledUntilTouch: ") $ string(bDisabledUntilTouch));
    // End:0x90
    if(!bDisabledUntilTouch)
    {
        LogInternal(string(self) $ " Successful Trigger calling HandleActivation");
        // End:0x8A
        if(TimeDelay > 0.0000000)
        {
            bCountDown = true;            
        }
        else
        {
            HandleActivation();
        }
    }
    return;
}

function Activate(Actor Other, Pawn Instigator)
{
    // End:0x1A
    if(TimeDelay > 0.0000000)
    {
        bCountDown = true;        
    }
    else
    {
        HandleActivation();
    }
    super.Activate(Other, Instigator);
    return;
}

function Timer()
{
    bDisabled = false;
    return;
}

function bool IsRelevant(Actor Other)
{
    // End:0x0D
    if(!bInitiallyActive)
    {
        return false;
    }
    // End:0x38
    if((SpecificMatchingObjectName != 'None') && Other.Name != SpecificMatchingObjectName)
    {
        return false;
    }
    // End:0x5F
    if(bOnlyKodaCanTrigger)
    {
        // End:0x5A
        if(Other.__NFUN_303__('Koda'))
        {
            return true;            
        }
        else
        {
            return false;
        }        
    }
    else
    {
        return super.IsRelevant(Other);
    }
    return;
}

function Touch(Actor Other)
{
    local Koda k;
    local Actor A;

    // End:0x130
    if(IsRelevant(Other))
    {
        // End:0x6E
        if(bTeleportKoda)
        {
            LogInternal(string(self) $ " Telling Koda to stop moving");
            GetKoda().StopMoving();
            GetKoda().bHidden = true;
            GetKoda().GotoState('Waiting');
        }
        LogInternal(string(self) $ " Telling Koda to stop moving 1");
        // End:0xD6
        if(bDisabledUntilTouch)
        {
            LogInternal(string(self) $ " Touched. bDisabledTouch was true");
            bDisabledUntilTouch = false;
            SetCollision(false, false, false);
            return;
        }
        LogInternal(string(self) $ " Telling Koda to stop moving 2");
        LogInternal(string(self) $ " Is Relevant");
        // End:0x12A
        if(TimeDelay > 0.0000000)
        {
            bCountDown = true;            
        }
        else
        {
            HandleActivation();
        }
    }
    return;
}

function Tick(float DeltaTime)
{
    // End:0x4A
    if(bKodaMounting)
    {
        // End:0x47
        if((GetKoda().GetStateName() != 'Mounting') && GetKoda().GetStateName() != 'MountFinish')
        {
            bKodaMounting = false;
            HandleActivation();
        }        
    }
    else
    {
        // End:0x7C
        if(bKodaFalling)
        {
            // End:0x79
            if(bool(GetKoda().Physics) != bool(2))
            {
                bKodaFalling = false;
                HandleActivation();
            }            
        }
        else
        {
            // End:0xEA
            if(bCountDown)
            {
                LogInternal(string(self) $ " bCountDown is true");
                CountDownSeconds += DeltaTime;
                // End:0xEA
                if(CountDownSeconds >= TimeDelay)
                {
                    LogInternal(string(self) $ " Calling HandleActivation");
                    bCountDown = false;
                    HandleActivation();
                }
            }
        }
    }
    return;
}

function TeleportKoda()
{
    local Actor A;

    LogInternal(string(self) $ " TRYING TO TELEPORT KODA 1");
    // End:0x84
    foreach AllActors(Class'Engine.Actor', A, TeleportTag)
    {
        // End:0x71
        if(!GetKoda().SetLocation(A.Location))
        {
            LogInternal(string(self) $ " FAILED TELEPORT 1");
        }
        GetKoda().bHidden = false;        
    }    
    TriggerEvent(TeleportEvent, none, none);
    return;
}

function HandleActivation(optional Actor Other)
{
    local Koda CurrentKoda;
    local Kenai CurrentKenai;
    local Actor A;
    local SalmonController SC;

    CurrentKoda = GetKoda();
    CurrentKenai = GetKenai();
    // End:0x39
    if((CurrentKoda == none) || CurrentKoda.bDeleteMe)
    {
        return;
    }
    // End:0x71
    if((CurrentKoda.GetStateName() == 'MountFinish') || CurrentKoda.GetStateName() == 'Mounting')
    {
        bKodaMounting = true;
        return;
    }
    // End:0x92
    if(bool(CurrentKoda.Physics) == bool(2))
    {
        bKodaFalling = true;
        return;
    }
    // End:0xAA
    if(bForceSummon)
    {
        CurrentKenai.SummonSibling();
    }
    // End:0xB8
    if(bDisabled)
    {
        return;        
    }
    else
    {
        bDisabled = true;
        SetTimer(10.0000000, false);
    }
    // End:0xDA
    if(bTeleportKoda)
    {
        TeleportKoda();
        return;
    }
    CurrentKoda.bPendingWaitMode = bWaitWhenDone;
    // End:0x148
    if(bReturnToPlayerWalking)
    {
        CurrentKoda.bWaitMode = false;
        CurrentKoda.GotoState('PlayerWalking');
        // End:0x13A
        if(Event != 'None')
        {
            TriggerEvent(Event, Other, none);
        }
        // End:0x146
        if(bDestroyWhenTriggered)
        {
            Destroy();
        }
        return;
    }
    // End:0x1DD
    if(RaceControllerTag != 'None')
    {
        // End:0x1DC
        foreach AllActors(Class'HGame.SalmonController', SC, RaceControllerTag)
        {
            // End:0x17D
            if(CurrentKoda == none)
            {                
                return;
                // End:0x1DB
                continue;
            }
            SC.Init();
            CurrentKoda.PathToActor = none;
            CurrentKoda.PathActorTag = 'None';
            CurrentKoda.MySalmonController = SC;
            CurrentKenai.MySalmonController = SC;
            // End:0x1DC
            break;            
        }        
    }
    // End:0x1F9
    if(bStopKoda)
    {
        CurrentKoda.GotoState('Waiting');        
    }
    else
    {
        // End:0x2A0
        if(CurrentKoda != none)
        {
            CurrentKoda.bPathToGoal = true;
            CurrentKoda.bWaitForLeadChar = bWaitForLeadChar;
            // End:0x24A
            if(!bResumePath)
            {
                CurrentKoda.PathActorTag = PathActorTag;
            }
            CurrentKoda.SetGatherItemClass(GatherItemClass);
            CurrentKoda.SetGatherItemTag(GatherItemTag);
            CurrentKoda.bWaitUntilLeadCatchesUp = bWaitUntilLeadCatchesUp;
            CurrentKoda.GotoState('Pathing', 'startPath');            
        }
        else
        {
            LogInternal(string(self) $ " reports that Koda is missing!");
        }
    }
    // End:0x2FD
    if(Event != 'None')
    {
        // End:0x2FC
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.Trigger(self, none);            
        }        
    }
    // End:0x309
    if(bDestroyWhenTriggered)
    {
        Destroy();
    }
    return;
}

function Kenai GetKenai()
{
    local Kenai k;

    // End:0x18
    foreach AllActors(Class'HGame.Kenai', k)
    {        
        return k;        
    }    
    return;
}

function Koda GetKoda()
{
    local Koda k;

    // End:0x18
    foreach AllActors(Class'HGame.Koda', k)
    {        
        return k;        
    }    
    return;
}

state NormalTrigger
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        LogInternal(string(self) $ " Triggered");
        // End:0x3D
        if(!bDisabledUntilTouch)
        {
            // End:0x37
            if(TimeDelay > 0.0000000)
            {
                bCountDown = true;                
            }
            else
            {
                HandleActivation();
            }
        }
        return;
    }
    stop;
}

defaultproperties
{
    TriggerType=5
    bDoActionWhenTriggered=true
}