class ItchyCloud extends HiddenHPawn
    config;

const BOOL_DEBUG_AI = false;

var bool bTouch;
var float fLifetime;
var bool bCanBeThrown;
var float timeSafe;
var bool bCanBeTouched;
var float iDamage;
var float DamageInterval;
var float waitTime;
var float collideRadius;

function PostBeginPlay()
{
    local HPawn Pawn;

    SetTimer(fLifetime, false);
    return;
}

function Timer()
{
    Destroy();
    return;
}

function Tick(float DeltaTime)
{
    super(HPawn).Tick(DeltaTime);
    waitTime += DeltaTime;
    // End:0x39
    if(waitTime > DamageInterval)
    {
        waitTime = 0.0000000;
        bCanBeTouched = true;
    }
    // End:0xD3
    if(VSize(Location - playerHero.Location) <= (playerHero.CollisionRadius + CollisionRadius))
    {
        // End:0xD3
        if(bCanBeTouched == true)
        {
            bCanBeTouched = false;
            // End:0xD3
            if(baseHUD(playerHero.myHUD).bCutSceneMode == false)
            {
                playerHero.TakeDamage(bool(iDamage), Pawn(Owner), Location, Velocity * byte(1), 'ItchyCloud');
            }
        }
    }
    return;
}

function playCloudSound()
{
    local Sound cloudSound;
    local int RandNum;

    cloudSound = Sound'HPSounds.Events.itchy_bush';
    __NFUN_264__(cloudSound, 0, __NFUN_1033__(0.6000000, 1.0000000),, 3000.0000000, __NFUN_1033__(0.5000000, 1.6000000),, false);
    return;
}

auto state StartHere
{Begin:

    SetCollisionSize(collideRadius, default.CollisionHeight);
    playCloudSound();
    stop;                
}

defaultproperties
{
    bTouch=true
    fLifetime=1.5000000
    bCanBeTouched=true
    iDamage=37.0000000
    DamageInterval=1.0000000
    attachedParticleClass=Class'HPParticle.ItchyBushCloud'
    DrawType=0
    CollisionRadius=100.0000000
    CollisionHeight=100.0000000
    bCollideActors=true
}