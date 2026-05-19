class Teleporter extends NavigationPoint
    native
    notplaceable;

var() string URL;
var() name ProductRequired;
var() bool bChangesVelocity;
var() bool bChangesYaw;
var() bool bReversesX;
var() bool bReversesY;
var() bool bReversesZ;
var() bool bEnabled;
var() Vector TargetVelocity;
var Actor TriggerActor;
var Actor TriggerActor2;
var float LastFired;

replication
{
    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        URL, bEnabled;

    // Pos:0x00B
    reliable if(bNetInitial && bool(Role) == bool(ROLE_Authority))
        TargetVelocity, bChangesVelocity, 
        bChangesYaw, bReversesX, 
        bReversesY, bReversesZ;
}

function PostBeginPlay()
{
    // End:0x12
    if(URL ~= "")
    {
        SetCollision(false, false, false);
    }
    // End:0x23
    if(!bEnabled)
    {
        FindTriggerActor();
    }
    super.PostBeginPlay();
    return;
}

function FindTriggerActor()
{
    local Actor A;

    TriggerActor = none;
    TriggerActor2 = none;
    // End:0x71
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x70
        if(A.Event == Tag)
        {
            // End:0x49
            if(Counter(A) != none)
            {                
                return;
            }
            // End:0x62
            if(TriggerActor == none)
            {
                TriggerActor = A;
                // End:0x70
                continue;
            }
            TriggerActor2 = A;            
            return;
        }        
    }    
    return;
}

simulated function bool Accept(Actor Incoming, Actor Source)
{
    local Rotator NewRot, OldRot;
    local int oldYaw;
    local float mag;
    local Vector oldDir;
    local Pawn P;

    Disable('Touch');
    NewRot = Incoming.Rotation;
    // End:0x93
    if(bChangesYaw)
    {
        OldRot = Incoming.Rotation;
        NewRot.Yaw = Rotation.Yaw;
        // End:0x93
        if(Source != none)
        {
            NewRot.Yaw += ((32768 + Incoming.Rotation.Yaw) - Source.Rotation.Yaw);
        }
    }
    // End:0x1E1
    if(Pawn(Incoming) != none)
    {
        // End:0x11C
        if(bool(Role) == bool(ROLE_Authority))
        {
            P = Level.PawnList;
            J0xC5:

            // End:0x11C [Loop If]
            if(P != none)
            {
                // End:0x105
                if(P.Enemy == Incoming)
                {
                    P.LastSeenPos = Incoming.Location;
                }
                P = P.nextPawn;
                // [Loop Continue]
                goto J0xC5;
            }
        }
        Pawn(Incoming).SetLocation(Location);
        // End:0x1A4
        if((bool(Role) == bool(ROLE_Authority)) || (Level.TimeSeconds - LastFired) > 0.5000000)
        {
            Pawn(Incoming).SetRotation(NewRot);
            Pawn(Incoming).ViewRotation = NewRot;
            LastFired = Level.TimeSeconds;
        }
        Pawn(Incoming).MoveTimer = -1.0000000;
        Pawn(Incoming).MoveTarget = self;
        PlayTeleportEffect(Incoming, false);        
    }
    else
    {
        // End:0x200
        if(!Incoming.SetLocation(Location))
        {
            Enable('Touch');
            return false;
        }
        // End:0x21A
        if(bChangesYaw)
        {
            Incoming.SetRotation(NewRot);
        }
    }
    Enable('Touch');
    // End:0x241
    if(bChangesVelocity)
    {
        Incoming.Velocity = TargetVelocity;        
    }
    else
    {
        // End:0x2D7
        if(bChangesYaw)
        {
            // End:0x26D
            if(bool(Incoming.Physics) == bool(1))
            {
                OldRot.Pitch = 0;
            }
            oldDir = int(OldRot);
            mag = Incoming.Velocity Dot oldDir;
            Incoming.Velocity = (Incoming.Velocity - (mag * oldDir)) + (mag * int(Incoming.Rotation));
        }
        // End:0x2FA
        if(bReversesX)
        {
            Incoming.Velocity.X *= -1.0000000;
        }
        // End:0x31D
        if(bReversesY)
        {
            Incoming.Velocity.Y *= -1.0000000;
        }
        // End:0x340
        if(bReversesZ)
        {
            Incoming.Velocity.Z *= -1.0000000;
        }
    }
    return true;
    return;
}

function PlayTeleportEffect(Actor Incoming, bool bOut)
{
    // End:0x49
    if(Incoming.__NFUN_303__('Pawn'))
    {
        Incoming.MakeNoise(1.0000000);
        Level.Game.PlayTeleportEffect(Incoming, bOut, true);
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    local int I;

    bEnabled = !bEnabled;
    // End:0x57
    if(bEnabled)
    {
        I = 0;
        J0x1F:

        // End:0x57 [Loop If]
        if(I < 4)
        {
            // End:0x4D
            if(Touching[I] != none)
            {
                Touch(Touching[I]);
            }
            I++;
            // [Loop Continue]
            goto J0x1F;
        }
    }
    return;
}

simulated function Touch(Actor Other)
{
    local Teleporter Dest;
    local int I;
    local Actor A;

    // End:0x0D
    if(!bEnabled)
    {
        return;
    }
    // End:0x22F
    if(Other.bCanTeleport && Other.PreTeleport(self) == false)
    {
        // End:0xA3
        if((InStr(URL, "/") >= 0) || InStr(URL, "#") >= 0)
        {
            // End:0xA0
            if((bool(Role) == bool(ROLE_Authority)) && PlayerPawn(Other) != none)
            {
                Level.Game.SendPlayer(PlayerPawn(Other), URL);
            }            
        }
        else
        {
            // End:0xE1
            foreach AllActors(Class'Engine.Teleporter', Dest)
            {
                // End:0xE0
                if((string(Dest.Tag) ~= URL) && Dest != self)
                {
                    I++;
                }                
            }            
            I = Rand(I);
            // End:0x138
            foreach AllActors(Class'Engine.Teleporter', Dest)
            {
                // End:0x137
                if(((string(Dest.Tag) ~= URL) && Dest != self) && I-- == 0)
                {
                    // End:0x138
                    break;
                }                
            }            
            // End:0x1DF
            if(Dest != none)
            {
                // End:0x169
                if(Other.__NFUN_303__('Pawn'))
                {
                    PlayTeleportEffect(Pawn(Other), false);
                }
                Dest.Accept(Other, self);
                // End:0x1DC
                if((Event != 'None') && Other.__NFUN_303__('Pawn'))
                {
                    // End:0x1DB
                    foreach AllActors(Class'Engine.Actor', A, Event)
                    {
                        A.Trigger(Other, Other.Instigator);                        
                    }                    
                }                
            }
            else
            {
                // End:0x22F
                if(bool(Role) == bool(ROLE_Authority))
                {
                    Pawn(Other).ClientMessage(("Teleport destination for " $ string(self)) $ " not found!");
                }
            }
        }
    }
    return;
}

function Actor SpecialHandling(Pawn Other)
{
    local int I;
    local Vector Dist2D;

    // End:0xFC
    if(((bEnabled && Other.RouteCache[1] != none) && Other.RouteCache[1].__NFUN_303__('Teleporter')) && string(Other.RouteCache[1].Tag) ~= URL)
    {
        // End:0xFA
        if(Abs(Location.Z - Other.Location.Z) < (CollisionHeight + Other.CollisionHeight))
        {
            Dist2D = Location - Other.Location;
            Dist2D.Z = 0.0000000;
            // End:0xFA
            if(VSize(Dist2D) < (CollisionRadius + Other.CollisionRadius))
            {
                Touch(Other);
            }
        }
        return self;
    }
    // End:0x11A
    if(TriggerActor == none)
    {
        FindTriggerActor();
        // End:0x11A
        if(TriggerActor == none)
        {
            return none;
        }
    }
    // End:0x172
    if((TriggerActor2 != none) && VSize(TriggerActor2.Location - Other.Location) < VSize(TriggerActor.Location - Other.Location))
    {
        return TriggerActor2;
    }
    return TriggerActor;
    return;
}

defaultproperties
{
    bChangesYaw=true
    bEnabled=true
    RemoteRole=2
    bDirectional=true
    Texture=Texture'Engine.S_Teleport'
    SoundVolume=0.5000000
    CollisionRadius=18.0000000
    CollisionHeight=40.0000000
    bCollideActors=true
}