class HPawn extends Pawn
    config;

const NUM_ATTACHED_PARTICLE_FX = 2;
const NUM_THROW_DAMAGE_SOUNDS = 3;
const EaseFromX = 0.2928932188;
const EaseFromY = 0.171573;
const EaseFromM = 1.171573;
const EaseFromB = -0.171573;

enum enumPatrolType
{
    PATROLTYPE_PATROL_POINTS,       // 0
    PATROLTYPE_PATH_SEARCH,         // 1
    PATROLTYPE_SPLINE_FOLLOW        // 2
};

struct Animations
{
    var() name Opening;
    var() name Closing;
    var() name Start;
    var() name End;
};

struct Sounds
{
    var() Sound Opening;
    var() Sound Closing;
    var() Sound Spawning;
};

struct MaxMin
{
    var() int Max;
    var() int Min;
};

var Hero playerHero;
var bool bClickableClicked;
var bool bClickableActive;
var ClickablePageDirector ClickablePageDir;
var(Clickable) bool bClickableHPawn;
var(Clickable) bool BClickableAlways;
var(Clickable) Class<Actor> GoodieToSpawn;
var(Clickable) name ClickableEvent[16];
var(Clickable) int ClickableOnPage[16];
var(Clickable) Animations Anims;
var(Clickable) Sounds Snds;
var(Clickable) MaxMin Limits;
var(Clickable) name StartBone;
var(Clickable) Vector StartPos;
var(Clickable) Vector StartVel;
var(Clickable) Class<ParticleFX> OpenParticles;
var(Clickable) Class<ParticleFX> BaseParticles;
var(Clickable) float BaseDelay;
var(Clickable) float GoodieDelay;
var(Clickable) bool bDestroable;
var Vector BaseParticlePos;
var ParticleFX BaseParticle;
var ParticleFX OpenParticle;
var int RandomNums;
var int CurrentNum;
var int CurrentNum1;
var int Lives;
var name SavedStateName;
var BaseCam Camera;
var() bool bDespawnable;
var bool bDespawned;
var float fCurrTime;
var Class<Decal> ShadowClass;
var() float ShadowScale;
var(SpellEffects) bool bCanLevitate;
var(SpellEffects) float levHeight;
var bool bIsLevitating;
var float levDestZ;
var(SpellEffects) bool bCanTransform;
var(SpellEffects) Class<Actor> transformInto;
var bool hasTransformed;
var(SpellEffects) Class<Actor> classRepairInto;
var(SpellEffects) Class<ParticleFX> classRepairParticalFX;
var(SpellEffects) bool bSpellCausesTrigger;
var bool bDoesntDestroySpell;
var bool bStopLevitating;
var bool lockSpell;
var(Display) Class<ParticleFX> attachedParticleClass[2];
var(Display) Vector attachedParticleOffset[2];
var ParticleFX attachedParticleFX[2];
var bool bThrownObjectDamage;
var() bool bPlayRunAnim;
var(patrol) HPawn.enumPatrolType ePatrolType;
var NavigationPoint navP;
var NavigationPoint tempNavP;
var NavigationPoint LastNavP;
var NavigationPoint NextPathPoint;
var NavigationPoint SavedFirstNavP;
var NavigationPoint destP;
var(patrol) name FirstObjectName;
var(patrol) name DestinationObjectName;
var(patrol) bool bLoopPath;
var(patrol) bool bIgnoreStationRotations;
var(patrol) float fPatrolAnimRate;
var(PatrolPoints) name firstPatrolPointObjectName;
var(PatrolPoints) bool bGoToClosestPatrolPoint;
var(PatrolPoints) bool bUseFraySplines;
var bool bUseFrayMoveTo;
var name PatrolPointLinkTag;
var bool bSnapToPatrolPoint;
var bool bMoveRequest;
var Vector vMoveRequest;
var Vector vLastLocation;
var float LastLevelTime;
var float fTimeOnPath;
var bool bGoBackToLastNavPoint;
var PatrolPoint LastPatrolPoint;
var Actor LeadingActor;
var(LeadActor) name LeadAnim;
var bool bLeadActorDone;
var string LeadSpeechBumpSet;
var FlyToController _FlyToController;
var Pawn.enumMoveType eFlyMoveType;
var Vector vFlyToStart;
var Vector vFlyToDest;
var Vector vFlyToDestOffset;
var float fFlyToTime;
var float fFlyToTimeSpan;
var float fEaseBetweenLinearness;
var bool bFlyToFixedToDestActor;
var Actor aFlyToActor;
var bool bFlyToStayLockedToActor;
var(HPawnThrow) bool bObjectCanBePickedUp;
var(HPawnThrow) float fThrowVelocity;
var(HPawnThrow) name ObjectPickupState;
var(HPawnThrow) bool bAccurateThrowing;
var(HPawnThrow) bool bDoDamageOnThrowImpact;
var(HPawnThrow) int iRepeatDamage;
var() int iDamage;
var(HPawnThrow) Sound ThrowDamageSound[3];
var() bool bCantStandOnMe;
var() bool bIgnoreZonePainDamage;
var Actor ActorToLinkToWeapBone;
var() Sound BeanSoundA;
var() Sound BeanSoundB;
var() Sound BeanSoundC;
var() bool bSwipable;
var() bool bInterestActor;

function PreBeginPlay()
{
    super.PreBeginPlay();
    playerHero = Hero(Level.PlayerHeroActor);
    // End:0x3D
    if(playerHero == none)
    {
        LogInternal("No Hero in Map!");
    }
    DesiredRotation.Yaw = Rotation.Yaw;
    // End:0x96
    if(ShadowClass != none)
    {
        Shadow = __NFUN_278__(ShadowClass, self);
        // End:0x96
        if(ActorShadow(Shadow) != none)
        {
            ActorShadow(Shadow).ShadowSizeFactor *= ShadowScale;
        }
    }
    CreateAttachedParticleFX();
    return;
}

function PostBeginPlay()
{
    super.PostBeginPlay();
    // End:0x1E
    if(CutName == "")
    {
        CutName = string(Name);
    }
    // End:0x32
    foreach AllActors(Class'HGame.BaseCam', Camera)
    {
        // End:0x32
        break;        
    }    
    // End:0x52
    if(playerHero != none)
    {
        ClickablePageDir = playerHero.ClickablePageDir;
    }
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    // End:0x1F
    if((DamageType == 'ZonePain') && !bIgnoreZonePainDamage)
    {
        Destroy();
    }
    return;
}

function bool IsDead()
{
    return false;
    return;
}

function bool PawnCantStandOnMe()
{
    return bCantStandOnMe;
    return;
}

event OnResolveGameState()
{
    // End:0x19
    if(!bInCurrentGameState)
    {
        bHidden = true;
        SetCollision(false, false, false);
    }
    return;
}

function ColObjTouch(Actor Other, GenericColObj ColObj)
{
    return;
}

function bool ShouldPlayIdleOnRelease()
{
    return true;
    return;
}

event Destroyed()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x43 [Loop If]
    if(I < 2)
    {
        // End:0x39
        if(attachedParticleFX[I] != none)
        {
            attachedParticleFX[I].Shutdown();
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    // End:0x5A
    if(_FlyToController != none)
    {
        _FlyToController.Destroy();
    }
    super.Destroyed();
    return;
}

function CreateAttachedParticleFX()
{
    local int I;

    I = 0;
    J0x07:

    // End:0xF2 [Loop If]
    if(I < 2)
    {
        // End:0xE8
        if(attachedParticleClass[I] != none)
        {
            attachedParticleFX[I] = ParticleFX(FancySpawn(attachedParticleClass[I], self,, Location + attachedParticleOffset[I]));
            attachedParticleFX[I].SetRotation(attachedParticleClass[I].default.Rotation);
            attachedParticleFX[I].SetPhysics(11);
            // End:0xE8
            if(attachedParticleOffset[I] != vect(0.0000000, 0.0000000, 0.0000000))
            {
                attachedParticleFX[I].bTrailerPrePivot = true;
                attachedParticleFX[I].PrePivot = attachedParticleOffset[I];
            }
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function killAttachedParticleFX(float Time)
{
    local int I;

    I = 0;
    J0x07:

    // End:0xAA [Loop If]
    if(I < 2)
    {
        // End:0xA0
        if(attachedParticleFX[I] != none)
        {
            attachedParticleFX[I].ParticlesPerSec.Base = 0.0000000;
            attachedParticleFX[I].Lifetime.Base = 0.0000000;
            // End:0x86
            if(Time == 0.0000000)
            {
                attachedParticleFX[I].Destroy();
                // [Explicit Continue]
                goto J0xA0;
            }
            attachedParticleFX[I].LifeSpan = Time;
        }
        J0xA0:

        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function ThrownLanded(Vector HitNormal)
{
    return;
}

function PlayThrownDamageSound()
{
    __NFUN_264__(ThrowDamageSound[Rand(3)], 0,,,, __NFUN_1033__(0.8000000, 1.2000000));
    return;
}

function PawnHearHeroNoise()
{
    return;
}

function Tick(float dtime)
{
    super(Actor).Tick(dtime);
    // End:0x93
    if((((((bClickableHPawn && bClickableClicked) && Lives > 0) && !playerHero.bIsCaptured) && GetStateName() != 'stateClicked') && !__NFUN_303__('ChestBronze')) && !__NFUN_303__('GenericSpawner'))
    {
        // End:0x83
        if(TriggerClickableEvent())
        {
            bClickableClicked = false;            
        }
        else
        {
            SavedStateName = GetStateName();
            GotoState('stateClicked');
        }
    }
    fCurrTime += dtime;
    // End:0xB0
    if(fCurrTime < 1.0000000)
    {
        return;
    }
    fCurrTime = 0.0000000;
    // End:0xEB
    if(bDespawnable && bDespawned)
    {
        // End:0xEB
        if(!Camera.CameraCanSeeYou(Location))
        {
            Destroy();
        }
    }
    return;
}

function AttachActorToWeaponBone(Actor A)
{
    ActorToLinkToWeapBone = A;
    A.SetPhysics(0);
    return;
}

function UnAttachActorFromWeaponBone()
{
    ActorToLinkToWeapBone = none;
    return;
}

function DestroyControllers()
{
    // End:0x1A
    if(_FlyToController != none)
    {
        _FlyToController.DisableController();
    }
    super.DestroyControllers();
    return;
}

function GlobalCutBypass()
{
    super.GlobalCutBypass();
    // End:0x4F
    if((_FlyToController != none) && _FlyToController.bEnabled)
    {
        SetLocation2(_FlyToController.GetVDest());
        DoCutCueNotify();
        _FlyToController.DisableController();
    }
    return;
}

function bool FollowPatrolPoints(name StartPointName, optional name EndPointName, optional bool bSnapToStartLoc, optional float Speed)
{
    local PatrolPoint dp;

    // End:0x2C
    foreach AllActors(Class'Engine.PatrolPoint', dp)
    {
        // End:0x2B
        if(dp.Name == StartPointName)
        {
            // End:0x2C
            break;
        }        
    }    
    // End:0x6B
    if(dp == none)
    {
        LogInternal("FollowPatrolPoints: Couldn't find start point");
        return false;
    }
    // End:0x85
    if(bSnapToStartLoc)
    {
        SetLocation(dp.Location);
    }
    // End:0x9F
    if(Speed != byte(0))
    {
        GroundSpeed = Speed;        
    }
    else
    {
        // End:0xCD
        if(Characters(self) != none)
        {
            // End:0xC2
            if(bPlayRunAnim)
            {
                GroundSpeed = GroundRunSpeed;                
            }
            else
            {
                GroundSpeed = GroundWalkSpeed;
            }
        }
    }
    firstPatrolPointObjectName = StartPointName;
    DestinationObjectName = EndPointName;
    ePatrolType = 0;
    bGoBackToLastNavPoint = false;
    navP = none;
    tempNavP = none;
    LastNavP = none;
    GotoState('patrol');
    return true;
    return;
}

function bool NavigateToPathNode(name StartPointName, name EndPointName, optional bool bSnapToStartLoc, optional float Speed)
{
    local NavigationPoint sp, dp;

    // End:0x2C
    foreach AllActors(Class'Engine.NavigationPoint', dp)
    {
        // End:0x2B
        if(dp.Name == EndPointName)
        {
            // End:0x2C
            break;
        }        
    }    
    // End:0x78
    if(dp == none)
    {
        LogInternal("NavigateToPathNode: Couldn't find end point named:" $ string(EndPointName));
        return false;
    }
    // End:0xB4
    if(StartPointName != 'None')
    {
        // End:0xB3
        foreach AllActors(Class'Engine.NavigationPoint', sp)
        {
            // End:0xB2
            if(sp.Name == StartPointName)
            {
                // End:0xB3
                break;
            }            
        }        
    }
    // End:0xD9
    if(sp == none)
    {
        sp = FindClosestNavigationPoint(dp.Tag);
    }
    // End:0xF3
    if(bSnapToStartLoc)
    {
        SetLocation(dp.Location);
    }
    // End:0x10D
    if(Speed != byte(0))
    {
        GroundSpeed = Speed;        
    }
    else
    {
        // End:0x13B
        if(Characters(self) != none)
        {
            // End:0x130
            if(bPlayRunAnim)
            {
                GroundSpeed = GroundRunSpeed;                
            }
            else
            {
                GroundSpeed = GroundWalkSpeed;
            }
        }
    }
    FirstObjectName = sp.Name;
    DestinationObjectName = EndPointName;
    ePatrolType = 1;
    navP = none;
    tempNavP = none;
    LastNavP = none;
    GotoState('patrol');
    return true;
    return;
}

function RestartPatrol()
{
    SetLocation2(SavedFirstNavP.Location);
    bPlayRunAnim = false;
    FollowPatrolPoints(SavedFirstNavP.Name, 'None', true);
    cm(("******* " $ string(Name)) $ " RestartPatrol");
    return;
}

function bool MoveTo_FraySpline()
{
    local float dtime, D, speed2, fScale, t, NewTimeOnPath;

    local Vector V, v1, v2, vMove;
    local PatrolPoint p;

    // End:0x20
    if(LastLevelTime == byte(0))
    {
        LastLevelTime = Level.TimeSeconds;
    }
    dtime = Level.TimeSeconds - LastLevelTime;
    LastLevelTime = Level.TimeSeconds;
    dtime = FMin(dtime, 0.1000000);
    D = GroundSpeed * dtime;
    t = D / PatrolPoint(navP).GetTanLenIn();
    NewTimeOnPath = fTimeOnPath + t;
    // End:0xBD
    if(NewTimeOnPath > byte(1))
    {
        NewTimeOnPath = 1.0000000;
    }
    p = PatrolPoint(navP).PrevPatrolPoint;
    // End:0x14B
    if(p == none)
    {
        vMove = (navP.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000);
        // End:0x148
        if(vMove != vect(0.0000000, 0.0000000, 0.0000000))
        {
            // End:0x148
            if(D < VSize(vMove))
            {
                vMove = Normal(vMove) * D;
            }
        }        
    }
    else
    {
        v2 = navP.Location + ((PatrolPoint(navP).vFraySplineTangent * -PatrolPoint(navP).GetTanLenIn()) * (byte(1) - NewTimeOnPath));
        v1 = p.Location + ((p.vFraySplineTangent * p.GetTanLenOut()) * NewTimeOnPath);
        V = v1 + ((v2 - v1) * (EaseBetween(NewTimeOnPath)));
        vMove = V - Location;
        vMove.Z = 0.0000000;
        speed2 = VSize(vMove) / dtime;
        // End:0x25F
        if(speed2 > (GroundSpeed * 1.5000000))
        {
            vMove *= ((GroundSpeed * 1.5000000) / speed2);
        }
    }
    v1 = Location - vLastLocation;
    // End:0x2B1
    if((v1.X != byte(0)) || v1.Y != byte(0))
    {
        DesiredRotation = Rotator(v1 * vect(1.0000000, 1.0000000, 0.0000000));
    }
    fTimeOnPath = NewTimeOnPath;
    bMoveRequest = true;
    vMoveRequest = vMove;
    // End:0x30C
    if(VSize2D(Location - navP.Location) < byte(1))
    {
        fTimeOnPath = 0.0000000;
        LastLevelTime = 0.0000000;
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function bool MoveTo_Fray()
{
    local float dtime, D, speed2, fScale, t;

    local Vector V, v1, v2, vMove;
    local PatrolPoint p;

    // End:0x20
    if(LastLevelTime == byte(0))
    {
        LastLevelTime = Level.TimeSeconds;
    }
    dtime = Level.TimeSeconds - LastLevelTime;
    LastLevelTime = Level.TimeSeconds;
    dtime = FMin(dtime, 0.1000000);
    D = GroundSpeed * dtime;
    vMove = Normal((navP.Location - Location) * vect(1.0000000, 1.0000000, 0.0000000)) * D;
    V = vLastLocation;
    v1 = Location - vLastLocation;
    // End:0x104
    if((v1.X != byte(0)) || v1.Y != byte(0))
    {
        DesiredRotation = Rotator(v1 * vect(1.0000000, 1.0000000, 0.0000000));
    }
    bMoveRequest = true;
    vMoveRequest = vMove;
    v1 = navP.Location - V;
    v2 = navP.Location - Location;
    v1.Z = 0.0000000;
    v2.Z = 0.0000000;
    t = v1 Dot v2;
    // End:0x19B
    if(t <= byte(0))
    {
        LastLevelTime = 0.0000000;
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function patrolPlayRunAnim()
{
    __NFUN_260__(RunAnimName, fPatrolAnimRate, 0.7500000);
    return;
}

function patrolPlayWalkAnim()
{
    __NFUN_260__(WalkAnimName, fPatrolAnimRate, 0.7500000);
    return;
}

function PatrolPoint FindClosestPatrolPoint(Actor ExclusionActor1, Actor ExclusionActor2)
{
    local PatrolPoint tempPatrolPoint;
    local float fDist, fClosestDist;
    local PatrolPoint ClosestActor;

    fClosestDist = 100000.0000000;
    // End:0xAD
    foreach AllActors(Class'Engine.PatrolPoint', tempPatrolPoint)
    {
        // End:0x48
        if((PatrolPointLinkTag != 'None') && PatrolPointLinkTag != tempPatrolPoint.PatrolPointLinkTag)
        {
            continue;            
        }
        fDist = VSize(Location - tempPatrolPoint.Location);
        // End:0xAC
        if(((tempPatrolPoint != ExclusionActor1) && tempPatrolPoint != ExclusionActor2) && fDist < fClosestDist)
        {
            fClosestDist = fDist;
            ClosestActor = tempPatrolPoint;
        }        
    }    
    return ClosestActor;
    return;
}

function NavigationPoint FindClosestNavigationPoint(name PathTag)
{
    local NavigationPoint tempPatrolPoint;
    local float fDist, fClosestDist;
    local NavigationPoint ClosestActor;

    fClosestDist = 100000.0000000;
    // End:0x63
    foreach AllActors(Class'Engine.NavigationPoint', tempPatrolPoint, PathTag)
    {
        fDist = VSize(Location - tempPatrolPoint.Location);
        // End:0x62
        if(fDist < fClosestDist)
        {
            fClosestDist = fDist;
            ClosestActor = tempPatrolPoint;
        }        
    }    
    return ClosestActor;
    return;
}

function PawnAtStation()
{
    return;
}

function PawnAtDestination()
{
    OnEvent('ActionDone');
    return;
}

function _PawnAtPatrolPoint(PatrolPoint pp)
{
    // End:0x2C
    if(pp.ActionKeyword != 'None')
    {
        OnEvent(pp.ActionKeyword);
    }
    PawnAtPatrolPoint(pp);
    // End:0x65
    if(pp.EventToSend != 'None')
    {
        TriggerEvent(pp.EventToSend, none, self);
    }
    return;
}

function PawnAtPatrolPoint(PatrolPoint pp)
{
    // End:0x23
    if(pp.Name == DestinationObjectName)
    {
        OnEvent('ActionDone');
    }
    return;
}

function _PostPawnAtPatrolPoint(PatrolPoint CurrentP, PatrolPoint NextP)
{
    PostPawnAtPatrolPoint(CurrentP, NextP);
    // End:0x25
    if(CurrentP.bDestroyPawn)
    {
        Destroy();
    }
    // End:0x41
    if(CurrentP.PauseTime > byte(0))
    {
        GotoState('statePatrolPointPause');
    }
    // End:0x66
    if(CurrentP.PatrolSound != none)
    {
        __NFUN_264__(CurrentP.PatrolSound);
    }
    return;
}

function PostPawnAtPatrolPoint(PatrolPoint CurrentP, PatrolPoint NextP)
{
    return;
}

function DoFlyTo(Vector DestLoc, Pawn.enumMoveType MoveType, float TimeSpan)
{
    DoFlyToSetup();
    aFlyToActor = none;
    eFlyMoveType = MoveType;
    vFlyToStart = Location;
    vFlyToDest = DestLoc;
    fFlyToTimeSpan = TimeSpan;
    fFlyToTime = 0.0000000;
    return;
}

function DoFlyTo_Actor(Actor A, Vector vOffset, Pawn.enumMoveType MoveType, float TimeSpan, bool bFixedToChar, bool bStayLockedToActor)
{
    DoFlyToSetup();
    aFlyToActor = A;
    bFlyToFixedToDestActor = bFixedToChar;
    bFlyToStayLockedToActor = bStayLockedToActor;
    eFlyMoveType = MoveType;
    vFlyToStart = Location;
    vFlyToDest = A.Location;
    vFlyToDestOffset = vOffset;
    fFlyToTimeSpan = TimeSpan;
    fFlyToTime = 0.0000000;
    _FlyToController.TickParent = A;
    return;
}

function DoFlyToSetup()
{
    // End:0x2F
    if(_FlyToController == none)
    {
        _FlyToController = FlyToController(FancySpawn(Class'HGame.FlyToController', self));
        _FlyToController.SetOwner(self);
    }
    TickParent = _FlyToController;
    _FlyToController.EnableController();
    playerHero.ClientMessage((("DoFlyTo:" $ string(CutNotifyActor)) $ " ") $ sCutNotifyCue);
    // End:0xEE
    if(_FlyToController == none)
    {
        LogInternal("************* _FlyToController wasnt' made");
        playerHero.ClientMessage("*****FLYTO ERROR: _FlyToController wasnt' made");
    }
    return;
}

function OnFlyToDone()
{
    playerHero.ClientMessage((((("Flew to:" $ string(vFlyToDest)) $ "  Location:") $ string(Location)) $ " cue:") $ sCutNotifyCue);
    OnEvent('ActionDone');
    DoCutCueNotify();
    return;
}

function LeadActor(Actor Other, name StartPatrolPoint, name EndPatrolPoint, name Anim, string in_LeadSpeechBumpSet)
{
    FollowPatrolPoints(StartPatrolPoint, EndPatrolPoint);
    LeadingActor = Other;
    // End:0x35
    if(Anim != 'None')
    {
        LeadAnim = Anim;
    }
    LeadSpeechBumpSet = in_LeadSpeechBumpSet;
    bLeadActorDone = false;
    GotoState('stateLeadingActor');
    return;
}

function bool LeadActor_ShouldMoveToNextPatrolPoint(Actor Other)
{
    local PatrolPoint pp;

    // End:0x24
    if(VSize(Other.Location - Location) < byte(300))
    {
        return true;
    }
    pp = PatrolPoint(navP);
    J0x34:

    // End:0x42 [Loop If]
    if(pp == none)
    {
        goto J0x99;
    }
    // End:0x6F
    if(VSize(Other.Location - pp.Location) < byte(300))
    {
        return true;
    }
    pp = pp.NextPatrolPoint;
    // End:0x95
    if(pp == navP)
    {        
    }
    else
    {
        // End:0x34
        if(!(false))
            goto J0x34;
    }
    J0x99:

    return false;
    return;
}

function HitByThrownObject(int Damage, HPawn InstigatedBy, Vector HitLocation, Vector Momentum, name ObjectType)
{
    playerHero.ClientMessage((string(Name) $ " In HitByThrownObject from: ") $ string(InstigatedBy));
    // End:0xAC
    if(InstigatedBy.bThrownObjectDamage == true)
    {
        playerHero.ClientMessage(" This actor has been damaged by a thrown object ");
        CallHandleSpellBySpellType(InstigatedBy.eVulnerableToSpell, HitLocation);
    }
    return;
}

function CallHandleSpellBySpellType(Actor.ESpellType SType, Vector HitLocation)
{
    switch(SType)
    {
        // End:0x1B
        case 23:
            HandleSpellRictusempra(none, HitLocation);
            // End:0x1DA
            break;
        // End:0x2F
        case 1:
            HandleSpellAlohomora(none, HitLocation);
            // End:0x1DA
            break;
        // End:0x43
        case 20:
            HandleSpellDiffindo(none, HitLocation);
            // End:0x1DA
            break;
        // End:0x57
        case 24:
            HandleSpellEcto(none, HitLocation);
            // End:0x1DA
            break;
        // End:0x6B
        case 13:
            HandleSpellFlipendo(none, HitLocation);
            // End:0x1DA
            break;
        // End:0x7F
        case 4:
            HandleSpellLumos(none, HitLocation);
            // End:0x1DA
            break;
        // End:0x93
        case 23:
            HandleSpellRictusempra(none, HitLocation);
            // End:0x1DA
            break;
        // End:0xA7
        case 21:
            HandleSpellSkurge(none, HitLocation);
            // End:0x1DA
            break;
        // End:0xBB
        case 22:
            HandleSpellSpongify(none, HitLocation);
            // End:0x1DA
            break;
        // End:0xCF
        case 15:
            HandleSpellAvifores(none, HitLocation);
            // End:0x1DA
            break;
        // End:0xE3
        case 16:
            HandleSpellLapifors(none, HitLocation);
            // End:0x1DA
            break;
        // End:0x14A
        case 0:
            LogInternal("HPawn is vulnerable to SPELL_None. Change eVulnerableToSpell or overwrite HitByThrownObject");
            // End:0x1DA
            break;
        // End:0xFFFF
        default:
            LogInternal("HPawn is not vulnerable to a known spell. Update HPawn's HitByThrownObject OR overwrite HitByThrownObject OR change eVulnerableToSpell");
            // End:0x1DA
            break;
            break;
    }
    return;
}

function baseSpell SpawnSpell(Class<baseSpell> spellClass, optional Actor aTarget)
{
    local baseSpell spell;

    playerHero.ClientMessage((("SpawnSpell called with spellClass:" $ string(spellClass)) $ " and Target:") $ string(aTarget));
    // End:0xB5
    if(((spellClass == none) && aTarget != none) && bool(aTarget.eVulnerableToSpell) != bool(0))
    {
        spellClass = baseWand(playerHero.Weapon).GetClassFromSpellType(aTarget.eVulnerableToSpell);
    }
    spell = __NFUN_278__(spellClass);
    spell.InitSpell(self, aTarget);
    // End:0x1AD
    if(aTarget.__NFUN_303__('Hero') || aTarget == playerHero)
    {
        // End:0x156
        if(bool(playerHero.Difficulty) == 1)
        {
            spell.Speed *= byte(2);
            spell.Velocity = int(spell.Rotation) * spell.Speed;            
        }
        else
        {
            // End:0x1AD
            if(bool(playerHero.Difficulty) == 2)
            {
                spell.Speed *= byte(3);
                spell.Velocity = int(spell.Rotation) * spell.Speed;
            }
        }
    }
    return spell;
    return;
}

function baseSpell SpawnSpellEx(Class<baseSpell> spellClass, Vector Loc, Rotator Rot, optional Actor aTarget)
{
    local baseSpell spell;

    spell = __NFUN_278__(spellClass,,, Loc, Rot);
    spell.InitSpell(self, aTarget);
    return spell;
    return;
}

function OnSpellHit(optional baseSpell spell, optional Vector vHitLocation)
{
    // End:0x47
    if(bSpellCausesTrigger)
    {
        playerHero.ClientMessage("OnSpellHit: SentTrigger:" $ string(Event));
        TriggerEvent(Event, self, self);
    }
    return;
}

function bool HandleSpellAlohomora(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellAvifores(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellLapifors(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellDiffindo(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellEcto(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellFlipendo(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellLumos(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellRictusempra(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellSkurge(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellSpongify(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellDuelRictusempra(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellDuelMimblewimble(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function bool HandleSpellDuelExpelliarmus(optional baseSpell spell, optional Vector vHitLocation)
{
    return false;
    return;
}

function HandleSpellIncantationSound(Actor.ESpellType SpellType)
{
    local string SpellIncantation;
    local Sound SpellSound;

    switch(SpellType)
    {
        // End:0x16
        case 26:
            SpellSound = none;
            // End:0x37
            break;
        // End:0x25
        case 27:
            SpellSound = none;
            // End:0x37
            break;
        // End:0x34
        case 28:
            SpellSound = none;
            // End:0x37
            break;
        // End:0xFFFF
        default:
            break;
    }
    // End:0x6D
    if(SpellIncantation != "")
    {
        __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ SpellIncantation, Class'Engine.Sound')), 5,, true);
    }
    // End:0x84
    if(SpellSound != none)
    {
        __NFUN_264__(SpellSound, 0,, true);
    }
    return;
}

function OnEvent(name EventName)
{
    // End:0x0F
    if(EventName == 'ActionDone')
    {
    }
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand;
    local Actor TempActor;
    local string targetName;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x8C
    if(sActualCommand ~= "Capture")
    {
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        // End:0x87
        if(__NFUN_263__(IdleAnimName))
        {
            __NFUN_260__(IdleAnimName, __NFUN_1033__(0.8000000, 1.2000000), 0.7500000);
            AnimFrame = __NFUN_1033__(0.0000000, 0.7000000);
        }
        return true;        
    }
    else
    {
        // End:0xC5
        if(sActualCommand ~= "Release")
        {
            // End:0xBA
            if(ShouldPlayIdleOnRelease())
            {
                __NFUN_260__(IdleAnimName, 1.0000000, 0.7500000);
            }
            DestroyControllers();
            return true;            
        }
        else
        {
            // End:0xEE
            if(sActualCommand ~= "Say")
            {
                return CutCommand_Say(Command, cue, bFastFlag);                
            }
            else
            {
                // End:0x119
                if(sActualCommand ~= "FlyTo")
                {
                    return CutCommand_FlyTo(Command, cue, bFastFlag);                    
                }
                else
                {
                    // End:0x186
                    if((((sActualCommand ~= "FlyToUnLocked") || sActualCommand ~= "FrayUnlocked") || sActualCommand ~= "Funckled") || sActualCommand ~= "Fuct")
                    {
                        _FlyToController.DisableController();                        
                    }
                    else
                    {
                        // End:0x1B4
                        if(sActualCommand ~= "MatchRot")
                        {
                            return CutCommand_MatchRot(Command, cue, bFastFlag);                            
                        }
                        else
                        {
                            // End:0x1E3
                            if(sActualCommand ~= "LeadActor")
                            {
                                return CutCommand_LeadActor(Command, cue, bFastFlag);                                
                            }
                            else
                            {
                                // End:0x221
                                if(sActualCommand ~= "EaseBetweenLinearness")
                                {
                                    fEaseBetweenLinearness = float(ParseDelimitedString(Command, " ", 2, false));
                                    return true;                                    
                                }
                                else
                                {
                                    // End:0x25B
                                    if(sActualCommand ~= "SetOnPatrolPointPath")
                                    {
                                        return CutCommand_SetOnPatrolPointPath(Command, cue, bFastFlag);                                        
                                    }
                                    else
                                    {
                                        // End:0x294
                                        if(sActualCommand ~= "GotoState")
                                        {
                                            // BadToken (0x5A)
                                            GotoState(, ParseDelimitedString(Command, " ", 2, false));
                                            CutCue(cue);
                                            return true;                                            
                                        }
                                        else
                                        {
                                            // End:0x2C9
                                            if(sActualCommand ~= "VisibleInSoftware")
                                            {
                                                bRelevantInSoftwareRenderer = true;
                                                CutCue(cue);
                                                return true;                                                
                                            }
                                            else
                                            {
                                                // End:0x300
                                                if(sActualCommand ~= "InVisibleInSoftware")
                                                {
                                                    bRelevantInSoftwareRenderer = false;
                                                    CutCue(cue);
                                                    return true;                                                    
                                                }
                                                else
                                                {
                                                    // End:0x32C
                                                    if(sActualCommand ~= "FadeTo")
                                                    {
                                                        return CutCommand_FadeTo(Command, cue, bFastFlag);                                                        
                                                    }
                                                    else
                                                    {
                                                        // End:0x358
                                                        if(sActualCommand ~= "CastSpell")
                                                        {
                                                            return CutCommand_CastSpell(Command, cue, bFastFlag);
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
                }
            }
        }
    }
    return super.CutCommand(Command, cue, bFastFlag);
    return;
}

function bool CutCommand_CastSpell(string Command, optional string cue, optional bool bFastFlag)
{
    local baseSpell CastedSpell;
    local string sString, SpellName, SpellTarget;
    local Actor aTarget;
    local bool bFoundTarget;
    local int I;

    I = 1;
    J0x07:

    // End:0xA0 [Loop If]
    if(I < 4)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x5B
        if(Left(sString, 12) ~= "SpellTarget=")
        {
            SpellTarget = Mid(sString, 12);
            // [Explicit Continue]
            goto J0x96;
        }
        // End:0x87
        if(Left(sString, 10) ~= "SpellName=")
        {
            SpellName = Mid(sString, 10);
            // [Explicit Continue]
            goto J0x96;
        }
        // End:0x96
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xA0;
        }
        J0x96:

        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0xA0:

    // End:0xFC
    if(SpellTarget == "")
    {
        CutErrorString = "CastSpell Command is Missing SpellTarget paramater";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    // End:0x14B
    foreach AllActors(Class'Engine.Actor', aTarget)
    {
        // End:0x14A
        if((aTarget.Name == ) || )
        {
            aTarget.CutName == SpellTarget;            
            bFoundTarget = true;
            // End:0x14B
            break;
        }        
    }    
    // End:0x1A5
    if(!bFoundTarget)
    {
        CutErrorString = "Could not find Actor in level with name: " $ SpellTarget;
        CutNotifyActor.CutCue(cue);
        return false;
    }
    CastedSpell = SpawnSpell(baseWand(playerHero.Weapon).GetClassFromSpellName(SpellName), aTarget);
    CastedSpell.SetLocation(Location + Vec(0.0000000, 0.0000000, EyeHeight));
    // End:0x26C
    if(CastedSpell == none)
    {
        CutErrorString = (("Could not Cast spell on target:" $ string(aTarget)) $ " using spellName:") $ SpellName;
        CutNotifyActor.CutCue(cue);
        return false;
    }
    // End:0x29C
    if(baseWand(Weapon) != none)
    {
        CastedSpell.SetLocation(baseWand(Weapon).GetWandEndPoint());
    }
    CutNotifyActor.CutCue(cue);
    return true;
    return;
}

function bool CutCommand_Template(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sString;
    local int I;

    I = 2;
    // End:0x9D
    if(false)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x52
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0x51
            if(A.CutName ~= sString)
            {
                // End:0x52
                break;
            }            
        }        
        // End:0x96
        if(A == none)
        {
            CutErrorString = ("No Actor with CutName '" $ sString) $ "'";
            CutCue(cue);
            return false;
        }
        I++;
    }
    // End:0xB3
    if(bFastFlag)
    {
        CutCue(cue);
        return true;
    }
    I = I;
    J0xBE:

    // End:0xFD [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0xF3
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xFD;
        }
        I++;
        // [Loop Continue]
        goto J0xBE;
    }
    J0xFD:

    sCutNotifyCue = cue;
    return true;
    return;
}

function bool CutCommand_LeadActor(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A, ActorToLead;
    local name StartPatrolPoint, DestPatrolPoint;
    local string sString;
    local int I;
    local name Anim;
    local string Speech;

    I = 2;
    sString = ParseDelimitedString(Command, " ", I, false);
    // End:0x4E
    foreach AllActors(Class'Engine.Actor', ActorToLead)
    {
        // End:0x4D
        if(ActorToLead.CutName ~= sString)
        {
            // End:0x4E
            break;
        }        
    }    
    // End:0x9B
    if(ActorToLead == none)
    {
        CutErrorString = ("No Actor with CutName '" $ sString) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    I++;
    sString = ParseDelimitedString(Command, " ", I, false);
    // End:0xE8
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0xE7
        if(A.CutName ~= sString)
        {
            // End:0xE8
            break;
        }        
    }    
    // End:0x135
    if(A == none)
    {
        CutErrorString = ("No Actor with CutName '" $ sString) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    StartPatrolPoint = A.Name;
    I++;
    sString = ParseDelimitedString(Command, " ", I, false);
    // End:0x196
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x195
        if(A.CutName ~= sString)
        {
            // End:0x196
            break;
        }        
    }    
    // End:0x1E3
    if(A == none)
    {
        CutErrorString = ("No Actor with CutName '" $ sString) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    DestPatrolPoint = A.Name;
    I++;
    I = I;
    J0x209:

    // End:0x29A [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x241
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x29A;
            // [Explicit Continue]
            goto J0x290;
        }
        // End:0x269
        if(Left(sString, 5) ~= "anim=")
        {
            // BadToken (0x5A)
            Anim = ;
            Mid(sString, 5);
            // [Explicit Continue]
            goto J0x290;
        }
        // End:0x290
        if(Left(sString, 8) ~= "BumpSet=")
        {
            Speech = Mid(sString, 8);
        }
        J0x290:

        I++;
        // [Loop Continue]
        goto J0x209;
    }
    J0x29A:

    LeadActor(ActorToLead, StartPatrolPoint, DestPatrolPoint, Anim, Speech);
    sCutNotifyCue = cue;
    return true;
    return;
}

function bool CutCommand_FadeTo(string Command, optional string cue, optional bool bFastFlag)
{
    local FadeActorController FAControl;
    local string sString;
    local float fTime, fOpacity;
    local int I;

    fTime = 1.0000000;
    fOpacity = 0.5000000;
    I = 1;
    J0x1D:

    // End:0xAF [Loop If]
    if(I < 4)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x6E
        if(Left(sString, 8) ~= "Opacity=")
        {
            fOpacity = float(Mid(sString, 8));
            // [Explicit Continue]
            goto J0xA5;
        }
        // End:0x96
        if(Left(sString, 5) ~= "Time=")
        {
            fTime = float(Mid(sString, 5));
            // [Explicit Continue]
            goto J0xA5;
        }
        // End:0xA5
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xAF;
        }
        J0xA5:

        I++;
        // [Loop Continue]
        goto J0x1D;
    }
    J0xAF:

    // End:0xC3
    if(bFastFlag)
    {
        fTime = 0.0000000;
    }
    FAControl = __NFUN_278__(Class'HGame.FadeActorController');
    FAControl.Init(self, fOpacity, fTime, cue);
    return true;
    return;
}

function bool CutCommand_MatchRot(string Command, optional string cue, optional bool bFastFlag)
{
    local Actor A;
    local string sString;
    local int I;
    local Rotator R;

    I = 2;
    sString = ParseDelimitedString(Command, " ", 2, false);
    // End:0x4B
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x4A
        if(A.CutName ~= sString)
        {
            // End:0x4B
            break;
        }        
    }    
    // End:0x9B
    if(A == none)
    {
        CutErrorString = ("No Actor with ObjectName '" $ sString) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    I++;
    I = I;
    J0xAD:

    // End:0xEC [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0xE2
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xEC;
        }
        I++;
        // [Loop Continue]
        goto J0xAD;
    }
    J0xEC:

    // End:0x11D
    if(A.__NFUN_303__('InterpolationPoint'))
    {
        R = Rotator(InterpolationPoint(A).StartControlPoint);        
    }
    else
    {
        R = A.Rotation;
    }
    DesiredRotation = R;
    // End:0x14F
    if(bool(Physics) == bool(0))
    {
        SetPhysics(5);
    }
    bRotateToDesired = true;
    bFixedRotationDir = false;
    // End:0x170
    if(bFastFlag)
    {
        SetRotation(R);
    }
    CutNotifyActor.CutCue(cue);
    return true;
    return;
}

function bool CutCommand_FlyTo(string Command, optional string cue, optional bool bFastFlag)
{
    local string sCutName;
    local Actor A;
    local string sString;
    local float f;
    local Pawn.enumMoveType MoveType;
    local bool bFixedToChar;
    local int I;
    local Vector V, v2;
    local bool bTimeSupplied, bCalcTimeFromSpeed;
    local float Speed, t;
    local bool bStayLockedToActor, bRelativeJustForInit;

    bFixedToChar = true;
    bRelativeJustForInit = true;
    MoveType = 4;
    sCutName = ParseDelimitedString(Command, " ", 2, false);
    DestroyControllers();
    // End:0x61
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x60
        if(A.CutName ~= sCutName)
        {
            // End:0x61
            break;
        }        
    }    
    // End:0xB5
    if(A == none)
    {
        CutErrorString = ("FlyTo: No Actor with CutName '" $ sCutName) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    // End:0xE5
    if(bFastFlag)
    {
        SetLocation(A.Location);
        CutNotifyActor.CutCue(cue);
        return true;
    }
    I = 3;
    J0xED:

    // End:0x3B0 [Loop If]
    if(I < 15)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x122
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x3B0;
        }
        // End:0x13D
        if(sString ~= "Snap")
        {
            MoveType = 1;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x169
        if((sString ~= "Linear") || sString ~= "l")
        {
            MoveType = 0;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x198
        if((sString ~= "EaseFrom") || sString ~= "ef")
        {
            MoveType = 2;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x1C5
        if((sString ~= "EaseTo") || sString ~= "et")
        {
            MoveType = 3;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x1E7
        if(sString ~= "EaseBetween")
        {
            MoveType = 4;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x217
        if((sString ~= "Relative") || sString ~= "Rel")
        {
            bFixedToChar = false;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x233
        if(sString ~= "Fixed")
        {
            bRelativeJustForInit = false;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x25D
        if(Left(sString, 2) ~= "x=")
        {
            V.X = float(Mid(sString, 2));
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x287
        if(Left(sString, 2) ~= "y=")
        {
            V.Y = float(Mid(sString, 2));
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x2B1
        if(Left(sString, 2) ~= "z=")
        {
            V.Z = float(Mid(sString, 2));
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x2E1
        if(Left(sString, 5) ~= "time=")
        {
            t = float(Mid(sString, 5));
            bTimeSupplied = true;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x31A
        if(Left(sString, 6) ~= "speed=")
        {
            Speed = float(Mid(sString, 6));
            bCalcTimeFromSpeed = true;
            bTimeSupplied = true;
            // [Explicit Continue]
            goto J0x3A6;
        }
        // End:0x34B
        if((sString ~= "StayLocked") || sString ~= "sl")
        {
            bStayLockedToActor = true;
            // [Explicit Continue]
            goto J0x3A6;
        }
        playerHero.ClientMessage(((("***** ERROR:" $ string(self)) $ ":FlyTo option '") $ sString) $ "' not recognised.  Ignoring.");
        J0x3A6:

        I++;
        // [Loop Continue]
        goto J0xED;
    }
    J0x3B0:

    // End:0x3D1
    if(!bTimeSupplied || t == byte(0))
    {
        MoveType = 1;
    }
    // End:0x40F
    if(bRelativeJustForInit && V != vect(0.0000000, 0.0000000, 0.0000000))
    {
        V = V >> A.Rotation;
    }
    // End:0x4BF
    if(bool(MoveType) == bool(1))
    {
        // End:0x4A4
        if(!SetLocation2(A.Location + V))
        {
            cm(((("********** ERROR:  FlyTo/SNAP wasn't able to move:" $ string(self)) $ " (cutname:") $ CutName) $ ") to destination");
        }
        // End:0x4BC
        if(true)
        {
            CutNotifyActor.CutCue(cue);
        }        
    }
    else
    {
        sCutNotifyCue = cue;
    }
    // End:0x4F7
    if(bCalcTimeFromSpeed)
    {
        t = VSize(A.Location - Location) / Speed;
    }
    DoFlyTo_Actor(A, V, MoveType, t, bFixedToChar, bStayLockedToActor);
    return true;
    return;
}

function bool CutCommand_SetOnPatrolPointPath(string Command, optional string cue, optional bool bFastFlag)
{
    local PatrolPoint A;
    local string sString;
    local int I;

    sString = ParseDelimitedString(Command, " ", 2, false);
    // End:0x43
    foreach AllActors(Class'Engine.PatrolPoint', A)
    {
        // End:0x42
        if(A.CutName ~= sString)
        {
            // End:0x43
            break;
        }        
    }    
    // End:0xAA
    if(A == none)
    {
        CutErrorString = (" SetOnPatrolPointPath: No Actor with ObjectName '" $ sString) $ "'";
        CutNotifyActor.CutCue(cue);
        return false;
    }
    I = 3;
    J0xB2:

    // End:0xF1 [Loop If]
    if(I < 15)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0xE7
        if(sString == "")
        {
            // [Explicit Break]
            goto J0xF1;
        }
        I++;
        // [Loop Continue]
        goto J0xB2;
    }
    J0xF1:

    firstPatrolPointObjectName = A.Name;
    ePatrolType = 0;
    bGoBackToLastNavPoint = false;
    navP = none;
    tempNavP = none;
    LastNavP = none;
    GotoState('patrol');
    return true;
    return;
}

function float PlayDialog(string dlgId, optional Actor.ESoundSlot Slot, optional float Volume, optional bool bNoOverride, optional float Radius, optional float Pitch, optional bool Disable3D, optional bool Loop)
{
    local Sound dlgSound;
    local string dlgString;
    local float sndLen;
    local int I;

    // End:0x16
    if(bool(Slot) == bool(0))
    {
        Slot = 5;
    }
    dlgString = Localize("all", dlgId, "HPdialog");
    dlgSound = Sound(DynamicLoadObject("AllDialog." $ dlgId, Class'Engine.Sound'));
    // End:0xF1
    if(dlgSound != none)
    {
        sndLen = GetSoundDuration(dlgSound);
        // End:0x92
        if(Volume == byte(0))
        {
            Volume = 1000.0000000;
        }
        // End:0xA9
        if(Radius == byte(0))
        {
            Radius = 700.0000000;
        }
        // End:0xC0
        if(Pitch == byte(0))
        {
            Pitch = 1.0000000;
        }
        __NFUN_264__(dlgSound, Slot, Volume, bNoOverride, Radius, Pitch, Disable3D, Loop);        
    }
    else
    {
        sndLen = (byte(Len(dlgString)) * 0.0100000) + 3.0000000;
    }
    return sndLen;
    return;
}

function float PlayDialogLoud(string dlgId, optional Actor.ESoundSlot Slot, optional float Volume, optional bool bNoOverride, optional float Radius, optional float Pitch, optional bool Disable3D, optional bool Loop)
{
    return PlayDialog(dlgId, Slot, 1000000.0000000, bNoOverride, Radius, Pitch, Disable3D, Loop);
    return;
}

function float EaseBetween(float t)
{
    // End:0x15
    if(t <= byte(0))
    {
        return 0.0000000;        
    }
    else
    {
        // End:0x3B
        if(t < 0.5000000)
        {
            return (2.0000000 * t) * t;            
        }
        else
        {
            // End:0x76
            if(t < 1.0000000)
            {
                return 1.0000000 - ((2.0000000 * (1.0000000 - t)) * (1.0000000 - t));                
            }
            else
            {
                return 1.0000000;
            }
        }
    }
    return;
}

function float EaseBetween2(float t, float HowLinear)
{
    local float X, Y, M, B;

    // End:0x19
    if(HowLinear <= byte(2))
    {
        return EaseBetween(t);
    }
    X = (HowLinear - Sqrt((HowLinear * HowLinear) - (byte(2) * HowLinear))) / (byte(2) * HowLinear);
    M = (2.0000000 * HowLinear) * X;
    B = (-HowLinear * X) * X;
    // End:0x95
    if(t <= byte(0))
    {
        return 0.0000000;        
    }
    else
    {
        // End:0xBB
        if(t < X)
        {
            return (HowLinear * t) * t;            
        }
        else
        {
            // End:0xE8
            if(t < (1.0000000 - X))
            {
                return (M * t) + B;                
            }
            else
            {
                return 1.0000000 - ((HowLinear * (1.0000000 - t)) * (1.0000000 - t));
            }
        }
    }
    return;
}

function float EaseFrom(float t)
{
    // End:0x15
    if(t <= byte(0))
    {
        return 0.0000000;        
    }
    else
    {
        // End:0x3B
        if(t < 0.2928932)
        {
            return (2.0000000 * t) * t;            
        }
        else
        {
            // End:0x61
            if(t < 1.0000000)
            {
                return (1.1715730 * t) + -0.1715730;                
            }
            else
            {
                return 1.0000000;
            }
        }
    }
    return;
}

function float EaseTo(float t)
{
    // End:0x15
    if(t <= byte(0))
    {
        return 0.0000000;        
    }
    else
    {
        // End:0x3C
        if(t < (byte(1) - 0.2928932))
        {
            return (1.1715730 * t) + byte(0);            
        }
        else
        {
            // End:0x77
            if(t < 1.0000000)
            {
                return 1.0000000 - ((2.0000000 * (1.0000000 - t)) * (1.0000000 - t));                
            }
            else
            {
                return 1.0000000;
            }
        }
    }
    return;
}

function float EaseFunction(float t, Pawn.enumMoveType EaseType)
{
    t = FClamp(t, 0.0000000, 1.0000000);
    switch(EaseType)
    {
        // End:0x2F
        case 2:
            return EaseFrom(t);
        // End:0x40
        case 3:
            return EaseTo(t);
        // End:0x51
        case 4:
            return EaseBetween(t);
        // End:0xFFFF
        default:
            return t;
            break;
    }
    return;
}

function Vector LocationSameZ(Vector Loc, optional Vector ZRef)
{
    local Vector V;

    V = Loc;
    // End:0x3A
    if(ZRef != vect(0.0000000, 0.0000000, 0.0000000))
    {
        V.Z = ZRef.Z;        
    }
    else
    {
        V.Z = Location.Z;
    }
    return V;
    return;
}

function PlayerCutCapture()
{
    return;
}

function PlayerCutRelease()
{
    return;
}

function SetDespawnFlag()
{
    bDespawned = true;
    return;
}

function bool TriggerClickableEvent()
{
    local int pIndex;

    // End:0x15
    if(ClickablePageDir == none)
    {
        pIndex = 1;        
    }
    else
    {
        pIndex = ClickablePageDir.PageIndex;
    }
    // End:0x40
    if(ClickableEvent[pIndex] == 'None')
    {
        return false;
    }
    TriggerEvent(ClickableEvent[pIndex], none, none);
    return true;
    return;
}

function FindBaseParticlePos()
{
    local Vector Dir;
    local int bNum;

    Dir = StartPos;
    Dir = Dir >> Rotation;
    // End:0x66
    if(StartBone != 'None')
    {
        bNum = __NFUN_268__(StartBone);
        // End:0x66
        if(bNum >= 0)
        {
            Dir = __NFUN_257__(StartBone);
            Dir = Dir - Location;
        }
    }
    BaseParticlePos = Dir + Location;
    return;
}

function ClickableSpawnObject()
{
    local Vector Dir, Vel;
    local Actor newspawn;
    local int bNum;
    local Vector V, N;
    local float Length, angle;

    N = int(Rotation);
    N.Z = 0.0000000;
    J0x1C:

    // End:0xBD [Loop If]
    if(true)
    {
        angle = __NFUN_1033__(0.0000000, 6.2832000);
        V.X = Cos(angle);
        V.Y = Sin(angle);
        V.Z = 0.0000000;
        // End:0x94
        if((N.X == 0.0000000) && N.Y == 0.0000000)
        {
            // [Explicit Break]
            goto J0xBD;
        }
        // End:0xBA
        if(((V Dot N) / VSize2D(N)) > 0.7000000)
        {
            // [Explicit Break]
            goto J0xBD;
        }
        // [Loop Continue]
        goto J0x1C;
    }
    J0xBD:

    Length = __NFUN_1033__(50.0000000, 100.0000000);
    Vel.X = Length * Cos(angle);
    Vel.Y = Length * Sin(angle);
    Vel.Z = 100.0000000 + (FRand() * byte(100));
    Dir = StartPos;
    Dir = Dir >> Rotation;
    // End:0x181
    if(StartBone != 'None')
    {
        bNum = __NFUN_268__(StartBone);
        // End:0x181
        if(bNum >= 0)
        {
            Dir = __NFUN_257__(StartBone);
            Dir = Dir - Location;
        }
    }
    Dir = Dir + Location;
    // End:0x2A6
    if(GoodieToSpawn != none)
    {
        newspawn = __NFUN_278__(GoodieToSpawn,,, Dir);
        // End:0x201
        if(((StartVel.X == byte(0)) && StartVel.Y == byte(0)) && StartVel.Z == byte(0))
        {
            newspawn.Velocity = Vel;            
        }
        else
        {
            newspawn.Velocity = StartVel;
        }
        newspawn.SetPhysics(2);
        switch(Rand(3))
        {
            // End:0x23F
            case 0:
                __NFUN_278__(Class'HPParticle.Spawn_flash_1',,, Dir);
                // End:0x26F
                break;
            // End:0x255
            case 1:
                __NFUN_278__(Class'HPParticle.Spawn_flash_2',,, Dir);
                // End:0x26F
                break;
            // End:0x26C
            case 2:
                __NFUN_278__(Class'HPParticle.Spawn_flash_3',,, Dir);
                // End:0x26F
                break;
            // End:0xFFFF
            default:
                break;
        }
        switch(Rand(3))
        {
            // End:0x284
            case 0:
                __NFUN_264__(BeanSoundA);
                // End:0x2A6
                break;
            // End:0x293
            case 1:
                __NFUN_264__(BeanSoundB);
                // End:0x2A6
                break;
            // End:0x2A3
            case 2:
                __NFUN_264__(BeanSoundC);
                // End:0x2A6
                break;
            // End:0xFFFF
            default:
                break;
        }
    }
    else
    {
        return;
    }
}

auto state() stateIdle
{    stop;
}

state() stateInfoPrint
{    stop;
}

state stateBeingThrown
{
    function Landed(Vector HitNormal)
    {
        ThrownLanded(HitNormal);
        return;
    }

    function Touch(Actor Other)
    {
        playerHero.ClientMessage("HPawn: Touch:" $ string(Other));
        return;
    }

    function Bump(Actor Other)
    {
        local PlayerPawn p;

        // End:0x7E
        if(bDoDamageOnThrowImpact)
        {
            p = PlayerPawn(Other);
            // End:0x7E
            if(p != none)
            {
                p.TakeDamage(iDamage, self, Location, Vec(0.0000000, 0.0000000, 0.0000000), 'None');
                PlayThrownDamageSound();
                // End:0x7E
                if(iRepeatDamage > 0)
                {
                    // End:0x7E
                    if(--iRepeatDamage <= 0)
                    {
                        bDoDamageOnThrowImpact = false;
                    }
                }
            }
        }
        playerHero.ClientMessage("HPawn: Bump:" $ string(Other));
        return;
    }

    function HitWall(Vector HitNormal, Actor HitWall)
    {
        playerHero.ClientMessage("HPawn: Hitwall:" $ string(HitWall));
        return;
    }
    stop;
}

state() patrol
{
    function bool ShouldPlayIdleOnRelease()
    {
        return false;
        return;
    }

    function Startup()
    {
        // End:0x8C
        if(bool(ePatrolType) == bool(0))
        {
            // End:0x89
            if(navP == none)
            {
                // End:0x45
                foreach AllActors(Class'Engine.NavigationPoint', navP)
                {
                    // End:0x44
                    if(navP.Name == firstPatrolPointObjectName)
                    {
                        // End:0x45
                        break;
                    }                    
                }                
                // End:0x5A
                if(navP == none)
                {
                    GotoState('stateIdle');
                    return;
                }
                PatrolPointLinkTag = PatrolPoint(navP).PatrolPointLinkTag;
                LastNavP = navP;
                SavedFirstNavP = navP;
            }            
        }
        else
        {
            // End:0xE0
            if(DestinationObjectName != 'None')
            {
                // End:0xDF
                foreach AllActors(Class'Engine.NavigationPoint', navP)
                {
                    destP = navP;
                    // End:0xDE
                    if((destP != none) && destP.Name == DestinationObjectName)
                    {
                        // End:0xDF
                        break;
                    }                    
                }                
            }
            // End:0x11C
            if(FirstObjectName != 'None')
            {
                // End:0x11B
                foreach AllActors(Class'Engine.NavigationPoint', navP)
                {
                    // End:0x11A
                    if(navP.Name == FirstObjectName)
                    {
                        // End:0x11B
                        break;
                    }                    
                }                
            }
        }
        return;
    }

    function EndState()
    {
        LastLevelTime = 0.0000000;
        bMoveRequest = false;
        bNoZoneFriction = false;
        return;
    }
Begin:

    Enable('Tick');
    // End:0x1C
    if(bool(ePatrolType) == bool(2))
    {
        GotoState('patrolFollowSpline');
    }
    Startup();
    bNoZoneFriction = true;
    // End:0x4F
    if((bool(ePatrolType) == bool(1)) && FirstObjectName == 'None')
    {
        goto 'idleloop';
    }
    // End:0x61
    if(bPlayRunAnim)
    {
        patrolPlayRunAnim();        
    }
    else
    {
        patrolPlayWalkAnim();
    }
    J0x67:

    // End:0x88
    if(bool(ePatrolType) == bool(1))
    {
        NextPathPoint = __NFUN_553__(navP, DestinationObjectName);
    }
    // End:0xE0
    if((((bool(ePatrolType) == bool(0)) && bUseFraySplines) && !bGoBackToLastNavPoint) && PatrolPoint(navP).bHasSplineInfo)
    {
        J0xC7:

        // End:0xDD [Loop If]
        if(!MoveTo_FraySpline())
        {
            Sleep(0.0050000);
            // [Loop Continue]
            goto J0xC7;
        }        
    }
    else
    {
        // End:0x10C
        if((bool(ePatrolType) == bool(0)) && bGoBackToLastNavPoint)
        {
            navP = LastNavP;
            bGoBackToLastNavPoint = false;
        }
        // End:0x13E
        if((bool(ePatrolType) == bool(0)) && bUseFrayMoveTo)
        {
            J0x125:

            // End:0x13B [Loop If]
            if(!MoveTo_Fray())
            {
                Sleep(0.0050000);
                // [Loop Continue]
                goto J0x125;
            }            
        }
        else
        {
            // End:0x171
            if(VSize2D(navP.Location - Location) > byte(1))
            {
                MoveTo(navP.Location);
            }
        }
    }
    // End:0x192
    if(bool(ePatrolType) == bool(0))
    {
        _PawnAtPatrolPoint(PatrolPoint(navP));        
    }
    else
    {
        // End:0x1A7
        if(navP == destP)
        {
            PawnAtDestination();
        }
        PawnAtStation();
    }
    // End:0x24C
    if(bool(ePatrolType) == bool(0))
    {
        tempNavP = navP;
        // End:0x20B
        if(PatrolPoint(navP).NextPatrolPoint == none)
        {
            // End:0x201
            if(bGoToClosestPatrolPoint)
            {
                navP = FindClosestPatrolPoint(LastNavP, navP);                
            }
            else
            {
                navP = none;
            }            
        }
        else
        {
            navP = PatrolPoint(navP).NextPatrolPoint;
        }
        LastNavP = tempNavP;
        _PostPawnAtPatrolPoint(PatrolPoint(LastNavP), PatrolPoint(navP));        
    }
    else
    {
        navP = NextPathPoint;
    }
    // End:0x30D
    if(navP == none)
    {
        J0x262:

        // End:0x30D [Loop If]
        if(true)
        {
            __NFUN_260__(IdleAnimName, 1.0000000, 0.7500000);
            Sleep(SpeechTime);
            SpeechTime = 0.0000000;
            Sleep(0.5000000);
            // End:0x30A
            if(bLoopPath)
            {
                // End:0x2DA
                if(bool(ePatrolType) == bool(0))
                {
                    // End:0x2D6
                    foreach AllActors(Class'Engine.NavigationPoint', navP)
                    {
                        // End:0x2D5
                        if(navP.Name == firstPatrolPointObjectName)
                        {
                            // End:0x2D6
                            break;
                        }                        
                    }                                        
                }
                else
                {
                    // End:0x306
                    foreach AllActors(Class'Engine.NavigationPoint', navP)
                    {
                        // End:0x305
                        if(navP.Name == FirstObjectName)
                        {
                            // End:0x306
                            break;
                        }                        
                    }                    
                }
                // [Explicit Break]
                goto J0x30D;
            }
            // [Loop Continue]
            goto J0x262;
        }
    }
    J0x30D:

    NextPathPoint = none;
    goto 'MoveLoop';
    stop;    
}

state statePatrolPointPause
{
    function bool ShouldPlayIdleOnRelease()
    {
        return false;
        return;
    }
Begin:

    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    __NFUN_260__(PatrolPoint(LastNavP).PauseAnim, 1.0000000, 0.5000000);
    // End:0x7A
    if(PatrolPoint(LastNavP).bUseLookDir)
    {
        FinishRotation(Location + PatrolPoint(LastNavP).lookDir);
    }
    Sleep(PatrolPoint(LastNavP).PauseTime);
    GotoState('patrol');
    stop;                
}

state stateLeadingActor extends patrol
{
    function bool ShouldPlayIdleOnRelease()
    {
        return false;
        return;
    }

    function PostPawnAtPatrolPoint(PatrolPoint CurrentP, PatrolPoint NextP)
    {
        super(HPawn).PostPawnAtPatrolPoint(CurrentP, NextP);
        // End:0x55
        if((CurrentP.Name == DestinationObjectName) || CurrentP.bLeadActorWaitPoint && !LeadActor_ShouldMoveToNextPatrolPoint(LeadingActor))
        {
            GotoState('stateLeadingActorPause');
        }
        return;
    }
    stop;
}

state stateLeadingActorPause
{
    function Tick(float dtime)
    {
        DesiredRotation.Yaw = Rotator(LeadingActor.Location - Location).Yaw;
        return;
    }

    function bool ShouldPlayIdleOnRelease()
    {
        return false;
        return;
    }

    function AnimEnd()
    {
        // End:0x1D
        if(AnimSequence == LeadAnim)
        {
            __NFUN_260__(IdleAnimName,, 0.7500000);
        }
        return;
    }
Begin:

    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    // End:0x4A
    if(LeadAnim != 'None')
    {
        __NFUN_259__(LeadAnim, 1.0000000, 0.5000000);        
    }
    else
    {
        __NFUN_260__(IdleAnimName, 1.0000000, 0.5000000);
    }
    // End:0xE4
    if((LastNavP.Name == DestinationObjectName) || bLeadActorDone)
    {
        bLeadActorDone = true;
        cm(("************ LeadActor " $ string(Name)) $ " got to dest.  TurningTo forever!!!");
        J0xD5:

        // End:0xE4 [Loop If]
        if(true)
        {
            Sleep(100.0000000);
            // [Loop Continue]
            goto J0xD5;
        }
    }
    J0xE4:

    // End:0x143 [Loop If]
    if((LastNavP.Name != DestinationObjectName) && LeadActor_ShouldMoveToNextPatrolPoint(LeadingActor))
    {
        // End:0x13C
        if((HChar(self) != none) && LeadSpeechBumpSet != "")
        {
            HChar(self).DoBumpLine(true, LeadSpeechBumpSet);
        }
        GotoState('stateLeadingActor');
    }
    Sleep(0.2000000);
    // End:0xE4
    if(!(false))
        goto J0xE4;
    stop;                
}

state stateDestroy
{Begin:

    Sleep(0.0001000);
    Sleep(0.0001000);
    Sleep(0.0001000);
    Destroy();
    stop;                
}

state StateStart
{Begin:

    // End:0x41
    if(Lives <= 0)
    {
        bClickableActive = false;
        // End:0x37
        if(Anims.End != 'None')
        {
            __NFUN_260__(Anims.End);            
        }
        else
        {
            GotoState(SavedStateName);
        }        
    }
    else
    {
        bClickableActive = true;
        // End:0x6D
        if(Anims.Start != 'None')
        {
            __NFUN_260__(Anims.Start);            
        }
        else
        {
            GotoState(SavedStateName);
        }
    }
    stop;            
}

state stateEnd
{Begin:

    // End:0x0C
    if(bDestroable)
    {
        Destroy();
    }
    // End:0x30
    if(Anims.End != 'None')
    {
        __NFUN_260__(Anims.End);        
    }
    else
    {
        GotoState(SavedStateName);
    }
    stop;                
}

state stateClicked
{Begin:

    Sleep(0.0010000);
    AnimRate = 0.0000000;
    // End:0x32
    if((Lives > 0) && !BClickableAlways)
    {
        Lives--;
    }
    // End:0xC2
    if(Anims.Opening != 'None')
    {
        // End:0x65
        if(Snds.Opening != none)
        {
            __NFUN_264__(Snds.Opening, 0);
        }
        // End:0xAA
        if(OpenParticles != none)
        {
            OpenParticle = __NFUN_278__(OpenParticles);
            // End:0xAA
            if(OpenParticle != none)
            {
                OpenParticle.SetOwner(self);
                OpenParticle.AttachToOwner(StartBone);
            }
        }
        __NFUN_259__(Anims.Opening);
        Sleep(BaseDelay);
        FinishAnim();
    }
    // End:0x10D
    if(BaseParticles != none)
    {
        FindBaseParticlePos();
        BaseParticle = __NFUN_278__(BaseParticles,,, BaseParticlePos);
        // End:0x10D
        if(BaseParticle != none)
        {
            BaseParticle.SetRotation(BaseParticles.default.Rotation);
        }
    }
    // End:0x139
    if(Limits.Min >= Limits.Max)
    {
        RandomNums = Limits.Min;        
    }
    else
    {
        RandomNums = bool(__NFUN_1033__(byte(Limits.Min), byte(Limits.Max)));
    }
    CurrentNum = 0;
    J0x160:

    // End:0x187 [Loop If]
    if(CurrentNum < RandomNums)
    {
        Sleep(GoodieDelay);
        ClickableSpawnObject();
        CurrentNum++;
        // [Loop Continue]
        goto J0x160;
    }
    // End:0x1A6
    if(Snds.Spawning != none)
    {
        __NFUN_264__(Snds.Spawning, 1);
    }
    // End:0x206
    if(Lives > 0)
    {
        // End:0x1F4
        if(Anims.Closing != 'None')
        {
            // End:0x1E4
            if(Snds.Closing != none)
            {
                __NFUN_264__(Snds.Closing, 0);
            }
            __NFUN_259__(Anims.Closing);
            FinishAnim();
        }
        bClickableClicked = false;
        GotoState('StateStart');        
    }
    else
    {
        bClickableClicked = false;
        bClickableActive = false;
        GotoState('stateEnd');
    }
    stop;        
}

defaultproperties
{
    ClickableOnPage(0)=1
    ClickableOnPage(1)=1
    ClickableOnPage(2)=1
    ClickableOnPage(3)=1
    ClickableOnPage(4)=1
    ClickableOnPage(5)=1
    ClickableOnPage(6)=1
    ClickableOnPage(7)=1
    ClickableOnPage(8)=1
    ClickableOnPage(9)=1
    ClickableOnPage(10)=1
    ClickableOnPage(11)=1
    ClickableOnPage(12)=1
    ClickableOnPage(13)=1
    ClickableOnPage(14)=1
    ClickableOnPage(15)=1
    Anims=()
    Limits=()
    StartPos=(X=0.0000000,Y=0.0000000,Z=40.0000000)
    Lives=1
    ShadowScale=1.0000000
    bPlayRunAnim=true
    fPatrolAnimRate=1.0000000
    fEaseBetweenLinearness=2.0000000
    fThrowVelocity=400.0000000
    iRepeatDamage=1
    iDamage=10
    DrawType=2
    Mesh=SkeletalMesh'HProps.skSundialMesh'
    VisibilityRadius=3600.0000000
}