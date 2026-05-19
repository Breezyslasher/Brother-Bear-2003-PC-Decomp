class baseConsole extends WindowConsole
    transient
    config;

var bool bTexturesLoaded;
var Texture bg1;
var Texture bg2;
var Texture bg3;
var Texture bg4;
var Texture bg5;
var Texture bg6;
var Texture Hand;
var bool bLeftKeyDown;
var bool bRightKeyDown;
var bool bForwardKeyDown;
var bool bBackKeyDown;
var bool bUpKeyDown;
var bool bDownKeyDown;
var bool bRotateLeftKeyDown;
var bool bRotateRightKeyDown;
var bool bRotateUpKeyDown;
var bool bRotateDownKeyDown;
var bool bSpaceReleased;
var bool bSpacePressed;
var globalconfig bool bDebugMode;
var globalconfig bool bUseSystemFonts;
var bool bUseAsianFont;
var bool bUseThaiFont;
var string LanguageCode;
var Font LocalHugeFont;
var Font LocalBigFont;
var Font LocalMedFont;
var Font LocalSmallFont;
var Font LocalIconMessageFont;
var Font LocalTinyFont;
var Font IntMedFont;

function ExitFromGame()
{
    return;
}

function SaveSelectedSlot()
{
    return;
}

function LoadSelectedSlot()
{
    return;
}

function ChangeLevel(string lev, bool flag)
{
    return;
}

function ScaleAndDraw(Canvas C, float X, float Y, Texture Tex)
{
    local float FX, fy;

    // End:0x0D
    if(Tex == none)
    {
        return;
    }
    FX = 1.0000000;
    fy = 1.0000000;
    Root.DrawStretchedTexture(C, X * FX, Y * fy, byte(Tex.USize) * FX, byte(Tex.VSize) * fy, Tex);
    return;
}

function PrintActionMessageInUpperLeft(Canvas C, string BigMessage)
{
    local float XL, YL;

    C.bCenter = false;
    C.__NFUN_464__(BigMessage, XL, YL);
    C.SetPos((FrameX / byte(4)) - (XL / byte(2)), (FrameY / 4.5000000) - (YL / byte(2)));
    C.__NFUN_465__(BigMessage, false);
    return;
}

function PrintActionMessageInLowerLeft(Canvas C, string BigMessage)
{
    local float XL, YL;

    C.bCenter = false;
    C.__NFUN_464__(BigMessage, XL, YL);
    C.SetPos(FrameX / byte(10), (FrameY - (FrameY / byte(4))) - (YL / byte(2)));
    C.__NFUN_465__(BigMessage, false);
    return;
}

function DrawLevelAction(Canvas C)
{
    local string BigMessage;
    local float fTextWidth, fTextHeight;

    // End:0x8C
    if((Viewport.Actor.Level.Pauser != "") && bool(Viewport.Actor.Level.LevelAction) == bool(0))
    {
        C.Font = C.MedFont;
        BigMessage = PausedMessage;
        PrintActionMessage(C, BigMessage);
        return;
    }
    // End:0xC2
    if(bool(Viewport.Actor.Level.LevelAction) == bool(0))
    {
        BigMessage = "";
        return;        
    }
    else
    {
        // End:0x482
        if((bool(Viewport.Actor.Level.LevelAction) == bool(1)) || Viewport.Actor.bShowLoadingScreen)
        {
            BigMessage = Localize("all", "Options_0058", "HPMenu");
            Viewport.Actor.bShowLoadingScreen = true;
            C.Style = 1;
            C.Font = Font'UWindow.MenuFontSmallBold800';
            C.__NFUN_470__(BigMessage, fTextWidth, fTextHeight);
            // End:0x35D
            if(bTexturesLoaded == false)
            {
                bg1 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background1", Class'Engine.Texture'));
                bg2 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background2", Class'Engine.Texture'));
                bg3 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background3", Class'Engine.Texture'));
                bg4 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background4", Class'Engine.Texture'));
                bg5 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background5", Class'Engine.Texture'));
                bg6 = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Background6", Class'Engine.Texture'));
                Hand = Texture(DynamicLoadObject("Bears_Interface.LoadingScreen.Hand", Class'Engine.Texture'));
                bTexturesLoaded = true;
            }
            ScaleAndDraw(C, 0.0000000, 0.0000000, bg1);
            ScaleAndDraw(C, 256.0000000, 0.0000000, bg2);
            ScaleAndDraw(C, 512.0000000, 0.0000000, bg3);
            ScaleAndDraw(C, 0.0000000, 256.0000000, bg4);
            ScaleAndDraw(C, 256.0000000, 256.0000000, bg5);
            ScaleAndDraw(C, 512.0000000, 256.0000000, bg6);
            ScaleAndDraw(C, 256.0000000, 153.0000000, Hand);
            C.bCenter = false;
            C.SetPos((FrameX / byte(2)) - (fTextWidth / byte(2)), ((FrameY / byte(2)) - (fTextHeight / byte(2))) + (FrameY / byte(8)));
            C.__NFUN_465__(BigMessage, false);
            return;            
        }
        else
        {
            // End:0x4D5
            if(bool(Viewport.Actor.Level.LevelAction) == bool(2))
            {
                BigMessage = Localize("all", "Options_0057", "HPMenu");                
            }
            else
            {
                // End:0x50C
                if(bool(Viewport.Actor.Level.LevelAction) == bool(3))
                {
                    BigMessage = ConnectingMessage;                    
                }
                else
                {
                    // End:0x540
                    if(bool(Viewport.Actor.Level.LevelAction) == bool(4))
                    {
                        BigMessage = PrecachingMessage;
                    }
                }
            }
        }
    }
    // End:0x5D0
    if(BigMessage != "")
    {
        C.Style = 1;
        C.__NFUN_470__(BigMessage, fTextWidth, fTextHeight);
        // End:0x5AC
        if(fTextWidth > byte(C.SizeX - 32))
        {
            C.Font = LocalMedFont;            
        }
        else
        {
            C.Font = LocalBigFont;
        }
        PrintActionMessage(C, BigMessage);
    }
    return;
}

defaultproperties
{
    bDebugMode=true
    bUseSystemFonts=true
}