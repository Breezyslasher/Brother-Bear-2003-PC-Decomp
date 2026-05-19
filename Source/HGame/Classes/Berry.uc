class Berry extends BearsPickups
    config;

var() Sound good;
var() Sound Bad;
var float fPickupFlyTime;
var() bool bFallsToGround;
var int iSkinTexture;
var bool bInitialized;

function PreBeginPlay()
{
    super.PreBeginPlay();
    return;
}

event Touch(Actor Other)
{
    switch(Rand(4))
    {
        // End:0x18
        case 0:
            soundPickup = Sound'HPSounds.Items.pkup_berry1';
            // End:0x53
            break;
        // End:0x2A
        case 1:
            soundPickup = Sound'HPSounds.Items.pkup_berry2';
            // End:0x53
            break;
        // End:0x3D
        case 2:
            soundPickup = Sound'HPSounds.Items.pkup_berry3';
            // End:0x53
            break;
        // End:0x50
        case 3:
            soundPickup = Sound'HPSounds.Items.pkup_berry4';
            // End:0x53
            break;
        // End:0xFFFF
        default:
            break;
    }
    super.Touch(Other);
    return;
}

auto state BounceIntoPlace
{
    function BeginState()
    {
        local KodaInterestManager k;

        // End:0x29
        foreach AllActors(Class'HGame.KodaInterestManager', k)
        {
            k.AddToList(self, 1.0000000);
            // End:0x29
            break;            
        }        
        // End:0x3B
        if(bFallsToGround)
        {
            SetPhysics(2);            
        }
        else
        {
            SetPhysics(0);
        }
        return;
    }
    stop;
}

defaultproperties
{
    bFallsToGround=true
    soundPickup=Sound'HPSounds.Events.pickup_berries-to-HUD_swoosh'
    EventToSendOnPickup="JellyBeanPickupEvent"
    classStatusGroup=Class'HGame.StatusGroupJellybeans'
    classStatusItem=Class'HGame.StatusItemJellybeans'
    bBounceIntoPlace=true
    soundBounce=Sound'HPSounds.Events.berry_bounce'
    Physics=1
    Tag="Berry"
    bPersistent=true
    Mesh=SkeletalMesh'HProps.skBerryBlueMesh'
    AmbientGlow=200
    CollisionRadius=32.0000000
    CollisionHeight=10.0000000
    bCollideWorld=true
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
    bBlockCamera=false
    bBounce=true
}