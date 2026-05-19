class CutSceneManager extends HudItemManager
    notplaceable;

const SLIDE_DIVISOR = 15;

var Texture textureBorder;
var float fCurrBorderHeight;
var bool bResetBorderHeightToMax;
var string strText;
var string strCutCommentText;
var bool bBothBordersActive;
var bool bPopupBorderActive;
var Color colorCutText;
var bool bShowFF;
var Texture animIcon;
var Texture bg1;
var Texture bg2;
var Texture bg3;
var Texture bg4;
var Texture bg5;
var Texture bg6;

function StartCutScene()
{
    // End:0x23
    if(!IsInState('SlideIn') && !IsInState('Hold'))
    {
        GotoState('SlideIn');
    }
    return;
}

function EndCutScene()
{
    strCutCommentText = "";
    // End:0x2B
    if(!IsInState('SlideOut') && !IsInState('Idle'))
    {
        GotoState('SlideOut');
    }
    return;
}

function SetText(string strSetText, float fSetTextDuration)
{
    SetTimer(0.0000000, false);
    strText = strSetText;
    // End:0x29
    if(fSetTextDuration > byte(0))
    {
        SetTimer(fSetTextDuration, false);
    }
    StartCutScene();
    return;
}

function ClearText()
{
    strText = "";
    strCutCommentText = "";
    // End:0x33
    if(!Level.PlayerHeroActor.bIsCaptured)
    {
        EndCutScene();
    }
    return;
}

function SetCutCommentText(string strText)
{
    strCutCommentText = strText;
    return;
}

event Timer()
{
    strText = "";
    // End:0x2B
    if(!Level.PlayerHeroActor.bIsCaptured)
    {
        EndCutScene();
    }
    return;
}

function DrawBorder(Canvas Canvas)
{
    // End:0xD3
    if(Level.PlayerHeroActor.bIsCaptured)
    {
        Canvas.SetPos(0.0000000, 0.0000000);
        Canvas.__NFUN_466__(textureBorder, byte(Canvas.SizeX), fCurrBorderHeight, 0.0000000, 0.0000000, 1.0000000, 1.0000000);
        Canvas.SetPos(0.0000000, byte(Canvas.SizeY) - fCurrBorderHeight);
        Canvas.__NFUN_466__(textureBorder, byte(Canvas.SizeX), fCurrBorderHeight, 0.0000000, 0.0000000, 1.0000000, 1.0000000);        
    }
    else
    {
        // End:0x16D
        if(HPConsole(Hero(Level.PlayerHeroActor).Player.Console).bCCEnabled)
        {
            Canvas.SetPos(0.0000000, byte(Canvas.SizeY) - fCurrBorderHeight);
            Canvas.__NFUN_466__(textureBorder, byte(Canvas.SizeX), fCurrBorderHeight, 0.0000000, 0.0000000, 1.0000000, 1.0000000);
        }
    }
    return;
}

function SetCurrBorderHeight(Canvas Canvas)
{
    return;
}

function float GetMaxBorderHeight(Canvas Canvas)
{
    return GetMaxBorderHeightFromCanvasHeight(Canvas.SizeY);
    return;
}

function float GetMaxBorderHeightFromCanvasHeight(int nCanvasSizeY)
{
    return byte(nCanvasSizeY) / 8.0000000;
    return;
}

function DrawText(Canvas Canvas)
{
    // End:0xE4
    if(HPConsole(Hero(Level.PlayerHeroActor).Player.Console).bCCEnabled)
    {
        HPHUD(Level.PlayerHeroActor.myHUD).DrawCutStyleText(Canvas, strText, 0, bool((byte(Canvas.SizeY) - fCurrBorderHeight) + byte(1)), bool(GetMaxBorderHeight(Canvas)), colorCutText);
        // End:0xE4
        if(strCutCommentText != "")
        {
            HPHUD(Level.PlayerHeroActor.myHUD).DrawCutStyleText(Canvas, strCutCommentText, 0, 5, bool(GetMaxBorderHeight(Canvas)), colorCutText);
        }
    }
    // End:0x379
    if(bShowFF)
    {
        // End:0x2C3
        if(animIcon == none)
        {
            bg1 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background1", Class'Engine.Texture'));
            bg2 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background2", Class'Engine.Texture'));
            bg3 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background3", Class'Engine.Texture'));
            bg4 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background4", Class'Engine.Texture'));
            bg5 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background5", Class'Engine.Texture'));
            bg6 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background6", Class'Engine.Texture'));
            animIcon = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.LoadingHand_A00", Class'Engine.Texture'));
        }
        ScaleAndDraw(Canvas, 0.0000000, 0.0000000, bg1);
        ScaleAndDraw(Canvas, 256.0000000, 0.0000000, bg2);
        ScaleAndDraw(Canvas, 512.0000000, 0.0000000, bg3);
        ScaleAndDraw(Canvas, 0.0000000, 256.0000000, bg4);
        ScaleAndDraw(Canvas, 256.0000000, 256.0000000, bg5);
        ScaleAndDraw(Canvas, 512.0000000, 256.0000000, bg6);
        ScaleAndDraw(Canvas, 256.0000000, 153.0000000, animIcon);
    }
    return;
}

function ScaleAndDraw(Canvas C, float X, float Y, Texture Tex)
{
    local float fScale;

    fScale = GetScaleFactor(C);
    C.SetPos(X * fScale, Y * fScale);
    C.__NFUN_468__(Tex, byte(Tex.USize) * fScale, byte(Tex.VSize) * fScale, 0.0000000, 0.0000000, byte(Tex.USize), byte(Tex.VSize));
    return;
}

auto state Idle
{    stop;
}

state SlideIn
{
    function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
    {
        SetCurrBorderHeight(Canvas);
        DrawBorder(Canvas);
        DrawText(Canvas);
        // End:0x3D
        if(fCurrBorderHeight >= (GetMaxBorderHeight(Canvas)))
        {
            GotoState('Hold');
        }
        return;
    }

    function SetCurrBorderHeight(Canvas Canvas)
    {
        local float fMaxBorderHeight;

        fMaxBorderHeight = GetMaxBorderHeight(Canvas);
        // End:0x31
        if(fCurrBorderHeight < fMaxBorderHeight)
        {
            fCurrBorderHeight += (fMaxBorderHeight / byte(15));
        }
        // End:0x4B
        if(fCurrBorderHeight > fMaxBorderHeight)
        {
            fCurrBorderHeight = fMaxBorderHeight;
        }
        return;
    }

    function BeginState()
    {
        // End:0x26
        if(Level.PlayerHeroActor.bIsCaptured)
        {
            bBothBordersActive = true;            
        }
        else
        {
            bPopupBorderActive = true;
        }
        fCurrBorderHeight = 0.0000000;
        return;
    }
    stop;
}

state Hold
{
    function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
    {
        DrawBorder(Canvas);
        DrawText(Canvas);
        return;
    }
    stop;
}

state SlideOut
{
    function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
    {
        // End:0x25
        if(bResetBorderHeightToMax == true)
        {
            fCurrBorderHeight = GetMaxBorderHeight(Canvas);
            bResetBorderHeightToMax = false;
        }
        SetCurrBorderHeight(Canvas);
        DrawBorder(Canvas);
        // End:0x5E
        if(fCurrBorderHeight <= byte(0))
        {
            bBothBordersActive = false;
            bPopupBorderActive = false;
            GotoState('Idle');
        }
        return;
    }

    function SetCurrBorderHeight(Canvas Canvas)
    {
        // End:0x23
        if(fCurrBorderHeight > byte(0))
        {
            fCurrBorderHeight -= ((GetMaxBorderHeight(Canvas)) / byte(15));
        }
        // End:0x3A
        if(fCurrBorderHeight < byte(0))
        {
            fCurrBorderHeight = 0.0000000;
        }
        return;
    }

    function BeginState()
    {
        bResetBorderHeightToMax = true;
        return;
    }
    stop;
}

defaultproperties
{
    textureBorder=Texture'HGame.Icons.leftPanel'
    colorCutText=(R=255,G=127,B=127,A=0)
}