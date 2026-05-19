class Cursor3D extends Actor
    notplaceable;

var Vector vHotSpot;
var() float fDistanceFromCamera;
var() int HotX;
var() int HotY;
var Texture Normal;
var Texture Rollover;
var float fTanHalfFOV;
var Vector vHotSpotOffset;
var float fHotSpotOffsetX;
var float fHotSpotOffsetY;
var float fPlayerFOVAngle;
var bool bNearLeftEdge;
var bool bNearRightEdge;

event Tick(float fTimeDelta)
{
    super.Tick(fTimeDelta);
    // End:0x1C
    if(!bHidden)
    {
        UpdateCursor();
    }
    return;
}

function OnClickLevel()
{
    return;
}

function OnClickFocusedActor()
{
    return;
}

function ClearMouseRollover()
{
    Texture = Normal;
    return;
}

function OnRolloverFocusedActor()
{
    Texture = Rollover;
    return;
}

function UpdateCursor()
{
    local float fMaxLength;
    local Vector vNewLocation, vCenter, vForward, vSide, vUp;

    local float fPlaneX, fPlaneY;
    local int UIWidth, UIHeight;
    local float fAspectRatio;
    local BaseCam Cam;

    SetScale();
    CalculateFOVValues();
    Cam = Hero(Level.PlayerHeroActor).Cam;
    GetAxes(Cam.Rotation, vForward, vSide, vUp);
    UIWidth = bool(HPConsole(Level.PlayerHeroActor.Player.Console).Root.WinWidth);
    UIHeight = bool(HPConsole(Level.PlayerHeroActor.Player.Console).Root.WinHeight);
    fAspectRatio = byte(UIHeight);
    fAspectRatio /= byte(UIWidth);
    vCenter = Cam.Location + (vForward * fDistanceFromCamera);
    fPlaneX = BearHero(Level.PlayerHeroActor).ScreenMouseX - (byte(UIWidth) * 0.5000000);
    fPlaneY = -BearHero(Level.PlayerHeroActor).ScreenMouseY - (byte(UIHeight) * 0.5000000);
    fMaxLength = fTanHalfFOV * fDistanceFromCamera;
    // End:0x1D3
    if(fPlaneX > (fMaxLength - fHotSpotOffsetX))
    {
        fPlaneX = fMaxLength - fHotSpotOffsetX;
        BearHero(Level.PlayerHeroActor).ScreenMouseX = fPlaneX + (byte(UIWidth) * 0.5000000);
    }
    bNearRightEdge = NearlyEquals(fPlaneX, fMaxLength - fHotSpotOffsetX);
    // End:0x24E
    if(fPlaneX < (-fMaxLength - fHotSpotOffsetX))
    {
        fPlaneX = -fMaxLength - fHotSpotOffsetX;
        BearHero(Level.PlayerHeroActor).ScreenMouseX = fPlaneX + (byte(UIWidth) * 0.5000000);
    }
    bNearLeftEdge = NearlyEquals(fPlaneX, -fMaxLength - fHotSpotOffsetX);
    fMaxLength = fMaxLength * fAspectRatio;
    // End:0x2DB
    if(fPlaneY > (fMaxLength - fHotSpotOffsetY))
    {
        fPlaneY = fMaxLength - fHotSpotOffsetY;
        BearHero(Level.PlayerHeroActor).ScreenMouseY = -fPlaneY + (byte(UIHeight) * 0.5000000);
    }
    // End:0x33A
    if(fPlaneY < (-fMaxLength - fHotSpotOffsetY))
    {
        fPlaneY = -fMaxLength - fHotSpotOffsetY;
        BearHero(Level.PlayerHeroActor).ScreenMouseY = -fPlaneY + (byte(UIHeight) * 0.5000000);
    }
    vNewLocation = (vCenter + (fPlaneX * vSide)) + (fPlaneY * vUp);
    MoveSmooth(vNewLocation - Location);
    SetCursorHotspot();
    return;
}

function bool NearlyEquals(float FA, float fB)
{
    local float epsilon, fDifference;

    epsilon = 0.0000100;
    fDifference = Abs(FA - fB);
    return fDifference < epsilon;
    return;
}

function CalculateFOVValues()
{
    local float otherOne;

    // End:0x59
    if(fPlayerFOVAngle != Level.PlayerHeroActor.FovAngle)
    {
        fPlayerFOVAngle = Level.PlayerHeroActor.FovAngle;
        fTanHalfFOV = Tan((fPlayerFOVAngle * 3.1415930) / 360.0000000);
    }
    return;
}

function SetScale()
{
    local int iUIWidth;

    iUIWidth = bool(HPConsole(Level.PlayerHeroActor.Player.Console).Root.WinWidth);
    // End:0xC2
    if(iUIWidth != 0)
    {
        DrawScale = ((fTanHalfFOV * fDistanceFromCamera) * 2.0000000) / byte(iUIWidth);
        fHotSpotOffsetX = DrawScale * (byte(HotX) - (byte(Texture.USize) * 0.5000000));
        fHotSpotOffsetY = DrawScale * (byte(-HotY) + (byte(Texture.VSize) * 0.5000000));
    }
    return;
}

function SetCursorHotspot()
{
    local Vector vForward, vSide, vUp;
    local BaseCam Cam;

    vHotSpot = Location;
    Cam = Hero(Level.PlayerHeroActor).Cam;
    GetAxes(Cam.Rotation, vForward, vSide, vUp);
    vHotSpotOffset = (fHotSpotOffsetX * vSide) + (fHotSpotOffsetY * vUp);
    vHotSpot = Location + vHotSpotOffset;
    return;
}

defaultproperties
{
    fDistanceFromCamera=40.0000000
    Normal=Texture'HGame.NameCursor3D'
    Rollover=Texture'HGame.NameCursorRollover'
    Texture=Texture'HGame.NameCursor3D'
}