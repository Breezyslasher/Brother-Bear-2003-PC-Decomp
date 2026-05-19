class SpiritTotemIcon extends BearsPickups
    config;

var FadeActorController FA;
var() float fFadeTime;
var() Class<ParticleFX> OnTouchFX;
var string TotemName;
var int Id;
var string strDescriptionId;
var string nameTextureBig;
var string nameTextureSmall;
var string nameHighlightSmall;
var string nameTextureMissing;
var string strToolTip;
var string descriptionSound;

event Touch(Actor Other)
{
    local StatusGroupSpiritTotems sgTotems;
    local Class<StatusItem> classStatusItem;
    local StatusItemSpiritTotems siTotem;

    // End:0xE3
    if((Other != none) && Other.__NFUN_303__('Kenai'))
    {
        __NFUN_264__(soundPickup);
        FA = __NFUN_278__(Class'HGame.FadeActorController');
        FA.Init(self, 0.0000000, fFadeTime);
        killAmbientParticleFX(fFadeTime);
        sgTotems = StatusGroupSpiritTotems(playerHero.managerStatus.GetStatusGroup(Class'HGame.StatusGroupSpiritTotems'));
        siTotem = StatusItemSpiritTotems(sgTotems.GetStatusItem(Class'HGame.StatusItemSpiritTotems'));
        siTotem.SetPickedUp(Id);
        sgTotems.RemovePickedUpTotemsFromLevel(self);
        Other.__NFUN_278__(OnTouchFX);
        super.Touch(Other);
    }
    return;
}

defaultproperties
{
    fFadeTime=8.0000000
    OnTouchFX=Class'HPParticle.TotemPickedUp'
    TotemName="Unknown"
    ambientParticleClass(1)=Class'HPParticle.totem_emit_sparkle'
    soundPickup=Sound'HPSounds.Items.pkup_totem'
    EventToSendOnPickup="JellyBeanPickupEvent"
    nPickupIncrement=0
    classStatusGroup=Class'HGame.StatusGroupJellybeans'
    classStatusItem=Class'HGame.StatusItemJellybeans'
    bBob=true
    vMaxBobDistance=(X=5.0000000,Y=5.0000000,Z=20.0000000)
    bRotate=true
    rRotationRate=(Pitch=0,Yaw=20000,Roll=0)
    bInterestActor=true
    AmbientSound=Sound'HPSounds.Events.totem_ambient_loop1'
    SoundRadius=2000.0000000
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
    bBlockCamera=false
}