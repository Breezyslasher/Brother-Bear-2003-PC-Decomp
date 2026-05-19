class StalagmiteIce extends BearsIce
    config;

var Class<ParticleFX> fxFallingIceClass;
var Class<ParticleFX> fxFallingMistClass;
var ParticleFX fxFallingIce;
var ParticleFX fxFallingMist;
var Vector vNewLocation;
var Vector FallingIceLocation;
var Vector CollideIceLocation;
var Rotator CollideIceRotation;
var bool beenHit;
var Sound ShatterSounds[2];

event FellOutOfWorld()
{
    fxFallingIce.Shutdown();
    fxFallingMist.Shutdown();
    super(Pawn).FellOutOfWorld();
    return;
}

auto state StateBegin
{
    function Touch(Actor Other)
    {
        local Vector vDir;

        super(HProp).Touch(Other);
        // End:0x125
        if(Other.__NFUN_303__('BearHero'))
        {
            beenHit = true;
            FallingIceLocation = Location;
            FallingIceLocation.Z = playerHero.Location.Z - (playerHero.CollisionHeight / byte(2));
            vDir = Normal(Location - playerHero.Location);
            CollideIceLocation = playerHero.Location + ((playerHero.CollisionRadius + 25.0000000) * vDir);
            CollideIceLocation.Z = playerHero.Location.Z + (playerHero.CollisionHeight / byte(2));
            CollideIceRotation = playerHero.Rotation;
            __NFUN_278__(Class'HPParticle.IceShardCollision', self,, CollideIceLocation, CollideIceRotation);
            __NFUN_264__(ShatterSounds[Rand(2)], 5);
            GotoState('StateWaiting');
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

state StateWaiting
{Begin:

    fxFallingIce = __NFUN_278__(fxFallingIceClass,,, FallingIceLocation, CollideIceRotation);
    fxFallingMist = __NFUN_278__(fxFallingMistClass,,, FallingIceLocation, CollideIceRotation);
    SetCollisionSize(0.0000000, 0.0000000);
    SetCollision(false, false, false);
    bCollideWorld = false;
    SetPhysics(2);
    bHidden = true;
    Sleep(1.5000000);
    GotoState('stateDestroy');
    stop;                
}

state stateDestroy
{Begin:

    playerHero.ClientMessage("DESTROY");
    fxFallingIce.Shutdown();
    fxFallingMist.Shutdown();
    Destroy();
    stop;        
}

defaultproperties
{
    fxFallingIceClass=Class'HPParticle.iceShard_01'
    fxFallingMistClass=Class'HPParticle.IceFallMist'
    ShatterSounds(0)=Sound'HPSounds.Events.IRun_Stalagtite_shatter'
    ShatterSounds(1)=Sound'HPSounds.Events.IRun_Stalagtite_shatter2'
    Tag="StalagmiteIce"
    Mesh=SkeletalMesh'HProps.skStalagmiteIceMesh'
    DrawScale=1.5000000
    TransientSoundRadius=50000.0000000
    CollisionRadius=50.0000000
    CollisionHeight=178.0000000
    bBlockCamera=false
}