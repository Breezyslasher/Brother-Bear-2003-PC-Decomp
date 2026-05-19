class KodaInterestManager extends Info;

const MAX_Interest_Actors = 254;
const MAX_Secondary_Interest_Actors = 254;
const MAX_Current_Radius_Actors = 254;
const MAX_Reaction_Sounds = 31;
const MAX_Interest_Actor_Classes = 31;
const MAX_Secondary_Interest_Actor_Classes = 31;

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

struct sInterestActors
{
    var() Actor InterestActor;
    var() float InterestPriority;
};

struct sInterestActorTypes
{
    var() Class<Actor> InterestActorClass;
    var() float InterestPriority;
};

var float LastGenericPhraseTime;
var float GenericPhraseFrequency;
var float fMinGenericPhraseFrequency;
var float fMaxGenericPhraseFrequency;
var sInterestActors InterestActors[255];
var sInterestActors SecondaryInterestActors[255];
var sInterestActors CurrentRadiusActors[255];
var() sInterestActorTypes InterestActorTypes[32];
var() sInterestActorTypes SecondaryInterestActorTypes[32];
var() Sound Important_Reaction_Sounds[32];
var() Sound Negative_Reaction_Sounds[32];
var() Sound Alternate_Route_Reaction_Sounds[32];
var BearsCam CurrentCamera;
var BearsDialogManager CurrentDialogManager;
var Actor LastInterestActor;

function PreBeginPlay()
{
    CacheInterestActors();
    CreateDialogManager();
    SetTimer(1.0000000, true);
    return;
}

function CreateDialogManager()
{
    local BearsDialogManager BDM;

    // End:0x1F
    foreach AllActors(Class'HGame.BearsDialogManager', BDM)
    {
        CurrentDialogManager = BDM;
        // End:0x1F
        break;        
    }    
    // End:0x3A
    if(CurrentDialogManager == none)
    {
        CurrentDialogManager = __NFUN_278__(Class'HGame.BearsDialogManager', self);
    }
    return;
}

function AddToList(Actor AddActor, float Priority)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x62 [Loop If]
    if(I <= 254)
    {
        // End:0x58
        if(InterestActors[I].InterestActor == none)
        {
            InterestActors[I].InterestActor = AddActor;
            InterestActors[I].InterestPriority = Priority;
            // [Explicit Break]
            goto J0x62;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0x62:

    return;
}

function AddToSecondaryList(Actor AddActor, float Priority)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x62 [Loop If]
    if(I <= 254)
    {
        // End:0x58
        if(SecondaryInterestActors[I].InterestActor == none)
        {
            SecondaryInterestActors[I].InterestActor = AddActor;
            SecondaryInterestActors[I].InterestPriority = Priority;
            // [Explicit Break]
            goto J0x62;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0x62:

    return;
}

function BearsCam GetCamera()
{
    local BearsCam C;

    // End:0x28
    if(CurrentCamera == none)
    {
        // End:0x27
        foreach AllActors(Class'HGame.BearsCam', C)
        {
            CurrentCamera = C;            
        }        
    }
    return CurrentCamera;
    return;
}

function CacheInterestActors()
{
    local Actor A;
    local int I;

    // End:0x105
    foreach AllActors(Class'Engine.Actor', A)
    {
        I = 0;
        J0x17:

        // End:0x104 [Loop If]
        if(I <= 31)
        {
            // End:0x90
            if((A.Class == InterestActorTypes[I].InterestActorClass) || ClassIsChildOf(A.Class, InterestActorTypes[I].InterestActorClass))
            {
                AddToList(A, CapPriority(InterestActorTypes[I].InterestPriority));
                // [Explicit Continue]
                goto J0xFA;
            }
            // End:0xFA
            if((A.Class == SecondaryInterestActorTypes[I].InterestActorClass) || ClassIsChildOf(A.Class, SecondaryInterestActorTypes[I].InterestActorClass))
            {
                AddToSecondaryList(A, CapPriority(SecondaryInterestActorTypes[I].InterestPriority));
            }
            J0xFA:

            I++;
            // [Loop Continue]
            goto J0x17;
        }        
    }    
    return;
}

function Timer()
{
    local Actor CurrentInterestActor;

    CurrentInterestActor = none;
    // End:0xFC
    if((((Owner.GetStateName() == 'IdleWander') && !BearHero(Owner).bIsCaptured) && !Koda(Owner).LeadChar.bIsCaptured) && BearHero(Hero(Owner).LeadChar).MySalmonRunController == none)
    {
        CurrentInterestActor = GetInterestActor();
        // End:0xE6
        if(CurrentInterestActor != none)
        {
            Koda(Owner).CurrentInterestActor = CurrentInterestActor;
            Koda(Owner).GotoState('IdleWander', 'MoveToInterestActor');
            HandleText(CurrentInterestActor);
            SetTimer(0.0000000, false);            
        }
        else
        {
            // End:0xFC
            if(LastGenericPhraseTime > GenericPhraseFrequency)
            {
                HandleText(self);
            }
        }
    }
    return;
}

function Tick(float DeltaTime)
{
    LastGenericPhraseTime += DeltaTime;
    super(Actor).Tick(DeltaTime);
    return;
}

function ResetLastGenericPhraseTime()
{
    GenericPhraseFrequency = __NFUN_1033__(fMinGenericPhraseFrequency, fMaxGenericPhraseFrequency);
    LastGenericPhraseTime = 0.0000000;
    return;
}

function HandleText(Actor CurrentInterestActor)
{
    ResetLastGenericPhraseTime();
    // End:0x32
    if(CurrentInterestActor.__NFUN_303__('KodaInterestManager'))
    {
        GetBearsDialogManager().SayComment(12, true);
        return;        
    }
    else
    {
        // End:0x6B
        if(CurrentInterestActor.__NFUN_303__('Acorn') && CurrentInterestActor != none)
        {
            GetBearsDialogManager().SayComment(1, true);
            return;            
        }
        else
        {
            // End:0x96
            if(CurrentInterestActor.__NFUN_303__('BlockMonstersLedge'))
            {
                GetBearsDialogManager().SayComment(8);
                return;                
            }
            else
            {
                // End:0xC2
                if(CurrentInterestActor.__NFUN_303__('Geyser'))
                {
                    GetBearsDialogManager().SayComment(18, true);
                    return;                    
                }
                else
                {
                    // End:0x194
                    if(CurrentInterestActor.__NFUN_303__('Berry'))
                    {
                        // End:0xF8
                        if(FRand() < 0.2500000)
                        {
                            GetBearsDialogManager().SayComment(10, true);                            
                        }
                        else
                        {
                            // End:0x124
                            if(CurrentInterestActor.__NFUN_303__('BerryBlue'))
                            {
                                GetBearsDialogManager().SayComment(2, true);
                                return;                                
                            }
                            else
                            {
                                // End:0x150
                                if(CurrentInterestActor.__NFUN_303__('BerryYellow'))
                                {
                                    GetBearsDialogManager().SayComment(3, true);
                                    return;                                    
                                }
                                else
                                {
                                    // End:0x17C
                                    if(CurrentInterestActor.__NFUN_303__('BerrySilver'))
                                    {
                                        GetBearsDialogManager().SayComment(4, true);
                                        return;                                        
                                    }
                                    else
                                    {
                                        GetBearsDialogManager().SayComment(10, true);
                                    }
                                }
                            }
                        }
                        return;                        
                    }
                    else
                    {
                        // End:0x292
                        if(CurrentInterestActor.__NFUN_303__('Salmon'))
                        {
                            // End:0x1CA
                            if(FRand() < 0.2500000)
                            {
                                GetBearsDialogManager().SayComment(15, true);                                
                            }
                            else
                            {
                                // End:0x1F6
                                if(CurrentInterestActor.__NFUN_303__('SalmonRed'))
                                {
                                    GetBearsDialogManager().SayComment(29, true);
                                    return;                                    
                                }
                                else
                                {
                                    // End:0x222
                                    if(CurrentInterestActor.__NFUN_303__('SalmonBlue'))
                                    {
                                        GetBearsDialogManager().SayComment(27, true);
                                        return;                                        
                                    }
                                    else
                                    {
                                        // End:0x24E
                                        if(CurrentInterestActor.__NFUN_303__('SalmonGreen'))
                                        {
                                            GetBearsDialogManager().SayComment(28, true);
                                            return;                                            
                                        }
                                        else
                                        {
                                            // End:0x27A
                                            if(CurrentInterestActor.__NFUN_303__('SalmonYellow'))
                                            {
                                                GetBearsDialogManager().SayComment(30, true);
                                                return;                                                
                                            }
                                            else
                                            {
                                                GetBearsDialogManager().SayComment(15, true);
                                            }
                                        }
                                    }
                                }
                            }
                            return;                            
                        }
                        else
                        {
                            // End:0x2BE
                            if(CurrentInterestActor.__NFUN_303__('BushItchyPoison'))
                            {
                                GetBearsDialogManager().SayComment(19, true);
                                return;                                
                            }
                            else
                            {
                                // End:0x2EA
                                if(CurrentInterestActor.__NFUN_303__('AmbientBugs_Butterfly'))
                                {
                                    GetBearsDialogManager().SayComment(5, true);
                                    return;                                    
                                }
                                else
                                {
                                    // End:0x3E8
                                    if(CurrentInterestActor.__NFUN_303__('Totem'))
                                    {
                                        // End:0x320
                                        if(FRand() < 0.2500000)
                                        {
                                            GetBearsDialogManager().SayComment(16, true);                                            
                                        }
                                        else
                                        {
                                            // End:0x34C
                                            if(CurrentInterestActor.__NFUN_303__('TotemWolf'))
                                            {
                                                GetBearsDialogManager().SayComment(39, true);
                                                return;                                                
                                            }
                                            else
                                            {
                                                // End:0x378
                                                if(CurrentInterestActor.__NFUN_303__('TotemCrow'))
                                                {
                                                    GetBearsDialogManager().SayComment(35, true);
                                                    return;                                                    
                                                }
                                                else
                                                {
                                                    // End:0x3A4
                                                    if(CurrentInterestActor.__NFUN_303__('TotemBear'))
                                                    {
                                                        GetBearsDialogManager().SayComment(34, true);
                                                        return;                                                        
                                                    }
                                                    else
                                                    {
                                                        // End:0x3D0
                                                        if(CurrentInterestActor.__NFUN_303__('TotemEagle'))
                                                        {
                                                            GetBearsDialogManager().SayComment(36, true);
                                                            return;                                                            
                                                        }
                                                        else
                                                        {
                                                            GetBearsDialogManager().SayComment(16, true);
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        return;                                        
                                    }
                                    else
                                    {
                                        // End:0x411
                                        if(CurrentInterestActor.__NFUN_303__('BearsBushes'))
                                        {
                                            GetBearsDialogManager().SayComment(9, true);
                                            return;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return;
}

function BearsDialogManager GetBearsDialogManager()
{
    local BearsDialogManager B;

    // End:0x2B
    if(CurrentDialogManager == none)
    {
        // End:0x2A
        foreach AllActors(Class'HGame.BearsDialogManager', B)
        {
            CurrentDialogManager = B;
            // End:0x2A
            break;            
        }        
    }
    return CurrentDialogManager;
    return;
}

function Actor GetInterestActor()
{
    local int I;
    local Actor CheckActor, HitActor, CurrentClosestActor;
    local Vector HitLocation, HitNormal;

    // End:0x1CB
    if(SetRadiusActors(750.0000000))
    {
        I = 0;
        J0x15:

        // End:0x1CB [Loop If]
        if(I <= 254)
        {
            // End:0x1C1
            if((((CurrentRadiusActors[I].InterestActor != LastInterestActor) && CurrentRadiusActors[I].InterestActor != none) && GetCamera().CanSee(CurrentRadiusActors[I].InterestActor)) && GetCamera().CameraCanSeeYou(CurrentRadiusActors[I].InterestActor.Location))
            {
                CheckActor = CurrentRadiusActors[I].InterestActor;
                HitActor = Trace(HitLocation, HitNormal, CheckActor.Location + vect(0.0000000, 0.0000000, -128.0000000), CheckActor.Location, true);
                // End:0x1C1
                if((CheckActor.__NFUN_303__('BlockMonstersLedge') || CheckActor.__NFUN_303__('AmbientBugs_Butterfly')) || Pawn(Owner).PointReachable(HitLocation) && Pawn(Owner).LineOfSightTo(CheckActor))
                {
                    // End:0x171
                    if(CurrentClosestActor == none)
                    {
                        CurrentClosestActor = CheckActor;
                        // [Explicit Continue]
                        goto J0x1C1;
                    }
                    // End:0x1C1
                    if(VSize(CheckActor.Location - Owner.Location) < VSize(CurrentClosestActor.Location - Owner.Location))
                    {
                        CurrentClosestActor = CheckActor;
                    }
                }
            }
            J0x1C1:

            I++;
            // [Loop Continue]
            goto J0x15;
        }
    }
    return CurrentClosestActor;
    return;
}

function bool SetRadiusActors(float InterestRadius)
{
    local int I, J;

    I = 0;
    J0x07:

    // End:0x2F [Loop If]
    if(I <= 254)
    {
        CurrentRadiusActors[I].InterestActor = none;
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    I = 0;
    J0x36:

    // End:0xC1 [Loop If]
    if(I <= 254)
    {
        // End:0xB7
        if((InterestActors[I].InterestActor != none) && VSize(InterestActors[I].InterestActor.Location - Owner.Location) <= InterestRadius)
        {
            CurrentRadiusActors[J].InterestActor = InterestActors[I].InterestActor;
            J++;
        }
        I++;
        // [Loop Continue]
        goto J0x36;
    }
    // End:0xD8
    if(CurrentRadiusActors[0].InterestActor != none)
    {
        return true;        
    }
    else
    {
        J = 0;
        I = 0;
        J0xE6:

        // End:0x171 [Loop If]
        if(I <= 254)
        {
            // End:0x167
            if((SecondaryInterestActors[I].InterestActor != none) && VSize(SecondaryInterestActors[I].InterestActor.Location - Owner.Location) <= InterestRadius)
            {
                CurrentRadiusActors[J].InterestActor = SecondaryInterestActors[I].InterestActor;
                J++;
            }
            I++;
            // [Loop Continue]
            goto J0xE6;
        }
    }
    // End:0x185
    if(CurrentRadiusActors[0].InterestActor != none)
    {
        return true;
    }
    return false;
    return;
}

function Actor GetClosestInterestActor()
{
    local int I;
    local Actor CurrentClosestInterestActor;

    CurrentClosestInterestActor = none;
    I = 0;
    J0x0E:

    // End:0xF2 [Loop If]
    if(I <= 254)
    {
        // End:0xE8
        if((InterestActors[I].InterestActor != none) && GetCamera().CameraCanSeeYou(InterestActors[I].InterestActor.Location))
        {
            // End:0x82
            if(CurrentClosestInterestActor == none)
            {
                CurrentClosestInterestActor = InterestActors[I].InterestActor;
                // [Explicit Continue]
                goto J0xE8;
            }
            // End:0xE8
            if(VSize(CurrentClosestInterestActor.Location - Owner.Location) > VSize(InterestActors[I].InterestActor.Location - Owner.Location))
            {
                CurrentClosestInterestActor = InterestActors[I].InterestActor;
            }
        }
        J0xE8:

        I++;
        // [Loop Continue]
        goto J0x0E;
    }
    return CurrentClosestInterestActor;
    return;
}

function ReactTo(Actor anInterestActor)
{
    // End:0x22
    if(anInterestActor.__NFUN_303__('Geyser'))
    {
        PlayReactSound(Negative_Reaction_Sounds);        
    }
    else
    {
        PlayReactSound(Important_Reaction_Sounds);
    }
    return;
}

function float CapPriority(float Priority)
{
    // End:0x15
    if(Priority < 0.0000000)
    {
        return 0.0000000;
    }
    // End:0x2A
    if(Priority > 1.0000000)
    {
        return 1.0000000;
    }
    return Priority;
    return;
}

function LogInterestActors()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x9E [Loop If]
    if(I <= 254)
    {
        // End:0x94
        if(InterestActors[I].InterestActor != none)
        {
            LogInternal((((((string(self) $ " Found Primary: ") $ string(InterestActors[I].InterestActor)) $ " in slot ") $ string(I)) $ " with a Priority of ") $ string(InterestActors[I].InterestPriority));
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    I = 0;
    J0xA5:

    // End:0x13E [Loop If]
    if(I <= 254)
    {
        // End:0x134
        if(SecondaryInterestActors[I].InterestActor != none)
        {
            LogInternal((((((string(self) $ " Found Secondary: ") $ string(SecondaryInterestActors[I].InterestActor)) $ " in slot ") $ string(I)) $ " with a Priority of ") $ string(InterestActors[I].InterestPriority));
        }
        I++;
        // [Loop Continue]
        goto J0xA5;
    }
    return;
}

function LogRadiusActors()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x6B [Loop If]
    if(I <= 254)
    {
        // End:0x61
        if(CurrentRadiusActors[I].InterestActor != none)
        {
            LogInternal((((string(self) $ " Found: ") $ string(CurrentRadiusActors[I].InterestActor)) $ " in slot ") $ string(I));
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function PlayReactSound(Sound Reaction_Sounds[32])
{
    local int I, OccupiedCount;
    local Sound SelectedSound;

    I = 0;
    J0x07:

    // End:0x3B [Loop If]
    if(I <= 31)
    {
        // End:0x2E
        if(Reaction_Sounds[I] != none)
        {
            OccupiedCount++;
            // [Explicit Continue]
            goto J0x31;
        }
        // [Explicit Break]
        goto J0x3B;
        J0x31:

        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0x3B:

    Owner.__NFUN_264__(Reaction_Sounds[Rand(OccupiedCount)]);
    return;
}

defaultproperties
{
    fMinGenericPhraseFrequency=15.0000000
    fMaxGenericPhraseFrequency=50.0000000
    InterestActorTypes(0)=()
    InterestActorTypes(1)=()
    InterestActorTypes(2)=()
    InterestActorTypes(3)=()
    InterestActorTypes(4)=()
    InterestActorTypes(5)=()
    SecondaryInterestActorTypes(0)=()
    SecondaryInterestActorTypes(1)=()
    SecondaryInterestActorTypes(2)=()
    SecondaryInterestActorTypes(3)=()
    SecondaryInterestActorTypes(4)=()
    SecondaryInterestActorTypes(5)=()
    SecondaryInterestActorTypes(6)=()
}