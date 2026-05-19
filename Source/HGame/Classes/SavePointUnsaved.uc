class SavePointUnsaved extends BearsRocks
    config;

var bool bActive;
var() string OptionalSaveScreenBMP;
var bool bFirstSave;
var SavePointUnsavedActivator SaveCollider;
var() int RockCollisionRadius;
var() int RockCollisionHeight;
var() Sound OnSaveSound;
var float ReCheckTime;

function PreBeginPlay()
{
    super(HProp).PreBeginPlay();
    AmbientSound = default.AmbientSound;
    SoundRadius = default.SoundRadius;
    SoundVolume = default.SoundVolume;
    SoundPitch = default.SoundPitch;
    return;
}

function PostBeginPlay()
{
    super(HPawn).PostBeginPlay();
    // End:0x5D
    if(SaveCollider == none)
    {
        SaveCollider = SavePointUnsavedActivator(FancySpawn(Class'HGame.SavePointUnsavedActivator', self,, Location + Vec(0.0000000, 0.0000000, 0.0000000)));
        SaveCollider.SetCollisionSize(byte(RockCollisionRadius), byte(RockCollisionHeight));
    }
    return;
}

function OnSaveGame()
{
    __NFUN_264__(OnSaveSound);
    // End:0x49
    if(bFirstSave)
    {
        bFirstSave = false;
        Mesh = SkeletalMesh'HProps.skSavePointSavedMesh';
        BearHero(Level.PlayerHeroActor).SaveBearsGame(OptionalSaveScreenBMP);        
    }
    else
    {
        Mesh = SkeletalMesh'HProps.skSavePointSavedMesh';
        BearHero(Level.PlayerHeroActor).SaveBearsGame(OptionalSaveScreenBMP);
    }
    return;
}

event Touch(Actor Other)
{
    // End:0x94
    if(Other == Level.PlayerHeroActor)
    {
        // End:0x8D
        if(BearHero(Level.PlayerHeroActor).OkayToSave())
        {
            // End:0x8A
            if(bActive && bFirstSave)
            {
                Level.PlayerHeroActor.ClientMessage((("" $ string(self)) $ " Bump, other: ") $ string(Other));
                OnSaveGame();
            }            
        }
        else
        {
            GotoState('ReChecking');
        }
    }
    return;
}

state ReChecking
{
    function EndState()
    {
        ReCheckTime = 0.0000000;
        return;
    }

    function Tick(float DeltaTime)
    {
        local Kenai k, SavedKenai;

        ReCheckTime += DeltaTime;
        // End:0x6F
        foreach __NFUN_310__(Class'HGame.Kenai', k, byte(RockCollisionRadius))
        {
            SavedKenai = k;
            // End:0x6E
            if(BearHero(Level.PlayerHeroActor).OkayToSave())
            {
                // End:0x6E
                if(bActive && bFirstSave)
                {
                    GotoState('None');
                    OnSaveGame();
                }
            }            
        }        
        // End:0x86
        if(ReCheckTime > 10.0000000)
        {
            GotoState('None');
        }
        return;
    }
    stop;
}

defaultproperties
{
    bActive=true
    OptionalSaveScreenBMP="None"
    bFirstSave=true
    RockCollisionRadius=400
    RockCollisionHeight=125
    OnSaveSound=Sound'HPSounds.UI.SaveGame'
    attachedParticleClass=Class'HPParticle.BearSaveStoneSparkle'
    Tag="SavePointUnsaved"
    Mesh=SkeletalMesh'HProps.skSavePointUnsavedMesh'
    AmbientGlow=100
    AmbientSound=Sound'HPSounds.Events.totem_ambient_loop1'
    SoundRadius=5000.0000000
    SoundVolume=4.0000000
    TransientSoundVolume=4.0000000
    TransientSoundRadius=5000.0000000
    CollisionRadius=60.0000000
    CollisionHeight=125.0000000
    CollideType=1
}