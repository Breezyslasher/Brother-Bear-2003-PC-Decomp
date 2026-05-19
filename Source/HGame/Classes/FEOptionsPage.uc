class FEOptionsPage extends baseFEPage;

const LABEL_WIDTH = 123;
const LABEL_HEIGHT = 9;
const BUTTON_WIDTH = 140;
const BUTTON_HEIGHT = 32;
const SLIDER_WIDTH = 140;
const SLIDER_HEIGHT = 32;
const CHECK_WIDTH = 29;
const CHECK_HEIGHT = 28;
const START_Y = 25;

var UWindowButton AdvOptionsButton;
var UWindowLabelControl GameOptionsLabel;
var localized string GameOptionsText;
var UWindowLabelControl SoundVideoLabel;
var localized string SoundVideoText;
var UWindowCheckbox AutoJumpCheck;
var UWindowLabelControl AutoJumpLabel;
var localized string AutoJumpText;
var UWindowCheckbox ClosedCaptionCheck;
var UWindowLabelControl ClosedCaptionLabel;
var localized string ClosedCaptionText;
var UWindowHSliderControl MusicVolumeSlider;
var UWindowLabelControl MusicVolumeLabel;
var localized string MusicVolumeText;
var UWindowLabelControl MusicVolumeHiText;
var UWindowLabelControl MusicVolumeLoText;
var UWindowHSliderControl SoundVolumeSlider;
var UWindowLabelControl SoundVolumeLabel;
var localized string SoundVolumeText;
var UWindowLabelControl SoundVolumeHiText;
var UWindowLabelControl SoundVolumeLoText;
var Sound KeyButtonClickSound;
var localized string VolumeHiText;
var localized string VolumeLoText;
var UWindowLabelControl ResolutionLabel;
var HPMenuOptionCombo ResolutionCombo;
var localized string ResolutionText;
var UWindowLabelControl ColorDepthLabel;
var HPMenuOptionCombo ColorDepthCombo;
var localized string ColorDepthText;
var localized string BitsText;
var HPMenuRaisedButton ResetToDefaultsButton;
var localized string ResetToDefaultsText;
var HPMessageBox ConfirmSettings;
var localized string ConfirmSettingsText;
var localized string ConfirmSettingsCancelText;
var UWindowLabelControl BrightnessLabel;
var localized string BrightnessText;
var UWindowLabelControl BrightnessHiText;
var UWindowLabelControl BrightnessLoText;
var UWindowHSliderControl BrightnessSlider;
var Color LabelTextColor;
var Color HeaderLabelTextColor;
var Color ButtonTextColor;
var bool bFirstTime;
var bool bInitialized;
var string OldResolution;
var string GameRenderDriver;

function LocalizeStrings()
{
    GameOptionsText = GetLocalFEString("MainMenu_14");
    SoundVideoText = GetLocalFEString("MainMenu_11");
    AutoJumpText = GetLocalFEString("Options_0046");
    ClosedCaptionText = GetLocalFEString("mainmenu_39");
    VolumeHiText = GetLocalFEString("Options_0002");
    VolumeLoText = GetLocalFEString("Options_0005");
    MusicVolumeText = GetLocalFEString("Options_0010");
    SoundVolumeText = GetLocalFEString("Options_0011");
    ResolutionText = GetLocalFEString("Options_0033");
    ColorDepthText = GetLocalFEString("Options_0026");
    BrightnessText = GetLocalFEString("Options_0006");
    BitsText = GetLocalFEString("Options_0051");
    ConfirmSettingsText = GetLocalFEString("Options_0048");
    ConfirmSettingsCancelText = GetLocalFEString("Options_0050");
    ResetToDefaultsText = GetLocalFEString("mainmenu_40");
    return;
}

function Created()
{
    local int ctlX, ctlY, labelX, checkHeight, textHeight, buttonLabelTextDY,
	    checkLabelTextDY, sliderLabelTextDY, MusicVolume, SoundVolume;

    LocalizeStrings();
    buttonLabelTextDY = ((32 - 9) / 2) - 2;
    checkLabelTextDY = (28 - 9) / 2;
    sliderLabelTextDY = ((32 - 9) / 2) - 2;
    labelX = 40;
    ctlX = labelX + 123;
    ctlY = 25;
    GameOptionsLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY), 2.0000000 * byte(123), 1.0000000));
    GameOptionsLabel.SetText(GameOptionsText);
    GameOptionsLabel.SetFont(3);
    GameOptionsLabel.TextColor = HeaderLabelTextColor;
    ctlY += 25;
    AutoJumpLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + checkLabelTextDY), 123.0000000, 1.0000000));
    AutoJumpLabel.SetText(AutoJumpText);
    AutoJumpLabel.SetFont(1);
    AutoJumpLabel.TextColor = LabelTextColor;
    AutoJumpCheck = HPMenuOptionCheckBox(CreateControl(Class'HGame.HPMenuOptionCheckBox', byte(ctlX), byte(ctlY), 29.0000000, 1.0000000));
    AutoJumpCheck.bChecked = Hero(GetPlayerOwner()).bAutoJump;
    ctlY += (28 + 12);
    ClosedCaptionLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + checkLabelTextDY), 123.0000000, 1.0000000));
    ClosedCaptionLabel.SetText(ClosedCaptionText);
    ClosedCaptionLabel.SetFont(1);
    ClosedCaptionLabel.TextColor = LabelTextColor;
    ClosedCaptionCheck = HPMenuOptionCheckBox(CreateControl(Class'HGame.HPMenuOptionCheckBox', byte(ctlX), byte(ctlY), 29.0000000, 1.0000000));
    ClosedCaptionCheck.bChecked = HPConsole(Root.Console).bCCEnabled;
    ctlY += (28 + 12);
    labelX = 347;
    ctlY = 25;
    ctlX = labelX + 123;
    SoundVideoLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY), 2.0000000 * byte(123), 1.0000000));
    SoundVideoLabel.SetText(SoundVideoText);
    SoundVideoLabel.SetFont(3);
    SoundVideoLabel.TextColor = HeaderLabelTextColor;
    ctlY += 25;
    MusicVolume = bool(float(GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.AudioDevice MusicVolume")) * byte(100));
    MusicVolumeLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + sliderLabelTextDY), 123.0000000, 1.0000000));
    MusicVolumeLabel.SetText((MusicVolumeText $ " - ") $ string(MusicVolume));
    MusicVolumeLabel.SetFont(1);
    MusicVolumeLabel.TextColor = LabelTextColor;
    MusicVolumeSlider = HPMenuOptionHSlider(CreateControl(Class'HGame.HPMenuOptionHSlider', byte(ctlX), byte(ctlY), 140.0000000, 32.0000000));
    MusicVolumeSlider.SetRange(0.0000000, 100.0000000, 1);
    MusicVolumeSlider.SliderWidth = 140.0000000;
    MusicVolumeSlider.SetValue(byte(MusicVolume));
    MusicVolumeSlider.SetText("");
    ctlY += (32 + 2);
    MusicVolumeLoText = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(ctlX), byte(ctlY), 123.0000000, 9.0000000));
    MusicVolumeLoText.SetText(VolumeLoText);
    MusicVolumeLoText.SetFont(0);
    MusicVolumeLoText.TextColor = HeaderLabelTextColor;
    MusicVolumeHiText = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte((ctlX + 140) - 20), byte(ctlY), 123.0000000, 9.0000000));
    MusicVolumeHiText.SetText(VolumeHiText);
    MusicVolumeHiText.SetFont(0);
    MusicVolumeHiText.TextColor = HeaderLabelTextColor;
    ctlY += (9 + 20);
    SoundVolume = bool(float(GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.AudioDevice SoundVolume")) * byte(100));
    SoundVolumeLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + sliderLabelTextDY), 123.0000000, 1.0000000));
    SoundVolumeLabel.SetText((SoundVolumeText $ " - ") $ string(SoundVolume));
    SoundVolumeLabel.SetFont(1);
    SoundVolumeLabel.TextColor = LabelTextColor;
    SoundVolumeSlider = HPMenuOptionHSlider(CreateControl(Class'HGame.HPMenuOptionHSlider', byte(ctlX), byte(ctlY), 140.0000000, 32.0000000));
    SoundVolumeSlider.SetRange(0.0000000, 100.0000000, 1);
    SoundVolumeSlider.SliderWidth = 140.0000000;
    SoundVolumeSlider.SetValue(byte(SoundVolume));
    SoundVolumeSlider.SetText("");
    ctlY += (32 + 2);
    SoundVolumeLoText = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(ctlX), byte(ctlY), 123.0000000, 9.0000000));
    SoundVolumeLoText.SetText(VolumeLoText);
    SoundVolumeLoText.SetFont(0);
    SoundVolumeLoText.TextColor = HeaderLabelTextColor;
    SoundVolumeHiText = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte((ctlX + 140) - 20), byte(ctlY), 123.0000000, 9.0000000));
    SoundVolumeHiText.SetText(VolumeHiText);
    SoundVolumeHiText.SetFont(0);
    SoundVolumeHiText.TextColor = HeaderLabelTextColor;
    ctlY += (9 + 20);
    ResolutionLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + buttonLabelTextDY), 123.0000000, 9.0000000));
    ResolutionLabel.SetText(ResolutionText);
    ResolutionLabel.SetFont(1);
    ResolutionLabel.TextColor = LabelTextColor;
    ResolutionCombo = HPMenuOptionCombo(CreateControl(Class'HGame.HPMenuOptionCombo', byte(ctlX), byte(ctlY), 140.0000000, 32.0000000));
    ResolutionCombo.SetFont(1);
    ResolutionCombo.SetEditable(false);
    ResolutionCombo.EditBoxWidth = 140.0000000;
    ResolutionCombo.SetEditTextColor(ButtonTextColor);
    ctlY += (32 + 7);
    ColorDepthLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + buttonLabelTextDY), 123.0000000, 9.0000000));
    ColorDepthLabel.SetText(ColorDepthText);
    ColorDepthLabel.SetFont(1);
    ColorDepthLabel.TextColor = LabelTextColor;
    ColorDepthCombo = HPMenuOptionCombo(CreateControl(Class'HGame.HPMenuOptionCombo', byte(ctlX), byte(ctlY), 140.0000000, 32.0000000));
    ColorDepthCombo.SetFont(1);
    ColorDepthCombo.SetEditable(false);
    ColorDepthCombo.EditBoxWidth = 140.0000000;
    ColorDepthCombo.SetEditTextColor(ButtonTextColor);
    ctlY += (32 + 7);
    BrightnessLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + buttonLabelTextDY), 123.0000000, 9.0000000));
    BrightnessLabel.SetText(BrightnessText);
    BrightnessLabel.SetFont(1);
    BrightnessLabel.TextColor = LabelTextColor;
    BrightnessSlider = HPMenuOptionHSlider(CreateControl(Class'HGame.HPMenuOptionHSlider', byte(ctlX), byte(ctlY), 140.0000000, 32.0000000));
    BrightnessSlider.bNoSlidingNotify = true;
    BrightnessSlider.SetRange(2.0000000, 10.0000000, 1);
    BrightnessSlider.SliderWidth = 140.0000000;
    ctlY += (32 + 2);
    BrightnessLoText = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(ctlX), byte(ctlY), 123.0000000, 9.0000000));
    BrightnessLoText.SetText(VolumeLoText);
    BrightnessLoText.SetFont(0);
    BrightnessLoText.TextColor = HeaderLabelTextColor;
    BrightnessHiText = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte((ctlX + 140) - 20), byte(ctlY), 123.0000000, 9.0000000));
    BrightnessHiText.SetText(VolumeHiText);
    BrightnessHiText.SetFont(0);
    BrightnessHiText.TextColor = HeaderLabelTextColor;
    ctlY += (9 + 20);
    ResetToDefaultsButton = HPMenuRaisedButton(CreateControl(Class'HGame.HPMenuRaisedButton', byte(ctlX), 350.0000000, 140.0000000, 32.0000000));
    ResetToDefaultsButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButton", Class'Engine.Texture'));
    ResetToDefaultsButton.DownTexture = ResetToDefaultsButton.UpTexture;
    ResetToDefaultsButton.DisabledTexture = ResetToDefaultsButton.UpTexture;
    ResetToDefaultsButton.OverTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButtonRO", Class'Engine.Texture'));
    ResetToDefaultsButton.TextColor = ButtonTextColor;
    ResetToDefaultsButton.SetFont(0);
    ResetToDefaultsButton.SetText(ResetToDefaultsText);
    AdvOptionsButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 470.0000000, 386.0000000, 62.0000000, 72.0000000));
    AdvOptionsButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.OptionsBut", Class'Engine.Texture'));
    AdvOptionsButton.OverTexture = Texture(DynamicLoadObject("Bears_Interface.MenuButtons.OptionsButRO", Class'Engine.Texture'));
    AdvOptionsButton.DownTexture = AdvOptionsButton.UpTexture;
    AdvOptionsButton.DownSound = Sound'HPSounds.UI.Menu_Options';
    AdvOptionsButton.ToolTipString = GetLocalFEString("commontext_7");
    CreateBackPageButton(537, 390);
    LoadVideoSettings();
    super(UWindowWindow).Created();
    return;
}

function HideWindow()
{
    super(UWindowWindow).HideWindow();
    ResolutionCombo.CloseUpWithNoSound();
    ColorDepthCombo.CloseUpWithNoSound();
    GetPlayerOwner().SaveConfig();
    return;
}

function AutoJumpChanged()
{
    GetPlayerOwner().AutoJump(AutoJumpCheck.bChecked);
    LogInternal("AutoJumpChanged changed to " $ string(AutoJumpCheck.bChecked));
    return;
}

function ClosedCaptionChanged()
{
    HPConsole(Root.Console).ChangedCCState(ClosedCaptionCheck.bChecked);
    LogInternal("ChangedCCState changed to " $ string(ClosedCaptionCheck.bChecked));
    return;
}

function MusicVolumeChanged()
{
    MusicVolumeLabel.SetText((MusicVolumeText $ " - ") $ string(bool(MusicVolumeSlider.Value)));
    GetPlayerOwner().ConsoleCommand("SETVOLUMES MUSIC=" $ string(MusicVolumeSlider.Value / byte(100)));
    GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.AudioDevice MusicVolume " $ string(MusicVolumeSlider.Value / byte(100)));
    return;
}

function SoundVolumeChanged()
{
    SoundVolumeLabel.SetText((SoundVolumeText $ " - ") $ string(bool(SoundVolumeSlider.Value)));
    GetPlayerOwner().ConsoleCommand("SETVOLUMES SOUND=" $ string(SoundVolumeSlider.Value / byte(100)));
    GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.AudioDevice SoundVolume " $ string(SoundVolumeSlider.Value / byte(100)));
    // End:0xD3
    if(bFirstTime == false)
    {
        PlayClick();        
    }
    else
    {
        bFirstTime = false;
    }
    return;
}

function PlayClick()
{
    // End:0x1F
    if(KeyButtonClickSound != none)
    {
        GetPlayerOwner().__NFUN_264__(KeyButtonClickSound, 3);
    }
    return;
}

function ResetToDefaults()
{
    local string newRes;

    AutoJumpCheck.bChecked = false;
    AutoJumpChanged();
    ClosedCaptionCheck.bChecked = true;
    ClosedCaptionChanged();
    MusicVolumeSlider.Value = 70.0000000;
    MusicVolumeChanged();
    SoundVolumeSlider.Value = 40.0000000;
    SoundVolumeChanged();
    BrightnessSlider.Value = 4.0000000;
    BrightnessChanged();
    bInitialized = false;
    // End:0xDB
    if(GetPlayerOwner().__NFUN_329__())
    {
        ResolutionCombo.SetValue("512x384");
        ColorDepthCombo.SetValue("16" @ BitsText);
        newRes = "512x384x16";        
    }
    else
    {
        ResolutionCombo.SetValue("640x480");
        ColorDepthCombo.SetValue("32" @ BitsText);
        newRes = "640x480x32";
    }
    GetPlayerOwner().ConsoleCommand("SetRes " $ newRes);
    LoadVideoSettings();
    GetPlayerOwner().SaveConfig();
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    local int I;

    super.Notify(C, E);
    // End:0x97
    if(bool(E) == 1)
    {
        switch(C)
        {
            // End:0x34
            case AutoJumpCheck:
                AutoJumpChanged();
                // End:0x94
                break;
            // End:0x45
            case ClosedCaptionCheck:
                ClosedCaptionChanged();
                // End:0x94
                break;
            // End:0x56
            case MusicVolumeSlider:
                MusicVolumeChanged();
                // End:0x94
                break;
            // End:0x67
            case SoundVolumeSlider:
                SoundVolumeChanged();
                // End:0x94
                break;
            // End:0x6F
            case ResolutionCombo:
            // End:0x80
            case ColorDepthCombo:
                VideoSettingsChanged();
                // End:0x94
                break;
            // End:0x91
            case BrightnessSlider:
                BrightnessChanged();
                // End:0x94
                break;
            // End:0xFFFF
            default:
                break;
        }        
    }
    else
    {
        // End:0x108
        if(bool(E) == 2)
        {
            switch(C)
            {
                // End:0xC9
                case BackPageButton:
                    FEBook(book).DoEscapeFromPage();
                    return;
                // End:0xF4
                case AdvOptionsButton:
                    FEBook(book).ChangePageNamed("ADVOPTIONS");
                    // End:0x108
                    break;
                // End:0x105
                case ResetToDefaultsButton:
                    ResetToDefaults();
                    // End:0x108
                    break;
                // End:0xFFFF
                default:
                    break;
            }
        }
        else
        {
        }
        return;
    }
}

function bool IsSupportedResolution(string TempStr)
{
    // End:0x28
    if(GetPlayerOwner().__NFUN_329__())
    {
        // End:0x25
        if(TempStr ~= "512x384")
        {
            return true;
        }        
    }
    else
    {
        // End:0x68
        if(((TempStr ~= "640x480") || TempStr ~= "800x600") || TempStr ~= "1024x768")
        {
            return true;
        }
    }
    return false;
    return;
}

function LoadVideoSettings()
{
    local float Brightness;
    local string ParseString, CurrentDepth;
    local int p, I;
    local string TempStr, strIsFullscreen, strCurrentRes;

    GameRenderDriver = GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine GameRenderDevice");
    bInitialized = false;
    ResolutionCombo.Clear();
    GetPlayerOwner().ClientMessage("GameRenderDriver:" $ GameRenderDriver);
    // End:0xC2
    if(GetPlayerOwner().__NFUN_329__())
    {
        ResolutionCombo.AddItem("512x384");
        ResolutionCombo.SetValue("512x384");        
    }
    else
    {
        ParseString = GetPlayerOwner().ConsoleCommand("GetRes");
        p = InStr(ParseString, " ");
        J0xF0:

        // End:0x184 [Loop If]
        if(p != -1)
        {
            TempStr = Left(ParseString, p);
            // End:0x15C
            if(IsSupportedResolution(TempStr))
            {
                LogInternal("Adding to our ResolutionCombo:" $ TempStr);
                ResolutionCombo.AddItem(TempStr);
            }
            ParseString = Mid(ParseString, p + 1);
            p = InStr(ParseString, " ");
            // [Loop Continue]
            goto J0xF0;
        }
        strIsFullscreen = GetPlayerOwner().ConsoleCommand("IsFullscreen");
        // End:0x299
        if(strIsFullscreen == "True")
        {
            LogInternal("I think we are in fullscreen mode");
            strCurrentRes = GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.ViewportManager FullscreenViewportX");
            strCurrentRes = strCurrentRes $ "x";
            strCurrentRes = strCurrentRes $ GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.ViewportManager FullscreenViewportY");            
        }
        else
        {
            LogInternal("I think we are in window mode");
            strCurrentRes = GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.ViewportManager WindowedViewportX");
            strCurrentRes = strCurrentRes $ "x";
            strCurrentRes = strCurrentRes $ GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.ViewportManager WindowedViewportY");
        }
        GetPlayerOwner().ClientMessage((("strIsFullscreen:" $ strIsFullscreen) $ "strCurrentRes:") $ strCurrentRes);
        LogInternal("Setting our ResolutionCombo to:" $ strCurrentRes);
        ResolutionCombo.SetValue(strCurrentRes);
    }
    ColorDepthCombo.Clear();
    // End:0x4A6
    if(GetPlayerOwner().__NFUN_329__())
    {
        ParseString = GetPlayerOwner().ConsoleCommand("GetColorDepths");
        p = InStr(ParseString, " ");
        // End:0x4A3
        if(p != -1)
        {
            ColorDepthCombo.AddItem(Left(ParseString, p) @ BitsText, Left(ParseString, p));
            ColorDepthCombo.SetValue(Left(ParseString, p) @ BitsText);
        }        
    }
    else
    {
        ParseString = GetPlayerOwner().ConsoleCommand("GetColorDepths");
        p = InStr(ParseString, " ");
        J0x4DC:

        // End:0x541 [Loop If]
        if(p != -1)
        {
            ColorDepthCombo.AddItem(Left(ParseString, p) @ BitsText, Left(ParseString, p));
            ParseString = Mid(ParseString, p + 1);
            p = InStr(ParseString, " ");
            // [Loop Continue]
            goto J0x4DC;
        }
        ColorDepthCombo.AddItem(ParseString @ BitsText, ParseString);
        CurrentDepth = GetPlayerOwner().ConsoleCommand("GetCurrentColorDepth");
        ColorDepthCombo.SetValue(CurrentDepth @ BitsText, CurrentDepth);
    }
    Brightness = byte(bool(float(GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.ViewportManager Brightness")) * byte(10)));
    BrightnessSlider.SetValue(Brightness);
    bInitialized = true;
    return;
}

function VideoSettingsChanged()
{
    local string NewResolution;

    // End:0x126
    if(bInitialized)
    {
        OldResolution = (GetPlayerOwner().ConsoleCommand("GetCurrentRes") $ "x") $ GetPlayerOwner().ConsoleCommand("GetCurrentColorDepth");
        NewResolution = (ResolutionCombo.GetValue() $ "x") $ ColorDepthCombo.GetValue2();
        // End:0x126
        if(NewResolution != OldResolution)
        {
            LogInternal("Screen Settings Changed");
            GetPlayerOwner().ConsoleCommand("SetRes " $ NewResolution);
            LoadVideoSettings();
            GetPlayerOwner().SaveConfig();
            ConfirmSettings = doHPMessageBox(ConfirmSettingsText, GetLocalFEString("Main_Menu_0001"), GetLocalFEString("Main_Menu_0009"), 14.0000000);
        }
    }
    return;
}

function BrightnessChanged()
{
    // End:0x7B
    if(bInitialized)
    {
        GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.ViewportManager Brightness " $ string(BrightnessSlider.Value / byte(10)));
        GetPlayerOwner().ConsoleCommand("FLUSH");
    }
    return;
}

function WindowDone(UWindowWindow W)
{
    // End:0xE4
    if(W == ConfirmSettings)
    {
        // End:0xDD
        if((ConfirmSettings.Result == "") || ConfirmSettings.Result == (GetLocalFEString("Main_Menu_0009")))
        {
            // End:0x86
            if(ConfirmSettings.bClosedFromTick)
            {
                HPConsole(Root.Console).ResTimeOutSettings = OldResolution;                
            }
            else
            {
                GetPlayerOwner().ConsoleCommand("SetRes " $ OldResolution);
            }
            LoadVideoSettings();
            GetPlayerOwner().SaveConfig();
            doHPMessageBox(ConfirmSettingsCancelText, GetLocalFEString("Shared_Menu_0008"));
        }
        ConfirmSettings = none;
    }
    return;
}

defaultproperties
{
    KeyButtonClickSound=Sound'HPSounds.UI.Menu_Joystick'
    LabelTextColor=(R=182,G=209,B=217,A=0)
    HeaderLabelTextColor=(R=255,G=255,B=255,A=0)
    ButtonTextColor=(R=255,G=255,B=255,A=0)
    bFirstTime=true
}