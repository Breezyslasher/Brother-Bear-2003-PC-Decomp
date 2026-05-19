class SlidingCreature extends AttachedCreature
    config;

var() bool bStayNearKenai;
var() float fFrontDistance;
var() float fBehindDistance;

function Start(bool bShowPawn)
{
    // End:0x47
    if(MyAttachedController == none)
    {
        MyAttachedController = __NFUN_278__(Class'HGame.IceRunControllerCreature',,, Location + Vec(0.0000000, 0.0000000, 550.0000000));
        MyAttachedController.Init(self);
    }
    MyAttachedController.Start(bShowPawn, true, IPStart);
    return;
}

defaultproperties
{
    fFrontDistance=200.0000000
    fBehindDistance=500.0000000
    fWipeoutRotationRate=60000.0000000
}