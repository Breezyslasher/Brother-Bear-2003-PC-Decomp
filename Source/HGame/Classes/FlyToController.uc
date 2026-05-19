class FlyToController extends HiddenHPawn
    config;

var bool bEnabled;
var HPawn H;

function PostBeginPlay()
{
    super(HPawn).PostBeginPlay();
    // End:0x21
    if(Owner != none)
    {
        Owner.TickParent = self;
    }
    return;
}

function EnableController()
{
    bEnabled = true;
    H = HPawn(Owner);
    GotoState('DoingTheFlyTo');
    return;
}

function DisableController()
{
    bEnabled = false;
    GotoState('stateIdle');
    return;
}

function Vector GetVDest()
{
    local Vector vDest;

    // End:0x8D
    if(H.aFlyToActor != none)
    {
        vDest = H.aFlyToActor.Location;
        // End:0x5B
        if(H.bFlyToFixedToDestActor)
        {
            vDest += H.vFlyToDestOffset;            
        }
        else
        {
            vDest += (H.vFlyToDestOffset >> H.aFlyToActor.Rotation);
        }        
    }
    else
    {
        vDest = H.vFlyToDest;
    }
    return vDest;
    return;
}

auto state DoingTheFlyTo
{
    event Tick(float dtime)
    {
        local float f;
        local Vector vDest;
        local bool bGotToEnd;

        // End:0x0D
        if(!bEnabled)
        {
            return;
        }
        // End:0x1A
        if(H == none)
        {
            return;
        }
        // End:0x96
        if(H.fFlyToTime < H.fFlyToTimeSpan)
        {
            H.fFlyToTime += dtime;
            // End:0x96
            if(H.fFlyToTime > H.fFlyToTimeSpan)
            {
                bGotToEnd = true;
                H.fFlyToTime = H.fFlyToTimeSpan;
            }
        }
        vDest = GetVDest();
        // End:0xCB
        if(H.fFlyToTimeSpan == byte(0))
        {
            H.SetLocation(vDest);            
        }
        else
        {
            H.SetLocation(H.vFlyToStart + ((vDest - H.vFlyToStart) * (EaseFunction(H.fFlyToTime / H.fFlyToTimeSpan, H.eFlyMoveType))));
        }
        // End:0x185
        if(H.fFlyToTime == H.fFlyToTimeSpan)
        {
            // End:0x169
            if(bGotToEnd)
            {
                H.OnFlyToDone();
            }
            // End:0x185
            if(!H.bFlyToStayLockedToActor)
            {
                bEnabled = false;
            }
        }
        return;
    }
    stop;
}

defaultproperties
{
    bHidden=false
    DrawType=0
}