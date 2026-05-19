class Canvas extends Object
    native
    noexport;

const HUD_BASE_RESOLUTION_X = 640.0;

var Font Font;
var float SpaceX;
var float SpaceY;
var float OrgX;
var float OrgY;
var float ClipX;
var float ClipY;
var float CurX;
var float CurY;
var float Z;
var byte Style;
var float CurYL;
var Color DrawColor;
var bool bCenter;
var bool bNoSmooth;
var const int SizeX;
var const int SizeY;
var Font SmallFont;
var Font MedFont;
var Font BigFont;
var Font LargeFont;
var const Viewport Viewport;
var const int FramePtr;
var const int RenderPtr;

// Export UCanvas::execStrLen(FFrame&, void* const)
native(464) final function StrLen(coerce string String, out float XL, out float YL);

// Export UCanvas::execDrawText(FFrame&, void* const)
native(465) final function DrawText(coerce string Text, optional bool CR, optional int numChars, optional bool bCursor);

// Export UCanvas::execDrawTile(FFrame&, void* const)
native(466) final function DrawTile(Texture Tex, float XL, float YL, float U, float V, float UL, float VL);

// Export UCanvas::execDrawActor(FFrame&, void* const)
native(467) final function DrawActor(Actor A, bool WireFrame, optional bool ClearZ);

// Export UCanvas::execDrawTileClipped(FFrame&, void* const)
native(468) final function DrawTileClipped(Texture Tex, float XL, float YL, float U, float V, float UL, float VL);

// Export UCanvas::execDrawTextClipped(FFrame&, void* const)
native(469) final function DrawTextClipped(coerce string Text, optional bool bCheckHotKey);

// Export UCanvas::execTextSize(FFrame&, void* const)
native(470) final function TextSize(coerce string String, out float XL, out float YL);

// Export UCanvas::execDrawClippedActor(FFrame&, void* const)
native(471) final function DrawClippedActor(Actor A, bool WireFrame, int X, int Y, int XB, int YB, optional bool ClearZ);

// Export UCanvas::execDrawPortal(FFrame&, void* const)
native(480) final function DrawPortal(int X, int Y, int Width, int Height, Actor CamActor, Vector CamLocation, Rotator CamRotation, optional int FOV, optional bool ClearZ);

event Reset()
{
    Font = default.Font;
    SpaceX = default.SpaceX;
    SpaceY = default.SpaceY;
    OrgX = default.OrgX;
    OrgY = default.OrgY;
    CurX = default.CurX;
    CurY = default.CurY;
    Style = default.Style;
    DrawColor = default.DrawColor;
    CurYL = default.CurYL;
    bCenter = false;
    bNoSmooth = false;
    Z = 1.0000000;
    return;
}

final function SetPos(float X, float Y)
{
    CurX = X;
    CurY = Y;
    return;
}

final function SetOrigin(float X, float Y)
{
    OrgX = X;
    OrgY = Y;
    return;
}

final function SetClip(float X, float Y)
{
    ClipX = X;
    ClipY = Y;
    return;
}

final function DrawPattern(Texture Tex, float XL, float YL, float Scale)
{
    __NFUN_466__(Tex, XL, YL, (CurX - OrgX) * Scale, (CurY - OrgY) * Scale, XL * Scale, YL * Scale);
    return;
}

final function DrawIcon(Texture Tex, float Scale)
{
    // End:0x67
    if(Tex != none)
    {
        __NFUN_466__(Tex, byte(Tex.USize) * Scale, byte(Tex.VSize) * Scale, 0.0000000, 0.0000000, byte(Tex.USize), byte(Tex.VSize));
    }
    return;
}

final function DrawRect(Texture Tex, float RectX, float RectY)
{
    __NFUN_466__(Tex, RectX, RectY, 0.0000000, 0.0000000, byte(Tex.USize), byte(Tex.VSize));
    return;
}

function float GetHudScaleFactor()
{
    return byte(SizeX) / 640.0000000;
    return;
}

function float GetBaseResolutionX()
{
    return 640.0000000;
    return;
}

function DrawShadowText(string strText, Color colorText, Color colorShadow)
{
    local Color colorSave;
    local float fStartX, fStartY;

    colorSave = DrawColor;
    fStartX = CurX;
    fStartY = CurY;
    DrawColor = colorShadow;
    CurX = fStartX + byte(1);
    CurY = fStartY + byte(1);
    __NFUN_465__(strText);
    CurX = fStartX;
    CurY = fStartY;
    DrawColor = colorText;
    __NFUN_465__(strText);
    DrawColor = colorSave;
    return;
}

defaultproperties
{
    Z=1.0000000
    Style=1
    DrawColor=(R=127,G=127,B=127,A=0)
    SmallFont=Font'Engine.SmallFont'
    MedFont=Font'Engine.MedFont'
    BigFont=Font'Engine.BigFont'
    LargeFont=Font'Engine.LargeFont'
}