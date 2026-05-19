class BounceBranch extends Animated
    config;

var() Sound BounceSound;

auto state IdleState
{
    function BeginState()
    {
        __NFUN_260__('IdleBranch');
        return;
    }
    stop;
}

state BounceState
{Begin:

    AnimRate = 0.0000000;
    __NFUN_259__('BounceBranch');
    __NFUN_264__(BounceSound);
    FinishAnim();
    GotoState('IdleState');
    stop;        
}

defaultproperties
{
    BounceSound=Sound'HPSounds.Events.bouncy_branch'
    TransientSoundRadius=10000.0000000
    CollisionRadius=170.0000000
    CollisionWidth=35.0000000
    CollisionHeight=50.0000000
    CollideType=2
}