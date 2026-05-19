class InterpolationManager extends Info
    native
    notplaceable;

var InterpolationPoint Dest;
var InterpolationPoint Last;
var float PhysAlpha;
var float PhysRate;
var float RemainingPause;
var float StartPause;
var int PauseNum;
var float OldGameSpeed;
var float OldFOVModifier;
var float OldFlashScale;
var Vector OldFlashFog;
var Color OldFogColor;
var float OldFogStart;
var float OldFogEnd;
var Vector MaxOffset;
var Vector MinOffset;
var Vector MaxOffsetNonPenalty;
var Vector MinOffsetNonPenalty;
var Vector TurnRateX;
var Vector TurnRateZ;
var Vector OldDesiredX;
var Vector OldDesiredZ;
var bool bInstantMove;

function PostBeginPlay()
{
    super(Actor).PostBeginPlay();
    // End:0x21
    if(Owner != none)
    {
        Owner.TickParent = self;
    }
    return;
}

function Destroyed()
{
    SetOwner(none);
    return;
}

function SetPause(float F)
{
    RemainingPause = F;
    StartPause = F;
    return;
}

function Init(InterpolationPoint D, float Rate, bool bJumpToStart, optional InterpolationPoint L)
{
    // End:0x19
    if(L != none)
    {
        Last = L;        
    }
    else
    {
        // End:0x54
        if((D.Prev == none) || D.Prev.bEndOfPath)
        {
            Last = none;            
        }
        else
        {
            Last = D.Prev;
        }
    }
    PhysRate = Rate;
    PhysAlpha = 0.0000000;
    RemainingPause = D.Pause[0];
    PauseNum = 0;
    MaxOffset = D.MaxOffset;
    MinOffset = D.MinOffset;
    MaxOffsetNonPenalty = D.MaxOffsetNonPenalty;
    MinOffsetNonPenalty = D.MinOffsetNonPenalty;
    // End:0x11A
    if(bJumpToStart && Last != none)
    {
        Dest = Last;
        InstantMove();
        bInstantMove = false;
    }
    Dest = D;
    SetStartParameters();
    return;
}

function FinishedInterpolation(InterpolationPoint Other)
{
    Owner.FinishedInterpolation(Other);
    Destroy();
    return;
}

function InstantMove()
{
    local Vector Y;
    local Rotator R;

    R = Rotator(Dest.StartControlPoint);
    Owner.SetLocation(Dest.Location);
    // End:0x97
    if(Owner.__NFUN_303__('Pawn'))
    {
        // End:0x94
        if(!Pawn(Owner).bInterpolating_IgnoreRot)
        {
            Owner.SetRotation(R);
            Pawn(Owner).ClientSetLocation(Dest.Location, R);
        }        
    }
    else
    {
        Owner.SetRotation(R);
    }
    GetAxes(Owner.Rotation, OldDesiredX, Y, OldDesiredZ);
    TurnRateX = vect(0.0000000, 0.0000000, 0.0000000);
    TurnRateZ = vect(0.0000000, 0.0000000, 0.0000000);
    UpdateCamera(1.0000000);
    bInstantMove = true;
    return;
}

simulated function SetStartParameters()
{
    local Actor A;

    return;
}

simulated event UpdateCamera(float Pct)
{
    return;
}

defaultproperties
{
    Physics=8
}