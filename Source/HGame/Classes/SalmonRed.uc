class SalmonRed extends Salmon
    config;

var float fZValue;

state SCATTER
{
    function Tick(float DeltaTime)
    {
        // End:0x1A
        if(fZValue != Location.Z)
        {
            StopMoving();
        }
        super(HProp).Tick(DeltaTime);
        return;
    }
Begin:

    RotationRate.Yaw = 20000;
    RotationRate.Pitch = 0;
    fZValue = Location.Z;
    AirSpeed = GroundSpeed;
    MoveTo(Destination);
    AirSpeed = 0.0000000;
    GotoState('Idle');
    stop;        
}

defaultproperties
{
    bCanStrafe=true
    bCanWalk=true
    bCanDoSpecial=true
    JumpZ=0.0000000
    MaxStepHeight=0.0000000
}