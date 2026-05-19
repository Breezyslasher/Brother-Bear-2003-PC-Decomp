class BearDestroyableObject extends DestroyableObject
    config;

var() name BearSwipeAnim;

function Tick(float DeltaTime)
{
    super(HProp).Tick(DeltaTime);
    // End:0x30
    if(bClickableClicked && Lives > 0)
    {
        bClickableClicked = false;
        GotoState('stateHit');
    }
    return;
}

event Bump(Actor Other)
{
    // End:0x112
    if(Other == Level.PlayerHeroActor)
    {
        LogInternal("BearDestroyableObject Bump Other==playerHero ");
        // End:0x112
        if(Other.__NFUN_303__('BearHero') && BearHero(Other).CachedGoalActor == self)
        {
            LogInternal("BearDestroyableObject Bump BearHero");
            bClickableClicked = true;
            BearHero(Other).SwipableObject = self;
            BearHero(Other).SwipeObjectAnim = BearSwipeAnim;
            Other.GotoState('SwipingObject');
            // End:0x112
            if(BearHero(Other).bSpecialNavMode)
            {
                BearHero(Other).bSpecialNavMode = false;
            }
        }
    }
    return;
}

defaultproperties
{
    BearSwipeAnim="swipe"
    bClickableActive=true
    bClickableHPawn=true
    BClickableAlways=true
    bSpecialPawn=true
    TransientSoundRadius=10000.0000000
}