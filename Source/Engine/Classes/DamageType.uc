class DamageType extends Actor
    abstract
    notplaceable;

var() localized string Name;
var() localized string AltName;
var() float ViewFlash;
var() Vector ViewFog;
var() Class<Effects> DamageEffect;

static function string DeathMessage()
{
    // End:0x15
    if(FRand() < 0.5000000)
    {
        return default.Name;        
    }
    else
    {
        return default.AltName;
    }
    return;
}

defaultproperties
{
    AltName="killed"
}