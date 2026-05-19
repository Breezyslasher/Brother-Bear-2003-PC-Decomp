class Tuke extends Moose
    config;

state Tuking
{
    function BeginState()
    {
        return;
    }

    function bool SafeToTurnHead()
    {
        // End:0x22
        if((AnimSequence != 'turnLeftStart') && AnimSequence != 'turnleftloop')
        {
            return true;
        }
        return false;
        return;
    }
Begin:

    SetPhysics(2);
    WaitForLanding();
    __NFUN_260__('Idle');
RandomTurn:


    // End:0x6E
    if((FRand() < 0.3300000) && SafeToTurnHead())
    {
        __NFUN_259__('turnLeftStart',, 0.1200000);
        FinishAnim();
        __NFUN_260__('turnleftloop',, 0.1200000);
        Sleep(4.0000000 + byte(Rand(3)));
        __NFUN_259__('turnLeftEnd',, 0.1200000);
        FinishAnim();
        __NFUN_260__('Idle');
    }
    Sleep(byte(Rand(5)));
    goto 'RandomTurn';
    stop;            
}

defaultproperties
{
    Mesh=SkeletalMesh'HPModels.skTukeMesh'
    DrawScale=1.1000000
    AmbientGlow=65
    CollisionRadius=50.0000000
    CollisionHeight=50.0000000
}