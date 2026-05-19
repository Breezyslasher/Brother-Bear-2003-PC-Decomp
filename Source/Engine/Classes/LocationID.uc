class LocationID extends Keypoint
    native
    notplaceable;

var() localized string LocationName;
var() float Radius;
var LocationID NextLocation;

function PostBeginPlay()
{
    local LocationID L;

    super(Actor).PostBeginPlay();
    // End:0x36
    if(Region.Zone.LocationID == none)
    {
        Region.Zone.LocationID = self;
        return;
    }
    L = Region.Zone.LocationID;
    J0x4F:

    // End:0x97 [Loop If]
    if(L != none)
    {
        // End:0x80
        if(L.NextLocation == none)
        {
            L.NextLocation = self;
            return;
        }
        L = L.NextLocation;
        // [Loop Continue]
        goto J0x4F;
    }
    return;
}
