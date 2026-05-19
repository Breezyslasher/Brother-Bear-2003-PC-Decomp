class SlidingCreatureMoose extends SlidingCreature
    config;

var string CollideWithBearDialog[2];
var string DisappearingDialog[3];
var int CollisionDialogIndex;
var float CollisionDialogTime;

function PlayCollideWithBearDialog()
{
    // End:0x22
    if((Level.TimeSeconds - CollisionDialogTime) < byte(7))
    {
        return;        
    }
    else
    {
        CollisionDialogTime = Level.TimeSeconds;
    }
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ CollideWithBearDialog[CollisionDialogIndex], Class'Engine.Sound')), 5,, true);
    CollisionDialogIndex += 1;
    // End:0x80
    if(CollisionDialogIndex > 1)
    {
        CollisionDialogIndex = 0;
    }
    return;
}

function PlayDissappearingDialog()
{
    __NFUN_264__(Sound(DynamicLoadObject("AllDialog." $ DisappearingDialog[Rand(3)], Class'Engine.Sound')), 5,, true);
    return;
}

defaultproperties
{
    CollideWithBearDialog(0)="pc_rut_RuttIceRun_2"
    CollideWithBearDialog(1)="pc_rut_RuttIceRun_6"
    DisappearingDialog(0)="pc_rut_RuttIceRun_4"
    DisappearingDialog(1)="pc_rut_RuttIceRun_8"
    DisappearingDialog(2)="pc_rut_RuttIceRun_10"
    TransientSoundRadius=10000.0000000
}