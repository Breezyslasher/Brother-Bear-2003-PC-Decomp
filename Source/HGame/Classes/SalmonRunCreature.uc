class SalmonRunCreature extends AttachedCreature
    config;

function Start(bool bShowPawn)
{
    // End:0x47
    if(MyAttachedController == none)
    {
        MyAttachedController = __NFUN_278__(Class'HGame.SalmonRunControllerCreature',,, Location + Vec(0.0000000, 0.0000000, 550.0000000));
        MyAttachedController.Init(self);
    }
    MyAttachedController.Start(bShowPawn, true, IPStart);
    return;
}

defaultproperties
{
    EffectParticleClass(0)=Class'HPParticle.BubbleStream'
    EffectParticleClass(1)=Class'HPParticle.BubbleStream'
    EffectParticleClass(2)=Class'HPParticle.BubbleStream'
    EffectAttachToBoneName="Body_nose2"
    IdleAnim="swimstroke"
    LeftAnim="swimstroke"
    RightAnim="swimstroke"
    JumpLeftAnim="swimstroke"
    JumpRightAnim="swimstroke"
    JumpLoopAnim="swimstroke"
    JumpLandAnim="swimstroke"
    Mesh=none
}