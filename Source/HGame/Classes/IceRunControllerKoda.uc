class IceRunControllerKoda extends IceRunControllerBear
    notplaceable;

var array<Actor> PickupsArray;
var int PickupsCount;
var Actor PickupGoal;
var bool bTouchingKenai;
var float fSpeedAdjustment;
var bool bKenaiInFront;
var Kenai KenaiBear;
var IceRunController KenaiIceRunController;
var float fRandomMoveX;
var float fCollideObjectTimer;
var float fDist;

function OnArrivedAtPathPoint(InterpolationPoint IP)
{
    SetNextIceRunPickupGoal();
    super(AttachedToTargetController).OnArrivedAtPathPoint(IP);
    return;
}

function InitPickupsArray()
{
    local BearsPickups A;

    PickupsCount = 0;
    // End:0x30
    foreach AllActors(Class'HGame.BearsPickups', A)
    {
        PickupsArray[PickupsCount] = A;
        PickupsCount++;        
    }    
    return;
}

function SetNextIceRunPickupGoal()
{
    local int I;
    local float D, nextD;
    local Actor A, nextA;
    local float MinDist, maxDist;

    maxDist = 500.0000000;
    MinDist = 0.0000000;
    nextA = none;
    nextD = maxDist;
    InitPickupsArray();
    I = 0;
    J0x35:

    // End:0xDA [Loop If]
    if(I < PickupsCount)
    {
        A = PickupsArray[I];
        // End:0xD0
        if(IsFacing(A))
        {
            D = VSize(bear.Location - A.Location);
            // End:0xD0
            if(((D < maxDist) && D < nextD) && D > MinDist)
            {
                nextD = D;
                nextA = A;
            }
        }
        I++;
        // [Loop Continue]
        goto J0x35;
    }
    // End:0xF3
    if(nextA != none)
    {
        PickupGoal = nextA;        
    }
    else
    {
        PickupGoal = none;
    }
    return;
}

function OnBeginState()
{
    super.OnBeginState();
    KenaiBear = Kenai(bear.LeadChar);
    KenaiIceRunController = KenaiBear.MyIceRunController;
    InitPickupsArray();
    Koda(AttachedActor).SetCollisionSize(17.0000000, 17.0000000);
    return;
}

function OnTick(float DeltaTime)
{
    SetNextIceRunPickupGoal();
    TryToStayNearKenai(DeltaTime);
    super.OnTick(DeltaTime);
    return;
}

event CollideWithObject(Actor collideObject)
{
    super.CollideWithObject(collideObject);
    fCollideObjectTimer = 3.0000000;
    return;
}

function OnTouch(Actor Other)
{
    // End:0x20
    if(Other == bear.LeadChar)
    {
        bTouchingKenai = true;
    }
    super(AttachedToTargetController).OnTouch(Other);
    return;
}

function TryToStayNearKenai(float DeltaTime)
{
    local int iPointDistance;
    local float fAlphaDiff;
    local bool bFoundDistance;
    local int iMaxPoints, iStoreRand;

    iMaxPoints = 5;
    fSpeedAdjustment = 1.0000000;
    bFoundDistance = PathTarget.PointDistanceToPathPawn(KenaiIceRunController.PathTarget, iMaxPoints, iPointDistance, fAlphaDiff);
    // End:0x17C
    if(bFoundDistance)
    {
        // End:0x6D
        if(iPointDistance == 0)
        {
            bKenaiInFront = fAlphaDiff > byte(0);            
        }
        else
        {
            bKenaiInFront = iPointDistance > 0;
        }
        // End:0xF3
        if(bKenaiInFront)
        {
            fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
            // End:0xE5
            if(fDist > byte(500))
            {
                fSpeedAdjustment = 1.0000000 + (fDist / byte(500));                
            }
            else
            {
                fSpeedAdjustment = 1.1000000;
            }            
        }
        else
        {
            fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
            // End:0x179
            if(fDist > byte(200))
            {
                iStoreRand = bool(byte(3) / DeltaTime);
                // End:0x167
                if((Rand(iStoreRand) == 0) && !bWipeout)
                {
                    StartWipeOut();                    
                }
                else
                {
                    fSpeedAdjustment = 200.0000000 / fDist;
                }
            }
        }        
    }
    else
    {
        // End:0x28E
        if(PathTarget.SamePath(KenaiIceRunController.PathTarget))
        {
            bKenaiInFront = PathTarget.FacesPawn(KenaiIceRunController.PathTarget);
            // End:0x239
            if(!bKenaiInFront)
            {
                fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
                // End:0x22B
                if(fDist > byte(500))
                {
                    fSpeedAdjustment = 1.0000000 + (fDist / byte(500));                    
                }
                else
                {
                    fSpeedAdjustment = 1.1000000;
                }                
            }
            else
            {
                fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
                // End:0x28B
                if(fDist > byte(200))
                {
                    fSpeedAdjustment = 200.0000000 / fDist;
                }
            }            
        }
        else
        {
            bKenaiInFront = false;
            fDist = VSize2D(PathTarget.Location - KenaiIceRunController.PathTarget.Location);
        }
    }
    return;
}

function SetOffsetAndSpeed(float DeltaTime)
{
    local Vector vGoal, vTarget, vKoda, vRight, vTargetToGoal, vTargetToRight;

    local float fGoalSize, fKodaTolerance, fKenaiTolerance;
    local bool YAxis, bNoGoal, bMoveForward, bMoveBackward;
    local int iRandomX;

    vKoda = bear.Location;
    vKoda.Z = 0.0000000;
    vTarget = PathTarget.Location;
    vTarget.Z = 0.0000000;
    bMoveForward = false;
    fKenaiTolerance = 120.0000000;
    fRandomMoveX += DeltaTime;
    // End:0x81
    if(fRandomMoveX > 8.0000000)
    {
        fRandomMoveX = 0.0000000;
    }
    // End:0x44D
    if((!bFollowZ && !bHitWall) && fCollideObjectTimer <= byte(0))
    {
        bNoGoal = PickupGoal == none;
        // End:0x2B7
        if(!bNoGoal)
        {
            vGoal = PickupGoal.Location;
            vGoal.Z = 0.0000000;
            fKodaTolerance = bear.CollisionRadius;
            fGoalSize = VSize2D(vGoal - vKoda);
            // End:0x2B7
            if((fGoalSize - fKodaTolerance) > byte(0))
            {
                vTargetToGoal = vGoal - vTarget;
                // End:0x175
                if((vTarget.X == vGoal.X) && vTarget.Y == vGoal.Y)
                {
                    bNoGoal = true;                    
                }
                else
                {
                    vRight.X = 0.0000000;
                    vRight.Y = 100.0000000;
                    vRight.Z = 0.0000000;
                    vTargetToRight = vRight >> PathTarget.Rotation;
                    vTargetToRight.Z = 0.0000000;
                    SetDesiredOffset(true, (vTargetToGoal Dot vTargetToRight) / VSize2D(vTargetToRight));
                    // End:0x215
                    if((GetDesiredOffset(true)) > (GetPathMaxOffset(true)))
                    {
                        SetDesiredOffset(true, GetPathMaxOffset(true));                        
                    }
                    else
                    {
                        // End:0x23A
                        if((GetDesiredOffset(true)) < -GetPathMinOffset(true))
                        {
                            SetDesiredOffset(true, -GetPathMinOffset(true));
                        }
                    }
                    // End:0x288
                    if((GetDesiredOffset(true)) > KenaiIceRunController.GetOffset(true))
                    {
                        // End:0x285
                        if((GetOffset(true)) < KenaiIceRunController.GetOffset(true))
                        {
                            bMoveForward = true;
                            fRandomMoveX = 0.0000000;
                        }                        
                    }
                    else
                    {
                        // End:0x2B7
                        if((GetOffset(true)) > KenaiIceRunController.GetOffset(true))
                        {
                            bMoveForward = true;
                            fRandomMoveX = 0.0000000;
                        }
                    }
                }
            }
        }
        // End:0x31B
        if(bNoGoal)
        {
            // End:0x2FD
            if((GetOffset(true)) > KenaiIceRunController.GetOffset(true))
            {
                SetDesiredOffset(true, KenaiIceRunController.GetOffset(true) + fKenaiTolerance);                
            }
            else
            {
                SetDesiredOffset(true, KenaiIceRunController.GetOffset(true) - fKenaiTolerance);
            }
        }
        // End:0x3AD
        if(bTouchingKenai)
        {
            // End:0x378
            if((GetOffset(true)) < KenaiIceRunController.GetOffset(true))
            {
                SetDesiredOffset(true, GetPathMinOffset(true));
                bTouchingKenai = (KenaiIceRunController.GetOffset(true) - (GetOffset(true))) < fKenaiTolerance;                
            }
            else
            {
                SetDesiredOffset(true, GetPathMaxOffset(true));
                bTouchingKenai = ((GetOffset(true)) - KenaiIceRunController.GetOffset(true)) < fKenaiTolerance;
            }
        }
        // End:0x44D
        if(fRandomMoveX == 0.0000000)
        {
            iRandomX = (Rand(11) * 5) + 50;
            // End:0x3FF
            if(bMoveForward)
            {
                // End:0x3FC
                if(vDesiredOffset.X <= 0.0000000)
                {
                    vDesiredOffset.X = byte(iRandomX);
                }                
            }
            else
            {
                // End:0x41C
                if(Rand(2) == 0)
                {
                    vDesiredOffset.X = 0.0000000;                    
                }
                else
                {
                    // End:0x43A
                    if(Rand(2) == 0)
                    {
                        vDesiredOffset.X = byte(iRandomX);                        
                    }
                    else
                    {
                        vDesiredOffset.X = byte(-iRandomX);
                    }
                }
            }
        }
    }
    // End:0x492
    if(fCollideObjectTimer > byte(0))
    {
        fCollideObjectTimer -= DeltaTime;
        fStrafeSpeed = 1.3000000;
        // End:0x492
        if(fCollideObjectTimer <= byte(0))
        {
            fCollideObjectTimer = 0.0000000;
            fStrafeSpeed = 1.0000000;
        }
    }
    bUseDesiredOffset = true;
    super(AttachedToTargetController).SetOffsetAndSpeed(DeltaTime);
    // End:0x4D0
    if(bTouchingKenai)
    {
        // End:0x4C5
        if(bKenaiInFront)
        {
            fSpeedAdjustment = 1.2000000;            
        }
        else
        {
            fSpeedAdjustment = 0.5000000;
        }
    }
    PathTarget.IPSpeed = (PathTarget.IPSpeed * fSpeedAdjustment) * fSplineSpeedMod;
    return;
}

defaultproperties
{
    fSpeedAdjustment=1.0000000
    JumpLeftAnim="iceslideLeft"
    JumpRightAnim="iceslideRight"
    JumpLoopAnim="iceslideIdle"
    JumpLandAnim="iceslideIdle"
    fStrafeSpeed=1.0000000
    bControlCamera=false
    fAttachedStrafeSpeed=2.0000000
}