class InventorySpot extends NavigationPoint
    native
    notplaceable;

var Inventory markedItem;

defaultproperties
{
    bEndPointOnly=true
    bHiddenEd=true
    bCollideWhenPlacing=false
    CollisionRadius=20.0000000
    CollisionHeight=40.0000000
}