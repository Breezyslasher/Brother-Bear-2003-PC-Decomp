class SnowBall extends BearsPickups
    config;

var Class<ParticleFX> fxSnowPuffClass;
var Class<ParticleFX> fxFallingMistClass;
var Rotator CollideIceRotation;
var Sound SnowballImpactSounds[3];

auto state StateBegin
{
    function Touch(Actor Other)
    {
        local ScoreManagerIceRun scoreManager;

        super(BearsPickups).Touch(Other);
        // End:0xAB
        if(Other.__NFUN_303__('BearHero'))
        {
            __NFUN_278__(fxSnowPuffClass, self);
            __NFUN_278__(Class'HPParticle.IceFallMist', self);
            scoreManager = Kenai(playerHero).IceRunManager;
            // End:0x71
            if(Other.__NFUN_303__('Kenai'))
            {
                scoreManager.KenaiSnowballs++;                
            }
            else
            {
                // End:0x95
                if(Other.__NFUN_303__('Koda'))
                {
                    scoreManager.KodaSnowballs++;
                }
            }
            __NFUN_264__(SnowballImpactSounds[Rand(3)], 5);
            GotoState('stateDestroy');
        }
        return;
    }

    function Bump(Actor Other)
    {
        Touch(Other);
        return;
    }
Begin:

    stop;            
}

state stateDestroy
{Begin:

    Destroy();
    stop;                
}

defaultproperties
{
    fxSnowPuffClass=Class'HPParticle.snowpuff'
    fxFallingMistClass=Class'HPParticle.IceFallMist'
    SnowballImpactSounds(0)=Sound'HPSounds.Events.IRun_Snowball_impact1'
    SnowballImpactSounds(1)=Sound'HPSounds.Events.IRun_Snowball_impact2'
    SnowballImpactSounds(2)=Sound'HPSounds.Events.IRun_Snowball_impact3'
    classStatusGroup=Class'HGame.StatusGroupSnowball'
    classStatusItem=Class'HGame.StatusItemSnowball'
    Tag="SnowBall"
    Mesh=SkeletalMesh'HProps.skSnowBallMesh'
    AmbientGlow=150
    bBlockCamera=false
}