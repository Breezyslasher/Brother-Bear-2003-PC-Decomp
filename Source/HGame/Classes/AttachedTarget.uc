class AttachedTarget extends PathPawn
    config;

var Actor AttachedActor;

function SetAttachedActor(Actor A)
{
    AttachedActor = A;
    return;
}

event FinishedInterpolation(InterpolationPoint Other)
{
    super.FinishedInterpolation(Other);
    AttachedActor.FinishedInterpolation(Other);
    return;
}

function Vector GetMaxOffsetNonPenalty()
{
    return IM.MaxOffsetNonPenalty;
    return;
}

function Vector GetMinOffsetNonPenalty()
{
    return IM.MinOffsetNonPenalty;
    return;
}

function Vector GetMaxOffset()
{
    local Vector Max;
    local float actorSize;

    // End:0x1F
    if(AttachedActor != none)
    {
        actorSize = AttachedActor.CollisionRadius;
    }
    // End:0xBE
    if(IM != none)
    {
        Max = IM.MaxOffset - Vec(actorSize, actorSize, actorSize);
        // End:0x76
        if(Max.X < byte(0))
        {
            Max.X = 0.0000000;
        }
        // End:0x97
        if(Max.Y < byte(0))
        {
            Max.Y = 0.0000000;
        }
        // End:0xB8
        if(Max.Z < byte(0))
        {
            Max.Z = 0.0000000;
        }
        return Max;
    }
    // End:0x160
    if(CurrentIP != none)
    {
        Max = CurrentIP.MaxOffset - Vec(actorSize, actorSize, actorSize);
        // End:0x115
        if(Max.X < byte(0))
        {
            Max.X = 0.0000000;
        }
        // End:0x136
        if(Max.Y < byte(0))
        {
            Max.Y = 0.0000000;
        }
        // End:0x157
        if(Max.Z < byte(0))
        {
            Max.Z = 0.0000000;
        }
        return Max;        
    }
    else
    {
        return Max;
    }
    return;
}

function Vector GetMinOffset()
{
    local Vector Min;
    local float actorSize;

    // End:0x1F
    if(AttachedActor != none)
    {
        actorSize = AttachedActor.CollisionRadius;
    }
    // End:0xBE
    if(IM != none)
    {
        Min = IM.MinOffset - Vec(actorSize, actorSize, actorSize);
        // End:0x76
        if(Min.X < byte(0))
        {
            Min.X = 0.0000000;
        }
        // End:0x97
        if(Min.Y < byte(0))
        {
            Min.Y = 0.0000000;
        }
        // End:0xB8
        if(Min.Z < byte(0))
        {
            Min.Z = 0.0000000;
        }
        return Min;
    }
    // End:0x160
    if(CurrentIP != none)
    {
        Min = CurrentIP.MinOffset - Vec(actorSize, actorSize, actorSize);
        // End:0x115
        if(Min.X < byte(0))
        {
            Min.X = 0.0000000;
        }
        // End:0x136
        if(Min.Y < byte(0))
        {
            Min.Y = 0.0000000;
        }
        // End:0x157
        if(Min.Z < byte(0))
        {
            Min.Z = 0.0000000;
        }
        return Min;        
    }
    else
    {
        return Min;
    }
    return;
}

defaultproperties
{
    DrawType=2
    Mesh=SkeletalMesh'HPModels.skEagleMesh'
    bCollideActors=false
    bCollideWorld=false
    bBlockActors=false
    bBlockPlayers=false
}