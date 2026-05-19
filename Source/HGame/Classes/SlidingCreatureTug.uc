class SlidingCreatureTug extends SlidingCreature
    config;

defaultproperties
{
    StartingOffset=-100.0000000
    bDisappearAfterWipeout=true
    fTimeBeforeDisappear=2.0000000
    fWipeoutRotationRate=2000.0000000
    IdleAnim="IceRunIdle"
    LeftAnim="IceRunLeft"
    RightAnim="IceRunRight"
    JumpLeftAnim="IceRunLeft"
    JumpRightAnim="IceRunRight"
    JumpLoopAnim="IceRunJump"
    JumpLandAnim="IceRunIdle"
    Mesh=SkeletalMesh'HPModels.skTugMesh'
    CollisionRadius=60.0000000
    CollisionHeight=50.0000000
}