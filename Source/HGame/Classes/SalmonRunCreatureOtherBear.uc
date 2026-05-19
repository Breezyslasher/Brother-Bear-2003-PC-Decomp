class SalmonRunCreatureOtherBear extends SalmonRunCreature
    config;

function Start(bool bShowPawn)
{
    LogInternal(string(self) $ " Start!!!! ");
    // End:0x5A
    if(MyAttachedController == none)
    {
        MyAttachedController = __NFUN_278__(Class'HGame.SalmonRunControllerOtherBear',,, Location + Vec(0.0000000, 0.0000000, 550.0000000));
        MyAttachedController.Init(self);
    }
    MyAttachedController.Start(bShowPawn, true, IPStart);
    return;
}

function AttachToLeftPaw(Salmon S)
{
    LogInternal((string(self) $ " AttachToLeftPaw ") $ string(S));
    S.SetOwner(self);
    S.AttachToOwner('Body_FLFoot');
    S.rTrailerRotationOffset.Yaw = 12000;
    S.bTrailerSameRotation = true;
    S.bTrailerPrePivot = true;
    S.PrePivot = Vec(0.0000000, 0.0000000, 0.0000000);
    return;
}

function AttachToMouth(Salmon S)
{
    LogInternal((string(self) $ " AttachToMouth ") $ string(S));
    S.SetOwner(self);
    S.AttachToOwner('Body_jaw_control');
    S.bTrailerSameRotation = true;
    S.bTrailerPrePivot = true;
    S.rTrailerRotationOffset.Yaw = 12000;
    S.PrePivot = Vec(-8.0000000, -1.0000000, 5.0000000);
    LogInternal((string(self) $ " AttachToMouth AnimSequence ") $ string(AnimSequence));
    // End:0x11D
    if((AnimSequence == 'swimEat') || AnimSequence == 'swimstroke')
    {
        S.rTrailerRotationOffset.Yaw = 14500;
        S.rTrailerRotationOffset.Roll = -8000;
    }
    return;
}

defaultproperties
{
    EffectParticleClass(1)=Class'HPParticle.BubbleSplashEntry'
    EffectParticleClass(2)=Class'HPParticle.BubbleSplashEntry'
    bWipeoutAtEnd=false
    bDisappearAfterWipeout=true
    UpAnim="swimstroke"
    DownAnim="swimstroke"
    Mesh=SkeletalMesh'HPModels.skGenBear1Mesh'
    DrawScale=0.9800000
    AmbientGlow=60
    Fatness=136
    CollisionRadius=35.0000000
    CollisionHeight=35.0000000
}