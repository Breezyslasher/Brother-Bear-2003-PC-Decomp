class WaterSplashEffect extends EffectsManager
    notplaceable;

function splash(optional Vector Location)
{
    PlayEffect(0);
    // End:0x44
    if((Location.X == byte(0)) && Owner != none)
    {
        ParticleFX[0].SetLocation(Owner.Location);        
    }
    else
    {
        ParticleFX[0].SetLocation(Location);
    }
    ParticleFX[0].AutoDestroy = false;
    return;
}

defaultproperties
{
    ParticleClass(0)=Class'HPParticle.WaterSplashSmall'
    ParticleClass(1)=none
    ParticleClass(2)=none
    AttachToBoneName(1)="None"
    AttachToBoneName(2)="None"
    bAlwaysPlay(0)=1
    bAlwaysPlay(1)=1
    bAlwaysPlay(2)=1
}