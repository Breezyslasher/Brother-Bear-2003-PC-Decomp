class BearsCombatDirector extends Director
    notplaceable;

var int LastCombatHack;
var() bool bInactive;
var() name KodaSafeTags[4];
var() name DenahiStartTag;
var() float DenahiSpeed;
var() float TimeBetweenRoars;
var() float CameraRotTightness;
var() int Difficulty;
var Denahi CurrentDenahi;
var int DenahiHitTest;
var int KenaiTestHit;
var float KodaOrderTime;
var Koda CurrentKoda;
var Kenai CurrentKenai;
var float LastTrashTime;
var float LastRoarTime;
var bool bTimerSet;
var() bool bKodaHints;
var float LastKodaHintTime;
var() bool bFinalBattle;

function PostBeginPlay()
{
    LastRoarTime = TimeBetweenRoars;
    super(Actor).PostBeginPlay();
    return;
}

function OnBeginState()
{
    local BearsCam C;

    // End:0x28
    foreach AllActors(Class'HGame.BearsCam', C)
    {
        C.SetRotTightness(CameraRotTightness);        
        return;        
    }    
    return;
}

function bool KenaiCanRoar()
{
    // End:0x29
    if((LastRoarTime > TimeBetweenRoars) && CurrentKenai.GetStateName() == 'PlayerWalking')
    {
        return true;
    }
    return false;
    return;
}

function OnPlayerPossessed()
{
    super.OnPlayerPossessed();
    // End:0x4E
    if(!bInactive && !bFinalBattle)
    {
        LogInternal("OnPlayerPossessed calling CreateDenahi");
        CreateDenahi();
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    local Denahi D;

    // End:0x33
    foreach AllActors(Class'HGame.Denahi', D)
    {
        CurrentDenahi = D;
        CurrentDenahi.Difficulty = Difficulty;
        // End:0x33
        break;        
    }    
    // End:0xDA
    if(bInactive)
    {
        bInactive = false;
        // End:0x56
        if(CurrentDenahi == none)
        {
            CreateDenahi();
        }
        CurrentDenahi.Enemy = playerHero;
        CurrentDenahi.PathActorTag = 'Kenai';
        CurrentDenahi.PathToActor = playerHero;
        CurrentDenahi.GotoState('Hunting');
        CurrentDenahi.GroundSpeed = DenahiSpeed;
        CurrentDenahi.GroundRunSpeed = DenahiSpeed;
        CurrentDenahi.CombatDirector = self;
    }
    return;
}

function Initfor(Hero aHero)
{
    // End:0x36
    if(aHero.__NFUN_303__('Kenai'))
    {
        CurrentKenai = Kenai(aHero);
        CurrentKenai.CamTest();        
    }
    else
    {
        // End:0x65
        if(aHero.__NFUN_303__('Koda'))
        {
            KodaOrderTime = 40.0000000;
            CurrentKoda = Koda(aHero);
        }
    }
    return;
}

function Tick(float DeltaTime)
{
    local Actor A;
    local BearsDialogManager BDM;

    // End:0x0B
    if(bInactive)
    {
        return;
    }
    LastRoarTime += DeltaTime;
    LastTrashTime += DeltaTime;
    // End:0x43
    if(LastTrashTime > 10.0000000)
    {
        ManageSpears();
        LastTrashTime = 0.0000000;
    }
    return;
}

function CombatHackComment()
{
    // End:0x8C
    if(LastCombatHack == 0)
    {
        Level.PlayerHeroActor.myHUD.SetSubtitleText("To knockback the hunter, get real close and roar at him. That'll slow him down.", 5.0000000);
        LastCombatHack = 1;        
    }
    else
    {
        Level.PlayerHeroActor.myHUD.SetSubtitleText("Then, you can get closer and roar again and it'll scare him even more!", 5.0000000);
        LastCombatHack = 0;
    }
    return;
}

function ManageSpears()
{
    local DenahiSpear CurrentSpear;
    local int SpearCount;

    // End:0x6A
    foreach AllActors(Class'HGame.DenahiSpear', CurrentSpear)
    {
        SpearCount++;
        // End:0x69
        if((SpearCount > 6) || (VSize(CurrentSpear.Velocity) == byte(0)) && !CurrentKenai.Cam.LineOfSightTo(CurrentSpear))
        {
            CurrentSpear.Destroy();
        }        
    }    
    return;
}

function OnTouchEvent(Pawn Subject, Actor Object)
{
    super.OnTouchEvent(Subject, Object);
    KenaiTestHit++;
    cm(("Kenai Hit " $ string(KenaiTestHit)) $ " Times!");
    return;
}

function OnActionKeyPressed()
{
    local name CurrentState;

    CurrentState = CurrentKenai.GetStateName();
    // End:0xA5
    if(((CurrentState != 'Swiping') && CurrentState != 'FrightRoar') && CurrentState != 'Roaring')
    {
        // End:0xA5
        if(CurrentKenai.GetDenahiHealthAmount() > 0)
        {
            // End:0x81
            if(CurrentDenahi.GetStateName() == 'Cowering')
            {
                CurrentKenai.GotoState('FrightRoar');                
            }
            else
            {
                // End:0xA5
                if(KenaiCanRoar())
                {
                    LastRoarTime = 0.0000000;
                    CurrentKenai.GotoState('Roaring');
                }
            }
        }
    }
    return;
}

function EventDenahiHit()
{
    local int HealthHit;

    cm("DENAI WAS HIT");
    DenahiHitTest++;
    // End:0x35
    if(Difficulty == 0)
    {
        HealthHit = -35;        
    }
    else
    {
        // End:0x4E
        if(Difficulty == 1)
        {
            HealthHit = -20;            
        }
        else
        {
            // End:0x68
            if(Difficulty == 2)
            {
                HealthHit = -10;                
            }
            else
            {
                HealthHit = -35;
            }
        }
    }
    // End:0x98
    if((CurrentDenahi.GetHealthCount() + HealthHit) <= 0)
    {
        EventDenahiKilled();        
    }
    else
    {
        CurrentDenahi.AddHealth(HealthHit);
    }
    return;
}

function EventDenahiKilled()
{
    // End:0x71
    if(!bTimerSet)
    {
        CurrentKenai.GotoState('CombatVictory');
        KillCommentary();
        CurrentDenahi.SetHealth(0);
        CurrentDenahi.HandleSwiped(int(CurrentKenai.Rotation));
        CurrentDenahi.bDead = true;
        bTimerSet = true;
        SetTimer(5.0000000, false);
    }
    return;
}

function KillCommentary()
{
    local BearsDialogManager BDM;
    local KodaInterestManager KM;

    // End:0x1D
    foreach AllActors(Class'HGame.BearsDialogManager', BDM)
    {
        BDM.Destroy();        
    }    
    // End:0x3B
    foreach AllActors(Class'HGame.KodaInterestManager', KM)
    {
        KM.Destroy();        
    }    
    return;
}

function Timer()
{
    local Actor A;

    // End:0x41
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x40
        if(A.Tag == 'Load_VOFAgain')
        {
            A.Trigger(self, CurrentKenai);
            // End:0x41
            break;
        }        
    }    
    return;
}

function EventRoared(BearHero Roarer)
{
    cm(string(Roarer) $ " ROARED!");
    return;
}

function CreateDenahi()
{
    local NavigationPoint N;
    local Koda k;

    LogInternal("CreateDenahiCalled");
    N = Level.NavigationPointList;
    J0x2A:

    // End:0x18B [Loop If]
    if(N != none)
    {
        LogInternal((("CreateDenahi checking: " $ string(N.Tag)) $ " versus ") $ string(DenahiStartTag));
        // End:0x174
        if(N.Tag == DenahiStartTag)
        {
            CurrentDenahi = __NFUN_278__(Class'HGame.Denahi',,, N.Location);
            CurrentDenahi.Difficulty = Difficulty;
            cm("*** DENAHI CREATED: " $ string(CurrentDenahi));
            // End:0x174
            if(CurrentDenahi != none)
            {
                CurrentDenahi.Enemy = playerHero;
                CurrentDenahi.PathActorTag = 'Kenai';
                CurrentDenahi.PathToActor = playerHero;
                CurrentDenahi.GotoState('Hunting');
                CurrentDenahi.GroundSpeed = DenahiSpeed;
                CurrentDenahi.GroundRunSpeed = DenahiSpeed;
                CurrentDenahi.CombatDirector = self;
                return;
            }
        }
        N = N.nextNavigationPoint;
        // [Loop Continue]
        goto J0x2A;
    }
    cm("COULD NOT SPAWN DENAHI!");
    return;
}

function SetDenahi()
{
    local Denahi D;

    // End:0x1F
    foreach AllActors(Class'HGame.Denahi', D)
    {
        CurrentDenahi = D;
        // End:0x1F
        break;        
    }    
    CurrentDenahi.Enemy = playerHero;
    CurrentDenahi.PathActorTag = 'Kenai';
    CurrentDenahi.PathToActor = playerHero;
    CurrentDenahi.GotoState('Hunting');
    CurrentDenahi.GroundSpeed = DenahiSpeed;
    CurrentDenahi.GroundRunSpeed = DenahiSpeed;
    CurrentDenahi.CombatDirector = self;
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

function NotifyPlayerDead()
{
    CurrentDenahi.StopMoving();
    CurrentDenahi.Enemy = none;
    CurrentDenahi.GotoState('None');
    return;
}

defaultproperties
{
    DenahiSpeed=550.0000000
    TimeBetweenRoars=4.0000000
    CameraRotTightness=6.0000000
}