class PatrolPoint extends NavigationPoint
    native
    notplaceable;

var() name NextPatrol_ObjectName;
var() float PauseTime;
var() bool bUseLookDir;
var Vector lookDir;
var() name PatrolAnim;
var() name PauseAnim;
var() Sound PatrolSound;
var() byte numAnims;
var int AnimCount;
var() bool bLeadActorWaitPoint;
var PatrolPoint PrevPatrolPoint;
var PatrolPoint NextPatrolPoint;
var() name EventToSend;
var() name ActionKeyword;
var() bool bDestroyPawn;
var() bool bUseOrientationForSplineTan;
var() bool bStartOfUnlinkedChain;
var() name PatrolPointLinkTag;
var Vector vFraySplineTangent;
var bool bHasSplineInfo;
var float fTanLenIn;
var float fTanLenOut;
var() float fJumpHorizSpeed;
var() float fJumpVertSpeed;
var() float fJumpAnimMultiplier;
var() bool bStopBossEncounter;

function PreBeginPlay()
{
    local PatrolPoint A;

    // End:0x20
    if(PauseTime > 0.0000000)
    {
        lookDir = byte(200) * int(Rotation);
    }
    // End:0x31
    if(NextPatrolPoint == none)
    {
        InitNextPatrolPoint();
    }
    // End:0x4C
    if(NextPatrolPoint != none)
    {
        NextPatrolPoint.PrevPatrolPoint = self;
    }
    // End:0xC6
    if(PrevPatrolPoint == none)
    {
        // End:0xC5
        foreach AllActors(Class'Engine.PatrolPoint', A)
        {
            // End:0xA2
            if(A.NextPatrolPoint == none)
            {
                A.InitNextPatrolPoint();
                // End:0xA2
                if(A.NextPatrolPoint == none)
                {
                    continue;                    
                }
            }
            // End:0xC4
            if(A.NextPatrolPoint == self)
            {
                PrevPatrolPoint = A;
                // End:0xC5
                break;
            }            
        }        
    }
    CalcFraySplineTangent();
    super(Actor).PreBeginPlay();
    return;
}

function InitNextPatrolPoint()
{
    local PatrolPoint CurrentPoint, tempPatrolPoint;
    local float fDist, fClosestDist;
    local PatrolPoint ClosestActor;

    // End:0x3F
    if(NextPatrol_ObjectName != 'None')
    {
        // End:0x3B
        foreach AllActors(Class'Engine.PatrolPoint', NextPatrolPoint)
        {
            // End:0x3A
            if(NextPatrolPoint.Name == NextPatrol_ObjectName)
            {
                // End:0x3B
                break;
            }            
        }                
    }
    else
    {
        // End:0x156
        if((bStartOfUnlinkedChain && PatrolPointLinkTag != 'None') && NextPatrolPoint == none)
        {
            CurrentPoint = self;
            J0x6D:

            // End:0x156 [Loop If]
            if(true)
            {
                fClosestDist = 100000000.0000000;
                ClosestActor = none;
                // End:0x111
                foreach AllActors(Class'Engine.PatrolPoint', tempPatrolPoint)
                {
                    // End:0xC5
                    if((tempPatrolPoint.PatrolPointLinkTag != PatrolPointLinkTag) || tempPatrolPoint.NextPatrolPoint != none)
                    {
                        continue;                        
                    }
                    fDist = VSize(CurrentPoint.Location - tempPatrolPoint.Location);
                    // End:0x110
                    if(fDist < fClosestDist)
                    {
                        fClosestDist = fDist;
                        ClosestActor = tempPatrolPoint;
                    }                    
                }                
                // End:0x120
                if(ClosestActor == none)
                {
                    // [Explicit Break]
                    goto J0x156;
                }
                CurrentPoint.NextPatrolPoint = ClosestActor;
                ClosestActor.PrevPatrolPoint = CurrentPoint;
                CurrentPoint = ClosestActor;
                // [Loop Continue]
                goto J0x6D;
            }
        }
    }
    J0x156:

    return;
}

function CalcFraySplineTangent()
{
    // End:0x1A
    if((PrevPatrolPoint == none) && NextPatrolPoint == none)
    {
        return;
    }
    bHasSplineInfo = true;
    // End:0x88
    if(PrevPatrolPoint == none)
    {
        vFraySplineTangent = NextPatrolPoint.Location - Location;
        fTanLenOut = VSize(vFraySplineTangent);
        // End:0x6D
        if(bUseOrientationForSplineTan)
        {
            vFraySplineTangent = int(Rotation);            
        }
        else
        {
            vFraySplineTangent = Normal(vFraySplineTangent);
        }
        fTanLenIn = fTanLenOut;        
    }
    else
    {
        // End:0xE3
        if(NextPatrolPoint == none)
        {
            vFraySplineTangent = Location - PrevPatrolPoint.Location;
            fTanLenOut = VSize(vFraySplineTangent);
            // End:0xD3
            if(bUseOrientationForSplineTan)
            {
                vFraySplineTangent = int(Rotation);                
            }
            else
            {
                vFraySplineTangent = Normal(vFraySplineTangent);
            }            
        }
        else
        {
            fTanLenOut = VSize(NextPatrolPoint.Location - Location);
            // End:0x118
            if(bUseOrientationForSplineTan)
            {
                vFraySplineTangent = int(Rotation);                
            }
            else
            {
                vFraySplineTangent = Normal(NextPatrolPoint.Location - PrevPatrolPoint.Location);
            }
        }
    }
    return;
}

function float GetTanLenIn()
{
    // End:0x21
    if(fTanLenIn == byte(0))
    {
        fTanLenIn = PrevPatrolPoint.GetTanLenOut();
    }
    return fTanLenIn;
    return;
}

function float GetTanLenOut()
{
    return fTanLenOut;
    return;
}

defaultproperties
{
    bPathnodeNetwork=false
    bDirectional=true
    Texture=Texture'Engine.S_Patrol'
    SoundVolume=0.5000000
    CollisionRadius=20.0000000
    CollisionHeight=20.0000000
}