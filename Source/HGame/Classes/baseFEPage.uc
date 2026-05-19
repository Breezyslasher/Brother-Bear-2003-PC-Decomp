class baseFEPage extends UWindowDialogClientWindow;

struct CurrRolloverInfo
{
    var UWindowButton Button;
    var Texture textureRO;
    var bool bROIsWet;
    var Sound soundRO;
};

var baseFEBook book;
var UWindowButton BackPageButton;
var UWindowLabelControl TitleButton;
var Texture textureReturnNorm;
var Texture textureReturnRO;
var CurrRolloverInfo CurrRollover;

function string GetLocalFEString(string strId)
{
    return Localize("All", strId, "HPMenu");
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    return;
}

function PreSwitchPage()
{
    local bool bBackPage;

    bBackPage = true;
    // End:0x56
    if((FEBook(book).prevPage == none) || FEBook(book).curPage == FEBook(book).InGamePage)
    {
        bBackPage = false;
    }
    Hero(Root.Console.Viewport.Actor).ClientMessage((("Preswitch Page " $ string(FEBook(book).prevPage)) $ " ") $ string(FEBook(book).curPage));
    SetBackPageToolTip(bBackPage);
    ClearRollover();
    return;
}

function PreExitPage()
{
    return;
}

function PreOpenBook()
{
    return;
}

function CreateBackPageButton(optional int nX, optional int nY)
{
    // End:0x16
    if(nX == 0)
    {
        nX = 582;
    }
    // End:0x2C
    if(nY == 0)
    {
        nY = 422;
    }
    // End:0xAF
    if(textureReturnNorm == none)
    {
        textureReturnNorm = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.backBut", Class'Engine.Texture'));
        textureReturnRO = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.backButRO", Class'Engine.Texture'));
    }
    BackPageButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', byte(nX), byte(nY), 48.0000000, 62.0000000));
    BackPageButton.UpTexture = textureReturnNorm;
    BackPageButton.DownTexture = textureReturnNorm;
    BackPageButton.OverTexture = textureReturnRO;
    BackPageButton.ToolTipString = GetLocalFEString("Shared_Menu_0002");
    BackPageButton.DownSound = Sound'HPSounds.UI.Menu_Back';
    BackPageButton.Register(self);
    return;
}

function CreateTitleButton(string strTitle, optional int nXPos, optional int nYPos)
{
    // End:0x20
    if(nXPos == 0)
    {
        nXPos = bool(WinWidth / byte(2)) - 200;
    }
    // End:0x33
    if(nYPos == 0)
    {
        nYPos = 40;
    }
    TitleButton = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(nXPos), byte(nYPos), 400.0000000, 30.0000000));
    TitleButton.SetFont(4);
    TitleButton.TextColor.R = 215;
    TitleButton.TextColor.G = 0;
    TitleButton.TextColor.B = 215;
    TitleButton.Align = 2;
    TitleButton.bShadowText = true;
    TitleButton.SetText(strTitle);
    return;
}

function SetBackPageToolTip(bool bBackPage)
{
    // End:0x63
    if(BackPageButton != none)
    {
        // End:0x3E
        if(bBackPage)
        {
            BackPageButton.ToolTipString = GetLocalFEString("Shared_Menu_0002");            
        }
        else
        {
            BackPageButton.ToolTipString = GetLocalFEString("Main_Menu_0010");
        }
    }
    return;
}

function int GetStatusY()
{
    return bool(WinHeight - byte(26));
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    // End:0x31
    if(bool(E) == 12)
    {
        // End:0x2E
        if(C == BackPageButton)
        {
            SetRollover(BackPageButton, none, Sound'HPSounds.UI.Menu_rollover', false);
        }        
    }
    else
    {
        // End:0x53
        if(bool(E) == 9)
        {
            // End:0x53
            if(C == BackPageButton)
            {
                ClearRollover();
            }
        }
    }
    super.Notify(C, E);
    return;
}

function AfterPaint(Canvas Canvas, float X, float Y)
{
    local float fScaleFactor, fHalfROScale, fOffsetX, fOffsetY;
    local int nSaveStyle;

    // End:0xD3
    if(BackPageButton != none)
    {
        // End:0xD3
        if(CurrRollover.textureRO != none)
        {
            fScaleFactor = byte(Canvas.SizeX) / WinWidth;
            nSaveStyle = bool(Canvas.Style);
            Canvas.Style = 3;
            Canvas.SetPos(CurrRollover.Button.WinLeft * fScaleFactor, CurrRollover.Button.WinTop * fScaleFactor);
            Canvas.DrawIcon(CurrRollover.textureRO, fScaleFactor);
            Canvas.Style = bool(nSaveStyle);
        }
    }
    super(UWindowWindow).AfterPaint(Canvas, X, Y);
    return;
}

function SetRollover(UWindowButton Button, Texture textureRO, Sound soundRO, bool bROIsWet)
{
    CurrRollover.Button = Button;
    CurrRollover.textureRO = textureRO;
    CurrRollover.bROIsWet = bROIsWet;
    CurrRollover.soundRO = soundRO;
    // End:0x70
    if(soundRO != none)
    {
        GetPlayerOwner().__NFUN_264__(CurrRollover.soundRO, 3,,, 100000.0000000,, true, true);
    }
    return;
}

function ClearRollover()
{
    CurrRollover.Button = none;
    CurrRollover.textureRO = none;
    // End:0x52
    if(CurrRollover.soundRO != none)
    {
        GetPlayerOwner().__NFUN_568__(CurrRollover.soundRO, 3, 0.0000000);
        CurrRollover.soundRO = none;
    }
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
    return false;
    return;
}
