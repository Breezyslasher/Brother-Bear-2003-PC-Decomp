class BossEncounterTrigger extends Trigger;

var() bool bHeroShouldLockOntoBoss;
var() bool bReverseInput;
var() bool bKeepHeroFixed;
var() bool bCanCast;
var() Actor.ESpellType ForceSpellType;
var() bool bFixedFaceDirection;
var() bool bDontNeedABoss;
var() bool bExtendedTargetting;
var() bool bSendTriggerToBoss;
var() bool bDontShowBossMeter;
var() bool bDontUseBossCam;
var bool bDisabled;

function Trigger(Actor Other, Pawn EventInstigator)
{
    DoTrigger(Other, EventInstigator);
    return;
}

function DoTrigger(Actor Other, Pawn EventInstigator)
{
    local baseBoss Boss;

    // End:0x9B
    if(!bDisabled)
    {
        ProcessTrigger();
        Touch(Other);
        // End:0x9B
        if(bSendTriggerToBoss)
        {
            // End:0x9A
            foreach AllActors(Class'HGame.baseBoss', Boss, Event)
            {
                LogInternal((("******** BossEncounterTrigger sent trigger '" $ string(Event)) $ "' to boss:") $ string(Boss));
                Boss.Trigger(none, none);                
            }            
        }
    }
    return;
}

function Touch(Actor Other)
{
    // End:0x12
    if(Hero(Other) == none)
    {
        return;
    }
    // End:0x2E
    if(!bDisabled)
    {
        super.Touch(Other);
        ProcessTrigger();
    }
    return;
}

function ProcessTrigger()
{
    local Hero H;
    local baseBoss Boss;
    local Vector vFixedFaceDirection;

    bDisabled = true;
    // End:0x20
    if(bFixedFaceDirection)
    {
        vFixedFaceDirection = int(Rotation);        
    }
    else
    {
        vFixedFaceDirection = vect(0.0000000, 0.0000000, 0.0000000);
    }
    // End:0x4C
    foreach AllActors(Class'HGame.baseBoss', Boss, Event)
    {
        // End:0x4C
        break;        
    }    
    LogInternal("Found Boss:" $ string(Boss));
    // End:0xDA
    if((Boss != none) || bDontNeedABoss)
    {
        // End:0xD6
        foreach AllActors(Class'HGame.Hero', H)
        {
            H.StartBossEncounter(Boss, bHeroShouldLockOntoBoss, bReverseInput, bKeepHeroFixed, bCanCast, vFixedFaceDirection, ForceSpellType, bExtendedTargetting, bDontShowBossMeter, bDontUseBossCam);
            // End:0xD6
            break;            
        }                
    }
    else
    {
        LogInternal("BossEncounterTrigger : Couldn't find boss to have encounter with");
    }
    return;
}

defaultproperties
{
    bHeroShouldLockOntoBoss=true
    bSendTriggerToBoss=true
    InitialState="None"
    bDirectional=true
}