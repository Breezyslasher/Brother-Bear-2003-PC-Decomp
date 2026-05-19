class Characters extends HChar
    config;

var TriggerChangeLevel DuelLevelTrigger;
var int DuelBeans;
var name PersistentState;
var name PersistentLeadingActor;
var name PersistentNavPName;

event PostBeginPlay()
{
    local Actor A;

    // End:0x18
    if(CutName == "")
    {
        CutName = string(Name);
    }
    // End:0x13D
    if(bPersistent)
    {
        // End:0x7D
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0x54
            if(A.Name == PersistentLeadingActor)
            {
                LeadingActor = A;
            }
            // End:0x7C
            if(A.Name == PersistentNavPName)
            {
                navP = NavigationPoint(A);
            }            
        }        
        LogInternal((((("*!* " $ string(self)) $ " P_LOADING: PersistentState: ") $ string(PersistentState)) $ " for ") $ string(self));
        LogInternal((((((("*!* " $ string(self)) $ " P_LOADING: PersistentLeadingActor: ") $ string(PersistentLeadingActor)) $ " LeadingActor: ") $ string(LeadingActor)) $ " AnimSequence: ") $ string(AnimSequence));
        InitialState = PersistentState;
    }
    super(HPawn).PostBeginPlay();
    return;
}

function SetEverythingForTheDuel()
{
    return;
}

defaultproperties
{
    bSnapToPatrolPoint=true
    bDoEyeBlinks=true
}