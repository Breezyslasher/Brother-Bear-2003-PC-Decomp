class WarpZoneInfo extends ZoneInfo
    native
    notplaceable;

var() string OtherSideURL;
var() name ThisTag;
var() bool bNoTeleFrag;
var const int iWarpZone;
var const Coords WarpCoords;
var transient WarpZoneInfo OtherSideActor;
var transient Object OtherSideLevel;
var() string Destinations[8];
var int numDestinations;

replication
{
    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        OtherSideActor, OtherSideURL, 
        ThisTag;
}

// Export UWarpZoneInfo::execWarp(FFrame&, void* const)
native(314) final function Warp(out Vector Loc, out Vector Vel, out Rotator R);

// Export UWarpZoneInfo::execUnWarp(FFrame&, void* const)
native(315) final function UnWarp(out Vector Loc, out Vector Vel, out Rotator R);

function PreBeginPlay()
{
    super.PreBeginPlay();
    Generate();
    numDestinations = 0;
    J0x13:

    // End:0x46 [Loop If]
    if(numDestinations < 8)
    {
        // End:0x3B
        if(Destinations[numDestinations] != "")
        {
            numDestinations++;            
        }
        else
        {
            numDestinations = 8;
        }
        // [Loop Continue]
        goto J0x13;
    }
    // End:0x6C
    if((numDestinations > 0) && OtherSideURL == "")
    {
        OtherSideURL = Destinations[0];
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    local int nextPick;

    // End:0x0D
    if(numDestinations == 0)
    {
        return;
    }
    nextPick = 0;
    J0x14:

    // End:0x41 [Loop If]
    if((nextPick < 8) && Destinations[nextPick] != OtherSideURL)
    {
        nextPick++;
        // [Loop Continue]
        goto J0x14;
    }
    nextPick++;
    // End:0x6F
    if((nextPick > 7) || Destinations[nextPick] == "")
    {
        nextPick = 0;
    }
    OtherSideURL = Destinations[nextPick];
    ForceGenerate();
    return;
}

simulated event Generate()
{
    // End:0x0D
    if(OtherSideLevel != none)
    {
        return;
    }
    ForceGenerate();
    return;
}

simulated event ForceGenerate()
{
    // End:0x21
    if(InStr(OtherSideURL, "/") >= 0)
    {
        OtherSideLevel = none;
        OtherSideActor = none;        
    }
    else
    {
        OtherSideLevel = XLevel;
        // End:0x66
        foreach AllActors(Class'Engine.WarpZoneInfo', OtherSideActor)
        {
            // End:0x65
            if((string(OtherSideActor.ThisTag) ~= OtherSideURL) && OtherSideActor != self)
            {
                // End:0x66
                break;
            }            
        }        
    }
    return;
}

simulated function ActorEntered(Actor Other)
{
    local Vector L;
    local Rotator R;
    local Pawn P;

    super.ActorEntered(Other);
    // End:0x24E
    if(!Other.bJustTeleported)
    {
        Generate();
        // End:0x24E
        if(OtherSideActor != none)
        {
            Other.Disable('Touch');
            Other.Disable('UnTouch');
            L = Other.Location;
            // End:0x94
            if(Other.__NFUN_303__('PlayerPawn'))
            {
                R = PlayerPawn(Other).ViewRotation;                
            }
            else
            {
                R = Other.Rotation;
            }
            __NFUN_315__(L, Other.Velocity, R);
            OtherSideActor.__NFUN_314__(L, Other.Velocity, R);
            // End:0x20C
            if(Other.__NFUN_303__('Pawn'))
            {
                Pawn(Other).bWarping = bNoTeleFrag;
                // End:0x202
                if(Other.SetLocation(L))
                {
                    // End:0x1A3
                    if(bool(Role) == bool(ROLE_Authority))
                    {
                        P = Level.PawnList;
                        J0x14C:

                        // End:0x1A3 [Loop If]
                        if(P != none)
                        {
                            // End:0x18C
                            if(P.Enemy == Other)
                            {
                                P.LastSeenPos = Other.Location;
                            }
                            P = P.nextPawn;
                            // [Loop Continue]
                            goto J0x14C;
                        }
                    }
                    R.Roll = 0;
                    Pawn(Other).ViewRotation = R;
                    Pawn(Other).ClientSetLocation(L, R);
                    Pawn(Other).MoveTimer = -1.0000000;                    
                }
                else
                {
                    GotoState('DelayedWarp');
                }                
            }
            else
            {
                Other.SetLocation(L);
                Other.SetRotation(R);
            }
            Other.Enable('Touch');
            Other.Enable('UnTouch');
        }
    }
    return;
}

event ActorLeaving(Actor Other)
{
    super.ActorLeaving(Other);
    // End:0x35
    if(Other.__NFUN_303__('Pawn'))
    {
        Pawn(Other).bWarping = false;
    }
    return;
}

state DelayedWarp
{
    function Tick(float DeltaTime)
    {
        local Pawn P;
        local bool bFound;

        P = Level.PawnList;
        J0x14:

        // End:0x76 [Loop If]
        if(P != none)
        {
            // End:0x5F
            if(P.bWarping && P.Region.Zone == self)
            {
                bFound = true;
                ActorEntered(P);
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x14;
        }
        // End:0x88
        if(!bFound)
        {
            GotoState('None');
        }
        return;
    }
    stop;
}

defaultproperties
{
    MaxCarcasses=0
}