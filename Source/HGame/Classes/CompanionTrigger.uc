class CompanionTrigger extends Trigger;

enum enumCTType
{
    Type_None,                      // 0
    Type_FollowMe,                  // 1
    Type_StopFollowingMe,           // 2
    Type_WaitForMe,                 // 3
    Type_FightWithMe,               // 4
    Type_StartCutScene,             // 5
    Type_StartPuzzle,               // 6
    Type_ChangeIdleBehaviour,       // 7
    Type_SwitchPlayerControlTo      // 8
};

var() CompanionTrigger.enumCTType ETriggerType;
var() string CompanionName[2];
var() string EnemyFocusCutname;

function bool IsRelevant(Actor Other)
{
    // End:0x0D
    if(!bInitiallyActive)
    {
        return false;
    }
    // End:0x46
    if(bool(TriggerType) == bool(0))
    {
        return Other.__NFUN_303__('PlayerPawn') && PlayerPawn(Other).bIsMainPlayer;
    }
    return super.IsRelevant(Other);
    return;
}

function Activate(Actor Other, Pawn Instigator)
{
    local Hero H;

    // End:0xC1
    if(!Other.__NFUN_303__('Hero'))
    {
        // End:0x3C
        foreach AllActors(Class'HGame.Hero', H)
        {
            // End:0x3B
            if(H.IsLeadChar())
            {
                // End:0x3C
                break;
            }            
        }        
        // End:0xB6
        if(H == none)
        {
            cm("ERROR: CompanionTrigger: Touching actor isn't a Hero, and couldn't find a Hero that's a LeadChar.");
            return;            
        }
        else
        {
            Other = H;
        }
    }
    // End:0xDA
    if(Hero(Other).IsTrailingChar())
    {
        return;
    }
    switch(ETriggerType)
    {
        // End:0xE9
        case 0:
            // End:0x16C
            break;
        // End:0x101
        case 1:
            FollowMe(Hero(Other));
            // End:0x16C
            break;
        // End:0x119
        case 2:
            StopFollowingMe(Hero(Other));
            // End:0x16C
            break;
        // End:0x131
        case 3:
            StopFollowingMe(Hero(Other));
            // End:0x16C
            break;
        // End:0x149
        case 4:
            FightWithMe(Hero(Other));
            // End:0x16C
            break;
        // End:0x151
        case 5:
            // End:0x16C
            break;
        // End:0x159
        case 6:
            // End:0x16C
            break;
        // End:0x161
        case 7:
            // End:0x16C
            break;
        // End:0x169
        case 8:
            // End:0x16C
            break;
        // End:0xFFFF
        default:
            break;
    }
    super.Activate(Other, Instigator);
    return;
}

function FollowMe(Hero H)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x49 [Loop If]
    if(I < 2)
    {
        // End:0x3F
        if(CompanionName[I] != "")
        {
            H.AddTrailingCharBasedOnCutName(CompanionName[I]);
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function StopFollowingMe(Hero H)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x49 [Loop If]
    if(I < 2)
    {
        // End:0x3F
        if(CompanionName[I] != "")
        {
            H.DropTrailingCharBasedOnCutName(CompanionName[I]);
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function FightWithMe(Hero H)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x73 [Loop If]
    if(I < 2)
    {
        // End:0x69
        if(CompanionName[I] != "")
        {
            H.TrailingCharFightWithHero((("TrailingCharFightWithHero " $ CompanionName[I]) $ " ") $ EnemyFocusCutname);
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function Hero FindCompanion(string CompanionName)
{
    local Hero H, h2;

    H = Hero(Level.PlayerHeroActor);
    // End:0x27
    if(CompanionName == "")
    {
        return none;
    }
    // End:0x53
    foreach AllActors(Class'HGame.Hero', h2)
    {
        // End:0x52
        if(h2.CutName ~= CompanionName)
        {
            // End:0x53
            break;
        }        
    }    
    // End:0xBE
    if(h2 == H)
    {
        cm(("ERROR: FindCompanion found " $ h2.CutName) $ ", but cant return LeadChar");
        h2 = none;        
    }
    else
    {
        // End:0x10F
        if(h2 == none)
        {
            cm("ERROR: FindCompanion couldn't find a hero with cutname:" $ CompanionName);
        }
    }
    return h2;
    return;
}

defaultproperties
{
    bTriggerOnceOnly=true
}