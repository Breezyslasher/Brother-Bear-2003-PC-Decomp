class cFacialAnimChannel extends AnimChannel
    notplaceable;

var name DefaultFaceAnim;
var bool bDoFacialAnims;

function PlayFacialAnim(name AnimName, optional bool bDefaultAnim, optional float TweenTime, optional float HoldTime)
{
    // End:0x0D
    if(!bDoFacialAnims)
    {
        return;
    }
    // End:0x27
    if(AnimName == 'None')
    {
        AnimName = DefaultFaceAnim;
    }
    // End:0x3E
    if(TweenTime == byte(0))
    {
        TweenTime = 1.0000000;
    }
    __NFUN_259__(AnimName, 1.0000000, TweenTime);
    // End:0x72
    if((HoldTime > byte(0)) && !bDefaultAnim)
    {
        SetTimer(HoldTime, false);
    }
    // End:0x86
    if(bDefaultAnim)
    {
        DefaultFaceAnim = AnimName;
    }
    return;
}

function Timer()
{
    // End:0x0D
    if(!bDoFacialAnims)
    {
        return;
    }
    PlayFacialAnim(DefaultFaceAnim);
    return;
}

defaultproperties
{
    DefaultFaceAnim="brow_rest"
    bDoFacialAnims=true
}