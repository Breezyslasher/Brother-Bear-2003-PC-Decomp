class Mover extends Brush
    native
    nativereplication
    notplaceable;

enum EMoverEncroachType
{
    ME_StopWhenEncroach,            // 0
    ME_ReturnWhenEncroach,          // 1
    ME_ReallyReturnWhenEncroach,    // 2
    ME_CrushWhenEncroach,           // 3
    ME_IgnoreWhenEncroach           // 4
};

enum EMoverGlideType
{
    MV_MoveByTime,                  // 0
    MV_GlideByTime,                 // 1
    MV_SpringByTime                 // 2
};

enum EBumpType
{
    BT_PlayerBump,                  // 0
    BT_PawnBump,                    // 1
    BT_AnyBump                      // 2
};

var() Mover.EMoverEncroachType MoverEncroachType;
var() Mover.EMoverGlideType MoverGlideType;
var() Mover.EBumpType BumpType;
var() byte KeyNum;
var byte PrevKeyNum;
var() const byte NumKeys;
var() const byte WorldRaytraceKey;
var() const byte BrushRaytraceKey;
var() float MoveTimes[8];
var() float MoveTime;
var() float StayOpenTime;
var() float OtherTime;
var() int EncroachDamage;
var() bool bKeepRotationDirection;
var() bool bTriggerOnceOnly;
var() bool bSlave;
var() bool bUseTriggered;
var() bool bDamageTriggered;
var() bool bDynamicLightMover;
var() name PlayerBumpEvent;
var() name BumpEvent;
var Actor SavedTrigger;
var() float DamageThreshold;
var int numTriggerEvents;
var Mover Leader;
var Mover Follower;
var() name ReturnGroup;
var() float DelayTime;
var() name AttachTag;
var(MoverSounds) Sound OpeningSound;
var(MoverSounds) Sound OpenedSound;
var(MoverSounds) Sound ClosingSound;
var(MoverSounds) Sound ClosedSound;
var(MoverSounds) Sound MoveAmbientSound;
var(MoverSounds) Sound FailSound;
var(MoverSounds) float MoverRadius;
var(MoverSounds) float MoverVolume;
var(MoverSounds) float MoverPitch;
var Vector KeyPos[8];
var Rotator KeyRot[8];
var Vector BasePos;
var Vector OldPos;
var Vector OldPrePivot;
var Vector SavedPos;
var Rotator BaseRot;
var Rotator OldRot;
var Rotator SavedRot;
var float PhysAlpha;
var float PhysRate;
var NavigationPoint MyMarker;
var Actor TriggerActor;
var Actor TriggerActor2;
var Pawn WaitingPawn;
var bool bOpening;
var bool bDelaying;
var bool bClientPause;
var bool bPlayerOnly;
var Trigger RecommendedTrigger;
var Vector SimOldPos;
var int SimOldRotPitch;
var int SimOldRotYaw;
var int SimOldRotRoll;
var Vector SimInterpolate;
var Vector RealPosition;
var Rotator RealRotation;
var int ClientUpdate;
var() bool bCorralMover;
var bool bCorraledFlag;
var() bool bRotatePlayer;
var() float MoverSpringTime;
var() float MoverMaxAmplitude;
var() byte MoverFluctuations;
var Vector HitPosition;
var Vector HitNormal;
var() name KeyEvents[8];

replication
{
    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        RealPosition, RealRotation, 
        SimInterpolate, SimOldPos, 
        SimOldRotPitch, SimOldRotRoll, 
        SimOldRotYaw;
}

function bool MoverMoves()
{
    // End:0x1B
    if(OldLocation.X != Location.X)
    {
        return true;
    }
    // End:0x36
    if(OldLocation.Y != Location.Y)
    {
        return true;
    }
    // End:0x51
    if(OldLocation.Z != Location.Z)
    {
        return true;
    }
    return false;
    return;
}

function Tick(float Delta)
{
    local PlayerPawn playerHero;

    super(Actor).Tick(Delta);
    // End:0x18
    if(!bCorralMover)
    {
        return;
    }
    playerHero = Level.PlayerHeroActor;
    // End:0xA2
    if((!bCorraledFlag && playerHero.Base == self) && MoverMoves())
    {
        playerHero.fSavedGroundSpeed = playerHero.GroundSpeed;
        playerHero.GroundSpeed = 0.0000000;
        playerHero.bCorraledByMover = true;
        bCorraledFlag = true;
    }
    // End:0xEE
    if(bCorraledFlag && !MoverMoves())
    {
        playerHero.GroundSpeed = playerHero.fSavedGroundSpeed;
        playerHero.bCorraledByMover = false;
        bCorraledFlag = false;
    }
    return;
}

simulated function Timer()
{
    // End:0x21
    if(Velocity != vect(0.0000000, 0.0000000, 0.0000000))
    {
        bClientPause = false;
        return;
    }
    // End:0xB0
    if(bool(Level.NetMode) == bool(NM_Client))
    {
        // End:0xA5
        if(ClientUpdate == 0)
        {
            // End:0x8B
            if(bClientPause)
            {
                // End:0x6D
                if(VSize(RealPosition - Location) > byte(3))
                {
                    SetLocation(RealPosition);                    
                }
                else
                {
                    RealPosition = Location;
                }
                SetRotation(RealRotation);
                bClientPause = false;                
            }
            else
            {
                // End:0xA2
                if(RealPosition != Location)
                {
                    bClientPause = true;
                }
            }            
        }
        else
        {
            bClientPause = false;
        }        
    }
    else
    {
        RealPosition = Location;
        RealRotation = Rotation;
    }
    return;
}

function FindTriggerActor()
{
    local Actor A;

    TriggerActor = none;
    TriggerActor2 = none;
    // End:0xC7
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0xC6
        if((A.Event == Tag) && A.__NFUN_303__('Trigger') || A.__NFUN_303__('Mover'))
        {
            // End:0x97
            if(A.__NFUN_303__('Counter') || A.__NFUN_303__('Pawn'))
            {
                bPlayerOnly = true;                
                return;
            }
            // End:0xB0
            if(TriggerActor == none)
            {
                TriggerActor = A;
                // End:0xC6
                continue;
            }
            // End:0xC6
            if(TriggerActor2 == none)
            {
                TriggerActor2 = A;
            }
        }        
    }    
    // End:0xE7
    if(TriggerActor == none)
    {
        bPlayerOnly = bool(BumpType) == bool(0);
        return;
    }
    bPlayerOnly = TriggerActor.__NFUN_303__('Trigger') && bool(Trigger(TriggerActor).TriggerType) == bool(0);
    // End:0x195
    if(bPlayerOnly && TriggerActor2 != none)
    {
        bPlayerOnly = TriggerActor2.__NFUN_303__('Trigger') && bool(Trigger(TriggerActor).TriggerType) == bool(0);
        // End:0x195
        if(!bPlayerOnly)
        {
            A = TriggerActor;
            TriggerActor = TriggerActor2;
            TriggerActor2 = A;
        }
    }
    return;
}

function bool HandleDoor(Pawn Other)
{
    return false;
    return;
}

function bool HandleTriggerDoor(Pawn Other)
{
    local bool Bone, bTwo;
    local float DP1, DP2, Dist1, Dist2;

    // End:0x35
    if(bOpening || bDelaying)
    {
        WaitingPawn = Other;
        Other.SpecialPause = 2.5000000;
        return true;
    }
    // End:0x56
    if(bPlayerOnly && !Other.bIsPlayer)
    {
        return false;
    }
    // End:0x90
    if(bUseTriggered)
    {
        WaitingPawn = Other;
        Other.SpecialPause = 2.5000000;
        Trigger(Other, Other);
        return true;
    }
    // End:0x109
    if((BumpEvent == Tag) || Other.bIsPlayer && PlayerBumpEvent == Tag)
    {
        WaitingPawn = Other;
        Other.SpecialPause = 2.5000000;
        // End:0x107
        if(Other.Base == self)
        {
            Trigger(Other, Other);
        }
        return true;
    }
    // End:0x1B9
    if(bDamageTriggered)
    {
        WaitingPawn = Other;
        Other.SpecialGoal = self;
        // End:0x159
        if(!Other.bCanDoSpecial || Other.Weapon == none)
        {
            return false;
        }
        Other.Target = self;
        Other.bShootSpecial = true;
        Other.FireWeapon();
        Trigger(self, Other);
        Other.bFire = 0;
        Other.bAltFire = 0;
        return true;
    }
    // End:0x1EE
    if(RecommendedTrigger != none)
    {
        Other.SpecialGoal = RecommendedTrigger;
        Other.MoveTarget = RecommendedTrigger;
        return true;
    }
    Bone = (TriggerActor != none) && !TriggerActor.__NFUN_303__('Trigger') || Trigger(TriggerActor).IsRelevant(Other);
    bTwo = (TriggerActor2 != none) && !TriggerActor2.__NFUN_303__('Trigger') || Trigger(TriggerActor2).IsRelevant(Other);
    // End:0x44E
    if(Bone && bTwo)
    {
        Dist1 = VSize(TriggerActor.Location - Other.Location);
        Dist2 = VSize(TriggerActor2.Location - Other.Location);
        // End:0x318
        if(Dist1 < Dist2)
        {
            // End:0x315
            if((Dist1 < byte(500)) && Other.ActorReachable(TriggerActor))
            {
                bTwo = false;
            }            
        }
        else
        {
            // End:0x346
            if((Dist2 < byte(500)) && Other.ActorReachable(TriggerActor2))
            {
                Bone = false;
            }
        }
        // End:0x44E
        if(Bone && bTwo)
        {
            DP1 = (Normal(Location - Other.Location) Dot (TriggerActor.Location - Other.Location)) / Dist1;
            DP2 = (Normal(Location - Other.Location) Dot (TriggerActor2.Location - Other.Location)) / Dist2;
            // End:0x407
            if((DP1 > byte(0)) && DP2 < byte(0))
            {
                Bone = false;                
            }
            else
            {
                // End:0x42C
                if((DP1 < byte(0)) && DP2 > byte(0))
                {
                    bTwo = false;                    
                }
                else
                {
                    // End:0x446
                    if(Dist1 < Dist2)
                    {
                        bTwo = false;                        
                    }
                    else
                    {
                        Bone = false;
                    }
                }
            }
        }
    }
    // End:0x484
    if(Bone)
    {
        Other.SpecialGoal = TriggerActor;
        Other.MoveTarget = TriggerActor;
        return true;        
    }
    else
    {
        // End:0x4B7
        if(bTwo)
        {
            Other.SpecialGoal = TriggerActor2;
            Other.MoveTarget = TriggerActor2;
            return true;
        }
    }
    return false;
    return;
}

function Actor SpecialHandling(Pawn Other)
{
    // End:0x89
    if(bDamageTriggered)
    {
        // End:0x35
        if(!Other.bCanDoSpecial || Other.Weapon == none)
        {
            return none;
        }
        Other.Target = self;
        Other.bShootSpecial = true;
        Other.FireWeapon();
        Other.bFire = 0;
        Other.bAltFire = 0;
        return self;
    }
    // End:0xAF
    if((bool(BumpType) == bool(0)) && !Other.bIsPlayer)
    {
        return none;
    }
    return self;
    return;
}

final function InterpolateTo(byte NewKeyNum, float Seconds)
{
    NewKeyNum = bool(Clamp(bool(NewKeyNum), 0, 8 - 1));
    // End:0x81
    if((bool(NewKeyNum) == bool(PrevKeyNum)) && bool(KeyNum) != bool(PrevKeyNum))
    {
        PhysAlpha = 1.0000000 - PhysAlpha;
        OldPos = BasePos + KeyPos[bool(KeyNum)];
        OldRot = BaseRot + KeyRot[bool(KeyNum)];        
    }
    else
    {
        OldPos = Location;
        OldRot = Rotation;
        PhysAlpha = 0.0000000;
        // End:0x10B
        if(bKeepRotationDirection)
        {
            // End:0x10B
            if((bool(NewKeyNum) == 0) && bool(KeyNum) == (bool(NumKeys) - 1))
            {
                // End:0x10B
                if(KeyRot[0].Yaw < KeyRot[bool(KeyNum)].Yaw)
                {
                    OldRot.Yaw = Rotation.Yaw - 65536;
                }
            }
        }
    }
    SetPhysics(9);
    bInterpolating = true;
    PrevKeyNum = KeyNum;
    KeyNum = NewKeyNum;
    PhysRate = 1.0000000 / FMax(Seconds, 0.0050000);
    ClientUpdate++;
    SimOldPos = OldPos;
    SimOldRotYaw = OldRot.Yaw;
    SimOldRotPitch = OldRot.Pitch;
    SimOldRotRoll = OldRot.Roll;
    SimInterpolate.X = 100.0000000 * PhysAlpha;
    SimInterpolate.Y = 100.0000000 * FMax(0.0100000, PhysRate);
    SimInterpolate.Z = (256.0000000 * byte(PrevKeyNum)) + byte(KeyNum);
    return;
}

final function SetKeyframe(byte NewKeyNum, Vector NewLocation, Rotator NewRotation)
{
    KeyNum = bool(Clamp(bool(NewKeyNum), 0, 8 - 1));
    KeyPos[bool(KeyNum)] = NewLocation;
    KeyRot[bool(KeyNum)] = NewRotation;
    return;
}

event KeyFrameReached()
{
    // End:0x2A
    if(KeyEvents[bool(KeyNum)] != 'None')
    {
        TriggerEvent(KeyEvents[bool(KeyNum)], self, none);
    }
    InterpolateEnd(self);
    return;
}

function InterpolateEnd(Actor Other)
{
    local byte OldKeyNum;

    OldKeyNum = PrevKeyNum;
    PrevKeyNum = KeyNum;
    PhysAlpha = 0.0000000;
    ClientUpdate--;
    // End:0x97
    if((bool(KeyNum) > 0) && bool(KeyNum) < bool(OldKeyNum))
    {
        // End:0x7F
        if(MoveTimes[bool(KeyNum) - 1] > byte(0))
        {
            InterpolateTo(bool(bool(KeyNum) - 1), MoveTimes[bool(KeyNum) - 1]);            
        }
        else
        {
            InterpolateTo(bool(bool(KeyNum) - 1), MoveTime);
        }        
    }
    else
    {
        // End:0x108
        if((bool(KeyNum) < (bool(NumKeys) - 1)) && bool(KeyNum) > bool(OldKeyNum))
        {
            // End:0xF0
            if(MoveTimes[bool(KeyNum)] > byte(0))
            {
                InterpolateTo(bool(bool(KeyNum) + 1), MoveTimes[bool(KeyNum)]);                
            }
            else
            {
                InterpolateTo(bool(bool(KeyNum) + 1), MoveTime);
            }            
        }
        else
        {
            __NFUN_568__(MoveAmbientSound, 1);
            // End:0x14C
            if((ClientUpdate == 0) && bool(Level.NetMode) != bool(NM_Client))
            {
                RealPosition = Location;
                RealRotation = Rotation;
            }
        }
    }
    return;
}

function InstantReset()
{
    local bool bSaveCollide;

    bSaveCollide = bCollideWorld;
    bCollideWorld = false;
    OldPos = BasePos;
    SetLocation(BasePos);
    bCollideWorld = bSaveCollide;
    return;
}

function FinishNotify()
{
    local Pawn P;

    // End:0xB9
    if(bool(StandingCount) > 0)
    {
        P = Level.PawnList;
        J0x20:

        // End:0xB9 [Loop If]
        if(P != none)
        {
            // End:0xA2
            if(P.Base == self)
            {
                P.StopWaiting();
                // End:0x8C
                if((P.SpecialGoal == self) || P.SpecialGoal == MyMarker)
                {
                    P.SpecialGoal = none;
                }
                // End:0xA2
                if(P == WaitingPawn)
                {
                    WaitingPawn = none;
                }
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x20;
        }
    }
    // End:0x118
    if(WaitingPawn != none)
    {
        WaitingPawn.StopWaiting();
        // End:0x111
        if((WaitingPawn.SpecialGoal == self) || WaitingPawn.SpecialGoal == MyMarker)
        {
            WaitingPawn.SpecialGoal = none;
        }
        WaitingPawn = none;
    }
    return;
}

function FinishedClosing()
{
    __NFUN_264__(ClosedSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    // End:0x34
    if(SavedTrigger != none)
    {
        SavedTrigger.EndEvent();
    }
    SavedTrigger = none;
    Instigator = none;
    FinishNotify();
    return;
}

function FinishedOpening()
{
    local Actor A;

    // End:0x3D
    if((Location == OldPos) && Rotation == OldRot)
    {
        __NFUN_264__(FailSound, 0, MoverVolume,, MoverRadius, MoverPitch);        
    }
    else
    {
        __NFUN_264__(OpenedSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    }
    // End:0x92
    if(Event != 'None')
    {
        // End:0x91
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.Trigger(self, Instigator);            
        }        
    }
    FinishNotify();
    return;
}

function DoOpen()
{
    bOpening = true;
    bDelaying = false;
    // End:0x30
    if(MoveTimes[0] > byte(0))
    {
        InterpolateTo(1, MoveTimes[0]);        
    }
    else
    {
        InterpolateTo(1, MoveTime);
    }
    __NFUN_264__(OpeningSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    return;
}

function DoClose()
{
    local Actor A;

    bOpening = false;
    bDelaying = false;
    // End:0x45
    if(MoveTimes[bool(KeyNum)] > byte(0))
    {
        InterpolateTo(bool(Max(0, bool(KeyNum) - 1)), MoveTimes[bool(KeyNum)]);        
    }
    else
    {
        InterpolateTo(bool(Max(0, bool(KeyNum) - 1)), MoveTime);
    }
    __NFUN_264__(ClosingSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    // End:0xB2
    if(Event != 'None')
    {
        // End:0xB1
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.UnTrigger(self, Instigator);            
        }        
    }
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    return;
}

simulated function BeginPlay()
{
    local Rotator R;

    // End:0x53
    if(bool(Level.NetMode) != bool(NM_Standalone))
    {
        // End:0x3A
        if(bool(Level.NetMode) == bool(NM_Client))
        {
            SetTimer(4.0000000, true);            
        }
        else
        {
            SetTimer(1.0000000, true);
        }
        // End:0x53
        if(bool(Role) < bool(ROLE_Authority))
        {
            return;
        }
    }
    // End:0x80
    if(bool(Level.NetMode) != bool(NM_Client))
    {
        RealPosition = Location;
        RealRotation = Rotation;
    }
    super(Actor).BeginPlay();
    KeyNum = bool(Clamp(bool(KeyNum), 0, 8 - 1));
    PhysAlpha = 0.0000000;
    Move((BasePos + KeyPos[bool(KeyNum)]) - Location);
    SetRotation(BaseRot + KeyRot[bool(KeyNum)]);
    // End:0xF4
    if(ReturnGroup == 'None')
    {
        ReturnGroup = Tag;
    }
    return;
}

function PostBeginPlay()
{
    local Actor Act;
    local Mover M;
    local NavigationPoint TestPoint;

    // End:0x46
    if(!Level.Game.IsRelevant(self))
    {
        SetCollision(false, false, false);
        SetLocation(Location + vect(0.0000000, 0.0000000, 20000.0000000));
        bHidden = true;        
    }
    else
    {
        FindTriggerActor();
        // End:0x118
        if(AttachTag != 'None')
        {
            // End:0xA3
            foreach AllActors(Class'Engine.NavigationPoint', TestPoint)
            {
                // End:0xA2
                if(TestPoint.bCanAttachToMover)
                {
                    // End:0xA2
                    if(TestPoint.AttachTag == AttachTag)
                    {
                        TestPoint.SetBase(self);
                    }
                }                
            }            
            // End:0x114
            foreach AllActors(Class'Engine.Actor', Act, AttachTag)
            {
                M = Mover(Act);
                // End:0xE4
                if(M == none)
                {
                    Act.SetBase(self);
                    // End:0x113
                    continue;
                }
                // End:0x113
                if(M.bSlave)
                {
                    M.GotoState('None');
                    M.SetBase(self);
                }                
            }                        
        }
        else
        {
            // End:0x169
            if(!bSlave)
            {
                // End:0x168
                foreach AllActors(Class'Engine.Mover', M, Tag)
                {
                    // End:0x167
                    if(M.bSlave)
                    {
                        M.GotoState('None');
                        M.SetBase(self);
                    }                    
                }                
            }
        }
        // End:0x1E1
        if(Leader == none)
        {
            Leader = self;
            // End:0x1E0
            foreach AllActors(Class'Engine.Mover', M)
            {
                // End:0x1DF
                if((M != self) && M.ReturnGroup == ReturnGroup)
                {
                    M.Leader = self;
                    M.Follower = Follower;
                    Follower = M;
                }                
            }            
        }
    }
    // End:0x1F2
    if(bProjTarget)
    {
        eVulnerableToSpell = 13;
    }
    return;
}

function MakeGroupStop()
{
    bInterpolating = false;
    __NFUN_568__(MoveAmbientSound, 1);
    GotoState(, 'None');
    // End:0x34
    if(Follower != none)
    {
        Follower.MakeGroupStop();
    }
    return;
}

function MakeGroupReturn()
{
    bInterpolating = false;
    __NFUN_568__(MoveAmbientSound, 1);
    // End:0x2E
    if(bool(KeyNum) < bool(PrevKeyNum))
    {
        GotoState(, 'Open');        
    }
    else
    {
        GotoState(, 'Close');
    }
    // End:0x50
    if(Follower != none)
    {
        Follower.MakeGroupReturn();
    }
    return;
}

function bool EncroachingOn(Actor Other)
{
    local Pawn P;

    // End:0x61
    if(Other.__NFUN_303__('Carcass') || Other.__NFUN_303__('Decoration'))
    {
        Other.TakeDamage(10000, none, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), 'Crushed');
        return false;
    }
    // End:0xAF
    if(Other.__NFUN_303__('Fragment') || Other.__NFUN_303__('Inventory') && Other.Owner == none)
    {
        Other.Destroy();
        return false;
    }
    // End:0xF3
    if(EncroachDamage != 0)
    {
        Other.TakeDamage(EncroachDamage, Instigator, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), 'Crushed');
    }
    P = Pawn(Other);
    // End:0x1C1
    if((P != none) && P.bIsPlayer)
    {
        // End:0x13C
        if(PlayerBumpEvent != 'None')
        {
            Bump(Other);
        }
        // End:0x1C1
        if(((MyMarker != none) && P.Base != self) && P.Location.Z < ((MyMarker.Location.Z - P.CollisionHeight) - (0.7000000 * MyMarker.CollisionHeight)))
        {
            P.UnderLift(self);
        }
    }
    // End:0x1E3
    if(bool(MoverEncroachType) == bool(0))
    {
        Leader.MakeGroupStop();
        return true;        
    }
    else
    {
        // End:0x28F
        if((bool(MoverEncroachType) == bool(1)) || bool(MoverEncroachType) == bool(2))
        {
            Leader.MakeGroupReturn();
            // End:0x28A
            if(Other.__NFUN_303__('Pawn'))
            {
                // End:0x264
                if(Pawn(Other).bIsPlayer)
                {
                    Pawn(Other).__NFUN_264__(Pawn(Other).Land, 5);                    
                }
                else
                {
                    Pawn(Other).__NFUN_264__(Pawn(Other).HitSound1, 5);
                }
            }
            return true;            
        }
        else
        {
            // End:0x2B6
            if(bool(MoverEncroachType) == bool(3))
            {
                Other.KilledBy(Instigator);
                return false;                
            }
            else
            {
                // End:0x2C6
                if(bool(MoverEncroachType) == bool(4))
                {
                    return false;
                }
            }
        }
    }
    return;
}

function bool IsRelevant(Actor Other)
{
    // End:0x36
    if(bProjTarget)
    {
        // End:0x31
        if(Projectile(Other) != none)
        {
            return Projectile(Other).IsRelevantToMover();            
        }
        else
        {
            return false;
        }        
    }
    else
    {
        // End:0x6F
        if(bool(BumpType) == bool(1))
        {
            return Other.bIsPawn && Other.Mass >= byte(10);            
        }
        else
        {
            // End:0xA8
            if(bool(BumpType) == bool(0))
            {
                return (PlayerPawn(Other) != none) && Other.Mass >= Mass;                
            }
            else
            {
                return true;
            }
        }
    }
    return;
}

function Bump(Actor Other)
{
    local Actor A;
    local PlayerPawn P;

    // End:0x12
    if(!IsRelevant(Other))
    {
        return;
    }
    P = PlayerPawn(Other);
    // End:0x5D
    if(BumpEvent != 'None')
    {
        // End:0x5C
        foreach AllActors(Class'Engine.Actor', A, BumpEvent)
        {
            A.Trigger(self, P);            
        }        
    }
    // End:0xDB
    if(P != none)
    {
        // End:0xB7
        if(P.bIsPlayer && PlayerBumpEvent != 'None')
        {
            // End:0xB6
            foreach AllActors(Class'Engine.Actor', A, PlayerBumpEvent)
            {
                A.Trigger(self, P);                
            }            
        }
        // End:0xDB
        if(P.SpecialGoal == self)
        {
            P.SpecialGoal = none;
        }
    }
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    // End:0x2C
    if(bDamageTriggered && byte(Damage) >= DamageThreshold)
    {
        self.Trigger(self, InstigatedBy);
    }
    return;
}

state() TriggerOpenTimed
{
    function bool HandleDoor(Pawn Other)
    {
        return HandleTriggerDoor(Other);
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        SavedTrigger = Other;
        Instigator = EventInstigator;
        // End:0x30
        if(SavedTrigger != none)
        {
            SavedTrigger.BeginEvent();
        }
        GotoState('TriggerOpenTimed', 'Open');
        return;
    }

    function BeginState()
    {
        bOpening = false;
        return;
    }
Open:

    Disable('Trigger');
    // End:0x23
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    Sleep(StayOpenTime);
    // End:0x4A
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
Close:


    DoClose();
    __NFUN_301__();
    FinishedClosing();
    Enable('Trigger');
    stop;            
}

state() TriggerToggle
{
    function bool HandleDoor(Pawn Other)
    {
        return HandleTriggerDoor(Other);
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        SavedTrigger = Other;
        Instigator = EventInstigator;
        // End:0x30
        if(SavedTrigger != none)
        {
            SavedTrigger.BeginEvent();
        }
        // End:0x5E
        if((bool(KeyNum) == 0) || bool(KeyNum) < bool(PrevKeyNum))
        {
            GotoState('TriggerToggle', 'Open');            
        }
        else
        {
            GotoState('TriggerToggle', 'Close');
        }
        return;
    }
Open:

    // End:0x1C
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    // End:0x45
    if(SavedTrigger != none)
    {
        SavedTrigger.EndEvent();
    }
    stop;
Close:


    DoClose();
    __NFUN_301__();
    FinishedClosing();
    stop;        
}

state() TriggerControl
{
    function bool HandleDoor(Pawn Other)
    {
        return HandleTriggerDoor(Other);
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        numTriggerEvents++;
        SavedTrigger = Other;
        Instigator = EventInstigator;
        // End:0x37
        if(SavedTrigger != none)
        {
            SavedTrigger.BeginEvent();
        }
        GotoState('TriggerControl', 'Open');
        return;
    }

    function UnTrigger(Actor Other, Pawn EventInstigator)
    {
        numTriggerEvents--;
        // End:0x4A
        if(numTriggerEvents <= 0)
        {
            numTriggerEvents = 0;
            SavedTrigger = Other;
            Instigator = EventInstigator;
            SavedTrigger.BeginEvent();
            GotoState('TriggerControl', 'Close');
        }
        return;
    }

    function BeginState()
    {
        numTriggerEvents = 0;
        return;
    }
Open:

    // End:0x1C
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    SavedTrigger.EndEvent();
    // End:0x4A
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
    stop;
Close:


    DoClose();
    __NFUN_301__();
    FinishedClosing();
    stop;    
}

state() TriggerPound
{
    function bool HandleDoor(Pawn Other)
    {
        return HandleTriggerDoor(Other);
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        numTriggerEvents++;
        SavedTrigger = Other;
        Instigator = EventInstigator;
        GotoState('TriggerPound', 'Open');
        return;
    }

    function UnTrigger(Actor Other, Pawn EventInstigator)
    {
        numTriggerEvents--;
        // End:0x33
        if(numTriggerEvents <= 0)
        {
            numTriggerEvents = 0;
            SavedTrigger = none;
            Instigator = none;
            GotoState('TriggerPound', 'Close');
        }
        return;
    }

    function BeginState()
    {
        numTriggerEvents = 0;
        return;
    }
Open:

    // End:0x1C
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    DoOpen();
    __NFUN_301__();
    Sleep(OtherTime);
Close:


    DoClose();
    __NFUN_301__();
    Sleep(StayOpenTime);
    // End:0x4E
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
    // End:0x5F
    if(SavedTrigger != none)
    {
        goto 'Open';
    }
    stop;                
}

state() BumpOpenTimed
{
    function bool HandleDoor(Pawn Other)
    {
        // End:0x26
        if((bool(BumpType) == bool(0)) && !Other.bIsPlayer)
        {
            return false;
        }
        Bump(Other);
        WaitingPawn = Other;
        Other.SpecialPause = 2.5000000;
        return true;
        return;
    }
Open:

    Disable('Bump');
    // End:0x23
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    Sleep(StayOpenTime);
    // End:0x4A
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
Close:


    DoClose();
    __NFUN_301__();
    FinishedClosing();
    Enable('Bump');
    stop;            
}

state() BumpButton
{
    function bool HandleDoor(Pawn Other)
    {
        // End:0x26
        if((bool(BumpType) == bool(0)) && !Other.bIsPlayer)
        {
            return false;
        }
        Bump(Other);
        return false;
        return;
    }

    function BeginEvent()
    {
        bSlave = true;
        return;
    }

    function EndEvent()
    {
        bSlave = false;
        Instigator = none;
        GotoState('BumpButton', 'Close');
        return;
    }
Open:

    Disable('Bump');
    // End:0x23
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    // End:0x42
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
    // End:0x4C
    if(bSlave)
    {
        stop;
    }
Close:


    DoClose();
    __NFUN_301__();
    FinishedClosing();
    Enable('Bump');
    stop;    
}

state() StandOpenTimed
{
    function bool HandleDoor(Pawn Other)
    {
        // End:0x21
        if(bPlayerOnly && !Other.bIsPlayer)
        {
            return false;
        }
        Other.SpecialPause = 2.5000000;
        WaitingPawn = Other;
        // End:0x5F
        if(Other.Base == self)
        {
            Attach(Other);
        }
        return true;
        return;
    }

    function Attach(Actor Other)
    {
        // End:0x12
        if(!IsRelevant(Other))
        {
            return;
        }
        SavedTrigger = none;
        GotoState('StandOpenTimed', 'Open');
        return;
    }
Open:

    Disable('Attach');
    // End:0x23
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    DoOpen();
    __NFUN_301__();
    FinishedOpening();
    Sleep(StayOpenTime);
    // End:0x4A
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
Close:


    DoClose();
    __NFUN_301__();
    FinishedClosing();
    Enable('Attach');
    stop;            
}

defaultproperties
{
    MoverEncroachType=1
    MoverGlideType=1
    NumKeys=2
    MoveTime=1.0000000
    StayOpenTime=4.0000000
    MoverRadius=1024.0000000
    MoverVolume=0.7500000
    MoverPitch=1.0000000
    MoverSpringTime=1.0000000
    MoverMaxAmplitude=0.1000000
    MoverFluctuations=1
    bStatic=false
    bHidden=false
    bIsMover=true
    bAlwaysRelevant=true
    Physics=9
    RemoteRole=2
    InitialState="BumpOpenTimed"
    SoundOcclusion=1
    SoundVolume=0.9000000
    TransientSoundVolume=3.0000000
    CollisionRadius=160.0000000
    CollisionHeight=160.0000000
    bCollideActors=true
    bBlockActors=true
    bBlockPlayers=true
    NetPriority=2.7000000
}