class ActorShadow extends Decal
    notplaceable;

var() float MoveThreshold;
var() float MaxShadowDist;
var() float ShadowSizeFactor;
var() bool bOriented;
var Vector OldOwnerLocation;
var Rotator OldOwnerRotation;
var bool bUpdated;

function AttachToSurface()
{
    return;
}

function Tick(float DeltaTime)
{
    // End:0x2C
    if(!bUpdated)
    {
        DetachDecal();
        OldOwnerLocation = Vec(0.0000000, 0.0000000, 0.0000000);
    }
    bUpdated = false;
    return;
}

event Update(Actor L)
{
    local Vector Loc, ShadowDir, Extent;
    local float Movement;

    // End:0x3A
    if(((Owner == none) || Owner.bDeleteMe) || bool(Owner.Style) == bool(3))
    {
        return;
    }
    bUpdated = true;
    Opacity = Owner.Opacity;
    // End:0x81
    if(bOriented)
    {
        Loc = Owner.__NFUN_257__(Owner.__NFUN_269__(0));        
    }
    else
    {
        Loc = Owner.Location;
    }
    Loc.Z += byte(1);
    Movement = VSize(OldOwnerLocation - Loc);
    // End:0xED
    if(Movement <= MoveThreshold)
    {
        // End:0xED
        if(!bOriented || OldOwnerRotation == Owner.Rotation)
        {
            return;
        }
    }
    DetachDecal();
    // End:0x11C
    if(L == none)
    {
        ShadowDir = Vec(0.0000000, 0.0000000, -1.0000000);        
    }
    else
    {
        ShadowDir = Normal(Loc - L.Location);
        // End:0x15C
        if(ShadowDir.Z > byte(0))
        {
            ShadowDir.Z *= byte(-1);
        }
    }
    Extent = Owner.__NFUN_274__();
    DrawScale = (byte(Max(bool(Extent.X), bool(Extent.Y))) * ShadowSizeFactor) / byte(Max(Texture.USize, Texture.VSize));
    SetLocation(Loc);
    SetRotation(Rotator(-ShadowDir));
    // End:0x1EE
    if(bOriented)
    {
        AttachDecal(MaxShadowDist, int(Owner.Rotation));        
    }
    else
    {
        AttachDecal(MaxShadowDist, Vec(1.0000000, 0.0000000, 0.0000000));
    }
    OldOwnerLocation = Loc;
    OldOwnerRotation = Owner.Rotation;
    return;
}

defaultproperties
{
    MoveThreshold=1.0000000
    MaxShadowDist=8192.0000000
    ShadowSizeFactor=0.7500000
    MultiDecalLevel=1
    Style=4
    Texture=Texture'Engine.ShadowT'
}