class SalmonController extends Keypoint;

var() name AffiliatedSalmonTag;
var Salmon SalmonArray[64];
var int ActiveSalmonCount;
var int TotalSalmonCount;
var int CollectedByKoda;
var int CollectedByKenai;
var() name KenaiWinEvent;
var() name KodaWinEvent;
var() name AbortTriggerTag;

function PostBeginPlay()
{
    GatherAffiliatedSalmon();
    return;
}

function Init()
{
    return;
}

function GatherAffiliatedSalmon()
{
    local int I;
    local Salmon CurrentSalmon;

    // End:0x5E
    foreach AllActors(Class'HGame.Salmon', CurrentSalmon, AffiliatedSalmonTag)
    {
        // End:0x5A
        if((CurrentSalmon != none) && I < 64)
        {
            CurrentSalmon.bForcePickup = true;
            SalmonArray[I] = CurrentSalmon;
            I++;
            // End:0x5D
            continue;
        }
        // End:0x5E
        break;        
    }    
    LogInternal("Test dump Salmon array: ");
    I = 0;
    J0x82:

    // End:0xDC [Loop If]
    if(I <= 63)
    {
        // End:0xCF
        if(SalmonArray[I] != none)
        {
            ActiveSalmonCount++;
            LogInternal((string(self) $ " Stored Salmon: ") $ string(SalmonArray[I]));
            // [Explicit Continue]
            goto J0xD2;
        }
        // [Explicit Break]
        goto J0xDC;
        J0xD2:

        I++;
        // [Loop Continue]
        goto J0x82;
    }
    J0xDC:

    TotalSalmonCount = ActiveSalmonCount;
    return;
}

function RemoveSalmon()
{
    ActiveSalmonCount--;
    LogInternal("*** ACTIVE SALMON COUNT IS NOW: " $ string(ActiveSalmonCount));
    // End:0x44
    if(ActiveSalmonCount <= 0)
    {
        EndRace();
    }
    return;
}

function EndRace()
{
    local Koda k;
    local TriggerAbortFishMiniGame TAF;

    LogInternal("==== END RACE CALLED");
    // End:0xEE
    foreach AllActors(Class'HGame.Koda', k)
    {
        k.ResetGatherProperties();
        // End:0x8B
        if(k.bDebugPath)
        {
            LogInternal("======== RACE OVER");
            k.PathActorTag = 'SFThingJump2';
            k.GotoState('PathToGoal', 'startPath');            
        }
        else
        {
            k.GotoState('PlayerWalking');
        }
        LogInternal((("========== RACE IS OVER.  RACE COUNT KODA: " $ string(CollectedByKoda)) $ " KENAI: ") $ string(TotalSalmonCount - CollectedByKoda));        
    }    
    // End:0x128
    if((KodaWinEvent != 'None') && CollectedByKoda > (TotalSalmonCount - CollectedByKoda))
    {
        TriggerEvent(KodaWinEvent, none, GetKoda());
    }
    // End:0x161
    if((KenaiWinEvent != 'None') && (TotalSalmonCount - CollectedByKoda) > CollectedByKoda)
    {
        TriggerEvent(KenaiWinEvent, none, GetKenai());
    }
    // End:0x1A6
    if(AbortTriggerTag != 'None')
    {
        // End:0x1A5
        foreach AllActors(Class'HGame.TriggerAbortFishMiniGame', TAF)
        {
            // End:0x1A4
            if(TAF.Tag == AbortTriggerTag)
            {
                TAF.Destroy();
            }            
        }        
    }
    return;
}

function AbortRace()
{
    local Koda k;
    local TriggerAbortFishMiniGame TAF;

    LogInternal("==== ABORT RACE CALLED");
    // End:0x3A
    foreach AllActors(Class'HGame.Koda', k)
    {
        k.ResetGatherProperties();        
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
