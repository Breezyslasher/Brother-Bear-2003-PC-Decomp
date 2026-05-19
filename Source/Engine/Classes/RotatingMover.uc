class RotatingMover extends Mover
    notplaceable;

var() bool bUseRotateStep;
var() Rotator RotateStep;

function BeginPlay()
{
    super.BeginPlay();
    Disable('Tick');
    return;
}

function Tick(float fTimeDelta)
{
    super.Tick(fTimeDelta);
    // End:0x2E
    if(!bUseRotateStep)
    {
        SetRotation(Rotation + (RotationRate * fTimeDelta));
    }
    return;
}

function DoOpen()
{
    bOpening = true;
    bDelaying = false;
    __NFUN_264__(OpeningSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    // End:0xAB
    if(bUseRotateStep)
    {
        DesiredRotation += RotateStep;
        LogInternal((("RotatingMover::DoOpen() -> Current rot = " $ string(Rotation)) $ " desiredRot = ") $ string(DesiredRotation));
    }
    return;
}

function DoClose()
{
    local Actor A;

    bOpening = false;
    bDelaying = false;
    __NFUN_264__(ClosingSound, 0, MoverVolume,, MoverRadius, MoverPitch);
    // End:0x65
    if(Event != 'None')
    {
        // End:0x64
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.UnTrigger(self, Instigator);            
        }        
    }
    __NFUN_264__(MoveAmbientSound, 1, MoverVolume,, MoverRadius, MoverPitch,, true);
    Disable('Tick');
    return;
}

defaultproperties
{
    bRotateToDesired=true
}