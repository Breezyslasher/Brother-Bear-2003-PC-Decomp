class Ammo extends Pickup
    abstract
    native
    nativereplication
    notplaceable;

var() travel int AmmoAmount;
var() travel int MaxAmmo;
var() Class<Ammo> ParentAmmo;
var() byte UsedInWeaponSlot[10];
var Ammo PAmmo;

replication
{
    // Pos:0x000
    reliable if(bNetOwner && bool(Role) == bool(ROLE_Authority))
        AmmoAmount;
}

event float BotDesireability(Pawn Bot)
{
    local Ammo AlreadyHas;

    // End:0x2D
    if(ParentAmmo != none)
    {
        AlreadyHas = Ammo(Bot.FindInventoryType(ParentAmmo));        
    }
    else
    {
        AlreadyHas = Ammo(Bot.FindInventoryType(Class));
    }
    // End:0x64
    if(AlreadyHas == none)
    {
        return 0.3500000 * MaxDesireability;
    }
    // End:0x7E
    if(AlreadyHas.AmmoAmount == 0)
    {
        return MaxDesireability;
    }
    // End:0xA5
    if(AlreadyHas.AmmoAmount >= AlreadyHas.MaxAmmo)
    {
        return -1.0000000;
    }
    return MaxDesireability * FMin(1.0000000, (0.1500000 * byte(MaxAmmo)) / byte(AlreadyHas.AmmoAmount));
    return;
}

function bool HandlePickupQuery(Inventory Item)
{
    // End:0x1B2
    if((Class == Item.Class) || ClassIsChildOf(Item.Class, Class'Engine.Ammo') && Class == Ammo(Item).ParentAmmo)
    {
        // End:0x63
        if(AmmoAmount == MaxAmmo)
        {
            return true;
        }
        // End:0xB0
        if(Level.Game.LocalLog != none)
        {
            Level.Game.LocalLog.LogPickup(Item, Pawn(Owner));
        }
        // End:0xFD
        if(Level.Game.WorldLog != none)
        {
            Level.Game.WorldLog.LogPickup(Item, Pawn(Owner));
        }
        // End:0x13B
        if(Item.PickupMessageClass == none)
        {
            Pawn(Owner).ClientMessage(Item.PickupMessage, 'Pickup');            
        }
        else
        {
            Pawn(Owner).ReceiveLocalizedMessage(Item.PickupMessageClass, 0, none, none, Item.Class);
        }
        Item.__NFUN_264__(Item.PickupSound);
        AddAmmo(Ammo(Item).AmmoAmount);
        Item.SetRespawn();
        return true;
    }
    // End:0x1BF
    if(Inventory == none)
    {
        return false;
    }
    return Inventory.HandlePickupQuery(Item);
    return;
}

function bool UseAmmo(int AmountNeeded)
{
    // End:0x11
    if(AmmoAmount < AmountNeeded)
    {
        return false;
    }
    AmmoAmount -= AmountNeeded;
    return true;
    return;
}

function bool AddAmmo(int AmmoToAdd)
{
    // End:0x11
    if(AmmoAmount >= MaxAmmo)
    {
        return false;
    }
    AmmoAmount += AmmoToAdd;
    // End:0x37
    if(AmmoAmount > MaxAmmo)
    {
        AmmoAmount = MaxAmmo;
    }
    return true;
    return;
}

function Inventory SpawnCopy(Pawn Other)
{
    local Inventory Copy;

    // End:0xE4
    if(ParentAmmo != none)
    {
        Copy = __NFUN_278__(ParentAmmo, Other,,, rot(0, 0, 0));
        Copy.Tag = Tag;
        Copy.Event = Event;
        Copy.Instigator = Other;
        Ammo(Copy).AmmoAmount = AmmoAmount;
        Copy.BecomeItem();
        Other.AddInventory(Copy);
        Copy.GotoState('None');
        // End:0xDB
        if(Level.Game.ShouldRespawn(self))
        {
            GotoState('Sleeping');            
        }
        else
        {
            Destroy();
        }
        return Copy;
    }
    Copy = super.SpawnCopy(Other);
    Ammo(Copy).AmmoAmount = AmmoAmount;
    return Copy;
    return;
}

defaultproperties
{
    PickupMessage="You picked up some ammo."
    RespawnTime=30.0000000
    MaxDesireability=0.2000000
    Texture=Texture'Engine.S_Ammo'
    bCollideActors=false
}