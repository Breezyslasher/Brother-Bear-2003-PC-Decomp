class InterpolationPoint extends Keypoint
    native
    notplaceable;

struct SwitchInfo
{
    var() float Chance;
    var() name PathName;
    var() int PathPosition;
};

struct SwitchInfo_Priv
{
    var InterpolationPoint Next;
};

var() int Position;
var() bool bEndOfPath;
var() bool bInstantNextPath;
var() bool bFaceMoveDirection;
var bool bRollIntoTurn;
var bool bSmoothPath;
var() bool bConstantSpeed;
var bool bTurnChange;
var float Pause[8];
var name ViewTargetTag[8];
var() bool bNewRotationSmoothing;
var transient Actor ViewTarget[8];
var float GameSpeed[8];
var float FovModifier[8];
var() float ScreenFlashScale[8];
var() Vector ScreenFlashFog[8];
var() name Events[8];
var() byte NonLinearEffect[8];
var InterpolationPoint Prev;
var InterpolationPoint Next;
var() Vector StartControlPoint;
var() Vector EndControlPoint;
var() Color DistanceFogColor;
var() float DistanceFogStart;
var() float DistanceFogEnd;
var() float Smoothing;
var() float DesiredSpeed;
var float PathDist;
var(SplineActions) name PatrolAnim;
var(SplineActions) float TweenTime;
var(SplineActions) Sound PatrolSound;
var(SplineActions) float PauseTime;
var(SplineActions) name PauseAnim;
var(SplineActions) bool bUseLookDir;
var(SplineActions) name EventToSend;
var(SplineActions) bool bDestroyPawn;
var() SwitchInfo Switches_Forward[8];
var() SwitchInfo Switches_Reverse[8];
var SwitchInfo_Priv Switches_Forward_Priv[8];
var SwitchInfo_Priv Switches_Reverse_Priv[8];
var() Vector MaxPenalty;
var() Vector MinPenalty;
var() Vector MaxOffset;
var() Vector MinOffset;
var() Vector MaxOffsetNonPenalty;
var() Vector MinOffsetNonPenalty;

simulated function BeginPlay()
{
    local int I;
    local InterpolationPoint Current;
    local name SwitchPathName;

    super(Actor).BeginPlay();
    // End:0x8D
    foreach AllActors(Class'Engine.InterpolationPoint', Current, Tag)
    {
        // End:0x8C
        if((Current.Position > Position) && (Next == none) || Next.Position > Current.Position)
        {
            Next = Current;
            // End:0x8C
            if(Next.Position == (Position + 1))
            {
                // End:0x8D
                break;
            }
        }        
    }    
    // End:0x100
    if(Next == none)
    {
        // End:0xFF
        foreach AllActors(Class'Engine.InterpolationPoint', Current, Tag)
        {
            // End:0xFE
            if((Next == none) || Next.Position > Current.Position)
            {
                Next = Current;
                // End:0xFE
                if(Next.Position == 0)
                {
                    // End:0xFF
                    break;
                }
            }            
        }        
    }
    // End:0x11B
    if(Next != none)
    {
        Next.Prev = self;
    }
    I = 0;
    J0x122:

    // End:0x256 [Loop If]
    if(I < 8)
    {
        // End:0x24C
        if(Switches_Forward[I].Chance > 0.0000000)
        {
            SwitchPathName = Switches_Forward[I].PathName;
            // End:0x190
            if((SwitchPathName == 'None') && Switches_Forward[I].PathPosition > 0)
            {
                SwitchPathName = Tag;
            }
            // End:0x24B
            foreach AllActors(Class'Engine.InterpolationPoint', Current, SwitchPathName)
            {
                // End:0x24A
                if((Current.Position >= Switches_Forward[I].PathPosition) && (Switches_Forward_Priv[I].Next == none) || Current.Position < Switches_Forward_Priv[I].Next.Position)
                {
                    Switches_Forward_Priv[I].Next = Current;
                    // End:0x24A
                    if(Current.Position == Switches_Forward[I].PathPosition)
                    {
                        // End:0x24B
                        break;
                    }
                }                
            }            
        }
        ++I;
        // [Loop Continue]
        goto J0x122;
    }
    I = 0;
    J0x25D:

    // End:0x391 [Loop If]
    if(I < 8)
    {
        // End:0x387
        if(Switches_Reverse[I].Chance > 0.0000000)
        {
            SwitchPathName = Switches_Forward[I].PathName;
            // End:0x2CB
            if((SwitchPathName == 'None') && Switches_Reverse[I].PathPosition > 0)
            {
                SwitchPathName = Tag;
            }
            // End:0x386
            foreach AllActors(Class'Engine.InterpolationPoint', Current, SwitchPathName)
            {
                // End:0x385
                if((Current.Position <= Switches_Reverse[I].PathPosition) && (Switches_Reverse_Priv[I].Next == none) || Current.Position > Switches_Reverse_Priv[I].Next.Position)
                {
                    Switches_Reverse_Priv[I].Next = Current;
                    // End:0x385
                    if(Current.Position == Switches_Reverse[I].PathPosition)
                    {
                        // End:0x386
                        break;
                    }
                }                
            }            
        }
        ++I;
        // [Loop Continue]
        goto J0x25D;
    }
    // End:0x3C2
    if((Events[0] == 'None') || Events[0] == 'None')
    {
        Events[0] = Event;
    }
    // End:0x3FA
    if(((bFaceMoveDirection || ViewTargetTag[0] != 'None') || Prev == none) || Next == none)
    {
        return;
    }
    // End:0x45A
    if(((Next.bFaceMoveDirection || Next.ViewTargetTag[0] != 'None') || Prev.bFaceMoveDirection) || Prev.ViewTargetTag[0] != 'None')
    {
        return;
    }
    I = 0;
    J0x461:

    // End:0x495 [Loop If]
    if(I < 8)
    {
        GameSpeed[I] = FMax(GameSpeed[I], 0.2000000);
        I++;
        // [Loop Continue]
        goto J0x461;
    }
    bTurnChange = ((PlusDir(Next.Rotation.Yaw, Rotation.Yaw)) != (PlusDir(Rotation.Yaw, Prev.Rotation.Yaw))) || (PlusDir(Next.Rotation.Pitch, Rotation.Pitch)) != (PlusDir(Rotation.Pitch, Prev.Rotation.Pitch));
    return;
}

function bool PlusDir(int A, int B)
{
    A = A & 65535;
    B = B & 65535;
    // End:0x4E
    if(Abs(byte(A - B)) > byte(32768))
    {
        return (A - B) < 0;
    }
    return (A - B) > 0;
    return;
}

function InterpolationPoint DetermineNextDestination(bool bForward)
{
    local float fRandChoice, fTotalChance;
    local int iChoice, I;

    fRandChoice = FRand();
    // End:0x103
    if(bForward)
    {
        // End:0x5C
        if(bEndOfPath)
        {
            fTotalChance = 0.0000000;
            I = 0;
            J0x2C:

            // End:0x59 [Loop If]
            if(I < 8)
            {
                fTotalChance += Switches_Forward[I].Chance;
                ++I;
                // [Loop Continue]
                goto J0x2C;
            }            
        }
        else
        {
            fTotalChance = 100.0000000;
        }
        fRandChoice *= fTotalChance;
        I = 0;
        J0x7A:

        // End:0xEC [Loop If]
        if(I < 8)
        {
            // End:0xB1
            if(fRandChoice < Switches_Forward[I].Chance)
            {
                return Switches_Forward_Priv[I].Next;
            }
            fRandChoice -= Switches_Forward[I].Chance;
            // End:0xE2
            if(fRandChoice < 0.0000000)
            {
                fRandChoice = 0.0000000;
            }
            ++I;
            // [Loop Continue]
            goto J0x7A;
        }
        // End:0xFA
        if(bEndOfPath)
        {
            return none;            
        }
        else
        {
            return Next;
        }        
    }
    else
    {
        // End:0x164
        if((Prev == none) || Prev.bEndOfPath)
        {
            fTotalChance = 0.0000000;
            I = 0;
            J0x134:

            // End:0x161 [Loop If]
            if(I < 8)
            {
                fTotalChance += Switches_Reverse[I].Chance;
                ++I;
                // [Loop Continue]
                goto J0x134;
            }            
        }
        else
        {
            fTotalChance = 100.0000000;
        }
        fRandChoice *= fTotalChance;
        I = 0;
        J0x182:

        // End:0x1F4 [Loop If]
        if(I < 8)
        {
            // End:0x1B9
            if(fRandChoice < Switches_Reverse[I].Chance)
            {
                return Switches_Reverse_Priv[I].Next;
            }
            fRandChoice -= Switches_Reverse[I].Chance;
            // End:0x1EA
            if(fRandChoice < 0.0000000)
            {
                fRandChoice = 0.0000000;
            }
            ++I;
            // [Loop Continue]
            goto J0x182;
        }
        // End:0x218
        if((Prev == none) || Prev.bEndOfPath)
        {
            return none;            
        }
        else
        {
            return Prev;
        }
    }
    return;
}

function bool UsingPauses()
{
    // End:0x5B
    if((((((((Pause[0] + Pause[1]) + Pause[2]) + Pause[3]) + Pause[4]) + Pause[5]) + Pause[6]) + Pause[7]) > 0.0000000)
    {
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

simulated event InterpolateEnd(InterpolationManager Other, bool bForward)
{
    local InterpolationPoint Dest;

    // End:0x43
    if(Pawn(Other.Owner) != none)
    {
        // End:0x43
        if(!Pawn(Other.Owner).PawnAtInterpolationPoint(self, Other))
        {
            return;
        }
    }
    // End:0xE0
    if(UsingPauses())
    {
        TriggerEvent(Events[Other.PauseNum], self, Other.Owner.Instigator);
        // End:0xDD
        if(Pause[Other.PauseNum] > byte(0))
        {
            Other.SetPause(Pause[Other.PauseNum]);
            Other.PauseNum++;
            Other.SetStartParameters();
            return;
        }        
    }
    else
    {
        TriggerAllEvents(Other.Owner.Instigator);
    }
    Other.Last = self;
    Dest = DetermineNextDestination(bForward);
    Other.PauseNum = 0;
    Other.Dest = Dest;
    // End:0x161
    if(Dest == none)
    {
        Other.FinishedInterpolation(self);        
    }
    else
    {
        Other.SetStartParameters();
        // End:0x1AB
        if(Dest.bInstantNextPath)
        {
            Other.InstantMove();
            Dest.InterpolateEnd(Other, bForward);
        }
    }
    return;
}

function TriggerAllEvents(Pawn Instigator)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x34 [Loop If]
    if(I < 8)
    {
        TriggerEvent(Events[I], self, Instigator);
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

defaultproperties
{
    bFaceMoveDirection=true
    bSmoothPath=true
    bConstantSpeed=true
    bNewRotationSmoothing=true
    GameSpeed(0)=1.0000000
    GameSpeed(1)=1.0000000
    GameSpeed(2)=1.0000000
    GameSpeed(3)=1.0000000
    GameSpeed(4)=1.0000000
    GameSpeed(5)=1.0000000
    GameSpeed(6)=1.0000000
    GameSpeed(7)=1.0000000
    FovModifier(0)=1.0000000
    FovModifier(1)=1.0000000
    FovModifier(2)=1.0000000
    FovModifier(3)=1.0000000
    FovModifier(4)=1.0000000
    FovModifier(5)=1.0000000
    FovModifier(6)=1.0000000
    FovModifier(7)=1.0000000
    ScreenFlashScale(0)=1.0000000
    ScreenFlashScale(1)=1.0000000
    ScreenFlashScale(2)=1.0000000
    ScreenFlashScale(3)=1.0000000
    ScreenFlashScale(4)=1.0000000
    ScreenFlashScale(5)=1.0000000
    ScreenFlashScale(6)=1.0000000
    ScreenFlashScale(7)=1.0000000
    StartControlPoint=(X=200.0000000,Y=200.0000000,Z=0.0000000)
    EndControlPoint=(X=-200.0000000,Y=-200.0000000,Z=0.0000000)
    Smoothing=1.0000000
    DesiredSpeed=150.0000000
    TweenTime=0.2000000
    bDirectional=true
    Texture=Texture'Engine.S_Interp'
}