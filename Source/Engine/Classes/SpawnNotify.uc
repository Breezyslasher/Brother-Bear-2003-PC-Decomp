class SpawnNotify extends Actor
    native
    notplaceable;

var Class<Actor> ActorClass;
var SpawnNotify Next;

replication
{
    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        ActorClass;
}

simulated function PostBeginPlay()
{
    local SpawnNotify N;

    N = Level.SpawnNotify;
    J0x14:

    // End:0x43 [Loop If]
    if(N != none)
    {
        // End:0x2C
        if(N == self)
        {
            return;
        }
        N = N.Next;
        // [Loop Continue]
        goto J0x14;
    }
    Next = Level.SpawnNotify;
    Level.SpawnNotify = self;
    return;
}

simulated event Destroyed()
{
    local SpawnNotify N;

    // End:0x32
    if(Level.SpawnNotify == self)
    {
        Level.SpawnNotify = Next;
        Next = none;        
    }
    else
    {
        N = Level.SpawnNotify;
        J0x46:

        // End:0xAF [Loop If]
        if((N != none) && N.Next != none)
        {
            // End:0x98
            if(N.Next == self)
            {
                N.Next = Next;
                Next = none;
                return;
            }
            N = N.Next;
            // [Loop Continue]
            goto J0x46;
        }
    }
    return;
}

simulated event Actor SpawnNotification(Actor A)
{
    return A;
    return;
}

defaultproperties
{
    ActorClass=Class'Engine.Actor'
    bHidden=true
    bAlwaysRelevant=true
    bNetTemporary=true
}