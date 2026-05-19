class Mutator extends Info
    native
    notplaceable;

var Mutator NextMutator;
var Mutator NextDamageMutator;
var Mutator NextMessageMutator;
var Mutator NextHUDMutator;
var bool bHUDMutator;
var Class<Weapon> DefaultWeapon;

event PreBeginPlay()
{
    return;
}

simulated event PostRender(Canvas Canvas)
{
    return;
}

function ModifyPlayer(Pawn Other)
{
    // End:0x1F
    if(NextMutator != none)
    {
        NextMutator.ModifyPlayer(Other);
    }
    return;
}

function bool HandleRestartGame()
{
    // End:0x1B
    if(NextMutator != none)
    {
        return NextMutator.HandleRestartGame();
    }
    return false;
    return;
}

function bool HandleEndGame()
{
    // End:0x1B
    if(NextMutator != none)
    {
        return NextMutator.HandleEndGame();
    }
    return false;
    return;
}

function bool HandlePickupQuery(Pawn Other, Inventory Item, out byte bAllowPickup)
{
    // End:0x2A
    if(NextMutator != none)
    {
        return NextMutator.HandlePickupQuery(Other, Item, bAllowPickup);
    }
    return false;
    return;
}

function bool PreventDeath(Pawn Killed, Pawn Killer, name DamageType, Vector HitLocation)
{
    // End:0x2F
    if(NextMutator != none)
    {
        return NextMutator.PreventDeath(Killed, Killer, DamageType, HitLocation);
    }
    return false;
    return;
}

function ModifyLogin(out Class<PlayerPawn> SpawnClass, out string Portal, out string Options)
{
    // End:0x29
    if(NextMutator != none)
    {
        NextMutator.ModifyLogin(SpawnClass, Portal, Options);
    }
    return;
}

function ScoreKill(Pawn Killer, Pawn Other)
{
    // End:0x24
    if(NextMutator != none)
    {
        NextMutator.ScoreKill(Killer, Other);
    }
    return;
}

function Class<Weapon> MutatedDefaultWeapon()
{
    local Class<Weapon> W;

    // End:0x50
    if(NextMutator != none)
    {
        W = NextMutator.MutatedDefaultWeapon();
        // End:0x4D
        if(W == Level.Game.DefaultWeapon)
        {
            W = MyDefaultWeapon();
        }        
    }
    else
    {
        W = MyDefaultWeapon();
    }
    return W;
    return;
}

function Class<Weapon> MyDefaultWeapon()
{
    // End:0x14
    if(DefaultWeapon != none)
    {
        return DefaultWeapon;        
    }
    else
    {
        return Level.Game.DefaultWeapon;
    }
    return;
}

function AddMutator(Mutator M)
{
    // End:0x19
    if(NextMutator == none)
    {
        NextMutator = M;        
    }
    else
    {
        NextMutator.AddMutator(M);
    }
    return;
}

function bool ReplaceWith(Actor Other, string aClassName)
{
    local Actor A;
    local Class<Actor> aClass;

    // End:0x38
    if(Other.__NFUN_303__('Inventory') && Other.Location == vect(0.0000000, 0.0000000, 0.0000000))
    {
        return false;
    }
    aClass = Class<Actor>(DynamicLoadObject(aClassName, Class'Core.Class'));
    // End:0xA4
    if(aClass != none)
    {
        A = __NFUN_278__(aClass, Other.Owner, Other.Tag, Other.Location, Other.Rotation);
    }
    // End:0x1D3
    if(Other.__NFUN_303__('Inventory'))
    {
        // End:0x190
        if(Inventory(Other).MyMarker != none)
        {
            Inventory(Other).MyMarker.markedItem = Inventory(A);
            // End:0x178
            if(Inventory(A) != none)
            {
                Inventory(A).MyMarker = Inventory(Other).MyMarker;
                A.SetLocation(A.Location + ((A.CollisionHeight - Other.CollisionHeight) * vect(0.0000000, 0.0000000, 1.0000000)));
            }
            Inventory(Other).MyMarker = none;            
        }
        else
        {
            // End:0x1D3
            if(A.__NFUN_303__('Inventory'))
            {
                Inventory(A).bHeldItem = true;
                Inventory(A).RespawnTime = 0.0000000;
            }
        }
    }
    // End:0x21A
    if(A != none)
    {
        A.Event = Other.Event;
        A.Tag = Other.Tag;
        return true;
    }
    return false;
    return;
}

function bool AlwaysKeep(Actor Other)
{
    // End:0x20
    if(NextMutator != none)
    {
        return NextMutator.AlwaysKeep(Other);
    }
    return false;
    return;
}

function bool IsRelevant(Actor Other, out byte bSuperRelevant)
{
    local bool bResult;

    bResult = CheckReplacement(Other, bSuperRelevant);
    // End:0x4D
    if(bResult && NextMutator != none)
    {
        bResult = NextMutator.IsRelevant(Other, bSuperRelevant);
    }
    return bResult;
    return;
}

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
    return true;
    return;
}

function Mutate(string MutateString, PlayerPawn Sender)
{
    // End:0x24
    if(NextMutator != none)
    {
        NextMutator.Mutate(MutateString, Sender);
    }
    return;
}

function MutatorTakeDamage(out int ActualDamage, Pawn Victim, Pawn InstigatedBy, out Vector HitLocation, out Vector Momentum, name DamageType)
{
    // End:0x38
    if(NextDamageMutator != none)
    {
        NextDamageMutator.MutatorTakeDamage(ActualDamage, Victim, InstigatedBy, HitLocation, Momentum, DamageType);
    }
    return;
}

function bool MutatorTeamMessage(Actor Sender, Pawn Receiver, PlayerReplicationInfo PRI, coerce string S, name Type, optional bool bBeep)
{
    // End:0x3D
    if(NextMessageMutator != none)
    {
        return NextMessageMutator.MutatorTeamMessage(Sender, Receiver, PRI, S, Type, bBeep);        
    }
    else
    {
        return true;
    }
    return;
}

function bool MutatorBroadcastMessage(Actor Sender, Pawn Receiver, coerce out string Msg, optional bool bBeep, optional out name Type)
{
    // End:0x38
    if(NextMessageMutator != none)
    {
        return NextMessageMutator.MutatorBroadcastMessage(Sender, Receiver, Msg, bBeep, Type);        
    }
    else
    {
        return true;
    }
    return;
}

function bool MutatorBroadcastLocalizedMessage(Actor Sender, Pawn Receiver, out Class<LocalMessage> Message, optional out int Switch, optional out PlayerReplicationInfo RelatedPRI_1, optional out PlayerReplicationInfo RelatedPRI_2, optional out Object OptionalObject)
{
    // End:0x41
    if(NextMessageMutator != none)
    {
        return NextMessageMutator.MutatorBroadcastLocalizedMessage(Sender, Receiver, Message, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);        
    }
    else
    {
        return true;
    }
    return;
}

simulated function RegisterHUDMutator()
{
    local Pawn P;

    // End:0x88
    foreach AllActors(Class'Engine.Pawn', P)
    {
        // End:0x87
        if(P.__NFUN_303__('PlayerPawn') && PlayerPawn(P).myHUD != none)
        {
            NextHUDMutator = PlayerPawn(P).myHUD.HUDMutator;
            PlayerPawn(P).myHUD.HUDMutator = self;
            bHUDMutator = true;
        }        
    }    
    return;
}
