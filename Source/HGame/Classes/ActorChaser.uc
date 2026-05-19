class ActorChaser extends HiddenHPawn
    config;

var() bool bActive;

state stateIdle
{Begin:

    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    stop;    
}

auto state stateChase
{
    function Tick(float dtime)
    {
        local float f;

        super(HPawn).Tick(dtime);
        Acceleration = Normal(Owner.Location - Location) * AccelRate;
        Acceleration += (-Velocity * 0.5000000);
        Velocity += (Acceleration * dtime);
        f = VSize(Velocity);
        // End:0x86
        if(f > AirSpeed)
        {
            Velocity *= (AirSpeed / f);
        }
        SetLocation(Location + (Velocity * dtime));
        return;
    }
    stop;
}

defaultproperties
{
    bActive=true
    AirSpeed=90.0000000
    AccelRate=150.0000000
}