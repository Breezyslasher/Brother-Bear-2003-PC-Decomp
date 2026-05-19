class Acorn extends HealthPickup
    config;

var Sound AcornPickupSounds[6];

function PreBeginPlay()
{
    soundPickup = AcornPickupSounds[Rand(6)];
    super(BearsPickups).PreBeginPlay();
    return;
}

defaultproperties
{
    AcornPickupSounds(0)=Sound'HPSounds.Events.Pkup_Acorn1'
    AcornPickupSounds(1)=Sound'HPSounds.Events.Pkup_Acorn2'
    AcornPickupSounds(2)=Sound'HPSounds.Events.Pkup_Acorn3'
    AcornPickupSounds(3)=Sound'HPSounds.Events.Pkup_Acorn4'
    AcornPickupSounds(4)=Sound'HPSounds.Events.Pkup_Acorn5'
    AcornPickupSounds(5)=Sound'HPSounds.Events.Pkup_Acorn6'
    soundPickup=Sound'HPSounds.Items.pickup_acorn'
    EventToSendOnPickup="JellyBeanPickupEvent"
    classStatusGroup=Class'HGame.StatusGroupAcorn'
    classStatusItem=Class'HGame.StatusItemAcorn'
    bBob=true
    vBobSpeed=(X=2.0000000,Y=0.5000000,Z=3.0000000)
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=16.0000000)
    bRotate=true
    rRotationRate=(Pitch=0,Yaw=40000,Roll=0)
    LODBias=0.5000000
    Tag="Acorn"
    bPersistent=true
    Rotation=(Pitch=0,Yaw=0,Roll=6000)
    Texture=Texture'HPParticle.hp_fx.General.PineCone_SKIN'
    Mesh=SkeletalMesh'HProps.skAcornMesh'
    DrawScale=0.2000000
    bUnlit=true
    CollisionRadius=20.0000000
    CollisionHeight=25.0000000
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
    bBlockCamera=false
}