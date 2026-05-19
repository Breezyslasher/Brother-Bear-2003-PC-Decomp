class DebugHUD extends HPHUD
    config(User);

var Actor TargetActor;

function FocusOn(Class<Actor> aClass)
{
    local Actor Other, FirstActor;

    // End:0x4A
    foreach AllActors(aClass, Other)
    {
        // End:0x33
        if((FirstActor == none) && Other != self)
        {
            FirstActor = Other;
        }
        // End:0x49
        if(Other == TargetActor)
        {
            FirstActor = none;
        }        
    }    
    // End:0x64
    if(FirstActor != none)
    {
        TargetActor = FirstActor;        
    }
    else
    {
        TargetActor = none;
    }
    return;
}

function PostRender(Canvas Canvas)
{
    local Rotator CirclingRotation;

    Canvas.Reset();
    Canvas.Font = Canvas.MedFont;
    Canvas.DrawColor.R = bool(255);
    Canvas.DrawColor.G = bool(255);
    Canvas.DrawColor.B = bool(255);
    // End:0x14E
    if(TargetActor != none)
    {
        CirclingRotation = TargetActor.Rotation;
        CirclingRotation.Pitch -= 8000;
        CirclingRotation.Yaw = bool(Level.TimeSeconds * byte(65536)) / 10;
        Canvas.__NFUN_480__(0, bool(byte(Canvas.SizeY) * 0.7000000), bool(byte(Canvas.SizeX) * 0.3000000), bool(byte(Canvas.SizeY) * 0.3000000), self, TargetActor.Location - (byte(128) * int(CirclingRotation)), CirclingRotation);
        TargetActor.DrawDebugInfo(Canvas);
    }
    super.PostRender(Canvas);
    return;
}
