class BossRailMove extends baseBoss
    config;

var Sound peevesVoice;
var Sound soundThrow0;
var Sound soundThrow1;
var Vector vMoveDir;
var Vector vMoveTo;
var float MoveSpeed;
var() name NavPoint_MoveTagName;
var() name NavPoint_HeroDistanceTagName;
var NavigationPoint RailEnd1;
var NavigationPoint RailEnd2;
var NavigationPoint HeroDistNavPoint;
var Vector vClosestPointOnRail;
var Vector vNormalToHeroMoveRail;
var float DistToHeroMoveRail;
var bool bMovingLeft;
var Vector v1;
var Vector v2;
var Vector v3;
var Vector v4;
var Vector n1;
var Vector n2;
var int ProjectileCount;
var int MoveCount;
var bool bDoDirectionChange;
var int ThrowNInARow;
var bool bHaveThrownYet;
var() name TriggerToSendOnFirstThrow;
var bool bDidFirstMove;
var() Class<baseSpell> SpellToCast;
var() name StartAnim;
var bool bDoTakeDamageSpeech;
var float PlayHeroHurtTimer;
var float PlayNoSoundsTimer;
var int iCurrentOuchSfx;
var int iHitSfx;
var int iRandomSfx;
var int iMalfoyHitHeroSfx;
var Vector vPosSave;
var bool bFlyBackToVPosSave;
var Sound tempSound;
var float TempTime;
var Rotator TempRotator;

function PostBeginPlay()
{
    local NavigationPoint A;
    local Vector V, v0;
    local Actor Act;

    super.PostBeginPlay();
    vMoveDir.X = 1.0000000;
    vMoveDir.Y = 0.0000000;
    vMoveDir.Z = 0.0000000;
    MoveSpeed = GroundSpeed;
    // End:0x7E
    foreach AllActors(Class'Engine.NavigationPoint', A, NavPoint_MoveTagName)
    {
        // End:0x6F
        if(RailEnd1 == none)
        {
            RailEnd1 = A;
            // End:0x7D
            continue;
        }
        RailEnd2 = A;
        // End:0x7E
        break;        
    }    
    // End:0xA3
    foreach AllActors(Class'Engine.NavigationPoint', A, NavPoint_HeroDistanceTagName)
    {
        HeroDistNavPoint = A;
        // End:0xA3
        break;        
    }    
    // End:0x215
    if(((RailEnd1 != none) && RailEnd2 != none) && HeroDistNavPoint != none)
    {
        v0 = Normal(RailEnd2.Location - RailEnd1.Location);
        V = v0 * ((HeroDistNavPoint.Location - RailEnd1.Location) Dot v0);
        vClosestPointOnRail = RailEnd1.Location + V;
        vNormalToHeroMoveRail = HeroDistNavPoint.Location - vClosestPointOnRail;
        DistToHeroMoveRail = VSize(vNormalToHeroMoveRail);
        vNormalToHeroMoveRail = Normal(vNormalToHeroMoveRail);
        v1 = RailEnd1.Location + (vNormalToHeroMoveRail * byte(120));
        v2 = RailEnd2.Location + (vNormalToHeroMoveRail * byte(120));
        v3 = v1 + (vNormalToHeroMoveRail * (DistToHeroMoveRail - byte(80)));
        v4 = v2 + (vNormalToHeroMoveRail * (DistToHeroMoveRail - byte(80)));
        n1 = Normal(v1 - v3);
        n2 = Normal(v2 - v1);
    }
    FindNewMoveToLoc();
    SetTimer(0.2000000, true);
    return;
}

function Timer()
{
    // End:0x40
    if(PlayHeroHurtTimer > byte(0))
    {
        PlayHeroHurtTimer -= 0.2000000;
        // End:0x40
        if(PlayHeroHurtTimer <= byte(0))
        {
            PlayHeroHurtTimer = 0.0000000;
            PlayMalfoyHitHeroSfx();
            PlayNoSoundsTimer = 2.0000000;
        }
    }
    // End:0x6F
    if(PlayNoSoundsTimer > byte(0))
    {
        PlayNoSoundsTimer -= 0.2000000;
        // End:0x6F
        if(PlayNoSoundsTimer < byte(0))
        {
            PlayNoSoundsTimer = 0.0000000;
        }
    }
    return;
}

function float GetHealth()
{
    return byte(iNumHitsToBeat - iNumHits) / byte(iNumHitsToBeat);
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    local Actor Act;

    GotoState('PatrolForHero');
    playerHero.ClientMessage(string(SpellToCast));
    PlayDialogLoud("PC_PVS_happy01fx");
    return;
}

function Rotator AdjustAim(float ProjSpeed, Vector projStart, int AimError, bool bLeadTarget, bool bWarnTarget)
{
    local Rotator R;
    local float degrees, D;

    R = Rotator(playerHero.Location - Location);
    degrees = FClamp(VSize2D(playerHero.Location - Location), 0.0000000, DistToHeroMoveRail) / DistToHeroMoveRail;
    degrees = ((degrees * degrees) * 40.0000000) + 5.0000000;
    degrees = 90.0000000 - degrees;
    R.Pitch = bool((degrees * 65536.0000000) / 360.0000000);
    return R;
    return;
}

function bool HandleSpellSkurge(optional baseSpell spell, optional Vector vHitLocation)
{
    TakeDamage(5, none, vect(0.0000000, 0.0000000, 0.0000000), vect(0.0000000, 0.0000000, 0.0000000), 'None');
    return true;
    return;
}

function bool FlyBackToVPosSave()
{
    return false;
    return;
}

function bool RespondToDamage()
{
    return true;
    return;
}

event TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    playerHero.ClientMessage("boss takes damage");
    bFlyBackToVPosSave = FlyBackToVPosSave();
    PlayOuchSfx(false);
    iNumHits++;
    // End:0x90
    if(iNumHits >= iNumHitsToBeat)
    {
        // End:0x8D
        if(iNumHits == iNumHitsToBeat)
        {
            SendDefeatedTrigger();
            playerHero.StopBossEncounter();
            CleanupAfterBoss();
            SetPhysics(4);
            GroundSpeed = 300.0000000;
            GotoState('stateIdle');
        }        
    }
    else
    {
        // End:0xC5
        if(RespondToDamage())
        {
            __NFUN_259__('prefly', 1.0000000, 0.3000000);
            // End:0xBE
            if(bFlyBackToVPosSave)
            {
                GotoState('stateHit2');                
            }
            else
            {
                GotoState('stateHit3');
            }
        }
    }
    return;
}

function PlayRunAnim()
{
    // End:0x1E
    if(bMovingLeft)
    {
        __NFUN_260__('Flying', 1.0000000, 1.0000000);        
    }
    else
    {
        __NFUN_260__('Flying', 1.0000000, 1.0000000);
    }
    return;
}

function FindNewMoveToLoc()
{
    local int I;
    local float D;

    // End:0x50
    if((RailEnd1 == none) || RailEnd2 == none)
    {
        vMoveTo = Location + VRand();
        playerHero.ClientMessage("No rail ends for boss");        
    }
    else
    {
        // End:0x8F
        if(!bDidFirstMove)
        {
            bDidFirstMove = true;
            vMoveTo = (RailEnd2.Location + RailEnd1.Location) / byte(2);            
        }
        else
        {
            D = VSize2D(RailEnd2.Location - RailEnd1.Location);
            I = 0;
            J0xC0:

            // End:0x132 [Loop If]
            if(I < 5)
            {
                vMoveTo = RailEnd1.Location + ((RailEnd2.Location - RailEnd1.Location) * FRand());
                // End:0x128
                if(VSize2D(vMoveTo - Location) > (D / byte(5)))
                {
                    // [Explicit Break]
                    goto J0x132;
                }
                I++;
                // [Loop Continue]
                goto J0xC0;
            }
        }
        J0x132:

        // End:0x170
        if(((RailEnd2.Location - RailEnd1.Location) Dot (vMoveTo - Location)) < byte(0))
        {
            bMovingLeft = true;            
        }
        else
        {
            bMovingLeft = false;
        }
    }
    vMoveDir = Normal(vMoveTo - Location);
    return;
}

function ShootSpell()
{
    local baseSpell A;
    local Rotator R;

    R = Rotation;
    R.Yaw = Rotator(playerHero.Location - Location).Yaw;
    A = SpawnSpellEx(SpellToCast, Location, R, playerHero);
    A.fxFlyParticleEffect.ParticlesPerSec.Base *= byte(4);
    A.Velocity *= 0.3500000;
    return;
}

function PlayOuchSfx(bool bPlayTalkingOuches)
{
    local Sound snd;
    local string Str;

    bDoTakeDamageSpeech = true;
    // End:0x27
    if(!bPlayTalkingOuches && iCurrentOuchSfx == 0)
    {
        iCurrentOuchSfx++;
    }
    switch(iCurrentOuchSfx)
    {
        // End:0x48
        case 0:
            Str = "peeves_ow01";
            // End:0x80
            break;
        // End:0x62
        case 1:
            Str = "peeves_ow02";
            // End:0x80
            break;
        // End:0x7D
        case 2:
            Str = "peeves_ow03";
            // End:0x80
            break;
        // End:0xFFFF
        default:
            break;
    }
    PlayDialogLoud(Str);
    PlayDialogLoud("peeves_ow_long", 0,,,, __NFUN_1033__(0.8000000, 1.2000000));
    iCurrentOuchSfx++;
    // End:0xCD
    if(iCurrentOuchSfx > 2)
    {
        iCurrentOuchSfx = 0;
    }
    return;
}

function PlayHitSfx()
{
    local Sound snd;
    local string Str;

    // End:0x0E
    if(PlayNoSoundsTimer != byte(0))
    {
        return;
    }
    // End:0x1B
    if(!bDoTakeDamageSpeech)
    {
        return;
    }
    __NFUN_264__(snd);
    iHitSfx++;
    // End:0x3D
    if(iHitSfx > 2)
    {
        iHitSfx = 0;
    }
    PlayNoSoundsTimer = 3.0000000;
    return;
}

function PlayRandomSfx()
{
    local Sound snd;
    local string Str;

    // End:0x0E
    if(PlayNoSoundsTimer != byte(0))
    {
        return;
    }
    // End:0x1C
    if(FRand() < 0.7500000)
    {
        return;
    }
    __NFUN_264__(snd);
    iRandomSfx++;
    // End:0x3E
    if(iRandomSfx > 4)
    {
        iRandomSfx = 0;
    }
    PlayNoSoundsTimer = 3.0000000;
    return;
}

function PlayMalfoyHitHeroSfx()
{
    local Sound snd;
    local string Str;

    // End:0x0E
    if(PlayNoSoundsTimer != byte(0))
    {
        return;
    }
    // End:0x22
    if(playerHero.HeroIsDead())
    {
        return;
    }
    playerHero.ClientMessage((("iMalfoyHitHeroSfx:" $ string(iMalfoyHitHeroSfx)) $ "  snd:") $ string(snd));
    __NFUN_264__(snd);
    iMalfoyHitHeroSfx++;
    // End:0x81
    if(iMalfoyHitHeroSfx > 5)
    {
        iMalfoyHitHeroSfx = 0;
    }
    return;
}

function HeroWasHurt(bool bHeroWasKilled)
{
    // End:0x17
    if(PlayHeroHurtTimer == byte(0))
    {
        PlayHeroHurtTimer = 1.0000000;
    }
    return;
}

function CleanupAfterBoss()
{
    local Actor A;

    // End:0x1D
    foreach AllActors(SpellToCast, A)
    {
        A.Destroy();        
    }    
    // End:0x44
    foreach AllActors(Class'Engine.Actor', A, 'EctoBehindPeeves')
    {
        A.GotoState('stateShowing');        
    }    
    return;
}

auto state stateIdle
{
    function bool RespondToDamage()
    {
        return false;
        return;
    }
Begin:

    __NFUN_260__(StartAnim);
    stop;            
}

state PatrolForHero
{
    function BeginState()
    {
        FindNewMoveToLoc();
        return;
    }

    function Touch(Actor Other)
    {
        // End:0x59
        if(Hero(Other) != none)
        {
            Hero(Other).vAdditionalAccel = ((RailEnd2.Location - RailEnd1.Location) Cross vect(0.0000000, 0.0000000, 1.0000000)) * byte(400);
        }
        return;
    }

    function Bump(Actor Other)
    {
        Touch(Other);
        return;
    }

    function HitWall(Vector HitNormal, Actor Wall)
    {
        SetLocation(OldLocation);
        return;
    }

    function Tick(float DeltaTime)
    {
        local Vector newLoc;
        local Actor A;
        local float fMoveDist, D;
        local Rotator R;

        fMoveDist = MoveSpeed * DeltaTime;
        vMoveDir = vMoveTo - Location;
        vMoveDir.Z = 0.0000000;
        D = VSize(vMoveDir);
        vMoveDir = Normal(vMoveDir);
        // End:0x71
        if(D < byte(50))
        {
            vMoveDir *= ((D + byte(50)) / byte(100));
        }
        MoveSmooth(vMoveDir * fMoveDist);
        R = Rotator(playerHero.Location - Location);
        R.Pitch = 0;
        DesiredRotation = R;
        // End:0x14A
        if(VSize2D(Location - vMoveTo) < fMoveDist)
        {
            // End:0xF8
            if(bDoDirectionChange && FRand() < 0.2500000)
            {
                bDoDirectionChange = false;
                GotoState('ShortWait');                
            }
            else
            {
                switch(playerHero.Difficulty)
                {
                    // End:0x118
                    case 0:
                        ThrowNInARow = 2;
                        // End:0x13B
                        break;
                    // End:0x128
                    case 1:
                        ThrowNInARow = 4;
                        // End:0x13B
                        break;
                    // End:0x138
                    case 2:
                        ThrowNInARow = 6;
                        // End:0x13B
                        break;
                    // End:0xFFFF
                    default:
                        break;
                }
                bDoDirectionChange = true;
                GotoState('attackHero');
            }
        }
        return;
    }
Begin:

    AirSpeed = 500.0000000;
    PlayRunAnim();
    stop;        
}

state ShortWait
{Begin:

    __NFUN_259__('prefly', 2.0000000, 0.2500000);
    PlayDialogLoud("PC_PVS_happy01fx",,,,, __NFUN_1033__(0.8000000, 1.2000000));
    DesiredRotation = Rotation;
    FinishAnim();
    PlayRunAnim();
    GotoState('PatrolForHero');
    stop;    
}

state attackHero
{Begin:

    __NFUN_259__('prefly', 2.0000000, 0.2000000);
    // End:0x32
    if(!bHaveThrownYet)
    {
        bHaveThrownYet = true;
        TriggerEvent(TriggerToSendOnFirstThrow, self, self);
    }
Wait:


    DesiredRotation.Yaw = Rotator(playerHero.Location - Location).Yaw;
    FinishAnim();
    DesiredRotation.Yaw = Rotator(playerHero.Location - Location).Yaw;
    GotoState('throwing');
    stop;            
}

state stateTaunt1
{
    function bool FlyBackToVPosSave()
    {
        return true;
        return;
    }

    function BeginState()
    {
        vPosSave = Location;
        DoFlyTo_Actor(playerHero, vect(30.0000000, 0.0000000, 80.0000000), 4, 0.6500000, false, true);
        switch(Rand(3))
        {
            // End:0x4B
            case 0:
                __NFUN_259__('Taunt', 1.0000000, 0.5000000);
                // End:0x81
                break;
            // End:0x64
            case 1:
                __NFUN_259__('Taunt_2', 1.0000000, 0.5000000);
                // End:0x81
                break;
            // End:0x7E
            case 2:
                __NFUN_259__('Taunt_3', 1.0000000, 0.5000000);
                // End:0x81
                break;
            // End:0xFFFF
            default:
                break;
        }
        switch(Rand(7))
        {
            // End:0xB7
            case 0:
                PlayDialogLoud("PC_PVS_happy02fx",,,,, __NFUN_1033__(0.8000000, 1.2000000));
                // End:0x1E9
                break;
            // End:0xE7
            case 1:
                PlayDialogLoud("PC_PVS_happy03fx",,,,, __NFUN_1033__(0.8000000, 1.2000000));
                // End:0x1E9
                break;
            // End:0x118
            case 2:
                PlayDialogLoud("PC_PVS_happy04fx",,,,, __NFUN_1033__(0.8000000, 1.2000000));
                // End:0x1E9
                break;
            // End:0x149
            case 3:
                PlayDialogLoud("PC_PVS_happy05fx",,,,, __NFUN_1033__(0.8000000, 1.2000000));
                // End:0x1E9
                break;
            // End:0x17A
            case 4:
                PlayDialogLoud("PC_PVS_happy06fx",,,,, __NFUN_1033__(0.8000000, 1.2000000));
                // End:0x1E9
                break;
            // End:0x1B0
            case 5:
                PlayDialogLoud("PC_PVS_Chal2Skurge_51",,,,, __NFUN_1033__(0.8000000, 1.2000000));
                // End:0x1E9
                break;
            // End:0x1E6
            case 6:
                PlayDialogLoud("PC_PVS_Chal2Skurge_53",,,,, __NFUN_1033__(0.8000000, 1.2000000));
                // End:0x1E9
                break;
            // End:0xFFFF
            default:
                break;
        }
        return;
    }

    function EndState()
    {
        DestroyControllers();
        return;
    }

    function OnEvent(name EventName)
    {
        // End:0x0F
        if(EventName == 'ActionDone')
        {
        }
        GotoState('stateTaunt2');
        return;
    }
    stop;
}

state stateTaunt2
{
    function bool FlyBackToVPosSave()
    {
        return true;
        return;
    }

    function EndState()
    {
        DestroyControllers();
        return;
    }

    function OnEvent(name EventName)
    {
        // End:0x16
        if(EventName == 'ActionDone')
        {
            GotoState('PatrolForHero');
        }
        return;
    }
Begin:

    Sleep(0.5000000);
    DoFlyTo(vPosSave, 4, 0.6500000);
    stop;    
}

state throwing
{Begin:

    DesiredRotation.Yaw = Rotator(playerHero.Location - Location).Yaw;
    __NFUN_259__('throw', 1.0000000, 0.2000000);
    Sleep(17.0000000 / 30.0000000);
    DesiredRotation.Yaw = Rotator(playerHero.Location - Location).Yaw;
    ShootSpell();
    // End:0x8D
    if(FRand() < 0.5000000)
    {
        tempSound = soundThrow0;        
    }
    else
    {
        tempSound = soundThrow1;
    }
    __NFUN_264__(tempSound, 0, __NFUN_1033__(0.6000000, 1.0000000),, 95000.0000000, __NFUN_1033__(0.8000000, 1.2000000),, false);
    ProjectileCount++;
    // End:0xDE
    if(ProjectileCount >= 3)
    {
        ProjectileCount = 0;
    }
    // End:0x137
    if((ThrowNInARow - 1) > 0)
    {
        ThrowNInARow--;
        DesiredRotation.Yaw = Rotator((playerHero.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000)).Yaw;
        Sleep(0.3000000);
        goto 'Begin';
    }
    FinishAnim();
    DesiredRotation.Yaw = Rotator(playerHero.Location - Location).Yaw;
    GotoState('PatrolForHero');
    stop;                
}

state stateHit2
{
    function bool RespondToDamage()
    {
        return false;
        return;
    }

    function EndState()
    {
        DestroyControllers();
        return;
    }

    function OnEvent(name EventName)
    {
        // End:0x16
        if(EventName == 'ActionDone')
        {
            GotoState('stateHit3');
        }
        return;
    }
Begin:

    DoFlyTo(vPosSave, 4, 0.5000000);
    stop;    
}

state stateHit3
{
    function bool FlyBackToVPosSave()
    {
        return true;
        return;
    }

    function bool RespondToDamage()
    {
        return false;
        return;
    }

    function BeginState()
    {
        TempRotator = Rotation;
        TempRotator.Pitch = 0;
        TempTime = Level.TimeSeconds;
        vPosSave = Location;
        return;
    }

    function Tick(float dtime)
    {
        local float theta, Radius;
        local Vector V;
        local Rotator R;

        Radius = 100.0000000;
        theta = (Level.TimeSeconds - TempTime) * 4.5000000;
        V.X = (-Cos(theta) + 0.5000000) * Radius;
        V.Z = Sin(theta) * Radius;
        SetLocation(vPosSave + (V >> TempRotator));
        R = TempRotator;
        R.Pitch = bool((-theta * 32768.0000000) / 3.1415930);
        SetRotation(R);
        // End:0x150
        if(theta >= (2.0000000 * 3.1415930))
        {
            SetRotation(TempRotator);
            MoveSpeed = GroundSpeed + (((GroundSpeedEnd - GroundSpeed) * byte(iNumHits)) / byte(iNumHitsToBeat));
            // End:0x120
            if(bool(playerHero.Difficulty) == bool(1))
            {
                MoveSpeed *= 1.3000000;                
            }
            else
            {
                // End:0x143
                if(bool(playerHero.Difficulty) == bool(2))
                {
                    MoveSpeed *= 1.8000000;
                }
            }
            PlayRunAnim();
            GotoState('PatrolForHero');
        }
        return;
    }
Begin:

    PlayHitSfx();
    stop;    
}

defaultproperties
{
    StartAnim="Idle"
    iNumHitsToBeat=5
    EnemyHealthBar=3
    AirSpeed=150.0000000
    MenuName="Peeves"
    Physics=5
    DrawScale=1.0000000
    AmbientGlow=65
    CollisionRadius=40.0000000
    CollisionHeight=40.0000000
    bCollideWorld=false
    bBlockActors=false
    bBlockPlayers=false
    RotationRate=(Pitch=80000,Yaw=80000,Roll=80000)
}