class HVessel extends HProp
    config;

var() bool bWaitForPlayer;
var() bool bCorralPlayer;
var() bool bRotatePlayer;
var float SavedShadowSizeFactor;
var float SavedGroundSpeed;

function PostBeginPlay()
{
    super(HPawn).PostBeginPlay();
    SavedShadowSizeFactor = ActorShadow(playerHero.Shadow).ShadowSizeFactor;
    SavedGroundSpeed = playerHero.GroundSpeed;
    return;
}

function Tick(float DeltaTime)
{
    super.Tick(DeltaTime);
    // End:0x86
    if((playerHero.Base == self) && ActorShadow(playerHero.Shadow).ShadowSizeFactor != 0.0000000)
    {
        ActorShadow(playerHero.Shadow).ShadowSizeFactor = 0.0000000;
        // End:0x86
        if(bCorralPlayer)
        {
            playerHero.GroundSpeed = 0.0000000;
        }
    }
    // End:0x101
    if((playerHero.Base != self) && ActorShadow(playerHero.Shadow).ShadowSizeFactor == 0.0000000)
    {
        ActorShadow(playerHero.Shadow).ShadowSizeFactor = SavedShadowSizeFactor;
        // End:0x101
        if(bCorralPlayer)
        {
            playerHero.GroundSpeed = SavedGroundSpeed;
        }
    }
    // End:0x123
    if(!bWaitForPlayer)
    {
        // End:0x120
        if(GetStateName() == 'stateWait')
        {
            GotoState('patrol');
        }        
    }
    else
    {
        // End:0x14D
        if((GetStateName() == 'stateWait') && playerHero.Base == self)
        {
            GotoState('patrol');
        }
        // End:0x177
        if((GetStateName() != 'stateWait') && playerHero.Base != self)
        {
            GotoState('stateWait');
        }
    }
    return;
}

auto state() stateWait
{
    function BeginState()
    {
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
        Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
        DesiredRotation.Pitch = 0;
        DesiredRotation.Yaw = DesiredRotation.Yaw;
        return;
    }
Begin:

    stop;            
}

defaultproperties
{
    bCanStrafe=true
    AirSpeed=50.0000000
    Physics=4
    RotationRate=(Pitch=4096,Yaw=8192,Roll=3072)
}