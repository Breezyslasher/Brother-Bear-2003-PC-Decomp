class spellTrigger extends Trigger;

var() bool bHitJustFromFront;

function BeginPlay()
{
    super(Actor).BeginPlay();
    return;
}

function bool IsRelevant(Actor Other)
{
    // End:0x45
    if(!bInitiallyActive)
    {
        // End:0x1D
        if(baseSpell(Other) == none)
        {
            return false;
        }
        // End:0x41
        if(bool(baseSpell(Other).SpellType) == bool(eVulnerableToSpell))
        {
            return false;            
        }
        else
        {
            return false;
        }
        return false;
    }
    // End:0x57
    if(baseSpell(Other) == none)
    {
        return false;
    }
    // End:0x7B
    if(bool(baseSpell(Other).SpellType) == bool(eVulnerableToSpell))
    {
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function Touch(Actor Other)
{
    local Actor A;

    // End:0x23
    if(IsRelevant(Other))
    {
        // End:0x23
        if(bTriggerOnceOnly)
        {
            SetCollision(false);
            bProjTarget = false;
        }
    }
    super.Touch(Other);
    return;
}

state() OtherTriggerToggles
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        super.Trigger(Other, EventInstigator);
        bProjTarget = !bProjTarget;
        return;
    }
    stop;
}

state() OtherTriggerTurnsOn
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        super.Trigger(Other, EventInstigator);
        bProjTarget = true;
        return;
    }
    stop;
}

state() OtherTriggerTurnsOff
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        super.Trigger(Other, EventInstigator);
        bProjTarget = false;
        return;
    }
    stop;
}

defaultproperties
{
    TriggerType=4
    Style=2
    Texture=Texture'HGame.spell_trigger'
    bProjTarget=true
}