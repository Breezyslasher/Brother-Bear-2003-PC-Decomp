class Effects extends Actor
    notplaceable;

var() Sound EffectSound1;
var() Sound EffectSound2;
var() bool bOnlyTriggerable;

defaultproperties
{
    bNetTemporary=true
    DrawType=0
    bGameRelevant=true
    CollisionRadius=0.0000000
    CollisionHeight=0.0000000
}