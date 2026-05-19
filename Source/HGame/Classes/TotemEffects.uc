class TotemEffects extends Info
    abstract;

function Tick(float DeltaTime)
{
    super(Actor).Tick(DeltaTime);
    // End:0x27
    if(!bHidden)
    {
        SetRotation(Owner.Rotation);
    }
    return;
}

defaultproperties
{
    bHidden=false
    DrawType=2
}