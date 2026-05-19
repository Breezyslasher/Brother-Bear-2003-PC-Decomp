class TriggerDamagePawn extends Trigger;

var() int DamageAmount;
var Pawn DamagedPawn;
var() name RespawnTag;

function Touch(Actor Other)
{
    // End:0x6B
    if(Other.__NFUN_303__('Pawn') && !Other.__NFUN_303__('Koda'))
    {
        Pawn(Other).TriggeredDamage(RespawnTag, DamageAmount, self, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), 'TriggeredRespawnDeath');
    }
    return;
}

function HandleRespawn()
{
    local RespawnPoint RP;

    return;
}
