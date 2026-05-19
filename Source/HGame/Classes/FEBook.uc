class FEBook extends baseFEBook;

struct Background
{
    var Texture upperLeft;
    var Texture upperMiddle;
    var Texture upperRight;
    var Texture lowerLeft;
    var Texture lowerMiddle;
    var Texture lowerRight;
};

var UWindowSmallButton DismissButton;
var UWindowLabelControl ToolTipLabel;
var HPMessageBox ConfirmQuitGame;
var DemoAdDialog DemoAd;
var baseFEPage InGamePage;
var baseFEPage FolioPage;
var baseFEPage FolioLargePage;
var baseFEPage CreditsPage;
var baseFEPage OptionsPage;
var baseFEPage AdvOptionsPage;
var baseFEPage ClickablePage;
var baseFEPage curPage;
var baseFEPage prevPage;
var bool bIsOpen;
var bool bShowBackground;
var int iSelectedTotemID;
var bool bGamePlaying;
var bool bResolutionChanged;
var Color toolTipColor;
var Background MenuBackground;
var transient int nMusicHandle;
var transient bool bNeedToStartMusic;

function ToolTip(string strTip)
{
    ToolTipLabel.SetText(strTip);
    return;
}

function ResolutionChanged(float W, float H)
{
    super(UWindowWindow).ResolutionChanged(W, H);
    bResolutionChanged = true;
    return;
}

function ChangePage(baseFEPage Page)
{
    LogInternal("ChangePage" @ string(Page));
    // End:0x8D
    if(curPage != Page)
    {
        prevPage = curPage;
        // End:0x59
        if(curPage != none)
        {
            curPage.PreExitPage();
            curPage.HideWindow();
        }
        curPage = Page;
        // End:0x8D
        if(curPage != none)
        {
            curPage.PreSwitchPage();
            curPage.ShowWindow();
        }
    }
    bShowBackground = true;
    switch(curPage)
    {
        // End:0xA7
        case InGamePage:
            // End:0x15F
            break;
        // End:0xBD
        case OptionsPage:
            prevPage = InGamePage;
            // End:0x15F
            break;
        // End:0xD3
        case AdvOptionsPage:
            prevPage = OptionsPage;
            // End:0x15F
            break;
        // End:0xE9
        case FolioPage:
            prevPage = InGamePage;
            // End:0x15F
            break;
        // End:0xFF
        case FolioLargePage:
            prevPage = FolioPage;
            // End:0x15F
            break;
        // End:0x115
        case CreditsPage:
            prevPage = InGamePage;
            // End:0x15F
            break;
        // End:0x128
        case ClickablePage:
            bShowBackground = false;
            // End:0x15F
            break;
        // End:0x136
        case none:
            prevPage = none;
            // End:0x15F
            break;
        // End:0xFFFF
        default:
            LogInternal("UnknownPage in FEBook: " $ string(Page));
            // End:0x15F
            break;
            break;
    }
    return;
}

function ChangePagePrevious()
{
    // End:0x5C
    if((prevPage != none) && prevPage != curPage)
    {
        // End:0x4A
        if((curPage == FolioLargePage) || curPage == AdvOptionsPage)
        {
            ChangePage(prevPage);            
        }
        else
        {
            ChangePage(prevPage);
            prevPage = none;
        }
    }
    return;
}

function ChangePageNamed(string Name)
{
    switch(Caps(Name))
    {
        // End:0x3E
        case "OPTIONS":
            LogInternal("changepagenamed options");
            ChangePage(OptionsPage);
            // End:0x160
            break;
        // End:0x79
        case "ADVOPTIONS":
            LogInternal("changepagenamed advoptions");
            ChangePage(AdvOptionsPage);
            // End:0x160
            break;
        // End:0x92
        case "INGAME":
            ChangePage(InGamePage);
            // End:0x160
            break;
        // End:0xC3
        case "FOLIO":
            LogInternal("changepagenamed folio");
            ChangePage(FolioPage);
            // End:0x160
            break;
        // End:0xFE
        case "FOLIOLARGE":
            LogInternal("changepagenamed folioLarge");
            ChangePage(FolioLargePage);
            // End:0x160
            break;
        // End:0x11A
        case "CLICKABLE":
            ChangePage(ClickablePage);
            // End:0x160
            break;
        // End:0x138
        case "CREDITSPAGE":
            ChangePage(CreditsPage);
            // End:0x160
            break;
        // End:0xFFFF
        default:
            LogInternal("UnknownPage in FEBook: " $ Name);
            // End:0x160
            break;
            break;
    }
    return;
}

function Created()
{
    local LevelInfo lev;

    super(UWindowWindow).Created();
    MenuBackground.upperLeft = Texture(DynamicLoadObject("Bears_Interface.Backgrounds.MainUL", Class'Engine.Texture'));
    MenuBackground.upperMiddle = Texture(DynamicLoadObject("Bears_Interface.Backgrounds.MainUM", Class'Engine.Texture'));
    MenuBackground.upperRight = Texture(DynamicLoadObject("Bears_Interface.Backgrounds.MainUR", Class'Engine.Texture'));
    MenuBackground.lowerLeft = Texture(DynamicLoadObject("Bears_Interface.Backgrounds.MainLL", Class'Engine.Texture'));
    MenuBackground.lowerMiddle = Texture(DynamicLoadObject("Bears_Interface.Backgrounds.MainLM", Class'Engine.Texture'));
    MenuBackground.lowerRight = Texture(DynamicLoadObject("Bears_Interface.Backgrounds.MainLR", Class'Engine.Texture'));
    DismissButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', WinWidth - byte(10), 0.0000000, 10.0000000, 10.0000000));
    DismissButton.SetFont(4);
    ToolTipLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 0.0000000, WinHeight - byte(26), WinWidth, 26.0000000));
    ToolTipLabel.Font = 2;
    ToolTipLabel.Align = 2;
    ToolTipLabel.TextColor = toolTipColor;
    ToolTipLabel.SetText("");
    bShowBackground = true;
    InGamePage = FEInGamePage(CreateWindow(Class'HGame.FEInGamePage', 0.0000000, 0.0000000, 640.0000000, 480.0000000));
    InGamePage.book = self;
    InGamePage.HideWindow();
    FolioPage = baseFEPage(CreateWindow(Class'HGame.FEFolioPage', 0.0000000, 0.0000000, 640.0000000, 480.0000000));
    FolioPage.book = self;
    FolioPage.HideWindow();
    FolioLargePage = baseFEPage(CreateWindow(Class'HGame.FEFolioLargePage', 0.0000000, 0.0000000, 640.0000000, 480.0000000));
    FolioLargePage.book = self;
    FolioLargePage.HideWindow();
    OptionsPage = baseFEPage(CreateWindow(Class'HGame.FEOptionsPage', 0.0000000, 0.0000000, 640.0000000, 480.0000000));
    OptionsPage.book = self;
    OptionsPage.HideWindow();
    AdvOptionsPage = baseFEPage(CreateWindow(Class'HGame.FEAdvOptionsPage', 0.0000000, 0.0000000, 640.0000000, 480.0000000));
    AdvOptionsPage.book = self;
    AdvOptionsPage.HideWindow();
    ClickablePage = baseFEPage(CreateWindow(Class'HGame.FEClickablePage', 0.0000000, 0.0000000, 640.0000000, 480.0000000));
    ClickablePage.book = self;
    ClickablePage.HideWindow();
    CreditsPage = baseFEPage(CreateWindow(Class'HGame.FECreditsPage', 0.0000000, 0.0000000, 640.0000000, 480.0000000));
    CreditsPage.book = self;
    CreditsPage.HideWindow();
    return;
}

function ScaleAndDraw(Canvas Canvas, float X, float Y, Texture Tex)
{
    local float FX, fy;

    // End:0x0D
    if(Tex == none)
    {
        return;
    }
    FX = byte(Canvas.SizeX) / 640.0000000;
    fy = byte(Canvas.SizeY) / 480.0000000;
    FX = byte(Canvas.SizeX) / 640.0000000;
    fy = byte(Canvas.SizeY) / 480.0000000;
    FX = 1.0000000;
    fy = 1.0000000;
    DrawStretchedTexture(Canvas, X * FX, Y * fy, byte(Tex.USize) * FX, byte(Tex.VSize) * fy, Tex);
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    local int Width, I, Ox, Oy;
    local Color saveColor;

    // End:0x52
    if(bNeedToStartMusic)
    {
        // End:0x4A
        if(nMusicHandle == 0)
        {
            nMusicHandle = GetPlayerOwner().PlayMusic("Aspen_Combat_tut_loop.ogg", 0.5000000);
        }
        bNeedToStartMusic = false;
    }
    // End:0x88
    if(bResolutionChanged)
    {
        Root.SetScale(Root.RealWidth / byte(640));
        bResolutionChanged = false;
    }
    // End:0x14B
    if(bShowBackground)
    {
        ScaleAndDraw(Canvas, 0.0000000, 0.0000000, MenuBackground.upperLeft);
        ScaleAndDraw(Canvas, 256.0000000, 0.0000000, MenuBackground.upperMiddle);
        ScaleAndDraw(Canvas, 512.0000000, 0.0000000, MenuBackground.upperRight);
        ScaleAndDraw(Canvas, 0.0000000, 256.0000000, MenuBackground.lowerLeft);
        ScaleAndDraw(Canvas, 256.0000000, 256.0000000, MenuBackground.lowerMiddle);
        ScaleAndDraw(Canvas, 512.0000000, 256.0000000, MenuBackground.lowerRight);
    }
    return;
}

function OpenBook(optional string pageName)
{
    // End:0x22
    if(HPConsole(Root.Console).bLocked)
    {
        return;
    }
    HPConsole(Root.Console).bQuickKeyEnable = false;
    Hero(HPConsole(Root.Console).Viewport.Actor).StopAiming();
    HPConsole(Root.Console).LaunchUWindow();
    Root.Console.bNoDrawWorld = true;
    bIsOpen = true;
    // End:0xCB
    if(pageName != "")
    {
        ChangePageNamed(pageName);
    }
    LogInternal((("OpenBook" @ pageName) $ ",") @ string(curPage));
    // End:0x105
    if(curPage != none)
    {
        curPage.PreOpenBook();
    }
    // End:0x11F
    if(!pageName ~= "MAIN")
    {
        bNeedToStartMusic = true;
    }
    return;
}

function CloseBook()
{
    // End:0x34
    if(nMusicHandle != 0)
    {
        bNeedToStartMusic = false;
        GetPlayerOwner().StopMusic(nMusicHandle, 0.0000000);
        nMusicHandle = 0;
    }
    // End:0x4E
    if(curPage != none)
    {
        curPage.ClearRollover();
    }
    Root.Console.bNoDrawWorld = false;
    Root.Console.CloseUWindow();
    bIsOpen = false;
    ChangePage(none);
    bShowBackground = false;
    return;
}

function bool IsInGameMenuShowing()
{
    return bIsOpen && ((curPage == InGamePage) || curPage == FolioPage) || curPage == FolioLargePage;
    return;
}

function bool IsInGameSubMenuShowing()
{
    return bIsOpen && curPage != InGamePage;
    return;
}

function HPMessageBox doHPMessageBox(string Msg, string textButton1, optional string textButton2, optional float TimeOut)
{
    local HPMessageBox W;

    W = HPMessageBox(Root.CreateWindow(Class'HGame.HPMessageBox', (640.0000000 - byte(246)) / byte(2), (480.0000000 - byte(102)) / byte(2), 246.0000000, 150.0000000, self));
    W.Setup(Msg, textButton1, textButton2, TimeOut);
    Root.ShowModal(W);
    return W;
    return;
}

function ExitFromGame()
{
    // End:0x22
    if(HPConsole(Root.Console).bLocked)
    {
        return;
    }
    HPConsole(Root.Console).bQuickKeyEnable = false;
    HPConsole(Root.Console).LaunchUWindow();
    bGamePlaying = false;
    return;
}

function DemoAdDialog CreateDemoAdDialog(float fWaitTime)
{
    local DemoAdDialog D;

    D = DemoAdDialog(Root.CreateWindow(Class'HGame.DemoAdDialog', 0.0000000, 0.0000000, 640.0000000, 480.0000000, self));
    D.Setup(fWaitTime);
    D.OwnerWindow = self;
    Root.ShowModal(D);
    return D;
    return;
}

function ShowDemoAds(float fWaitTime)
{
    // End:0x22
    if(HPConsole(Root.Console).bLocked)
    {
        return;
    }
    HPConsole(Root.Console).bQuickKeyEnable = false;
    HPConsole(Root.Console).LaunchUWindow();
    bShowBackground = false;
    DemoAd = CreateDemoAdDialog(fWaitTime);
    return;
}

function WindowDone(UWindowWindow W)
{
    bShowBackground = true;
    // End:0x93
    if(W == ConfirmQuitGame)
    {
        // End:0x83
        if(ConfirmQuitGame.Result == ConfirmQuitGame.button1.Text)
        {
            CloseBook();
            baseConsole(Root.Console).ChangeLevel("startup.unr", false);
            bGamePlaying = false;
            OpenBook();            
        }
        else
        {
            CloseBook();
        }
        ConfirmQuitGame = none;        
    }
    else
    {
        // End:0xB9
        if(W == DemoAd)
        {
            DemoAd = none;
            Root.DoQuitGame(false);
        }
    }
    return;
}

function EscFromConsole()
{
    // End:0x22
    if(HPConsole(Root.Console).bLocked)
    {
        return;
    }
    HPConsole(Root.Console).bQuickKeyEnable = false;
    HPConsole(Root.Console).LaunchUWindow(true);
    OpenBook("INGAME");
    ChangePage(InGamePage);
    return;
}

function bool CloseClickablePage()
{
    // End:0x17
    if(curPage == ClickablePage)
    {
        CloseBook();
        return true;
    }
    return false;
    return;
}

function OpenClickablePage()
{
    // End:0x68
    if(curPage != ClickablePage)
    {
        HPConsole(Root.Console).bQuickKeyEnable = false;
        HPConsole(Root.Console).LaunchUWindow(false);
        OpenBook("Clickable");
        ChangePage(ClickablePage);
    }
    return;
}

function DisableMouse()
{
    Root.bHideMouse = true;
    return;
}

function EnableMouse()
{
    Root.bHideMouse = false;
    return;
}

function ToggleMap()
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

function ExitFromConsole()
{
    // End:0x22
    if(HPConsole(Root.Console).bLocked)
    {
        return;
    }
    HPConsole(Root.Console).bQuickKeyEnable = false;
    HPConsole(Root.Console).LaunchUWindow();
    bShowBackground = false;
    ConfirmQuitGame = doHPMessageBox("Are you sure you want to quit", "Yes", "No");
    return;
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    // End:0x46
    if(bool(E) == 2)
    {
        switch(C)
        {
            // End:0x25
            case DismissButton:
                CloseBook();
                // End:0x46
                break;
            // End:0xFFFF
            default:
                LogInternal("FEBook::Notify " $ string(C));
                // End:0x46
                break;
                break;
        }
    }
    return;
}

function WindowEvent(UWindowWindow.WinMessage Msg, Canvas C, float X, float Y, int Key)
{
    // End:0x43
    if((bool(Msg) == bool(9)) || !Root.WaitModal())
    {
        super(UWindowWindow).WindowEvent(Msg, C, X, Y, Key);
    }
    return;
}

function bool KeyEvent(byte Key, byte Action, float Delta)
{
    // End:0x2A
    if(DemoAd != none)
    {
        return DemoAd.KeyEvent(Key, Action, Delta);
    }
    // End:0xA4
    if((bool(Action) == 1) && bool(Key) == 118)
    {
        // End:0xA2
        if(HPConsole(Root.Console).bShiftDown)
        {
            HPConsole(Root.Console).bDebugMode = !HPConsole(Root.Console).bDebugMode;
        }
        return true;
    }
    // End:0xBA
    if(Root.ModalWindow != none)
    {
        return false;
    }
    // End:0xE8
    if(curPage != none)
    {
        // End:0xE8
        if(curPage.KeyEvent(Key, Action, Delta))
        {
            return true;
        }
    }
    // End:0x10A
    if((bool(Action) == 1) && bool(Key) == 9)
    {
        return CloseClickablePage();
    }
    // End:0x12D
    if((bool(Action) == 1) && bool(Key) == 27)
    {
        DoEscapeFromPage();
        return true;
    }
    return false;
    return;
}

function DoEscapeFromPage()
{
    // End:0x18
    if(curPage == InGamePage)
    {
        CloseBook();        
    }
    else
    {
        // End:0x36
        if(curPage == ClickablePage)
        {
            CloseBook();
            EscFromConsole();            
        }
        else
        {
            // End:0x4E
            if(curPage == InGamePage)
            {
                CloseBook();                
            }
            else
            {
                // End:0x62
                if(prevPage == none)
                {
                    CloseBook();                    
                }
                else
                {
                    ChangePagePrevious();
                }
            }
        }
    }
    return;
}

function RunTheCredits()
{
    // End:0x22
    if(HPConsole(Root.Console).bLocked)
    {
        return;
    }
    HPConsole(Root.Console).bQuickKeyEnable = false;
    OpenBook();
    ChangePageNamed("CREDITSPAGE");
    return;
}

defaultproperties
{
    toolTipColor=(R=255,G=255,B=255,A=0)
}