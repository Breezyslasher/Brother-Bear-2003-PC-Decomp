class SlidingCreatureChipmunk extends SlidingCreature
    config;

defaultproperties
{
    StartingOffset=-100.0000000
    bDisappearAfterWipeout=true
    fTimeBeforeDisappear=2.0000000
    IdleAnim="Slide"
    LeftAnim="Slide"
    RightAnim="Slide"
    JumpLeftAnim="Slide"
    JumpRightAnim="Slide"
    JumpLoopAnim="Slide"
    JumpLandAnim="icefall"
    SpinCrashAnim="icefall"
    Mesh=SkeletalMesh'HPModels.skChipmunkMesh'
    CollisionRadius=15.0000000
    CollisionHeight=10.0000000
}