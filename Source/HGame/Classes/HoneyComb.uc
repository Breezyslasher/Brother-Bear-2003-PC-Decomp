class HoneyComb extends BearsPickups
    config;

var Sound HoneyCombPickupSounds[6];

function PreBeginPlay()
{
    local int R;
    local Rotator Rot;

    R = Rand(3);
    // End:0x23
    if(R == 0)
    {
        Mesh = SkeletalMesh'HProps.skHoneyComb01Mesh';        
    }
    else
    {
        // End:0x3C
        if(R == 1)
        {
            Mesh = SkeletalMesh'HProps.skHoneyComb02Mesh';            
        }
        else
        {
            Mesh = SkeletalMesh'HProps.skHoneyComb03Mesh';
        }
    }
    Rot = Rotation;
    Rot.Yaw = Rand(65536);
    SetRotation(Rot);
    soundPickup = HoneyCombPickupSounds[Rand(6)];
    super.PreBeginPlay();
    return;
}

defaultproperties
{
    HoneyCombPickupSounds(0)=Sound'HPSounds.Items.pkup_honeycomb1'
    HoneyCombPickupSounds(1)=Sound'HPSounds.Items.pkup_honeycomb2'
    HoneyCombPickupSounds(2)=Sound'HPSounds.Items.pkup_honeycomb3'
    HoneyCombPickupSounds(3)=Sound'HPSounds.Items.pkup_honeycomb4'
    HoneyCombPickupSounds(4)=Sound'HPSounds.Items.pkup_honeycomb5'
    HoneyCombPickupSounds(5)=Sound'HPSounds.Items.pkup_honeycomb6'
    soundPickup=Sound'HPSounds.Items.pickup_acorn'
    EventToSendOnPickup="JellyBeanPickupEvent"
    classStatusGroup=Class'HGame.StatusGroupHoneycomb'
    classStatusItem=Class'HGame.StatusItemHoneycomb'
    vBobSpeed=(X=2.0000000,Y=0.5000000,Z=3.0000000)
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=16.0000000)
    rRotationRate=(Pitch=0,Yaw=40000,Roll=0)
    LODBias=0.5000000
    Tag="HoneyComb"
    bPersistent=true
    Rotation=(Pitch=0,Yaw=0,Roll=6000)
    Texture=Texture'HProps.Skins.skHoneyCombTex0'
    Mesh=SkeletalMesh'HProps.skHoneyComb01Mesh'
    DrawScale=0.6000000
    AmbientGlow=90
    bUnlit=true
    CollisionRadius=16.3235700
    CollisionHeight=3.3044930
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
    bBlockCamera=false
}