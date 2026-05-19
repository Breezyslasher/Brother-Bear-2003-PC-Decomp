class baseBoss extends HChar
    config;

var Sound peevesVoice;
var int iNumHits;
var() int iNumHitsToBeat;
var() name TrigEventWhenDefeated;
var() name TrigEventWhenVictor;
var() name TrigEventWhenDefeated2;
var() name TrigEventWhenVictor2;
var(Movement) float GroundSpeedEnd;
var() name CamStateName;
var bool bShowBossHealth;

function PostBeginPlay()
{
    super(HPawn).PostBeginPlay();
    // End:0x2B
    if((bCollideActors && bBlockActors) && bBlockPlayers)
    {
        SetCollision(true, true, true);
    }
    return;
}

function StartBossEncounter()
{
    Health = 100;
    return;
}

function float GetHealth()
{
    return 1.0000000 - byte(iNumHits / iNumHitsToBeat);
    return;
}

event TakeDamage(int Damage, Pawn EventInstigator, Vector HitLocation, Vector Momentum, name DamageType)
{
    return;
}

function SendDefeatedTrigger()
{
    // End:0x42
    if(TrigEventWhenDefeated != 'None')
    {
        TriggerEvent(TrigEventWhenDefeated, self, self);
        playerHero.ClientMessage("TrigEventWhenDefeated");
    }
    return;
}

function SendVictoriousTrigger()
{
    // End:0x69
    if(TrigEventWhenVictor != 'None')
    {
        TriggerEvent(TrigEventWhenVictor, self, self);
        playerHero.ClientMessage("TrigEventWhenVictor:" $ string(TrigEventWhenVictor));
        LogInternal("TrigEventWhenVictor:" $ string(TrigEventWhenVictor));
    }
    return;
}

function SendDefeatedTrigger2()
{
    // End:0x43
    if(TrigEventWhenDefeated2 != 'None')
    {
        TriggerEvent(TrigEventWhenDefeated2, self, self);
        playerHero.ClientMessage("TrigEventWhenDefeated2");
    }
    return;
}

function SendVictoriousTrigger2()
{
    // End:0x6B
    if(TrigEventWhenVictor2 != 'None')
    {
        TriggerEvent(TrigEventWhenVictor2, self, self);
        playerHero.ClientMessage("TrigEventWhenVictor2:" $ string(TrigEventWhenVictor2));
        LogInternal("TrigEventWhenVictor2:" $ string(TrigEventWhenVictor2));
    }
    return;
}

function Vector GetCamTargetLoc()
{
    return Location;
    return;
}

function Vector GetTargetLocation()
{
    return Location;
    return;
}

function Vector GetHeroFaceLocation()
{
    return Location;
    return;
}

function Vector GetHeroMovementCenter()
{
    return Location;
    return;
}

function bool HandleSpellFlipendo(optional baseSpell spell, optional Vector vHitLocation)
{
    GotoState('DoFlip');
    return;
}

function Rotator AdjustAim(float ProjSpeed, Vector projStart, int AimError, bool bLeadTarget, bool bWarnTarget)
{
    return Rotation;
    return;
}

function Rotator AdjustToss(float ProjSpeed, Vector projStart, int AimError, bool bLeadTarget, bool bWarnTarget)
{
    local Vector Loc;

    // End:0x3F
    if(self != playerHero)
    {
        Loc = playerHero.Location;
        Loc.Z -= byte(30);
        return Rotator(Loc - Location);        
    }
    else
    {
        return Rotation;
    }
    return;
}

function Vector GetCameraOffset()
{
    return vect(0.0000000, 0.0000000, 0.0000000);
    return;
}

function name GetCamState()
{
    return CamStateName;
    return;
}

function Vector AdjustAimLookAhead(Vector vTargetLoc, Vector vTargetVel, Vector vProjLoc, float fProjSpeed)
{
    local Vector Sn, PS;
    local float PSlen;
    local Vector PSn, Pn;
    local float Vs, A, B, C, t;

    Vs = VSize(vTargetVel);
    // End:0x28
    if(Vs == byte(0))
    {
        return Normal(vTargetLoc - vProjLoc);
    }
    Sn = vTargetVel / Vs;
    PS = vTargetLoc - vProjLoc;
    PSlen = VSize(PS);
    PSn = PS / PSlen;
    A = (fProjSpeed * fProjSpeed) - (Vs * Vs);
    B = ((2.0000000 * PSlen) * Vs) * (Sn Dot -PSn);
    C = -PSlen * PSlen;
    t = (B * B) - ((byte(4) * A) * C);
    // End:0x12E
    if(t < byte(0))
    {
        LogInternal("******** AdjustAimLookAhead : Negative sqrt");
        return Sn;
    }
    t = Sqrt(t);
    // End:0x17F
    if((-B + t) <= byte(0))
    {
        LogInternal("******** AdjustAimLookAhead : Negative Time");
    }
    t = ((-B + t) / byte(2)) / A;
    // End:0x1E5
    if(t == byte(0))
    {
        LogInternal("******** AdjustAimLookAhead : Final time is zero");
        return Sn;
    }
    Pn = (PS + ((Sn * Vs) * t)) / (fProjSpeed * t);
    return Pn;
    return;
}

function TweakSetting(string S)
{
    playerHero.ClientMessage("Boss unknown TweakSetting:" $ S);
    return;
}

function BeatBoss()
{
    return;
}

function bool SetCamMode()
{
    return false;
    return;
}

state dieing
{
    function movearound()
    {
        local Rotator Direction;

        Direction.Pitch = 0;
        Direction.Yaw = 2000;
        Direction.Roll = -400;
        DrawScale = DrawScale - 0.0100000;
        Direction.Yaw = Direction.Yaw + 100;
        Direction.Roll = Direction.Roll - 100;
        // End:0x7F
        if(DrawScale < byte(0))
        {
            Destroy();
        }
        return;
    }

    function Tick(float DeltaTime)
    {
        movearound();
        return;
    }
spin:

    Sleep(1.5000000);
    goto 'spin';
    stop;    
}

defaultproperties
{
    iNumHitsToBeat=4
    GroundSpeedEnd=250.0000000
    CamStateName="BossState"
    bShowBossHealth=true
    GroundSpeed=175.0000000
    AirSpeed=60.0000000
    AccelRate=4000.0000000
    MenuName="baseHalfoy"
    Mesh=none
    DrawScale=2.0000000
    Mass=130.0000000
}