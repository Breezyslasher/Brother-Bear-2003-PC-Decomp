class Trigger extends Triggers
    native
    notplaceable;

enum ETriggerType
{
    TT_PlayerProximity,             // 0
    TT_PawnProximity,               // 1
    TT_ClassProximity,              // 2
    TT_AnyProximity,                // 3
    TT_Shoot,                       // 4
    TT_MainPlayerProximity          // 5
};

enum ETellOtherTrigger
{
    TOT_TurnOn,                     // 0
    TOT_TurnOff                     // 1
};

var() Trigger.ETriggerType TriggerType;
var() localized string Message;
var() bool bTriggerOnceOnly;
var() bool bInitiallyActive;
var() Class<Actor> ClassProximityType;
var() float RepeatTriggerTime;
var() float ReTriggerDelay;
var float TriggerTime;
var() float DamageThreshold;
var() bool bTT_CP_EventMustMatchTag;
var() bool bSendEventOnEvent;
var() bool bDoActionWhenTriggered;
var() Trigger.ETellOtherTrigger TellOtherTrigger;
var Actor TriggerActor;
var Actor TriggerActor2;
var() name SpecificMatchingObjectName;

function PostBeginPlay()
{
    // End:0x11
    if(!bInitiallyActive)
    {
        FindTriggerActor();
    }
    // End:0x2F
    if(bool(TriggerType) == bool(4))
    {
        bHidden = false;
        DrawType = 0;
    }
    // End:0x5B
    if(TriggerTime > Level.TimeSeconds)
    {
        TriggerTime = Level.TimeSeconds;
    }
    super(Actor).PostBeginPlay();
    return;
}

function FindTriggerActor()
{
    local Actor A;

    TriggerActor = none;
    TriggerActor2 = none;
    // End:0x71
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x70
        if(A.Event == Tag)
        {
            // End:0x49
            if(Counter(A) != none)
            {                
                return;
            }
            // End:0x62
            if(TriggerActor == none)
            {
                TriggerActor = A;
                // End:0x70
                continue;
            }
            TriggerActor2 = A;            
            return;
        }        
    }    
    return;
}

function Actor SpecialHandling(Pawn Other)
{
    local int I;

    // End:0x18
    if(bTriggerOnceOnly && !bCollideActors)
    {
        return none;
    }
    // End:0x41
    if((bool(TriggerType) == bool(0)) && !Other.bIsPlayer)
    {
        return none;        
    }
    else
    {
        // End:0x7E
        if((bool(TriggerType) == bool(5)) && (PlayerPawn(Other) == none) || !PlayerPawn(Other).bIsMainPlayer)
        {
            return none;
        }
    }
    // End:0x108
    if(!bInitiallyActive)
    {
        // End:0x9A
        if(TriggerActor == none)
        {
            FindTriggerActor();
        }
        // End:0xA7
        if(TriggerActor == none)
        {
            return none;
        }
        // End:0x102
        if((TriggerActor2 != none) && VSize(TriggerActor2.Location - Other.Location) < VSize(TriggerActor.Location - Other.Location))
        {
            return TriggerActor2;            
        }
        else
        {
            return TriggerActor;
        }
    }
    // End:0x19A
    if(bool(TriggerType) == bool(4))
    {
        // End:0x142
        if(!Other.bCanDoSpecial || Other.Weapon == none)
        {
            return none;
        }
        Other.Target = self;
        Other.bShootSpecial = true;
        Other.FireWeapon();
        Other.bFire = 0;
        Other.bAltFire = 0;
        return Other;
    }
    // End:0x1E7
    if(IsRelevant(Other))
    {
        I = 0;
        J0x1AF:

        // End:0x1E5 [Loop If]
        if(I < 4)
        {
            // End:0x1DB
            if(Touching[I] == Other)
            {
                Touch(Other);
            }
            I++;
            // [Loop Continue]
            goto J0x1AF;
        }
        return self;
    }
    return self;
    return;
}

function CheckTouchList()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x3F [Loop If]
    if(I < 4)
    {
        // End:0x35
        if(Touching[I] != none)
        {
            Touch(Touching[I]);
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function GlobalTriggerHandler(Actor Other, Pawn EventInstigator)
{
    // End:0x0D
    if(!bInitiallyActive)
    {
        return;
    }
    // End:0x4E
    if(bDoActionWhenTriggered)
    {
        Activate(Other, EventInstigator);
        // End:0x36
        if(bTriggerOnceOnly)
        {
            SetCollision(false);            
        }
        else
        {
            // End:0x4B
            if(RepeatTriggerTime > byte(0))
            {
                SetTimer(RepeatTriggerTime, false);
            }
        }        
    }
    else
    {
        // End:0x68
        if(bSendEventOnEvent)
        {
            TriggerEvent(Event, self, EventInstigator);
        }
    }
    return;
}

function Activate(Actor Other, Pawn Instigator)
{
    local Actor A;

    // End:0x81
    if(Event != 'None')
    {
        // End:0x80
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            // End:0x66
            if(A.__NFUN_303__('Trigger') && A.IsInState('OtherTriggerDetermines'))
            {
                A.Trigger(self, Instigator);
                // End:0x7F
                continue;
            }
            A.Trigger(Other, Instigator);            
        }        
    }
    // End:0xC5
    if(Other.__NFUN_303__('Pawn') && Pawn(Other).SpecialGoal == self)
    {
        Pawn(Other).SpecialGoal = none;
    }
    // End:0xE5
    if(Message != "")
    {
        Instigator.ClientMessage(Message);
    }
    return;
}

function Deactivate(Actor Other, Pawn Instigator)
{
    local Actor A;

    // End:0x3F
    if(Event != 'None')
    {
        // End:0x3E
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.UnTrigger(Other, Instigator);            
        }        
    }
    return;
}

function bool IsRelevant(Actor Other)
{
    // End:0x0D
    if(!bInitiallyActive)
    {
        return false;
    }
    // End:0x38
    if((SpecificMatchingObjectName != 'None') && Other.Name != SpecificMatchingObjectName)
    {
        return false;
    }
    switch(TriggerType)
    {
        // End:0x6B
        case 5:
            return (PlayerPawn(Other) != none) && PlayerPawn(Other).bIsMainPlayer;
        // End:0x97
        case 0:
            return (Pawn(Other) != none) && Pawn(Other).bIsPlayer;
        // End:0xC8
        case 1:
            return (Pawn(Other) != none) && bool(Pawn(Other).Intelligence) > bool(0);
        // End:0x121
        case 2:
            // End:0x10A
            if(bTT_CP_EventMustMatchTag)
            {
                return (Other.Event == Tag) && ClassIsChildOf(Other.Class, ClassProximityType);                
            }
            else
            {
                return ClassIsChildOf(Other.Class, ClassProximityType);
            }
        // End:0x128
        case 3:
            return true;
        // End:0x15A
        case 4:
            return (Projectile(Other) != none) && Projectile(Other).Damage >= DamageThreshold;
        // End:0xFFFF
        default:
            return;
            break;
    }
}

function Touch(Actor Other)
{
    local Actor A;

    // End:0x8D
    if(IsRelevant(Other))
    {
        // End:0x4F
        if(ReTriggerDelay > byte(0))
        {
            // End:0x3B
            if((Level.TimeSeconds - TriggerTime) < ReTriggerDelay)
            {
                return;
            }
            TriggerTime = Level.TimeSeconds;
        }
        Activate(Other, Other.Instigator);
        // End:0x78
        if(bTriggerOnceOnly)
        {
            SetCollision(false);            
        }
        else
        {
            // End:0x8D
            if(RepeatTriggerTime > byte(0))
            {
                SetTimer(RepeatTriggerTime, false);
            }
        }
    }
    return;
}

function Timer()
{
    local bool bKeepTiming;
    local int I;

    bKeepTiming = false;
    I = 0;
    J0x0F:

    // End:0x65 [Loop If]
    if(I < 4)
    {
        // End:0x5B
        if((Touching[I] != none) && IsRelevant(Touching[I]))
        {
            bKeepTiming = true;
            Touch(Touching[I]);
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    // End:0x77
    if(bKeepTiming)
    {
        SetTimer(RepeatTriggerTime, false);
    }
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    local Actor A;

    // End:0x96
    if(((bInitiallyActive && bool(TriggerType) == bool(4)) && byte(Damage) >= DamageThreshold) && InstigatedBy != none)
    {
        // End:0x79
        if(ReTriggerDelay > byte(0))
        {
            // End:0x65
            if((Level.TimeSeconds - TriggerTime) < ReTriggerDelay)
            {
                return;
            }
            TriggerTime = Level.TimeSeconds;
        }
        Activate(InstigatedBy, InstigatedBy);
        // End:0x96
        if(bTriggerOnceOnly)
        {
            SetCollision(false);
        }
    }
    return;
}

function UnTouch(Actor Other)
{
    local Actor A;

    // End:0x27
    if(IsRelevant(Other))
    {
        Deactivate(Other, Other.Instigator);
    }
    return;
}

state() NormalTrigger
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        GlobalTriggerHandler(Other, EventInstigator);
        return;
    }
    stop;
}

state() OtherTriggerToggles
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        GlobalTriggerHandler(Other, EventInstigator);
        bInitiallyActive = !bInitiallyActive;
        // End:0x2E
        if(bInitiallyActive)
        {
            CheckTouchList();
        }
        return;
    }
    stop;
}

state() OtherTriggerTurnsOn
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        local bool bWasActive;

        GlobalTriggerHandler(Other, EventInstigator);
        bWasActive = bInitiallyActive;
        bInitiallyActive = true;
        // End:0x36
        if(!bWasActive)
        {
            CheckTouchList();
        }
        return;
    }
    stop;
}

state() OtherTriggerTurnsOff
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        GlobalTriggerHandler(Other, EventInstigator);
        bInitiallyActive = false;
        return;
    }
    stop;
}

state() OtherTriggerDetermines
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        local bool bWasActive;

        GlobalTriggerHandler(Other, EventInstigator);
        // End:0x181
        if(Other.__NFUN_303__('Trigger'))
        {
            // End:0x99
            if(bool(Trigger(Other).TellOtherTrigger) == bool(0))
            {
                LogInternal(((("*** Trigger: " $ string(self)) $ " got an event from ") $ string(Other)) $ "!! To turn ON!!!");
                bInitiallyActive = true;
                CheckTouchList();                
            }
            else
            {
                // End:0x109
                if(bool(Trigger(Other).TellOtherTrigger) == bool(1))
                {
                    LogInternal(((("*** Trigger: " $ string(self)) $ " got an event from ") $ string(Other)) $ "!! To turn OFF!!!");
                    bInitiallyActive = false;                    
                }
                else
                {
                    LogInternal(((("*** Trigger: " $ string(self)) $ " got an event from another trigger: ") $ string(Other)) $ " but it's not set up to determine On or Off!");
                }
            }            
        }
        else
        {
            LogInternal(((("*** Trigger: " $ string(self)) $ " got an event from ") $ string(Other)) $ "!! This isn't considered a Trigger!!!");
        }
        return;
    }
    stop;
}

defaultproperties
{
    bInitiallyActive=true
    InitialState="NormalTrigger"
    Texture=Texture'Engine.S_Trigger'
}