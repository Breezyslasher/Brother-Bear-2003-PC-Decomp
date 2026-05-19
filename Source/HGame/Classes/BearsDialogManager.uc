class BearsDialogManager extends Info;

const MAX_KODA_COMMENT_NAMES = 57;
const fNoGapTimeBetweenComments = 0.1;
const fMinGapTimeBetweenComments = 5.6;
const fMaxGapTimeBetweenComments = 10.0;
const fMinTimeBeforeCommentRepeat = 90.0;
const KC_MAX_COMMENT_VARIANTS = 29;

enum eKodaComments
{
    KC_None,                        // 0
    KC_Acorn,                       // 1
    KC_Berry_Blue,                  // 2
    KC_Berry_Orange,                // 3
    KC_Berry_Silver,                // 4
    KC_Butterflies,                 // 5
    KC_Crow_Totem_Empty,            // 6
    KC_Eagle_Totem_Empty,           // 7
    KC_Fall_Hazard,                 // 8
    KC_Flower,                      // 9
    KC_Generic_Berries,             // 10
    KC_Generic_Encourage,           // 11
    KC_Generic_Koda,                // 12
    KC_Generic_Negative,            // 13
    KC_Generic_Positive,            // 14
    KC_Generic_Salmon,              // 15
    KC_Generic_Totem,               // 16
    KC_Generic_Totem_Empty,         // 17
    KC_Geyser,                      // 18
    KC_Itchy_Bush,                  // 19
    KC_Lava_Hazard,                 // 20
    KC_Pathing,                     // 21
    KC_Pinecone,                    // 22
    KC_Push_Log,                    // 23
    KC_Push_Rock,                   // 24
    KC_Rabbit_Follow,               // 25
    KC_Ram_Flower_Pickup,           // 26
    KC_Salmon_Blue,                 // 27
    KC_Salmon_Green,                // 28
    KC_Salmon_Red,                  // 29
    KC_Salmon_Yellow,               // 30
    KC_Save_Point_Used,             // 31
    KC_Save_Point_UnUsed,           // 32
    KC_Tanana_Charm,                // 33
    KC_Totem_Bear,                  // 34
    KC_Totem_Crow,                  // 35
    KC_Totem_Eagle,                 // 36
    KC_Totem_Saber,                 // 37
    KC_Totem_Salmon,                // 38
    KC_Totem_Wolf,                  // 39
    KC_Water_Hazard,                // 40
    KC_Wolf_Totem_Empty,            // 41
    KC_ScrtCveNoComb,               // 42
    KC_Asp_Or_Salmon_Forest,        // 43
    KC_Combat_Help,                 // 44
    KC_Flower_ButterCup,            // 45
    KC_Kenai_Leads,                 // 46
    KC_Koda_Combat,                 // 47
    KC_Koda_Lead,                   // 48
    KC_Koda_Wait,                   // 49
    KC_Out_Of_Breath,               // 50
    KC_Path_Warn,                   // 51
    KC_Purple_Flower,               // 52
    KC_Snow_In_Level,               // 53
    KC_Here_I_Come,                 // 54
    KC_Asp_Chase_Rabbit,            // 55
    KC_AspF_Climb,                  // 56
    KC_Num_Comments                 // 57
};

struct DialogInfo
{
    var string DlgName;
    var Sound dlgSound;
    var string DlgText;
    var bool bHasBeenSaid;
    var float fTimeLastSaid;
};

struct VarDialogInfo
{
    var DialogInfo Variant[30];
    var int Variations;
    var bool bHasBeenSaid;
    var float fTimeLastSaid;
};

struct Candidate
{
    var int Variant;
    var float fWeight;
};

var Koda TestKoda;
var float fNextTimeACommentCanBeSaid;
var float fGapTime;
var bool bMute;
var int NumCandidates;
var float fVolume;
var string KodaComments[57];
var VarDialogInfo Comments[57];
var Candidate Candidates[90];
var bool bInValleyOfFire;

function PostBeginPlay()
{
    super(Actor).PostBeginPlay();
    // End:0x1A
    foreach AllActors(Class'HGame.Koda', TestKoda)
    {
        // End:0x1A
        break;        
    }    
    // End:0x2C
    if(IsInVOF())
    {
        bInValleyOfFire = true;
    }
    fNextTimeACommentCanBeSaid = 0.0000000;
    fGapTime = (FRand() * (10.0000000 - 5.6000000)) + 5.6000000;
    fillCommentArray();
    return;
}

function Koda GetTestKoda()
{
    local Koda k;

    // End:0x32
    if(TestKoda == none)
    {
        // End:0x2E
        foreach AllActors(Class'HGame.Koda', k)
        {
            TestKoda = k;            
            return k;            
        }                
    }
    else
    {
        return TestKoda;
    }
    return;
}

function HoneyCombWarning()
{
    SayComment(42, true);
    return;
}

function SayPhraseWolfEmpty()
{
    SayComment(41, true);
    return;
}

function GenericNegativeComment()
{
    SayComment(13, true);
    return;
}

function PositiveHackComment()
{
    // End:0x18
    if(FRand() < 0.7000000)
    {
        SayComment(14, true);        
    }
    else
    {
        SayComment(12, true);
    }
    return;
}

function SayHereICome()
{
    SayComment(54, true);
    return;
}

function EncourageHackComment()
{
    SayComment(11, true);
    return;
}

function RabbitHackComment()
{
    SayComment(25, true);
    return;
}

function RabbitHackCommentTwo()
{
    local KodaInterestManager BDM;

    // End:0x56
    foreach AllActors(Class'HGame.KodaInterestManager', BDM)
    {
        BDM.GenericPhraseFrequency = __NFUN_1033__(BDM.fMinGenericPhraseFrequency, BDM.fMaxGenericPhraseFrequency);
        BDM.LastGenericPhraseTime = 0.0000000;
        // End:0x56
        break;        
    }    
    SayComment(23, true);
    return;
}

function fillCommentArray()
{
    local int C, H, V;
    local string sndId;

    C = 1;
    J0x07:

    // End:0x117 [Loop If]
    if(C < 57)
    {
        Comments[C].Variations = 29;
        V = 0;
        J0x2D:

        // End:0x10D [Loop If]
        if(V < 29)
        {
            sndId = GetCommentId(C, V);
            // End:0xEA
            if(sndId != "")
            {
                Comments[C].Variant[V].DlgName = sndId;
                Comments[C].Variant[V].dlgSound = Sound(DynamicLoadObject("AllDialog." $ sndId, Class'Engine.Sound'));
                Comments[C].Variant[V].DlgText = GetTextID(C, V);
                // [Explicit Continue]
                goto J0x103;
            }
            Comments[C].Variations = V;
            // [Explicit Break]
            goto J0x10D;
            J0x103:

            V++;
            // [Loop Continue]
            goto J0x2D;
        }
        J0x10D:

        C++;
        // [Loop Continue]
        goto J0x07;
    }
    C = 1;
    J0x11E:

    // End:0x173 [Loop If]
    if(C < 57)
    {
        V = 0;
        J0x131:

        // End:0x169 [Loop If]
        if(V < 29)
        {
            // End:0x15F
            if(Comments[C].Variant[V].DlgName != "")
            {
            }
            V++;
            // [Loop Continue]
            goto J0x131;
        }
        C++;
        // [Loop Continue]
        goto J0x11E;
    }
    return;
}

function string GetTextID(int eventNum, int Variant)
{
    local string Key, EventName, Id, sSayText, sSetID, sSayTextID;

    EventName = EventNumToEventName(eventNum);
    Key = EventName;
    Id = Localize(Key, "line" $ string(Variant), "BumpSet");
    sSayTextID = Localize(Id, "line0", "BumpSet");
    sSayText = Localize("all", Id, "BumpDialog");
    sSayText = HandleFacialExpression(sSayText, 3);
    // End:0xB4
    if(InStr(Id, "<") > -1)
    {
        return "";        
    }
    else
    {
        return sSayText;
    }
    return;
}

function string GetCommentId(int eventNum, int Variant)
{
    local string Key, EventName, Id, sSayText, sSetID, sSayTextID;

    EventName = EventNumToEventName(eventNum);
    Key = EventName;
    Id = Localize(Key, "line" $ string(Variant), "BumpSet");
    sSayTextID = Localize(Id, "line0", "BumpSet");
    sSayText = Localize("all", Id, "BumpDialog");
    sSayText = HandleFacialExpression(sSayText, 3);
    // End:0xB4
    if(InStr(Id, "<") > -1)
    {
        return "";        
    }
    else
    {
        return Id;
    }
    return;
}

function string EventNumToEventName(int Num)
{
    return KodaComments[Num];
    return;
}

function Timer()
{
    SayComment(12, true);
    return;
}

function bool IsInVOF()
{
    local Roc R;

    // End:0x1F
    foreach AllActors(Class'HGame.Roc', R)
    {
        // End:0x1E
        if(R != none)
        {            
            return true;
        }        
    }    
    return false;
    return;
}

function SayTest()
{
    SayComment(9, true);
    return;
}

function bool SayComment(BearsDialogManager.eKodaComments eComment, optional bool bNoGap)
{
    local bool bSaid, bDone;
    local int Variant, iCandidate;
    local float fAge, fTotalWeight, fChoice;
    local Sound dlgSound;
    local string DlgText;

    bSaid = false;
    // End:0x48
    if(((bool(eComment) == bool(0)) || bMute) || Kenai(GetTestKoda().LeadChar).CombatDirector != none)
    {
        return false;
    }
    // End:0x83
    if((((bool(eComment) == bool(12)) || bool(eComment) == bool(14)) || bool(eComment) == bool(11)) && bInValleyOfFire)
    {
        return false;
    }
    // End:0x132
    if((bool(eComment) != bool(26)) && bool(eComment) != bool(24))
    {
        // End:0xE4
        if((bool(eComment) != bool(55)) && GetTestKoda().bIsCaptured || GetTestKoda().LeadChar.bIsCaptured)
        {
            return false;
        }
        // End:0x111
        if(bNoGap)
        {
            // End:0x10E
            if(Level.TimeSeconds < (fNextTimeACommentCanBeSaid + 0.1000000))
            {
                return false;
            }            
        }
        else
        {
            // End:0x132
            if(Level.TimeSeconds < (fNextTimeACommentCanBeSaid + fGapTime))
            {
                return false;
            }
        }
    }
    iCandidate = 0;
    fTotalWeight = 0.0000000;
    bDone = false;
    J0x14C:

    Variant = 0;
    J0x153:

    // End:0x25D [Loop If]
    if(Variant < Comments[bool(eComment)].Variations)
    {
        // End:0x19E
        if(!Comments[bool(eComment)].Variant[Variant].bHasBeenSaid)
        {
            fAge = 300.0000000;            
        }
        else
        {
            fAge = Level.TimeSeconds - (Comments[bool(eComment)].Variant[Variant].fTimeLastSaid + 90.0000000);
            // End:0x1F2
            if(fAge > byte(300))
            {
                fAge = 300.0000000;
            }
        }
        // End:0x253
        if(fAge > 0.0000000)
        {
            Candidates[iCandidate].Variant = Variant;
            Candidates[iCandidate].fWeight = fAge;
            fTotalWeight += Candidates[iCandidate].fWeight;
            ++iCandidate;
            bDone = true;
        }
        ++Variant;
        // [Loop Continue]
        goto J0x153;
    }
    bDone = true;
    // End:0x14C
    if(!(bDone))
        goto J0x14C;
    NumCandidates = iCandidate;
    // End:0x289
    if(NumCandidates <= 0)
    {
        return false;        
    }
    iCandidate = 0;
    fChoice = FRand() * fTotalWeight;
    J0x29F:

    // End:0x2F2 [Loop If]
    if(iCandidate < (NumCandidates - 1))
    {
        // End:0x2D1
        if(Candidates[iCandidate].fWeight > fChoice)
        {
            // [Explicit Break]
            goto J0x2F2;            
        }
        else
        {
            fChoice -= Candidates[iCandidate].fWeight;
            ++iCandidate;
        }
        // [Loop Continue]
        goto J0x29F;
    }
    J0x2F2:

    Variant = Candidates[iCandidate].Variant;
    dlgSound = Comments[bool(eComment)].Variant[Variant].dlgSound;
    DlgText = Comments[bool(eComment)].Variant[Variant].DlgText;
    // End:0x390
    if(DlgText != "")
    {
        Level.PlayerHeroActor.myHUD.SetSubtitleText(DlgText, FMax(3.0000000, GetSoundDuration(dlgSound)));
    }
    // End:0x3E8
    if(dlgSound != none)
    {
        // End:0x3C9
        if((bool(eComment) == bool(26)) || bool(eComment) == bool(24))
        {
            GetTestKoda().__NFUN_568__(none, 5);
        }
        GetTestKoda().__NFUN_264__(dlgSound, 5);
        bSaid = true;        
    }
    Comments[bool(eComment)].Variant[Variant].fTimeLastSaid = Level.TimeSeconds;
    Comments[bool(eComment)].fTimeLastSaid = Level.TimeSeconds;
    Comments[bool(eComment)].Variant[Variant].bHasBeenSaid = true;
    Comments[bool(eComment)].bHasBeenSaid = true;
    // End:0x4B6
    if(dlgSound != none)
    {
        fNextTimeACommentCanBeSaid = FMax(5.0000000, Level.TimeSeconds + GetSoundDuration(dlgSound));
        fGapTime = (FRand() * (10.0000000 - 5.6000000)) + 5.6000000;
    }
    return bSaid;
    return;
}

defaultproperties
{
    KodaComments(1)="KOD_Acorn"
    KodaComments(2)="KOD_Berry_Blue"
    KodaComments(3)="KOD_Berry_Orange"
    KodaComments(4)="KOD_Berry_Silver"
    KodaComments(5)="KOD_Butterflies"
    KodaComments(6)="KOD_Crow_Empty"
    KodaComments(7)="KOD_Eagle_Empty"
    KodaComments(8)="KOD_FallHazard"
    KodaComments(9)="KOD_Flower"
    KodaComments(10)="KOD_Generic_Berries"
    KodaComments(11)="KOD_Generic_Encour"
    KodaComments(12)="KOD_Generic_Koda"
    KodaComments(13)="KOD_Generic_Neg"
    KodaComments(14)="KOD_Generic_Positiv"
    KodaComments(15)="KOD_Generic_Salmon"
    KodaComments(16)="KOD_Generic_Totem"
    KodaComments(17)="KOD_GenTotemEmpty"
    KodaComments(18)="KOD_Geyser"
    KodaComments(19)="KOD_Itchy_Bush"
    KodaComments(20)="KOD_LavaHazard"
    KodaComments(21)="KOD_Pathing"
    KodaComments(22)="KOD_PineCone"
    KodaComments(23)="KOD_Push_Log"
    KodaComments(24)="KOD_Push_Rock"
    KodaComments(25)="KOD_Rabbit_Follow"
    KodaComments(26)="KOD_Ram_Flwr_PckUp"
    KodaComments(27)="KOD_Salmon_Blue"
    KodaComments(28)="KOD_Salmon_Green"
    KodaComments(29)="KOD_Salmon_Red"
    KodaComments(30)="KOD_Salmon_Yellow"
    KodaComments(31)="KOD_Save_Point_Used"
    KodaComments(32)="KOD_Save_Points"
    KodaComments(33)="KOD_Tanana_Charm"
    KodaComments(34)="KOD_Totem_Bear"
    KodaComments(35)="KOD_Totem_Crow"
    KodaComments(36)="KOD_Totem_Eagle"
    KodaComments(37)="KOD_Totem_Saber"
    KodaComments(38)="KOD_Totem_Salmon"
    KodaComments(39)="KOD_Totem_Wolf"
    KodaComments(40)="KOD_WaterHazard"
    KodaComments(41)="KOD_Wolf_Empty"
    KodaComments(42)="KOD_ScrtCveNoComb"
    KodaComments(43)="KOD_AspOrSal_Forest"
    KodaComments(44)="KOD_CombatHelp"
    KodaComments(45)="KOD_Flowr_ButterCup"
    KodaComments(46)="KOD_Kenai_Leads"
    KodaComments(47)="KOD_Koda_Combat"
    KodaComments(48)="KOD_Koda_Lead"
    KodaComments(49)="KOD_Koda_Wait"
    KodaComments(50)="KOD_Out_Of_Breath"
    KodaComments(51)="KOD_Path_Warn"
    KodaComments(52)="KOD_Purple_Flower"
    KodaComments(53)="KOD_Snow_In_Level"
    KodaComments(54)="KOD_Here_I_Come"
    KodaComments(55)="KOD_Asp_ChaseRabbit"
    KodaComments(56)="KOD_AspF_Climb"
}