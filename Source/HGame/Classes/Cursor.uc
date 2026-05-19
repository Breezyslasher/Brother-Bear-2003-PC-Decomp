class Cursor extends Actor
    notplaceable;

var() bool bUse2DCursor;
var Texture CurrentTexture;
var() Texture Normal;
var() Texture Rollover;
var(Cursor3D) float fDistanceFromCamera;
var(Cursor3D) int HotX;
var(Cursor3D) int HotY;
var bool bUseParticles2D;
var(Cursor2D) Class<ParticleFX> Particles2DClass;
var ParticleFX Particles2D;
var Vector vScreenPosition;
var float fTanHalfFOV;
var Vector vHotSpotOffset;
var float fHotSpotOffsetX;
var float fHotSpotOffsetY;
var float fPlayerFOVAngle;
var Vector vHotSpot;
var() float fMinNoMoveTime;
var() float fFadeSpeed;
var float fNoMoveTime;
var float fPrevScreenMouseX;
var float fPrevScreenMouseY;
var bool bFadeMouse;
var float fFadeScale;
var bool bNearLeftEdge;
var bool bNearRightEdge;

event Tick(float fTimeDelta)
{
    super.Tick(fTimeDelta);
    HandleNoMouseMove(fTimeDelta);
    // End:0x34
    if(!bHidden && !bUse2DCursor)
    {
        Update3DCursor();
    }
    return;
}

function OnClickLevel()
{
    CurrentTexture = Rollover;
    return;
}

function OnClickFocusedActor()
{
    CurrentTexture = Rollover;
    return;
}

function ClearMouseRollover()
{
    ScaleParticles2D(1);
    CurrentTexture = Normal;
    return;
}

function OnRolloverFocusedActor()
{
    ScaleParticles2D(4);
    CurrentTexture = Rollover;
    return;
}

function EnableEverything()
{
    // End:0x27
    if(bUseParticles2D && Particles2D != none)
    {
        Particles2D.bHidden = false;
    }
    return;
}

function DisableEverything()
{
    // End:0x27
    if(bUseParticles2D && Particles2D != none)
    {
        Particles2D.bHidden = true;
    }
    return;
}

function Texture GetCurrentTexture()
{
    return CurrentTexture;
    return;
}

function float GetScale()
{
    return fFadeScale;
    return;
}

function Use2DCursor(bool bUse2D)
{
    bUse2DCursor = bUse2D;
    bHidden = bUse2D;
    // End:0x57
    if(bUseParticles2D)
    {
        // End:0x3C
        if(Particles2D == none)
        {
            Particles2D = __NFUN_278__(Particles2DClass);
        }
        Particles2D.bHidden = !bUse2D;        
    }
    else
    {
        // End:0x7A
        if(Particles2D != none)
        {
            Particles2D.bHidden = !bUse2D;
        }
    }
    return;
}

function SetNearLeftEdge(bool bNear)
{
    bNearLeftEdge = bNear;
    return;
}

function SetNearRightEdge(bool bNear)
{
    bNearRightEdge = bNear;
    return;
}

function bool IsNearLeftEdge()
{
    return bNearLeftEdge;
    return;
}

function bool IsNearRightEdge()
{
    return bNearRightEdge;
    return;
}

function bool IsDisabled()
{
    return bHidden;
    return;
}

function HandleNoMouseMove(float DeltaTime)
{
    // End:0x64
    if((fPrevScreenMouseX != Hero(Level.PlayerHeroActor).ScreenMouseX) || fPrevScreenMouseY != Hero(Level.PlayerHeroActor).ScreenMouseY)
    {
        fNoMoveTime = 0.0000000;
        bFadeMouse = false;        
    }
    else
    {
        // End:0x7C
        if(fMinNoMoveTime > byte(0))
        {
            fNoMoveTime += DeltaTime;
        }
        // End:0x93
        if(fNoMoveTime > fMinNoMoveTime)
        {
            bFadeMouse = true;
        }
    }
    // End:0xB8
    if(bFadeMouse)
    {
        fFadeScale = fFadeScale - (DeltaTime * fFadeSpeed);        
    }
    else
    {
        fFadeScale = fFadeScale + (DeltaTime * fFadeSpeed);
    }
    // End:0xEB
    if(fFadeScale > 1.0000000)
    {
        fFadeScale = 1.0000000;
    }
    // End:0x105
    if(fFadeScale < 0.0000000)
    {
        fFadeScale = 0.0000000;
    }
    bHidden = fFadeScale == 0.0000000;
    fPrevScreenMouseX = Hero(Level.PlayerHeroActor).ScreenMouseX;
    fPrevScreenMouseY = Hero(Level.PlayerHeroActor).ScreenMouseY;
    return;
}

function Update2DPosition(Vector ScreenPos)
{
    vScreenPosition = ScreenPos;
    // End:0x32
    if(bUseParticles2D && Particles2D != none)
    {
        Particles2D.SetLocation(ScreenPos);
    }
    return;
}

function Update3DCursor()
{
    local float fMaxLength;
    local Vector vNewLocation, vCenter, vForward, vSide, vUp;

    local float fPlaneX, fPlaneY;
    local int UIWidth, UIHeight;
    local float fAspectRatio;
    local BaseCam Cam;

    Texture = CurrentTexture;
    SetScale();
    SetFade();
    CalculateFOVValues();
    Cam = Hero(Level.PlayerHeroActor).Cam;
    GetAxes(Cam.Rotation, vForward, vSide, vUp);
    UIWidth = bool(HPConsole(Level.PlayerHeroActor.Player.Console).Root.WinWidth);
    UIHeight = bool(HPConsole(Level.PlayerHeroActor.Player.Console).Root.WinHeight);
    fAspectRatio = byte(UIHeight);
    fAspectRatio /= byte(UIWidth);
    vCenter = Cam.Location + (vForward * fDistanceFromCamera);
    fPlaneX = Hero(Level.PlayerHeroActor).ScreenMouseX - (byte(UIWidth) * 0.5000000);
    fPlaneY = -Hero(Level.PlayerHeroActor).ScreenMouseY - (byte(UIHeight) * 0.5000000);
    fMaxLength = fTanHalfFOV * fDistanceFromCamera;
    // End:0x1E4
    if(fPlaneX > (fMaxLength - fHotSpotOffsetX))
    {
        fPlaneX = fMaxLength - fHotSpotOffsetX;
        Hero(Level.PlayerHeroActor).ScreenMouseX = fPlaneX + (byte(UIWidth) * 0.5000000);
    }
    SetNearRightEdge(NearlyEquals(fPlaneX, fMaxLength - fHotSpotOffsetX));
    // End:0x25E
    if(fPlaneX < (-fMaxLength - fHotSpotOffsetX))
    {
        fPlaneX = -fMaxLength - fHotSpotOffsetX;
        Hero(Level.PlayerHeroActor).ScreenMouseX = fPlaneX + (byte(UIWidth) * 0.5000000);
    }
    SetNearLeftEdge(NearlyEquals(fPlaneX, -fMaxLength - fHotSpotOffsetX));
    fMaxLength = fMaxLength * fAspectRatio;
    // End:0x2EA
    if(fPlaneY > (fMaxLength - fHotSpotOffsetY))
    {
        fPlaneY = fMaxLength - fHotSpotOffsetY;
        Hero(Level.PlayerHeroActor).ScreenMouseY = -fPlaneY + (byte(UIHeight) * 0.5000000);
    }
    // End:0x349
    if(fPlaneY < (-fMaxLength - fHotSpotOffsetY))
    {
        fPlaneY = -fMaxLength - fHotSpotOffsetY;
        Hero(Level.PlayerHeroActor).ScreenMouseY = -fPlaneY + (byte(UIHeight) * 0.5000000);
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

function SetFade()
{
    // End:0x36
    if((fFadeScale >= 0.0000000) && fFadeScale < 1.0000000)
    {
        Style = 3;
        ScaleGlow = fFadeScale;        
    }
    else
    {
        Style = 1;
        ScaleGlow = 1.0000000;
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

function ScaleParticles2D(int Scale)
{
    // End:0xC7
    if(Particles2D != none)
    {
        Particles2D.SizeWidth.Base = Particles2D.default.SizeWidth.Base * byte(Scale);
        Particles2D.SizeWidth.Rand = Particles2D.default.SizeWidth.Rand * byte(Scale);
        Particles2D.SizeLength.Base = Particles2D.default.SizeLength.Base * byte(Scale);
        Particles2D.SizeLength.Rand = Particles2D.default.SizeLength.Rand * byte(Scale);
    }
    return;
}

defaultproperties
{
    bUse2DCursor=true
    CurrentTexture=Texture'HGame.ArrowCursor'
    Normal=Texture'HGame.ArrowCursor'
    Rollover=Texture'HGame.FingerCursor'
    fDistanceFromCamera=40.0000000
    Particles2DClass=Class'HPParticle.WandCursor'
    fMinNoMoveTime=4.0000000
    fFadeSpeed=0.5000000
    fFadeScale=1.0000000
    bHidden=true
}