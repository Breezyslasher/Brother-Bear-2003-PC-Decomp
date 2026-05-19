class TriggerCommentary extends Trigger;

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

var() bool bTriggerDestroy;
var() TriggerCommentary.eKodaComments CommentType;
var() bool bDestroyWhenDone;
var() bool bIgnoreCutscene;

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x0F
    if(bTriggerDestroy)
    {
        Destroy();        
    }
    else
    {
        super(Actor).Trigger(Other, EventInstigator);
    }
    return;
}

function bool ShouldActivate(Actor Other)
{
    // End:0xD5
    if(Other.__NFUN_303__('Hero'))
    {
        // End:0xB1
        if(Other.__NFUN_303__('Koda'))
        {
            // End:0xAE
            if(((!Kenai(Koda(Other).LeadChar).bIsCaptured && !Koda(Other).bIsCaptured) && !HPHUD(Kenai(Koda(Other).LeadChar).myHUD).bCutSceneMode) || bIgnoreCutscene)
            {
                return true;
            }            
        }
        else
        {
            // End:0xD5
            if(Other.__NFUN_303__('Kenai'))
            {
                // End:0xD5
                if(bool(CommentType) == bool(51))
                {
                    return true;
                }
            }
        }
    }
    return false;
    return;
}

function Activate(Actor Other, Pawn Instigator)
{
    local BearsDialogManager BDM;

    // End:0x12
    if(!ShouldActivate(Other))
    {
        return;
    }
    // End:0x686
    foreach AllActors(Class'HGame.BearsDialogManager', BDM)
    {
        switch(CommentType)
        {
            // End:0x43
            case 1:
                BDM.SayComment(1, true);
                // End:0x685
                break;
            // End:0x5D
            case 2:
                BDM.SayComment(2, true);
                // End:0x685
                break;
            // End:0x77
            case 3:
                BDM.SayComment(3, true);
                // End:0x685
                break;
            // End:0x91
            case 4:
                BDM.SayComment(4, true);
                // End:0x685
                break;
            // End:0xAB
            case 5:
                BDM.SayComment(5, true);
                // End:0x685
                break;
            // End:0xC5
            case 6:
                BDM.SayComment(6, true);
                // End:0x685
                break;
            // End:0x110
            case 7:
                // End:0x10D
                if(Other.__NFUN_303__('Kenai') && BearHero(Other).GetEagleTotemAmount() < 100)
                {
                    BDM.SayComment(7, true);
                }
                // End:0x685
                break;
            // End:0x12A
            case 8:
                BDM.SayComment(8, true);
                // End:0x685
                break;
            // End:0x144
            case 9:
                BDM.SayComment(9, true);
                // End:0x685
                break;
            // End:0x15E
            case 10:
                BDM.SayComment(10, true);
                // End:0x685
                break;
            // End:0x178
            case 11:
                BDM.SayComment(11, true);
                // End:0x685
                break;
            // End:0x192
            case 12:
                BDM.SayComment(12, true);
                // End:0x685
                break;
            // End:0x1AC
            case 13:
                BDM.SayComment(13, true);
                // End:0x685
                break;
            // End:0x1C6
            case 14:
                BDM.SayComment(14, true);
                // End:0x685
                break;
            // End:0x1E0
            case 15:
                BDM.SayComment(15, true);
                // End:0x685
                break;
            // End:0x1FA
            case 16:
                BDM.SayComment(16, true);
                // End:0x685
                break;
            // End:0x214
            case 17:
                BDM.SayComment(17, true);
                // End:0x685
                break;
            // End:0x22E
            case 18:
                BDM.SayComment(18, true);
                // End:0x685
                break;
            // End:0x248
            case 19:
                BDM.SayComment(19, true);
                // End:0x685
                break;
            // End:0x262
            case 20:
                BDM.SayComment(20, true);
                // End:0x685
                break;
            // End:0x27C
            case 21:
                BDM.SayComment(21, true);
                // End:0x685
                break;
            // End:0x296
            case 22:
                BDM.SayComment(22, true);
                // End:0x685
                break;
            // End:0x2B0
            case 23:
                BDM.SayComment(23, true);
                // End:0x685
                break;
            // End:0x2CA
            case 24:
                BDM.SayComment(24, true);
                // End:0x685
                break;
            // End:0x2E4
            case 25:
                BDM.SayComment(25, true);
                // End:0x685
                break;
            // End:0x2FE
            case 26:
                BDM.SayComment(26, true);
                // End:0x685
                break;
            // End:0x318
            case 27:
                BDM.SayComment(27, true);
                // End:0x685
                break;
            // End:0x332
            case 28:
                BDM.SayComment(28, true);
                // End:0x685
                break;
            // End:0x34C
            case 29:
                BDM.SayComment(29, true);
                // End:0x685
                break;
            // End:0x366
            case 30:
                BDM.SayComment(30, true);
                // End:0x685
                break;
            // End:0x380
            case 31:
                BDM.SayComment(31, true);
                // End:0x685
                break;
            // End:0x39A
            case 32:
                BDM.SayComment(32, true);
                // End:0x685
                break;
            // End:0x3C0
            case 33:
                // End:0x3BD
                if(OKToSayCharmPhrase())
                {
                    BDM.SayComment(33, true);                    
                    return;
                }
                // End:0x685
                break;
            // End:0x3DA
            case 34:
                BDM.SayComment(34, true);
                // End:0x685
                break;
            // End:0x432
            case 35:
                // End:0x41D
                if(BearHero(Koda(Other).LeadChar).GetCrowTotemAmount() < 100)
                {
                    BDM.SayComment(6, true);                    
                }
                else
                {
                    BDM.SayComment(35, true);
                }
                // End:0x685
                break;
            // End:0x48A
            case 36:
                // End:0x475
                if(BearHero(Koda(Other).LeadChar).GetEagleTotemAmount() < 100)
                {
                    BDM.SayComment(7, true);                    
                }
                else
                {
                    BDM.SayComment(36, true);
                }
                // End:0x685
                break;
            // End:0x4A4
            case 37:
                BDM.SayComment(37, true);
                // End:0x685
                break;
            // End:0x4BE
            case 38:
                BDM.SayComment(38, true);
                // End:0x685
                break;
            // End:0x516
            case 39:
                // End:0x501
                if(BearHero(Koda(Other).LeadChar).GetWolfTotemAmount() < 100)
                {
                    BDM.SayComment(41, true);                    
                }
                else
                {
                    BDM.SayComment(39, true);
                }
                // End:0x685
                break;
            // End:0x530
            case 40:
                BDM.SayComment(40, true);
                // End:0x685
                break;
            // End:0x54A
            case 41:
                BDM.SayComment(41, true);
                // End:0x685
                break;
            // End:0x564
            case 43:
                BDM.SayComment(43, true);
                // End:0x685
                break;
            // End:0x57E
            case 44:
                BDM.SayComment(44, true);
                // End:0x685
                break;
            // End:0x598
            case 45:
                BDM.SayComment(45, true);
                // End:0x685
                break;
            // End:0x5B2
            case 46:
                BDM.SayComment(46, true);
                // End:0x685
                break;
            // End:0x5CC
            case 47:
                BDM.SayComment(47, true);
                // End:0x685
                break;
            // End:0x5E6
            case 48:
                BDM.SayComment(48, true);
                // End:0x685
                break;
            // End:0x600
            case 49:
                BDM.SayComment(49, true);
                // End:0x685
                break;
            // End:0x61A
            case 51:
                BDM.SayComment(51, true);
                // End:0x685
                break;
            // End:0x634
            case 52:
                BDM.SayComment(52, true);
                // End:0x685
                break;
            // End:0x64E
            case 53:
                BDM.SayComment(53, true);
                // End:0x685
                break;
            // End:0x668
            case 55:
                BDM.SayComment(55, true);
                // End:0x685
                break;
            // End:0x682
            case 56:
                BDM.SayComment(56, true);
                // End:0x685
                break;
            // End:0xFFFF
            default:
                break;
        }        
    }    
    super.Activate(Other, Instigator);
    // End:0x6A3
    if(bDestroyWhenDone)
    {
        Destroy();
    }
    return;
}

function bool OKToSayCharmPhrase()
{
    local TananasCharmPickup t;

    // End:0x2B
    foreach __NFUN_310__(Class'HGame.TananasCharmPickup', t, 1024.0000000)
    {
        // End:0x2A
        if(t.bHidden)
        {            
            return false;
        }        
    }    
    return true;
    return;
}

state NormalTrigger
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x0F
        if(bTriggerDestroy)
        {
            Destroy();            
        }
        else
        {
            super.Trigger(Other, EventInstigator);
        }
        return;
    }
    stop;
}

defaultproperties
{
    bDestroyWhenDone=true
}