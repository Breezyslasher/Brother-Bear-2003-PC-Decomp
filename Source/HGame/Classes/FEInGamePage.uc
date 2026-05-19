class FEInGamePage extends baseFEPage;

var UWindowButton QuitButton;
var UWindowButton OptionsButton;
var UWindowButton TotemFolioButton;
var UWindowButton CreditsButton;
var UWindowLabelControl SalmonRunLabel;
var UWindowButton SalmonRunButton;
var UWindowLabelControl SalmonRunScoreLabel;
var UWindowLabelControl IceRunLabel;
var UWindowButton IceRunButton;
var UWindowLabelControl IceRunScoreLabel;
var Color ScoreTextColor;
var Color LabelTextColor;
var UWindowSmallButton VersionButton;
var HPMessageBox ConfirmReplayDialog;
var string LevelToReplay;
var HPMessageBox ConfirmQuitDialog;

function Created()
{
    TotemFolioButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 60.0000000, 383.0000000, 55.0000000, 71.0000000));
    TotemFolioButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.TotemBut", Class'Engine.Texture'));
    TotemFolioButton.OverTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.TotemButRO", Class'Engine.Texture'));
    TotemFolioButton.DownTexture = TotemFolioButton.UpTexture;
    TotemFolioButton.DownSound = Sound'HPSounds.UI.Menu_generic_button';
    TotemFolioButton.ToolTipString = GetLocalFEString("mainmenu_37");
    QuitButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 470.0000000, 395.0000000, 47.0000000, 49.0000000));
    QuitButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.QuitBut", Class'Engine.Texture'));
    QuitButton.OverTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.QuitButRO", Class'Engine.Texture'));
    QuitButton.DownTexture = QuitButton.UpTexture;
    QuitButton.DownSound = Sound'HPSounds.UI.Menu_Quit';
    QuitButton.ToolTipString = GetLocalFEString("InGameMenu_0002");
    CreditsButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 320.0000000, 377.0000000, 75.0000000, 78.0000000));
    CreditsButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.CreditBut", Class'Engine.Texture'));
    CreditsButton.OverTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.CreditButRO", Class'Engine.Texture'));
    CreditsButton.DownTexture = CreditsButton.UpTexture;
    CreditsButton.DownSound = Sound'HPSounds.UI.Menu_Sound';
    CreditsButton.ToolTipString = GetLocalFEString("mainmenu_38");
    OptionsButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 400.0000000, 386.0000000, 62.0000000, 72.0000000));
    OptionsButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.OptionsBut", Class'Engine.Texture'));
    OptionsButton.OverTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.OptionsButRO", Class'Engine.Texture'));
    OptionsButton.DownTexture = OptionsButton.UpTexture;
    OptionsButton.DownSound = Sound'HPSounds.UI.Menu_Options';
    OptionsButton.ToolTipString = GetLocalFEString("InGameMenu_0003");
    SalmonRunLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 477.0000000, 207.0000000, 135.0000000, 1.0000000));
    SalmonRunLabel.TextColor = LabelTextColor;
    SalmonRunLabel.SetText(GetLocalFEString("MainMenu_17"));
    SalmonRunLabel.SetFont(1);
    SalmonRunScoreLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 475.0000000, 340.0000000, 135.0000000, 1.0000000));
    SalmonRunScoreLabel.TextColor = ScoreTextColor;
    SalmonRunScoreLabel.Align = 1;
    SalmonRunScoreLabel.SetFont(1);
    SalmonRunButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 475.0000000, 220.0000000, 138.0000000, 117.0000000));
    IceRunLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 477.0000000, 27.0000000, 135.0000000, 1.0000000));
    IceRunLabel.TextColor = LabelTextColor;
    IceRunLabel.SetText(GetLocalFEString("MainMenu_15"));
    IceRunLabel.SetFont(1);
    IceRunScoreLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 475.0000000, 160.0000000, 135.0000000, 1.0000000));
    IceRunScoreLabel.TextColor = ScoreTextColor;
    IceRunScoreLabel.Align = 1;
    IceRunScoreLabel.SetFont(1);
    IceRunButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 475.0000000, 40.0000000, 138.0000000, 117.0000000));
    CreateBackPageButton(537, 390);
    VersionButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', 530.0000000, 462.0000000, 104.0000000, 25.0000000));
    VersionButton.TextColor.R = 250;
    VersionButton.TextColor.G = 250;
    VersionButton.TextColor.B = 250;
    VersionButton.Align = 1;
    VersionButton.SetFont(0);
    VersionButton.SetText(Class'HGame.Version'.default.Version);
    super(UWindowWindow).Created();
    return;
}

function PreSwitchPage()
{
    super.PreSwitchPage();
    GetReplayScores();
    // End:0x118
    if(Kenai(Root.Console.Viewport.Actor).SalmonRunUnlocked)
    {
        SalmonRunLabel.ShowWindow();
        SalmonRunScoreLabel.ShowWindow();
        SalmonRunButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.Menu Items.SalmonRunIcon", Class'Engine.Texture'));
        SalmonRunButton.OverTexture = SalmonRunButton.UpTexture;
        SalmonRunButton.DownTexture = SalmonRunButton.UpTexture;
        SalmonRunButton.DownSound = Sound'HPSounds.UI.Menu_OK';
        SalmonRunButton.ToolTipString = GetLocalFEString("mainmenu_44");        
    }
    else
    {
        SalmonRunLabel.HideWindow();
        SalmonRunScoreLabel.HideWindow();
        SalmonRunButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.Menu Items.SalmonRunIconGray", Class'Engine.Texture'));
        SalmonRunButton.OverTexture = SalmonRunButton.UpTexture;
        SalmonRunButton.DownTexture = SalmonRunButton.UpTexture;
        SalmonRunButton.DownSound = none;
        SalmonRunButton.ToolTipString = "";
    }
    // End:0x2E7
    if(Kenai(Root.Console.Viewport.Actor).IceRunUnlocked)
    {
        IceRunLabel.ShowWindow();
        IceRunScoreLabel.ShowWindow();
        IceRunButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.Menu Items.IceRunIcon", Class'Engine.Texture'));
        IceRunButton.OverTexture = IceRunButton.UpTexture;
        IceRunButton.DownTexture = IceRunButton.UpTexture;
        IceRunButton.DownSound = Sound'HPSounds.UI.Menu_OK';
        IceRunButton.ToolTipString = GetLocalFEString("mainmenu_45");        
    }
    else
    {
        IceRunLabel.HideWindow();
        IceRunScoreLabel.HideWindow();
        IceRunButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.Menu Items.IceRunIconGray", Class'Engine.Texture'));
        IceRunButton.OverTexture = IceRunButton.UpTexture;
        IceRunButton.DownTexture = IceRunButton.UpTexture;
        IceRunButton.DownSound = none;
        IceRunButton.ToolTipString = "";
    }
    // End:0x3DC
    if(HPConsole(Root.Console).bDebugMode)
    {
        VersionButton.ShowWindow();        
    }
    else
    {
        VersionButton.HideWindow();
    }
    return;
}

function GetReplayScores()
{
    local string mostFishStr;
    local int mostFishVal, unused;
    local string bestTimeStr;
    local int bestTimeSec;

    Kenai(Hero(Root.Console.Viewport.Actor)).GetSalmonRunChallengeScore(mostFishVal, unused);
    mostFishStr = ((GetLocalFEString("mainmenu_47")) $ ": ") $ string(mostFishVal);
    SalmonRunScoreLabel.SetText(mostFishStr);
    Kenai(Hero(Root.Console.Viewport.Actor)).GetIceRunChallengeScore(bestTimeSec, unused);
    bestTimeStr = ((GetLocalFEString("mainmenu_31")) $ ": ") $ (GetTimeString(bestTimeSec));
    IceRunScoreLabel.SetText(bestTimeStr);
    return;
}

function string GetTimeString(int numSeconds)
{
    local string strHun, strSec, strMin, strResult;
    local int WholeSeconds, hundreths, Seconds, minutes;

    hundreths = bool(byte(numSeconds) % byte(100));
    WholeSeconds = numSeconds / 100;
    minutes = WholeSeconds / 60;
    Seconds = WholeSeconds - (minutes * 60);
    // End:0x66
    if(Seconds < 10)
    {
        strSec = "0" $ string(Seconds);        
    }
    else
    {
        strSec = string(Seconds);
    }
    // End:0x92
    if(minutes < 10)
    {
        strMin = "0" $ string(minutes);        
    }
    else
    {
        strMin = string(minutes);
    }
    // End:0xBE
    if(hundreths < 10)
    {
        strHun = "0" $ string(hundreths);        
    }
    else
    {
        strHun = string(hundreths);
    }
    strResult = (((strMin $ ":") $ strSec) $ ":") $ strHun;
    return strResult;
    return;
}

function WindowDone(UWindowWindow W)
{
    // End:0x53
    if(W == ConfirmQuitDialog)
    {
        // End:0x49
        if(ConfirmQuitDialog.Result == ConfirmQuitDialog.button1.Text)
        {
            Root.DoQuitGame(false);
        }
        ConfirmQuitDialog = none;        
    }
    else
    {
        // End:0x115
        if(W == ConfirmReplayDialog)
        {
            // End:0x10E
            if(ConfirmReplayDialog.Result == ConfirmReplayDialog.button1.Text)
            {
                Hero(Root.Console.Viewport.Actor).LoadLevel(LevelToReplay);
                Hero(Root.Console.Viewport.Actor).SetGameState("GSTATE920");
                FEBook(book).CloseBook();
            }
            ConfirmReplayDialog = none;
        }
    }
    return;
}

function bool KeyEvent(byte Key, byte Action, float Delta)
{
    return false;
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    // End:0x246
    if(bool(E) == 2)
    {
        switch(C)
        {
            // End:0x3C
            case OptionsButton:
                FEBook(book).ChangePageNamed("OPTIONS");
                // End:0x246
                break;
            // End:0x68
            case CreditsButton:
                FEBook(book).ChangePageNamed("CREDITSPAGE");
                // End:0x246
                break;
            // End:0x8E
            case TotemFolioButton:
                FEBook(book).ChangePageNamed("FOLIO");
                // End:0x246
                break;
            // End:0xEC
            case QuitButton:
                ConfirmQuitDialog = doHPMessageBox(GetLocalFEString("InGameMenu_0026"), GetLocalFEString("Shared_Menu_0003"), GetLocalFEString("Shared_Menu_0004"));
                // End:0x246
                break;
            // End:0x10B
            case BackPageButton:
                FEBook(book).CloseBook();
                // End:0x246
                break;
            // End:0x1A9
            case SalmonRunButton:
                // End:0x1A6
                if(Kenai(Root.Console.Viewport.Actor).SalmonRunUnlocked)
                {
                    LevelToReplay = "Salmon_run";
                    ConfirmReplayDialog = doHPMessageBox(GetLocalFEString("mainmenu_46"), GetLocalFEString("Shared_Menu_0003"), GetLocalFEString("Shared_Menu_0004"));
                }
                // End:0x246
                break;
            // End:0x243
            case IceRunButton:
                // End:0x240
                if(Kenai(Root.Console.Viewport.Actor).IceRunUnlocked)
                {
                    LevelToReplay = "IceRun";
                    ConfirmReplayDialog = doHPMessageBox(GetLocalFEString("mainmenu_46"), GetLocalFEString("Shared_Menu_0003"), GetLocalFEString("Shared_Menu_0004"));
                }
                // End:0x246
                break;
            // End:0xFFFF
            default:
                break;
        }
    }
    else
    {
        super.Notify(C, E);
        return;
    }
}

function AfterPaint(Canvas C, float X, float Y)
{
    DrawHudItems(C);
    return;
}

function DrawHudItems(Canvas Canvas)
{
    local StatusManager managerStatus;
    local StatusGroup sg;
    local StatusItem si;
    local int nOutX, nOutY;
    local float fScaleFactor;

    fScaleFactor = byte(Canvas.SizeX) / 640.0000000;
    managerStatus = BearHero(Root.Console.Viewport.Actor).managerStatus;
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupHealth');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupHealth', Class'HGame.StatusItemHealth');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupWolfTotemPower');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupWolfTotemPower', Class'HGame.StatusItemWolfTotemPower');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupEagleTotemPower');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupEagleTotemPower', Class'HGame.StatusItemEagleTotemPower');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupCrowTotemPower');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupCrowTotemPower', Class'HGame.StatusItemCrowTotemPower');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupSalmonTotemPower');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupSalmonTotemPower', Class'HGame.StatusItemSalmonTotemPower');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupBearTotemPower');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupBearTotemPower', Class'HGame.StatusItemBearTotemPower');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupTIgerTotemPower');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupTIgerTotemPower', Class'HGame.StatusItemTigerTotemPower');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupTananasCharm');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupTananasCharm', Class'HGame.StatusItemTananasCharm');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupRamFlower');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupRamFlower', Class'HGame.StatusItemRamFlower');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    sg = managerStatus.GetStatusGroup(Class'HGame.StatusGroupHoneycomb');
    si = managerStatus.GetStatusItem(Class'HGame.StatusGroupHoneycomb', Class'HGame.StatusItemHoneycomb');
    sg.GetGroupFinalXY(true, Canvas, si.GetHudIconUSize(), si.GetHudIconVSize(), nOutX, nOutY);
    si.DrawItem(Canvas, nOutX, nOutY, fScaleFactor);
    return;
}

defaultproperties
{
    ScoreTextColor=(R=255,G=255,B=255,A=0)
    LabelTextColor=(R=182,G=209,B=217,A=0)
}