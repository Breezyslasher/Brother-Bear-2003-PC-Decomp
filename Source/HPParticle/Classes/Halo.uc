class Halo extends Sprite
    config;

function PostBeginPlay()
{
    // End:0x2D
    if(Owner != none)
    {
        DrawScale *= Owner.DrawScale;
        SetPhysics(11);
        bTrailerPrePivot = false;
    }
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    return;
}
