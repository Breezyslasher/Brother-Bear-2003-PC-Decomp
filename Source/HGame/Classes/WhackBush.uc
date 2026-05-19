class WhackBush extends GenericSpawner
    config;

var() name BearSwipeAnim;
var Mesh NoBerriesMesh;
var Sound BumpSounds[7];

event Bump(Actor Other)
{
    // End:0xB1
    if(Other == playerHero)
    {
        // End:0xB1
        if(Other.__NFUN_303__('BearHero') && BearHero(Other).CachedGoalActor == self)
        {
            bClickableClicked = true;
            BearHero(Other).SwipableObject = self;
            BearHero(Other).SwipeObjectAnim = BearSwipeAnim;
            Other.GotoState('SwipingObject');
            // End:0xB1
            if(BearHero(Other).bSpecialNavMode)
            {
                BearHero(Other).bSpecialNavMode = false;
            }
        }
    }
    __NFUN_264__(BumpSounds[Rand(7)], 3,, true);
    return;
}

function SpawnObject(int Index)
{
    MultiSkins[1] = Texture'HProps.Skins.skBerryInvisibleTex0';
    super.SpawnObject(Index);
    return;
}

function PlaySoundForSpawnedObject(int Index)
{
    return;
}

function OnRebirth()
{
    LogInternal(string(self.Name) $ "OnRebirth Called");
    // End:0x4D
    if(!PlayerCanSeeMe())
    {
        Lives = default.Lives;
        GotoState('StateStart');
        MultiSkins[1] = default.MultiSkins[1];        
    }
    else
    {
        // End:0x5F
        if(bRebirthSpawn)
        {
            SetTimer(5.0000000, false);
        }
    }
    return;
}

defaultproperties
{
    BearSwipeAnim="swipe"
    BumpSounds(0)=Sound'HPSounds.Events.all_Foliage_bump1'
    BumpSounds(1)=Sound'HPSounds.Events.all_Foliage_bump2'
    BumpSounds(2)=Sound'HPSounds.Events.all_Foliage_bump3'
    BumpSounds(3)=Sound'HPSounds.Events.all_Foliage_bump4'
    BumpSounds(4)=Sound'HPSounds.Events.all_Foliage_bump5'
    BumpSounds(5)=Sound'HPSounds.Events.all_Foliage_bump6'
    BumpSounds(6)=Sound'HPSounds.Events.all_Foliage_bump7'
    GoodieToSpawn=Class'HGame.BerryBlue'
    Anims=()
    Snds=()
    bRebirthSpawn=true
    fRebirthMin=10.0000000
    fRebirthMax=40.0000000
    fSpawnDelay=0.5000000
    bClickableActive=true
    BClickableAlways=true
    bSpecialPawn=true
    Physics=0
    Mesh=SkeletalMesh'HProps.skWhackBushBlueMesh'
    AmbientGlow=175
    TransientSoundRadius=10000.0000000
    CollisionRadius=50.0000000
    CollisionHeight=60.0000000
    CollideType=0
    bAlignBottomAlways=true
}