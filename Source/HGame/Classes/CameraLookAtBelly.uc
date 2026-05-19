class CameraLookAtBelly extends Trigger;

function Activate(Actor Other, Pawn Instigator)
{
    local Vector LookAtBelly;

    LookAtBelly.X = 0.0000000;
    LookAtBelly.Y = 0.0000000;
    LookAtBelly.Z = 0.0000000;
    // End:0x96
    if((Other != none) && Kenai(Other) != none)
    {
        LogInternal(" Trigger CameraLookAtBelly " $ string(LookAtBelly));
        Hero(Other).Cam.SetOffset(LookAtBelly);
    }
    return;
}

defaultproperties
{
    TriggerType=5
}