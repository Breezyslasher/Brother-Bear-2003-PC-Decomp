class Moose extends Creatures
    abstract
    config;

var bool bStepSoundOne;
var Vector SplashLocation;

function PostBeginPlay()
{
    // End:0x1C
    if(bHeadTrackWhenBumped && HeadLookAnimChannel == none)
    {
        CreateHeadLookAnimChannel();
    }
    RotationRate.Roll = 0;
    RotationRate.Pitch = 0;
    super(HPawn).PostBeginPlay();
    return;
}

simulated function PlayFootStep()
{
    local Sound NewStepSound;
    local Texture HitTexture;
    local float Volume;
    local int SurfType, Flags;
    local float NewHeight;

    Volume = 1000.0000000;
    // End:0x41
    if(FootRegion.Zone.bWaterZone)
    {
        __NFUN_264__(WaterStep, 3, 1.0000000, false, Volume, 1.0000000);
        return;        
    }
    else
    {
        HitTexture = __NFUN_285__(Location + vect(0.0000000, 0.0000000, -128.0000000), Location, Flags);
        // End:0xA2
        if((HitTexture != none) && bool(HitTexture.FootstepSound) > 0)
        {
            SurfType = bool(HitTexture.FootstepSound);            
        }
        else
        {
            // End:0xCA
            if((DefaultFootstepSoundType > -1) && DefaultFootstepSoundType < 13)
            {
                SurfType = DefaultFootstepSoundType;
            }
        }
        // End:0x108
        if(SurfType == 5)
        {
            SplashLocation = Location;
            SplashLocation.Z -= (CollisionHeight * 0.8000000);
            __NFUN_278__(Class'HPParticle.WaterSplashSmall',,, SplashLocation);
        }
        NewStepSound = FootstepSounds[SurfType].Variants[Rand(FootstepSounds[SurfType].TotalVariations)];
    }
    // End:0x193
    if(NewStepSound != none)
    {
        // End:0x166
        if(bStepSoundOne)
        {
            __NFUN_264__(NewStepSound, 1, 1000.0000000, false, 1024.0000000,, true,,, FootstepSoundRollOff);            
        }
        else
        {
            __NFUN_264__(NewStepSound, 0, 1000.0000000, false, 1024.0000000,, true,,, FootstepSoundRollOff);
        }
        bStepSoundOne = !bStepSoundOne;
    }
    return;
}

defaultproperties
{
    bTurnWhenBumped=false
    bHeadTrackWhenBumped=true
    HeadRootBoneName="Body_Neck1"
    AnimTurnLeft="turnleft"
    AnimTurnRight="turnright"
    TurnAnimRate=2.0000000
    GroundSpeed=100.0000000
    bDoEyeBlinks=true
    FootstepSounds(5)=()
    FootstepSounds(6)=()
    FootstepSounds(8)=()
    FootstepSounds(9)=()
    FootstepSounds(10)=()
    FootstepSounds(11)=()
    FootstepSounds(12)=()
    DefaultFootstepSoundType=9
    DefaultLandedSoundType=-1
    TransientSoundRadius=10000.0000000
}