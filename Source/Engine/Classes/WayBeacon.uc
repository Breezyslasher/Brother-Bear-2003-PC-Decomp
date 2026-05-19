class WayBeacon extends Keypoint
    notplaceable;

function PostBeginPlay()
{
    local Class<Actor> NewClass;

    super(Actor).PostBeginPlay();
    NewClass = Class<Actor>(DynamicLoadObject("Unreali.Lamp4", Class'Core.Class'));
    // End:0x4A
    if(NewClass != none)
    {
        Mesh = NewClass.default.Mesh;
    }
    return;
}

function Touch(Actor Other)
{
    // End:0x3A
    if(Other == Owner)
    {
        // End:0x37
        if(Owner.__NFUN_303__('PlayerPawn'))
        {
            PlayerPawn(Owner).ShowPath();
        }
        Destroy();
    }
    return;
}

defaultproperties
{
    bStatic=false
    bHidden=false
    bOnlyOwnerSee=true
    RemoteRole=0
    LifeSpan=6.0000000
    DrawType=2
    DrawScale=0.5000000
    AmbientGlow=40
    bCollideActors=true
    LightType=1
    LightBrightness=125
    LightSaturation=125
}