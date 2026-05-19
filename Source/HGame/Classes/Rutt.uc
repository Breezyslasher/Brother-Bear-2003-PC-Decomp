class Rutt extends Moose
    config;

state Rutting
{
    function BeginState()
    {
        return;
    }

    function bool SafeToTurnHead()
    {
        // End:0x22
        if((AnimSequence != 'turnrightStart') && AnimSequence != 'turnrightloop')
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
        __NFUN_259__('turnrightStart',, 0.1200000);
        FinishAnim();
        __NFUN_260__('turnrightloop',, 0.1200000);
        Sleep(4.0000000 + byte(Rand(3)));
        __NFUN_259__('turnrightEnd',, 0.1200000);
        FinishAnim();
        __NFUN_260__('Idle');
    }
    Sleep(byte(Rand(5)));
    goto 'RandomTurn';
    stop;            
}

defaultproperties
{
    Mesh=SkeletalMesh'HPModels.skRuttMesh'
    DrawScale=1.0500000
    AmbientGlow=65
    CollisionRadius=40.0000000
    CollisionHeight=40.0000000
}