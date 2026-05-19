class GridMover extends Mover
    notplaceable;

var() float MoveIncrement;
var() float OmniGridSize;
var() bool bOmniGridMover;
var bool bDoingInterpolation;
var bool bContinueMove;
var float NewMoveIncrement;
var Vector NewStartPosition;
var Vector SavedNormal;

function bool VectorIsZero(Vector V)
{
    return ((V.X == 0.0000000) && V.Y == 0.0000000) && V.Z == 0.0000000;
    return;
}

function Tick(float dtime)
{
    super.Tick(dtime);
    // End:0x76
    if(bDoingInterpolation && !bInterpolating)
    {
        // End:0x6A
        if(bOmniGridMover && !VectorIsZero(HitNormal))
        {
            SavedNormal = HitNormal;
            HitNormal = Vec(0.0000000, 0.0000000, 0.0000000);
            bContinueMove = true;
        }
        GotoState('BumpMove', 'DoneMoving');
    }
    return;
}

function int myRound(float F)
{
    local int Result;

    Result = bool(F);
    return Result;
    return;
}

function Vector GetNewLocation(Vector OldLoc, Vector HitLoc, Vector N)
{
    local Vector V, U, W;
    local float T, q2, R, lv, lv2, vn,
	    c1, c2, A, B, C,
	    D, d2, x1, x2;

    V = OldLoc - HitLoc;
    V.Z = 0.0000000;
    // End:0x7B
    if(VectorIsZero(V))
    {
        W.X = NewMoveIncrement * N.X;
        W.Y = NewMoveIncrement * N.Y;
        W.Z = 0.0000000;        
    }
    else
    {
        lv2 = (V.X * V.X) + (V.Y * V.Y);
        lv = Sqrt(lv2);
        T = Sqrt(((NewMoveIncrement * NewMoveIncrement) / lv2) - byte(1));
        NewMoveIncrement = NewMoveIncrement - lv;
        V.X = V.X / lv;
        V.Y = V.Y / lv;
        q2 = 1.0000000;
        vn = (N.X * V.X) + (N.Y * V.Y);
        R = vn;
        W.Z = 0.0000000;
        // End:0x2DD
        if(N.Y != byte(0))
        {
            c1 = R / N.Y;
            c2 = N.X / N.Y;
            A = 1.0000000 + (c2 * c2);
            B = c1 * c2;
            C = (c1 * c1) - q2;
            d2 = (B * B) - (A * C);
            D = Sqrt(d2);
            x1 = (B + D) / A;
            x2 = (B - D) / A;
            // End:0x296
            if(Abs(V.X - x1) < 0.0100000)
            {
                W.X = x2;                
            }
            else
            {
                W.X = x1;
            }
            W.Y = (vn - (W.X * N.X)) / N.Y;            
        }
        else
        {
            W.X = vn / N.X;
            W.Y = Sqrt(1.0000000 - (W.X * W.X));
            // End:0x34B
            if(V.Y > byte(0))
            {
                W.Y = -W.Y;
            }
        }
    }
    W.X = (W.X * lv) * T;
    W.Y = (W.Y * lv) * T;
    return W;
    return;
}

function NextMove()
{
    local Vector W;

    W = GetNewLocation(NewStartPosition, Location, SavedNormal);
    LogInternal("w             X = " $ string(W.X));
    LogInternal("w             Y = " $ string(W.Y));
    KeyPos[1] = Location - BasePos;
    NewStartPosition = Location;
    KeyPos[1].X += W.X;
    KeyPos[1].Y += W.Y;
    Disable('Bump');
    bDoingInterpolation = true;
    DoOpen();
    return;
}

state() BumpMove
{
    function Bump(Actor Other)
    {
        local Vector Offset, Delta;
        local float Length;

        super(Mover).Bump(Other);
        // End:0x1D
        if(!IsRelevant(Other))
        {
            return;
        }
        SavedTrigger = Other;
        Instigator = Pawn(Other);
        KeyPos[1] = Location - BasePos;
        NewStartPosition = Location;
        NewMoveIncrement = MoveIncrement;
        Offset = Other.Location - Location;
        Length = (Offset.X * Offset.X) + (Offset.Y * Offset.Y);
        Length = Sqrt(Length);
        // End:0x23E
        if(Length > byte(1))
        {
            // End:0x16C
            if(!bOmniGridMover)
            {
                // End:0x12F
                if(Abs(Offset.X) > Abs(Offset.Y))
                {
                    // End:0x119
                    if(Offset.X > byte(0))
                    {
                        KeyPos[1].X -= MoveIncrement;                        
                    }
                    else
                    {
                        KeyPos[1].X += MoveIncrement;
                    }                    
                }
                else
                {
                    // End:0x156
                    if(Offset.Y > byte(0))
                    {
                        KeyPos[1].Y -= MoveIncrement;                        
                    }
                    else
                    {
                        KeyPos[1].Y += MoveIncrement;
                    }
                }                
            }
            else
            {
                Delta.X = (Offset.X * MoveIncrement) / Length;
                Delta.Y = (Offset.Y * MoveIncrement) / Length;
                KeyPos[1].X -= Delta.X;
                KeyPos[1].Y -= Delta.Y;
                KeyPos[1].X = OmniGridSize * byte(myRound(KeyPos[1].X / OmniGridSize));
                KeyPos[1].Y = OmniGridSize * byte(myRound(KeyPos[1].Y / OmniGridSize));
            }
        }
        GotoState('BumpMove', 'Move');
        return;
    }
Move:

    Disable('Bump');
    bDoingInterpolation = true;
    // End:0x2B
    if(DelayTime > byte(0))
    {
        bDelaying = true;
        Sleep(DelayTime);
    }
    DoOpen();
    __NFUN_301__();
DoneMoving:


    bDoingInterpolation = false;
    __NFUN_568__(MoveAmbientSound, 1);
    FinishedOpening();
    KeyNum = 0;
    PrevKeyNum = 0;
    Sleep(StayOpenTime);
    // End:0x74
    if(bTriggerOnceOnly)
    {
        GotoState('None');
    }
    Enable('Bump');
    // End:0x93
    if(bContinueMove)
    {
        bContinueMove = false;
        GotoState('ContinueMove');
    }
    stop;                
}

state ContinueMove
{Begin:

    NextMove();
    __NFUN_301__();
    stop;        
}

defaultproperties
{
    MoveIncrement=64.0000000
    OmniGridSize=2.0000000
    StayOpenTime=0.0000000
    InitialState="BumpMove"
    eVulnerableToSpell=13
    CollisionRadius=55.0000000
    CollisionHeight=48.0000000
    bCollideWorld=true
    bProjTarget=true
}