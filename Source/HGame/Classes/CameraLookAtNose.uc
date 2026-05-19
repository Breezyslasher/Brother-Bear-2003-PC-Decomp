class CameraLookAtNose extends Trigger;

function Activate(Actor Other, Pawn Instigator)
{
    local Vector LookAtNose;

    LookAtNose.X = 50.0000000;
    LookAtNose.Y = 0.0000000;
    LookAtNose.Z = 0.0000000;
    // End:0x95
    if((Other != none) && Kenai(Other) != none)
    {
        LogInternal(" Trigger CameraLookAtNose " $ string(LookAtNose));
        Hero(Other).Cam.SetOffset(LookAtNose);
    }
    return;
}

defaultproperties
{
    TriggerType=5
}