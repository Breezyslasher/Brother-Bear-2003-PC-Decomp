class IceRunController extends AttachedToTargetController
    notplaceable;

var bool bFollowZStartJump;
var bool bFollowZJumpAnimEnded;
var bool bFollowZLandingJump;
var name JumpLeftAnim;
var name JumpRightAnim;
var name JumpLoopAnim;
var name JumpLandAnim;

function OnBeginState()
{
    super.OnBeginState();
    Pawn(AttachedActor).MaxStepHeight = 1.0000000;
    return;
}

function FollowZChanged()
{
    // End:0x23
    if(bFollowZ == true)
    {
        bFollowZStartJump = true;
        EffectsMgr.StopEffect();
    }
    return;
}

function OnAnimEnd()
{
    // End:0x54
    if(((AttachedActor.AnimSequence == JumpLeftAnim) || AttachedActor.AnimSequence == JumpRightAnim) || AttachedActor.AnimSequence == JumpLandAnim)
    {
        bFollowZJumpAnimEnded = true;
    }
    super.OnAnimEnd();
    return;
}

function OnLanded(Vector HitNormal)
{
    // End:0x4B
    if(bJumping || bFollowZStartJump)
    {
        AttachedActor.__NFUN_259__(JumpLandAnim,, 0.1200000);
        AnimType = 7;
        bFollowZStartJump = false;
        bJumping = false;
        bFollowZLandingJump = true;
    }
    AttachedActor.SetPhysics(0);
    super.OnLanded(HitNormal);
    return;
}

function SetAnimation(float DeltaTime)
{
    // End:0x7C
    if(bFollowZStartJump)
    {
        // End:0x39
        if((GetOffset(true)) < byte(0))
        {
            AttachedActor.__NFUN_259__(JumpLeftAnim,, 0.1200000);
            AnimType = 7;            
        }
        else
        {
            AttachedActor.__NFUN_259__(JumpRightAnim,, 0.1200000);
            AnimType = 7;
        }
        bFollowZStartJump = false;
        bJumping = true;
        AttachedActor.__NFUN_568__(Sound'HPSounds.Events.IRun_ice_constant_friction');        
    }
    else
    {
        // End:0xB2
        if(bJumping)
        {
            // End:0xAF
            if(bFollowZJumpAnimEnded)
            {
                AttachedActor.__NFUN_260__(JumpLoopAnim);
                AnimType = 7;
                bFollowZJumpAnimEnded = false;
            }            
        }
        else
        {
            // End:0xD7
            if(bFollowZLandingJump)
            {
                // End:0xD4
                if(bFollowZJumpAnimEnded)
                {
                    bFollowZLandingJump = false;
                    bFollowZJumpAnimEnded = false;
                }                
            }
            else
            {
                super.SetAnimation(DeltaTime);
            }
        }
    }
    return;
}

defaultproperties
{
    JumpLeftAnim="iceSlideJump_2"
    JumpRightAnim="iceSlideJump_1"
    JumpLoopAnim="iceslidejump"
    JumpLandAnim="iceslideLand"
    bLeftRight=true
    CamLookAtDistance=200.0000000
    CamFoV=110.0000000
}