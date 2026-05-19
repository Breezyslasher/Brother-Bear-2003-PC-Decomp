class PathPawn extends HPawn
    config;

var InterpolationManager IM;
var InterpolationPoint CurrentIP;
var(Pathing) name PathStart;
var Vector StartLocation;
var bool bReachedEndOfPath;

event PostBeginPlay()
{
    local InterpolationPoint I;

    super.PostBeginPlay();
    I = FindPointOnPath(PathStart, 0);
    // End:0x37
    if(I != none)
    {
        StartLocation = I.Location;
    }
    return;
}

function Start(optional bool bJumpToStart)
{
    LogInternal(">>>>>>>>>Start() PathStart" $ string(PathStart));
    FlyOnPath(PathStart, 0, bJumpToStart);
    return;
}

function StartAtPoint(InterpolationPoint IP, optional bool bJumpToStart)
{
    LogInternal(">>>>>>>>>StartAtPoint() IP" $ string(IP));
    FlyOnPathAtPoint(IP, bJumpToStart);
    return;
}

function bool ReachedEndOfPath()
{
    return bReachedEndOfPath;
    return;
}

function bool PawnAtInterpolationPoint(InterpolationPoint IPoint, InterpolationManager IManager)
{
    CurrentIP = IPoint;
    return super(Pawn).PawnAtInterpolationPoint(IPoint, IManager);
    return;
}

event FinishedInterpolation(InterpolationPoint Other)
{
    super(Actor).FinishedInterpolation(Other);
    bReachedEndOfPath = true;
    GetOffPath();
    return;
}

function FlyOnPath(name Path, optional int StartPoint, optional bool bJumpToStart)
{
    local InterpolationPoint I;

    // End:0x3B
    if(Path != 'None')
    {
        I = FindPointOnPath(Path, StartPoint);
        // End:0x3B
        if(I != none)
        {
            FlyOnPathAtPoint(I);
        }
    }
    return;
}

function FlyOnPathAtPoint(InterpolationPoint IP, optional bool bJumpToStart)
{
    local InterpolationPoint I;

    CurrentIP = IP;
    // End:0xB5
    if(IP != none)
    {
        SetLocation(IP.Location);
        SetRotation(Rotator(IP.StartControlPoint));
        SetCollisionSize(0.0000000, 0.0000000);
        SetCollision(false, false, false);
        bCollideWorld = false;
        bInterpolating = true;
        SetPhysics(0);
        IM = __NFUN_278__(Class'Engine.InterpolationManager', self);
        IM.Init(IP.Next, 1.0000000, bJumpToStart);
        bReachedEndOfPath = false;
        IP.InterpolateEnd(IM, true);
    }
    // End:0x13F
    if(IM == none)
    {
        LogInternal((string(Name) $ " couldn't find point ") $ string(IP));
        // End:0x13E
        foreach AllActors(Class'Engine.InterpolationPoint', I)
        {
            LogInternal((((("i " $ string(I)) $ " Tag ") $ string(I.Tag)) $ " Event ") $ string(I.Event));            
        }        
    }
    LogInternal((((string(Name) $ " Started interpolation with ") $ string(IM.Name)) $ ":") $ string(IM));
    return;
}

function GetOffPath()
{
    // End:0x3D
    if(IM != none)
    {
        TickParent = none;
        IM.SetOwner(none);
        IM.Destroy();
        IM = none;
        IPSpeed = 0.0000000;
    }
    return;
}

function InterpolationPoint FindPointOnPath(name Path, optional int PointToFind)
{
    local InterpolationPoint IP, FoundIP;

    FoundIP = none;
    // End:0x8C
    foreach AllActors(Class'Engine.InterpolationPoint', IP, Path)
    {
        // End:0x45
        if(IP.Position == PointToFind)
        {
            FoundIP = IP;
            // End:0x8C
            break;
            // End:0x8B
            continue;
        }
        // End:0x8B
        if((PointToFind == 0) && (FoundIP == none) || IP.Position < FoundIP.Position)
        {
            FoundIP = IP;
        }        
    }    
    return FoundIP;
    return;
}

function bool SamePath(PathPawn PPawn)
{
    // End:0x67
    if((PPawn.CurrentIP != none) && CurrentIP != none)
    {
        // End:0x3B
        if(PPawn.CurrentIP == CurrentIP)
        {
            return true;
        }
        // End:0x67
        if(PPawn.CurrentIP.Tag == CurrentIP.Tag)
        {
            return true;
        }
    }
    return false;
    return;
}

function bool FacesPawn(PathPawn PPawn)
{
    local float fDotProduct;
    local Vector vTargetDir, vForward, vSide, vUp;

    vTargetDir = Normal(PPawn.Location - Location);
    GetAxes(Rotation, vForward, vSide, vUp);
    fDotProduct = vForward Dot vTargetDir;
    return fDotProduct < 0.0000000;
    return;
}

function bool PointDistanceToPathPawn(PathPawn PPawn, int iMaxPoints, out int iPointCount, out float fAlphaDiff)
{
    local int iCount;
    local array<InterpolationPoint> pointsVisited;
    local int iPointsVisited;

    iPointCount = 0;
    fAlphaDiff = 0.0000000;
    // End:0x65
    if(((((PPawn == none) || PPawn.IM == none) || IM == none) || CurrentIP == none) || PPawn.CurrentIP == none)
    {
        return false;
    }
    // End:0x1A4
    if(SamePath(PPawn))
    {
        pointsVisited[iPointsVisited] = CurrentIP;
        iPointsVisited++;
        // End:0x126
        if(PPawn.CurrentIP.Position > CurrentIP.Position)
        {
            // End:0x123
            if(ForwardPointDistance(CurrentIP, PPawn.CurrentIP, iMaxPoints, iPointCount, pointsVisited, iPointsVisited))
            {
                // End:0x123
                if(iPointsVisited < iMaxPoints)
                {
                    fAlphaDiff = PPawn.IM.PhysAlpha - IM.PhysAlpha;
                    return true;
                }
            }            
        }
        else
        {
            // End:0x1A1
            if(ReversePointDistance(CurrentIP, PPawn.CurrentIP, iMaxPoints, iPointCount, pointsVisited, iPointsVisited))
            {
                // End:0x1A1
                if(iPointsVisited < iMaxPoints)
                {
                    fAlphaDiff = PPawn.IM.PhysAlpha - IM.PhysAlpha;
                    iPointCount = -iPointCount;
                    return true;
                }
            }
        }        
    }
    else
    {
        pointsVisited[iPointsVisited] = CurrentIP;
        iPointsVisited++;
        // End:0x22A
        if(ForwardPointDistance(CurrentIP, PPawn.CurrentIP, iMaxPoints, iPointCount, pointsVisited, iPointsVisited))
        {
            // End:0x22A
            if(iPointsVisited < iMaxPoints)
            {
                fAlphaDiff = PPawn.IM.PhysAlpha - IM.PhysAlpha;
                return true;
            }
        }
        // End:0x2A5
        if(ReversePointDistance(CurrentIP, PPawn.CurrentIP, iMaxPoints, iPointCount, pointsVisited, iPointsVisited))
        {
            // End:0x2A5
            if(iPointsVisited < iMaxPoints)
            {
                fAlphaDiff = PPawn.IM.PhysAlpha - IM.PhysAlpha;
                iPointCount = -iPointCount;
                return true;
            }
        }
    }
    return false;
    return;
}

function bool ForwardPointDistance(InterpolationPoint StartPoint, InterpolationPoint destPoint, int iMaxPoints, out int iPointCount, out array<InterpolationPoint> pointsVisited, out int iPointsVisited)
{
    local int iCount, I;
    local bool bSwitches;
    local InterpolationPoint IP;

    // End:0x1C5
    if((StartPoint != none) && destPoint != none)
    {
        // End:0x29
        if(StartPoint == destPoint)
        {
            return true;
        }
        I = 0;
        J0x30:

        // End:0x127 [Loop If]
        if(I < 8)
        {
            // End:0x11D
            if(StartPoint.Switches_Forward[I].PathName != 'None')
            {
                bSwitches = true;
                IP = FindPointOnPath(StartPoint.Switches_Forward[I].PathName, StartPoint.Switches_Forward[I].PathPosition);
                // End:0x11D
                if(NotVisited(IP, pointsVisited, iPointsVisited))
                {
                    pointsVisited[iPointsVisited] = IP;
                    iPointsVisited++;
                    // End:0xE6
                    if(iPointsVisited == iMaxPoints)
                    {
                        return true;
                    }
                    // End:0x11D
                    if(ForwardPointDistance(IP, destPoint, iMaxPoints, iCount, pointsVisited, iPointsVisited))
                    {
                        iPointCount = iCount + 1;
                        return true;
                    }
                }
            }
            I++;
            // [Loop Continue]
            goto J0x30;
        }
        // End:0x1C5
        if(!bSwitches)
        {
            // End:0x1C5
            if(NotVisited(StartPoint.Next, pointsVisited, iPointsVisited))
            {
                pointsVisited[iPointsVisited] = StartPoint.Next;
                iPointsVisited++;
                // End:0x185
                if(iPointsVisited == iMaxPoints)
                {
                    return true;
                }
                // End:0x1C5
                if(ForwardPointDistance(StartPoint.Next, destPoint, iMaxPoints, iCount, pointsVisited, iPointsVisited))
                {
                    iPointCount = iCount + 1;
                    return true;
                }
            }
        }
    }
    return false;
    return;
}

function bool NotVisited(InterpolationPoint IP, array<InterpolationPoint> pointsVisited, int iPointsVisited)
{
    local int I;

    // End:0x0D
    if(IP == none)
    {
        return false;
    }
    I = 0;
    J0x14:

    // End:0x44 [Loop If]
    if(I < iPointsVisited)
    {
        // End:0x3A
        if(pointsVisited[I] == IP)
        {
            return false;
        }
        I++;
        // [Loop Continue]
        goto J0x14;
    }
    return true;
    return;
}

function bool ReversePointDistance(InterpolationPoint StartPoint, InterpolationPoint destPoint, int iMaxPoints, out int iPointCount, out array<InterpolationPoint> pointsVisited, out int iPointsVisited)
{
    local int iCount, I;
    local bool bSwitches;
    local InterpolationPoint IP;

    // End:0x1BC
    if((StartPoint != none) && StartPoint != none)
    {
        // End:0x29
        if(StartPoint == destPoint)
        {
            return true;
        }
        I = 0;
        J0x30:

        // End:0x127 [Loop If]
        if(I < 8)
        {
            // End:0x11D
            if(StartPoint.Switches_Reverse[I].PathName != 'None')
            {
                bSwitches = true;
                IP = FindPointOnPath(StartPoint.Switches_Reverse[I].PathName, StartPoint.Switches_Reverse[I].PathPosition);
                // End:0x11D
                if(NotVisited(IP, pointsVisited, iPointsVisited))
                {
                    pointsVisited[iPointsVisited] = IP;
                    iPointsVisited++;
                    // End:0xE6
                    if(iPointsVisited == iMaxPoints)
                    {
                        return true;
                    }
                    // End:0x11D
                    if(ReversePointDistance(IP, destPoint, iMaxPoints, iCount, pointsVisited, iPointsVisited))
                    {
                        iPointCount = iCount + 1;
                        return true;
                    }
                }
            }
            I++;
            // [Loop Continue]
            goto J0x30;
        }
        // End:0x1BC
        if(!bSwitches)
        {
            // End:0x1BC
            if(NotVisited(IP, pointsVisited, iPointsVisited))
            {
                pointsVisited[iPointsVisited] = StartPoint.Prev;
                iPointsVisited++;
                // End:0x17C
                if(iPointsVisited == iMaxPoints)
                {
                    return true;
                }
                // End:0x1BC
                if(ReversePointDistance(StartPoint.Prev, destPoint, iMaxPoints, iCount, pointsVisited, iPointsVisited))
                {
                    iPointCount = iCount + 1;
                    return true;
                }
            }
        }
    }
    return false;
    return;
}

defaultproperties
{
    PathStart="startPath"
    bHidden=true
    DrawType=1
}