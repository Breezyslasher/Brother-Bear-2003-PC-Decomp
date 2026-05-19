class Light extends Actor
    native
    notplaceable;

defaultproperties
{
    bStatic=true
    bHidden=true
    bNoDelete=true
    Texture=Texture'Engine.S_Light'
    bMovable=false
    CollisionRadius=24.0000000
    CollisionHeight=24.0000000
    LightType=1
    LightBrightness=64
    LightSaturation=255
    LightRadius=64
    LightPeriod=32
    LightCone=128
    VolumeBrightness=64
}