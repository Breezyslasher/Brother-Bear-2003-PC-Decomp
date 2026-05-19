class IceRunCamTarget extends BaseCamTarget
    config;

function UpdateOrientation()
{
    local Vector Delta, Position;

    // End:0x164
    if(aAttachedTo != none)
    {
        Position.X = ((2.0000000 * aAttachedTo.Location.X) + BearHero(aAttachedTo).MyIceRunController.Target.Location.X) / byte(3);
        Position.Y = ((2.0000000 * aAttachedTo.Location.Y) + BearHero(aAttachedTo).MyIceRunController.Target.Location.Y) / byte(3);
        Position.Z = aAttachedTo.Location.Z;
        Delta = Vec(0.0000000, 0.0000000, aAttachedTo.SavedPrePivotZ);
        SetNewRotation(BearHero(aAttachedTo).MyIceRunController.Target.Rotation);
        // End:0x14E
        if(bRelative)
        {
            SetLocation((Position + Delta) + (vOffset >> Rotation));            
        }
        else
        {
            SetLocation((Position + Delta) + vOffset);
        }
    }
    return;
}
