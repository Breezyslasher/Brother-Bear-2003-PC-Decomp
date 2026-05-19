class SalmonRunControllerOtherBear extends SalmonRunControllerCreature
    notplaceable;

const BUBBLE_STREAM = 0;
const BUBBLE_EXPLOSION_1 = 1;
const BUBBLE_EXPLOSION_2 = 2;

enum enumSalmonAnimSet
{
    _ANIM_SwipeNone,                // 0
    _ANIM_SwipeUp,                  // 1
    _ANIM_SwipeDown,                // 2
    _ANIM_SwipeNeutral              // 3
};

var() name SwipeSalmonAnim;
var() name SwipeSalmonUpAnim;
var() name SwipeSalmonDownAnim;
var SalmonRunControllerOtherBear.enumSalmonAnimSet SalmonAnimType;

function Start(bool bShowPawn, optional bool bJumpToStart, optional InterpolationPoint startIP)
{
    super.Start(bShowPawn, bJumpToStart, startIP);
    EffectsMgr.bAlwaysPlay[0] = 0;
    EffectsMgr.bAlwaysPlay[1] = 1;
    EffectsMgr.bAlwaysPlay[2] = 1;
    EffectsMgr.PlayEffect(1);
    EffectsMgr.PlayEffect(2);
    return;
}

function OnTouch(Actor Other)
{
    // End:0x39
    if(!Other.__NFUN_303__('Trigger') && !Other.__NFUN_303__('Salmon'))
    {
        CollideWithObject(Other);
    }
    super.OnTouch(Other);
    return;
}

function OnBump(Actor Other)
{
    // End:0x39
    if(!Other.__NFUN_303__('Trigger') && !Other.__NFUN_303__('Salmon'))
    {
        CollideWithObject(Other);
    }
    super.OnBump(Other);
    return;
}

event OnHitWall(Vector HitNormal, Actor HitWall)
{
    return;
}

function bool CanPickUpSalmon(Salmon S)
{
    return true;
    return;
}

function TouchedSalmon(Salmon S)
{
    local float fDiff;

    fDiff = S.Location.Z - AttachedActor.Location.Z;
    // End:0x62
    if(S.Location.Z > AttachedActor.Location.Z)
    {
        SwipeSalmonUp();        
    }
    else
    {
        // End:0x9B
        if(S.Location.Z < (AttachedActor.Location.Z - byte(100)))
        {
            SwipeSalmonDown();            
        }
        else
        {
            SwipeSalmonNeutral();
        }
    }
    return;
}

function SwipeSalmonUp()
{
    // End:0x59
    if(bool(SalmonAnimType) != bool(1))
    {
        AttachedActor.__NFUN_259__(SwipeSalmonUpAnim, 1.5000000, 0.1200000);
        SalmonAnimType = 1;
        AnimType = 0;
        EffectsMgr.PlayEffect(0);
        EffectsMgr.PlayEffect(1);
    }
    return;
}

function SwipeSalmonDown()
{
    // End:0x59
    if(bool(SalmonAnimType) != bool(2))
    {
        AttachedActor.__NFUN_259__(SwipeSalmonDownAnim, 1.5000000, 0.1200000);
        EffectsMgr.PlayEffect(0);
        EffectsMgr.PlayEffect(1);
        SalmonAnimType = 2;
        AnimType = 0;
    }
    return;
}

function SwipeSalmonNeutral()
{
    // End:0x59
    if(bool(SalmonAnimType) != bool(3))
    {
        AttachedActor.__NFUN_259__(SwipeSalmonAnim, 1.5000000, 0.1200000);
        SalmonAnimType = 3;
        AnimType = 0;
        EffectsMgr.PlayEffect(0);
        EffectsMgr.PlayEffect(1);
    }
    return;
}

function SetDownAnimation()
{
    // End:0x55
    if((bool(AnimType) != bool(5)) && bool(SalmonAnimType) == bool(0))
    {
        AttachedActor.__NFUN_260__(UpAnim,, 0.1200000);
        AnimType = 5;
        SalmonAnimType = 0;
        EffectsMgr.PlayEffect(0);
    }
    return;
}

function SetUpAnimation()
{
    // End:0x55
    if((bool(AnimType) != bool(4)) && bool(SalmonAnimType) == bool(0))
    {
        AttachedActor.__NFUN_260__(UpAnim,, 0.1200000);
        AnimType = 4;
        SalmonAnimType = 0;
        EffectsMgr.PlayEffect(0);
    }
    return;
}

function SetIdleAnimation()
{
    // End:0x55
    if((bool(AnimType) != bool(1)) && bool(SalmonAnimType) == bool(0))
    {
        AttachedActor.__NFUN_260__(IdleAnim,, 0.1200000);
        AnimType = 1;
        SalmonAnimType = 0;
        EffectsMgr.PlayEffect(0);
    }
    return;
}

function OnAnimEnd()
{
    // End:0x54
    if(((AttachedActor.AnimSequence == SwipeSalmonAnim) || AttachedActor.AnimSequence == SwipeSalmonUpAnim) || AttachedActor.AnimSequence == SwipeSalmonDownAnim)
    {
        SalmonAnimType = 0;
    }
    super(AttachedToTargetController).OnAnimEnd();
    return;
}

defaultproperties
{
    SwipeSalmonAnim="swimEat"
    SwipeSalmonUpAnim="swimEat"
    SwipeSalmonDownAnim="swimEat"
    fCrashDeaccelerationRate=0.2000000
    IdleAnim="swimstroke"
    LeftAnim="swimUpDown"
    RightAnim="swimUpDown"
    UpAnim="swimUpDown"
    DownAnim="swimUpDown"
    RollAnim="iceSlideRoll"
    CollisionRadius=40.0000000
    CollisionHeight=40.0000000
}