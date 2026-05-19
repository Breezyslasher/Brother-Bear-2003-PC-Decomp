class SavePointUnsavedActivator extends HiddenHPawn
    config;

event Touch(Actor Other)
{
    // End:0x65
    if(Other.__NFUN_303__('Kenai'))
    {
        Owner.Touch(Other);
        LogInternal("Touch SavePointUnsavedActivator SaveCollider. ...........");
    }
    return;
}

function PostBeginPlay()
{
    SetCollision(true, false, false);
    return;
}

defaultproperties
{
    CollisionRadius=400.0000000
    CollisionHeight=125.0000000
    CollideType=1
}