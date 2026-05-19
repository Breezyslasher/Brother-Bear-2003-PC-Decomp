class BearSpongifyPad extends SpongifyPad
    config;

var Actor VisualSpongifyPad;
var() float AirControl;
var() bool bKodaOnly;
var Actor KodaTarget;
var() name KodaTargetTag;

function PreBeginPlay()
{
    super.PreBeginPlay();
    // End:0x42
    if(Tag != 'None')
    {
        // End:0x41
        foreach AllActors(Class'Engine.Actor', VisualSpongifyPad)
        {
            // End:0x40
            if(Tag == VisualSpongifyPad.Event)
            {
                // End:0x41
                break;
            }            
        }        
    }
    SetTargets();
    return;
}

function SetTargets()
{
    local Actor KT;

    // End:0x51
    foreach AllActors(Class'Engine.Actor', KT)
    {
        // End:0x50
        if((KT.Tag != 'None') && KodaTargetTag == KT.Tag)
        {
            KodaTarget = KT;
            // End:0x51
            break;
        }        
    }    
    // End:0x8E
    if(Event != 'None')
    {
        // End:0x8D
        foreach AllActors(Class'Engine.Actor', Target)
        {
            // End:0x8C
            if(Event == Target.Tag)
            {
                // End:0x8D
                break;
            }            
        }        
    }
    return;
}

function OnBounce(Actor Other)
{
    // End:0x23
    if(!Other.__NFUN_303__('Hero') && bHeroesOnly)
    {
        return;
    }
    // End:0x46
    if(!Other.__NFUN_303__('Koda') && bKodaOnly)
    {
        return;
    }
    // End:0x5E
    if(!Other.__NFUN_303__('Pawn'))
    {
        return;
    }
    // End:0x8A
    if(Other.__NFUN_303__('Koda') && KodaTarget != none)
    {
        Target = KodaTarget;
    }
    super.OnBounce(Other);
    // End:0xD8
    if(Target != none)
    {
        Other.DesiredRotation.Yaw = Rotator(Target.Location - Other.Location).Yaw;
    }
    // End:0x105
    if(Other.__NFUN_303__('Pawn'))
    {
        Pawn(Other).AirControl = 0.0000000;
    }
    Other.SetPhysics(2);
    // End:0x12E
    if(VisualSpongifyPad != none)
    {
        VisualSpongifyPad.GotoState('BounceState');
    }
    SetTargets();
    return;
}

defaultproperties
{
    bEnableOnEvent=true
}