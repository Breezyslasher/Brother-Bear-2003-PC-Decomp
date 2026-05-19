class TriggerPawnPath extends Trigger;

var() name AffectedPawnTag;
var() name PathActorTag;
var() bool bWaitForLeadChar;
var() bool bWaitUntilLeadCatchesUp;
var() name LeadCharacterTag;
var bool bDisabled;
var() float Delay;
var() bool bDestroyWhenDone;
var() name NextState;
var() bool bDestroyWhenTriggered;
var() bool bWanderAfterPath;

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x0E
    if(bDestroyWhenTriggered)
    {
        Destroy();
        return;
    }
    // End:0x29
    if(Delay > 0.0000000)
    {
        SetTimer(Delay, false);        
    }
    else
    {
        HandleActivation();
    }
    return;
}

function Activate(Actor Other, Pawn Instigator)
{
    super.Activate(Other, Instigator);
    return;
}

function Touch(Actor Other)
{
    local Koda k;
    local Actor A;

    LogInternal((((string(self) $ " touched by ") $ string(Other)) $ " Delay is ") $ string(Delay));
    // End:0xAA
    if(IsRelevant(Other))
    {
        // End:0x78
        if(Delay > 0.0000000)
        {
            LogInternal(string(self) $ " Touch setting timer.");
            SetTimer(Delay, false);            
        }
        else
        {
            LogInternal(string(self) $ " Touch calling HandleActivation");
            HandleActivation(Other);
        }
    }
    return;
}

function Timer()
{
    HandleActivation();
    return;
}

function Pawn GetPawnWithTag(name MatchTag)
{
    local Pawn p;

    // End:0x1D
    foreach AllActors(Class'Engine.Pawn', p, MatchTag)
    {        
        return p;        
    }    
    return;
}

function HandleActivation(optional Actor Other)
{
    local Pawn k;
    local Actor A;
    local SalmonController SC;

    LogInternal((string(self) $ " HandleActivation: ") $ string(Other));
    k = GetPawnWithTag(AffectedPawnTag);
    // End:0x7B
    if((k == none) || AffectedPawnTag == 'None')
    {
        // End:0x79
        if(!Other.__NFUN_303__('Hero'))
        {
            k = Pawn(Other);            
        }
        else
        {
            return;
        }
    }
    k.bHidden = false;
    // End:0xBC
    if(PathActorTag == 'StopRabbitNow')
    {
        k.StopMoving();
        k.GotoState('Dormant');
        return;
    }
    LogInternal(string(self) $ " Handle Activation");
    // End:0xE4
    if(bDisabled)
    {
        return;        
    }
    else
    {
        bDisabled = true;
    }
    // End:0x205
    if(k != none)
    {
        LogInternal(((string(self) $ " Setting ") $ string(k)) $ " To Pathing");
        k.bPathToGoal = true;
        k.bCanWalk = true;
        k.bCanDoSpecial = true;
        k.bIsPlayer = true;
        k.PathActorTag = PathActorTag;
        // End:0x1A6
        if(k.__NFUN_303__('Critters'))
        {
            Critters(k).bWanderAfterPath = bWanderAfterPath;
        }
        k.bWaitForLeadCharacter = bWaitForLeadChar;
        k.LeadCharacter = GetPawnWithTag(LeadCharacterTag);
        k.SetPhysics(1);
        k.bCanWalk = true;
        k.GotoState('PathToGoal');
    }
    // End:0x23C
    if(Event != 'None')
    {
        // End:0x23B
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.Trigger(self, none);            
        }        
    }
    // End:0x248
    if(bDestroyWhenDone)
    {
        Destroy();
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
        // End:0x0E
        if(bDestroyWhenTriggered)
        {
            Destroy();
            return;
        }
        // End:0x29
        if(Delay > 0.0000000)
        {
            SetTimer(Delay, false);            
        }
        else
        {
            HandleActivation();
        }
        return;
    }
    stop;
}

defaultproperties
{
    bDoActionWhenTriggered=true
}