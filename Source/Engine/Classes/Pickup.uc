class Pickup extends Inventory
    abstract
    native
    nativereplication
    notplaceable;

var Inventory Inv;
var travel int NumCopies;
var() bool bCanHaveMultipleCopies;
var() bool bCanActivate;
var() localized string ExpireMessage;
var() bool bAutoActivate;

replication
{
    // Pos:0x000
    reliable if(bNetOwner && bool(Role) == bool(ROLE_Authority))
        NumCopies;
}

function TravelPostAccept()
{
    super(Actor).TravelPostAccept();
    PickupFunction(Pawn(Owner));
    return;
}

function bool HandlePickupQuery(Inventory Item)
{
    // End:0x2D6
    if(Item.Class == Class)
    {
        // End:0x165
        if(bCanHaveMultipleCopies)
        {
            NumCopies++;
            // End:0x75
            if(Level.Game.LocalLog != none)
            {
                Level.Game.LocalLog.LogPickup(Item, Pawn(Owner));
            }
            // End:0xC2
            if(Level.Game.WorldLog != none)
            {
                Level.Game.WorldLog.LogPickup(Item, Pawn(Owner));
            }
            // End:0x100
            if(Item.PickupMessageClass == none)
            {
                Pawn(Owner).ClientMessage(Item.PickupMessage, 'Pickup');                
            }
            else
            {
                Pawn(Owner).ReceiveLocalizedMessage(Item.PickupMessageClass, 0, none, none, Item.Class);
            }
            Item.__NFUN_264__(Item.PickupSound,, 2.0000000);
            Item.SetRespawn();            
        }
        else
        {
            // End:0x2D4
            if(bDisplayableInv)
            {
                // End:0x19A
                if(Charge < Item.Charge)
                {
                    Charge = Item.Charge;
                }
                // End:0x1E7
                if(Level.Game.LocalLog != none)
                {
                    Level.Game.LocalLog.LogPickup(Item, Pawn(Owner));
                }
                // End:0x234
                if(Level.Game.WorldLog != none)
                {
                    Level.Game.WorldLog.LogPickup(Item, Pawn(Owner));
                }
                // End:0x272
                if(Item.PickupMessageClass == none)
                {
                    Pawn(Owner).ClientMessage(Item.PickupMessage, 'Pickup');                    
                }
                else
                {
                    Pawn(Owner).ReceiveLocalizedMessage(Item.PickupMessageClass, 0, none, none, Item.Class);
                }
                Item.__NFUN_264__(Item.PickupSound,, 2.0000000);
                Item.SetRespawn();
            }
        }
        return true;
    }
    // End:0x2E3
    if(Inventory == none)
    {
        return false;
    }
    return Inventory.HandlePickupQuery(Item);
    return;
}

function float UseCharge(float Amount)
{
    return;
}

function Inventory SpawnCopy(Pawn Other)
{
    local Inventory Copy;

    Copy = super.SpawnCopy(Other);
    Copy.Charge = Charge;
    return Copy;
    return;
}

function PickupFunction(Pawn Other)
{
    return;
}

function UsedUp()
{
    // End:0x166
    if(Pawn(Owner) != none)
    {
        bActivatable = false;
        Pawn(Owner).NextItem();
        // End:0x87
        if(Pawn(Owner).SelectedItem == self)
        {
            Pawn(Owner).NextItem();
            // End:0x87
            if(Pawn(Owner).SelectedItem == self)
            {
                Pawn(Owner).SelectedItem = none;
            }
        }
        // End:0xD0
        if(Level.Game.LocalLog != none)
        {
            Level.Game.LocalLog.LogItemDeactivate(self, Pawn(Owner));
        }
        // End:0x119
        if(Level.Game.WorldLog != none)
        {
            Level.Game.WorldLog.LogItemDeactivate(self, Pawn(Owner));
        }
        // End:0x14D
        if(ItemMessageClass != none)
        {
            Pawn(Owner).ReceiveLocalizedMessage(ItemMessageClass, 0, none, none, self.Class);            
        }
        else
        {
            Pawn(Owner).ClientMessage(ExpireMessage);
        }
    }
    Owner.__NFUN_264__(DeActivateSound);
    Destroy();
    return;
}

auto state Pickup
{
    function Touch(Actor Other)
    {
        local Inventory Copy;

        // End:0x1AD
        if(ValidTouch(Other))
        {
            Copy = SpawnCopy(Pawn(Other));
            // End:0x6D
            if(Level.Game.LocalLog != none)
            {
                Level.Game.LocalLog.LogPickup(self, Pawn(Other));
            }
            // End:0xB6
            if(Level.Game.WorldLog != none)
            {
                Level.Game.WorldLog.LogPickup(self, Pawn(Other));
            }
            // End:0xF3
            if(bActivatable && Pawn(Other).SelectedItem == none)
            {
                Pawn(Other).SelectedItem = Copy;
            }
            // End:0x12F
            if((bActivatable && bAutoActivate) && Pawn(Other).bAutoActivate)
            {
                Copy.Activate();
            }
            // End:0x15B
            if(PickupMessageClass == none)
            {
                Pawn(Other).ClientMessage(PickupMessage, 'Pickup');                
            }
            else
            {
                Pawn(Other).ReceiveLocalizedMessage(PickupMessageClass, 0, none, none, self.Class);
            }
            __NFUN_264__(PickupSound,, 2.0000000);
            Pickup(Copy).PickupFunction(Pawn(Other));
        }
        return;
    }

    function BeginState()
    {
        super.BeginState();
        NumCopies = 0;
        return;
    }
    stop;
}

state Activated
{
    function Activate()
    {
        // End:0x43
        if((((Pawn(Owner) != none) && Pawn(Owner).bAutoActivate) && bAutoActivate) && Charge > 0)
        {
            return;
        }
        super.Activate();
        return;
    }
    stop;
}

defaultproperties
{
    bRotatingPickup=false
}