class SelectionDirector extends Director
    notplaceable;

var() Class<ParticleFX> HighlightParticleClass[2];
var() float HighlightRadius;
var Pawn HighlightActorList[32];
var int HighlightActorListCount;
var() Class<ParticleFX> SelectedParticleClass[2];
var() Vector SelectedParticleOffset[2];
var ParticleFX SelectedParticleFX[2];
var Pawn SelectedPawn;
var() float SelectedRadius;
var() float ParticleFadeTime;

function Tick(float deltaT)
{
    HighlightNearbyClickableActors(deltaT);
    return;
}

function OnActionKeyPressed()
{
    super.OnActionKeyPressed();
    return;
}

function bool IsNotInHighlightList(Pawn A)
{
    return (GetHighlightListIndex(A)) == -1;
    return;
}

function int GetHighlightListIndex(Pawn A)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x3B [Loop If]
    if(I < HighlightActorListCount)
    {
        // End:0x31
        if(A == HighlightActorList[I])
        {
            return I;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return -1;
    return;
}

function AddToHighlightList(Pawn A)
{
    // End:0x26
    if(IsNotInHighlightList(A))
    {
        HighlightActorList[HighlightActorListCount] = A;
        HighlightActorListCount++;
    }
    return;
}

function RemoveFromHighlightList(Pawn A)
{
    local int I;

    I = GetHighlightListIndex(A);
    // End:0x51
    if(I > -1)
    {
        HighlightActorList[I] = HighlightActorList[HighlightActorListCount - 1];
        HighlightActorList[HighlightActorListCount - 1] = none;
        HighlightActorListCount--;
    }
    return;
}

function ClearHighlightList()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x2A [Loop If]
    if(I < 32)
    {
        HighlightActorList[I] = none;
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    HighlightActorListCount = 0;
    return;
}

function ClearUnHighlightedActors()
{
    local Pawn p;

    p = Level.SpecialPawnList;
    J0x14:

    // End:0x64 [Loop If]
    if(p != none)
    {
        // End:0x4D
        if((IsClickableActor(p)) && IsNotInHighlightList(p))
        {
            RemoveHighlightParticleFX(p, ParticleFadeTime);
        }
        p = p.nextSpecialPawn;
        // [Loop Continue]
        goto J0x14;
    }
    return;
}

function ClearSelectedPawn()
{
    SelectedPawn = none;
    return;
}

function ClearUnSelectedPawn()
{
    local Pawn A;
    local bool bCurrentSelectedPawnExists;

    // End:0xEF
    if(SelectedParticleFXExists())
    {
        A = Level.SpecialPawnList;
        J0x1D:

        // End:0x85 [Loop If]
        if(A != none)
        {
            // End:0x6E
            if(IsClickableActor(A))
            {
                // End:0x66
                if(A != SelectedPawn)
                {
                    // End:0x63
                    if(SelectedParticleFXIsOn(A))
                    {
                        RemoveSelectedParticleFX(A, ParticleFadeTime);
                    }                    
                }
                else
                {
                    bCurrentSelectedPawnExists = true;
                }
            }
            A = A.nextSpecialPawn;
            // [Loop Continue]
            goto J0x1D;
        }
        // End:0xEF
        if(!bCurrentSelectedPawnExists)
        {
            RemoveSelectedParticleFX(SelectedPawn, 0.0000000);
            // End:0xC4
            if(SelectedParticleFX[0] != none)
            {
                SelectedParticleFX[0].Destroy();
                SelectedParticleFX[0] = none;
            }
            // End:0xE8
            if(SelectedParticleFX[1] != none)
            {
                SelectedParticleFX[1].Destroy();
                SelectedParticleFX[1] = none;
            }
            SelectedPawn = none;
        }
    }
    return;
}

function AddHighlightParticleFX(Pawn A)
{
    AddToHighlightList(A);
    // End:0x69
    if(!HighlightParticleFXIsOn(A))
    {
        HPawn(A).attachedParticleClass[0] = HighlightParticleClass[0];
        HPawn(A).attachedParticleClass[1] = HighlightParticleClass[1];
        HPawn(A).CreateAttachedParticleFX();
    }
    return;
}

function RemoveHighlightParticleFX(Pawn A, float Time)
{
    HPawn(A).killAttachedParticleFX(Time);
    HPawn(A).attachedParticleClass[0] = none;
    HPawn(A).attachedParticleClass[1] = none;
    return;
}

function bool HighlightParticleFXIsOn(Pawn A)
{
    // End:0x1D
    if(HPawn(A).attachedParticleClass[0] != none)
    {
        return true;
    }
    // End:0x3A
    if(HPawn(A).attachedParticleClass[1] != none)
    {
        return true;
    }
    return false;
    return;
}

function bool SelectedParticleFXExists()
{
    return (SelectedParticleFX[0] != none) || SelectedParticleFX[1] != none;
    return;
}

function bool SelectedParticleFXIsOn(Actor A)
{
    // End:0x2B
    if((SelectedParticleFX[0] != none) && SelectedParticleFX[0].Owner == A)
    {
        return true;
    }
    // End:0x56
    if((SelectedParticleFX[1] != none) && SelectedParticleFX[1].Owner == A)
    {
        return true;
    }
    return false;
    return;
}

function bool AddSelectedParticleFX(Actor attachActor)
{
    local int I;
    local bool bAdded;

    bAdded = false;
    // End:0x152
    if(!SelectedParticleFXIsOn(attachActor))
    {
        I = 0;
        J0x1F:

        // End:0x152 [Loop If]
        if(I < 2)
        {
            // End:0x148
            if(SelectedParticleClass[I] != none)
            {
                // End:0x148
                if(SelectedParticleFX[I] == none)
                {
                    LogInternal("AddSelectedParticleFX " $ string(attachActor));
                    SelectedParticleFX[I] = ParticleFX(FancySpawn(SelectedParticleClass[I], attachActor,, attachActor.Location + SelectedParticleOffset[I]));
                    SelectedParticleFX[I].SetRotation(SelectedParticleClass[I].default.Rotation);
                    SelectedParticleFX[I].SetPhysics(11);
                    // End:0x140
                    if(SelectedParticleOffset[I] != vect(0.0000000, 0.0000000, 0.0000000))
                    {
                        SelectedParticleFX[I].bTrailerPrePivot = true;
                        SelectedParticleFX[I].PrePivot = SelectedParticleOffset[I];
                    }
                    bAdded = true;
                }
            }
            I++;
            // [Loop Continue]
            goto J0x1F;
        }
    }
    return bAdded;
    return;
}

function bool RemoveSelectedParticleFX(Actor attachActor, optional float fadetime)
{
    local int I;
    local bool bRemoved;

    bRemoved = false;
    I = 0;
    J0x0F:

    // End:0x11D [Loop If]
    if(I < 2)
    {
        // End:0x113
        if((SelectedParticleClass[I] != none) && SelectedParticleFX[I] != none)
        {
            // End:0x113
            if(SelectedParticleFX[I].Owner == attachActor)
            {
                LogInternal("RemoveSelectedParticleFX " $ string(attachActor));
                SelectedParticleFX[I].ParticlesPerSec.Base = 0.0000000;
                SelectedParticleFX[I].Lifetime.Base = 0.0000000;
                // End:0xE4
                if(fadetime == 0.0000000)
                {
                    SelectedParticleFX[I].Destroy();                    
                }
                else
                {
                    SelectedParticleFX[I].LifeSpan = fadetime;
                }
                SelectedParticleFX[I] = none;
                bRemoved = true;
            }
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    return bRemoved;
    return;
}

function HighlightNearbyClickableActors(float deltaT)
{
    local Pawn PrevSelectedPawn, NearbyPawn;
    local bool bSelectedByTrace;

    PrevSelectedPawn = SelectedPawn;
    ClearUnHighlightedActors();
    ClearUnSelectedPawn();
    ClearHighlightList();
    ClearSelectedPawn();
    SetSelectedPawnByTrace();
    // End:0x3F
    if(SelectedPawn != none)
    {
        bSelectedByTrace = true;        
    }
    else
    {
        bSelectedByTrace = false;
    }
    NearbyPawn = Level.SpecialPawnList;
    J0x5B:

    // End:0xEF [Loop If]
    if(NearbyPawn != none)
    {
        // End:0xD8
        if(VSize(NearbyPawn.Location - Level.PlayerHeroActor.Location) <= HighlightRadius)
        {
            // End:0xD8
            if(IsClickableActor(NearbyPawn))
            {
                // End:0xC1
                if(NearbyPawn != PrevSelectedPawn)
                {
                    AddHighlightParticleFX(NearbyPawn);
                }
                // End:0xD8
                if(bSelectedByTrace == false)
                {
                    SetSelectedPawnByDistance(NearbyPawn);
                }
            }
        }
        NearbyPawn = NearbyPawn.nextSpecialPawn;
        // [Loop Continue]
        goto J0x5B;
    }
    // End:0x105
    if(SelectedPawn != none)
    {
        AddSelectedParticleFX(SelectedPawn);
    }
    return;
}

function SetSelectedPawnByTrace()
{
    local Actor HitActor;
    local Vector vHitLocation, vHitNormal, vEnd, vStart, vForward, vSide,
	    vUp;

    GetAxes(Level.PlayerHeroActor.Rotation, vForward, vSide, vUp);
    vStart = Level.PlayerHeroActor.Location;
    vEnd = vStart + (vForward * SelectedRadius);
    // End:0xBF
    foreach TraceActors(Class'Engine.Actor', HitActor, vHitLocation, vHitNormal, vEnd, vStart)
    {
        // End:0xAD
        if(!IsClickableActor(HitActor) || HitActor == Level)
        {
            HitActor = none;
            // End:0xBF
            break;
        }
        // End:0xBE
        if(IsClickableActor(HitActor))
        {
            // End:0xBF
            break;
        }        
    }    
    // End:0xDB
    if(HitActor != none)
    {
        SelectedPawn = Pawn(HitActor);
    }
    return;
}

function bool SetSelectedPawnByDistance(Pawn NearbyPawn)
{
    local float fHeroToPawnCosineAngle;

    // End:0x4C
    if(NearbyPawn != SelectedPawn)
    {
        // End:0x4C
        if(IsBetterSelectedPawnByDistance(NearbyPawn))
        {
            fHeroToPawnCosineAngle = CosAngleBetweenHero(NearbyPawn);
            // End:0x3F
            if(fHeroToPawnCosineAngle > 0.0000000)
            {
                return false;
            }
            SelectedPawn = NearbyPawn;
            return true;
        }
    }
    return false;
    return;
}

function bool SetSelectedPawnByAngle(Pawn NearbyPawn)
{
    // End:0x2A
    if(NearbyPawn != SelectedPawn)
    {
        // End:0x2A
        if(IsBetterSelectedPawnByAngle(NearbyPawn))
        {
            SelectedPawn = NearbyPawn;
            return true;
        }
    }
    return false;
    return;
}

function bool IsBetterSelectedPawnByDistance(Pawn NearbyPawn)
{
    local Vector vHeroToActor, vHeroToSelectedPawn;
    local float fHeroToActor, fHeroToSelectedPawn;

    vHeroToActor = NearbyPawn.Location - Level.PlayerHeroActor.Location;
    fHeroToActor = VSize2D(vHeroToActor);
    // End:0x4F
    if(fHeroToActor > SelectedRadius)
    {
        return false;
    }
    // End:0x5C
    if(SelectedPawn == none)
    {
        return true;
    }
    vHeroToSelectedPawn = SelectedPawn.Location - Level.PlayerHeroActor.Location;
    fHeroToSelectedPawn = VSize2D(vHeroToSelectedPawn);
    // End:0xAB
    if(fHeroToSelectedPawn > SelectedRadius)
    {
        return true;
    }
    return fHeroToActor < fHeroToSelectedPawn;
    return;
}

function bool IsBetterSelectedPawnByAngle(Pawn NearbyPawn)
{
    local float fHeroToPawnCosineAngle, fHeroToSelectedPawnCosineAngle;
    local Vector vHeroToPawn, vHeroToSelectedPawn;
    local float fHeroToPawn, fHeroToSelectedPawn;

    vHeroToPawn = NearbyPawn.Location - Level.PlayerHeroActor.Location;
    fHeroToPawn = VSize2D(vHeroToPawn);
    // End:0x4F
    if(fHeroToPawn > SelectedRadius)
    {
        return false;
    }
    fHeroToPawnCosineAngle = CosAngleBetweenHero(NearbyPawn);
    // End:0x71
    if(fHeroToPawnCosineAngle > 0.0000000)
    {
        return false;
    }
    // End:0x7E
    if(SelectedPawn == none)
    {
        return true;
    }
    fHeroToSelectedPawnCosineAngle = CosAngleBetweenHero(SelectedPawn);
    // End:0xA0
    if(fHeroToSelectedPawnCosineAngle > 0.0000000)
    {
        return true;
    }
    return fHeroToPawnCosineAngle < fHeroToSelectedPawnCosineAngle;
    return;
}

function float CosAngleBetweenHero(Actor aTarget)
{
    local float fDotProduct;
    local Vector vTargetDir, vForward, vSide, vUp;

    GetAxes(Level.PlayerHeroActor.Rotation, vForward, vSide, vUp);
    vTargetDir = Normal((Level.PlayerHeroActor.Location - (vForward * byte(5))) - aTarget.Location);
    fDotProduct = vForward Dot vTargetDir;
    return fDotProduct;
    return;
}

function bool IsClickableActor(Actor A)
{
    local int pIndex;

    return ((!A.bHidden && A.__NFUN_303__('HPawn')) && HPawn(A).bClickableHPawn) && HPawn(A).bClickableActive;
    return;
}

function OnTouchEvent(Pawn Subject, Actor Object)
{
    return;
}

function OnUnTouchEvent(Pawn Subject, Actor Object)
{
    return;
}

function OnBumpEvent(Pawn Subject, Actor Object)
{
    return;
}

function OnHitEvent(Pawn Subject)
{
    return;
}

function OnTakeDamage(Pawn Subject, int Damage, Pawn InstigatedBy, name DamageType)
{
    return;
}

function OnPlayerTravelPostAccept()
{
    return;
}

function OnPlayerDying()
{
    return;
}

function OnPlayersDeath()
{
    return;
}

defaultproperties
{
    HighlightRadius=500.0000000
    SelectedRadius=400.0000000
    ParticleFadeTime=1.0000000
}