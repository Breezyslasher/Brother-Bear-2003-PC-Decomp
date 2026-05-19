class SalmonSpawner extends GenericSpawner
    config;

var() name BearSwipeAnim[3];

event Bump(Actor Other)
{
    local SalmonSpawner spawner;

    // End:0xE2
    if(Other.__NFUN_303__('BearHero'))
    {
        LogInternal("Bump");
        // End:0x3A
        foreach AllActors(Class'HGame.SalmonSpawner', spawner)
        {
            spawner.SetCollision(false);            
        }        
        // End:0xE2
        if(Other.__NFUN_303__('BearHero') && BearHero(Other).CachedGoalActor == self)
        {
            bClickableClicked = true;
            BearHero(Other).SwipableObject = self;
            BearHero(Other).SwipeObjectAnim = BearSwipeAnim[Rand(3)];
            Other.GotoState('SwipingObject');
            // End:0xE2
            if(BearHero(Other).bSpecialNavMode)
            {
                BearHero(Other).bSpecialNavMode = false;
            }
        }
    }
    return;
}

auto state StateStart
{
    function Tick(float DeltaTime)
    {
        super.Tick(DeltaTime);
        SetCollision(true);
        return;
    }
    stop;
}

defaultproperties
{
    BearSwipeAnim(0)="fishingswipe"
    BearSwipeAnim(1)="fishingbite"
    BearSwipeAnim(2)="swipe"
    GoodieToSpawn=Class'HGame.Salmon'
    Anims=()
    Snds=()
    Limits=()
    StartPos=(X=0.0000000,Y=0.0000000,Z=150.0000000)
    BaseParticlesZOffset=-120.0000000
    GoodieParticles(0)=none
    GoodieParticles(1)=none
    GoodieParticles(2)=none
    GoodieSound(0)=Sound'HPSounds.Critters.fish_jump'
    GoodieSound(1)=Sound'HPSounds.Critters.fish_jump'
    GoodieSound(2)=Sound'HPSounds.Critters.fish_jump'
    BaseDelay=1.0000000
    Lives=200
    bClickableActive=true
    BClickableAlways=true
    bSpecialPawn=true
    Physics=0
    Mesh=SkeletalMesh'HProps.skSalmonMesh'
    TransientSoundRadius=50000.0000000
    CollisionRadius=20.0000000
    CollisionHeight=10.0000000
    CollideType=0
    bAlignBottomAlways=true
}