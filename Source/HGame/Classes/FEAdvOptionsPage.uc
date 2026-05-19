class FEAdvOptionsPage extends baseFEPage;

const LABEL_WIDTH = 123;
const LABEL_HEIGHT = 9;
const BUTTON_WIDTH = 140;
const BUTTON_HEIGHT = 32;
const SLIDER_WIDTH = 140;
const SLIDER_HEIGHT = 32;
const CHECK_WIDTH = 29;
const CHECK_HEIGHT = 28;
const START_Y = 25;

var UWindowLabelControl SoundVideoLabel;
var localized string SoundVideoText;
var UWindowLabelControl ControlsLabel;
var localized string ControlsText;
var localized string HiText;
var localized string LoText;
var UWindowLabelControl TextureDetailLabel;
var HPMenuOptionCombo TextureDetailCombo;
var localized string TextureDetailText;
var localized string DetailLevel[5];
var UWindowLabelControl ObjectDetailLabel;
var localized string ObjectDetailText;
var UWindowLabelControl ObjectDetailHiLabel;
var UWindowLabelControl ObjectDetailLoLabel;
var UWindowHSliderControl ObjectDetailSlider;
var HPMenuRaisedButton ResetToDefaultsButton;
var localized string ResetToDefaultsText;
var string RealKeyName[255];
var localized string LocalizedKeyName[255];
var localized string OrString;
var string AliasNames1[9];
var int BoundKey1[9];
var int BoundKey2[9];
var localized string KeyLabelText[9];
var UWindowLabelControl KeyLabels[9];
var HPMenuRaisedButton KeyButtons[9];
var Sound KeyButtonClickSound;
var UWindowButton SelectedButton;
var bool bPolling;
var int Selection;
var Color LabelTextColor;
var Color HeaderLabelTextColor;
var Color ButtonTextColor;
var bool bInitialized;
var int OldTextureDetail;

function LocalizeStrings()
{
    local int I;
    local string tmpStr;

    SoundVideoText = GetLocalFEString("MainMenu_11");
    ControlsText = GetLocalFEString("Options_0012");
    HiText = GetLocalFEString("Options_0002");
    LoText = GetLocalFEString("Options_0005");
    TextureDetailText = GetLocalFEString("Options_0000");
    ObjectDetailText = GetLocalFEString("Options_0007");
    DetailLevel[0] = GetLocalFEString("Options_0001");
    DetailLevel[1] = GetLocalFEString("Options_0002");
    DetailLevel[2] = GetLocalFEString("Options_0003");
    DetailLevel[3] = GetLocalFEString("Options_0005");
    DetailLevel[4] = GetLocalFEString("Options_0016");
    KeyLabelText[0] = GetLocalFEString("Options_0032");
    KeyLabelText[1] = GetLocalFEString("Options_0008");
    KeyLabelText[2] = GetLocalFEString("Options_0031");
    KeyLabelText[3] = GetLocalFEString("Options_0030");
    KeyLabelText[4] = GetLocalFEString("Options_0029");
    KeyLabelText[5] = GetLocalFEString("commontext_37");
    KeyLabelText[6] = GetLocalFEString("commontext_18");
    KeyLabelText[7] = GetLocalFEString("commontext_19");
    KeyLabelText[8] = GetLocalFEString("SkipCS_0002");
    I = 0;
    J0x236:

    // End:0x2A4 [Loop If]
    if(I < 255)
    {
        tmpStr = "0000" $ string(I);
        tmpStr = "Localized_kn_" $ Right(tmpStr, 4);
        LocalizedKeyName[I] = Localize("all", tmpStr, "HPMenu");
        I++;
        // [Loop Continue]
        goto J0x236;
    }
    OrString = (" " $ (GetLocalFEString("Options_0045"))) $ " ";
    ResetToDefaultsText = GetLocalFEString("mainmenu_40");
    return;
}

function Created()
{
    local int I, ctlX, ctlY, labelX, checkLabelTextDY, sliderLabelTextDY,
	    buttonLabelTextDY;

    LocalizeStrings();
    LoadExistingKeys();
    buttonLabelTextDY = ((32 - 9) / 2) - 2;
    checkLabelTextDY = (28 - 9) / 2;
    sliderLabelTextDY = ((32 - 9) / 2) - 2;
    labelX = 40;
    ctlX = labelX + 123;
    ctlY = 25;
    ControlsLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY), 2.0000000 * byte(123), 1.0000000));
    ControlsLabel.SetText(ControlsText);
    ControlsLabel.SetFont(3);
    ControlsLabel.TextColor = HeaderLabelTextColor;
    ctlY += 25;
    I = 0;
    J0xDD:

    // End:0x356 [Loop If]
    if(I < 9)
    {
        KeyLabels[I] = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + buttonLabelTextDY), 123.0000000, 1.0000000));
        KeyLabels[I].SetText(KeyLabelText[I]);
        KeyLabels[I].SetFont(1);
        KeyLabels[I].TextColor = LabelTextColor;
        KeyButtons[I] = HPMenuRaisedButton(CreateControl(Class'HGame.HPMenuRaisedButton', byte(ctlX), byte(ctlY), 140.0000000, 32.0000000));
        KeyButtons[I].UpTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButton", Class'Engine.Texture'));
        KeyButtons[I].DownTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButtonSel", Class'Engine.Texture'));
        KeyButtons[I].DisabledTexture = KeyButtons[I].DownTexture;
        KeyButtons[I].OverTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButtonRO", Class'Engine.Texture'));
        KeyButtons[I].SetFont(0);
        KeyButtons[I].bAcceptsFocus = false;
        KeyButtons[I].bIgnoreLDoubleClick = true;
        KeyButtons[I].bIgnoreMDoubleClick = true;
        KeyButtons[I].bIgnoreRDoubleClick = true;
        KeyButtons[I].TextColor = ButtonTextColor;
        ctlY += (32 + 7);
        I++;
        // [Loop Continue]
        goto J0xDD;
    }
    labelX = 347;
    ctlY = 25;
    ctlX = labelX + 123;
    SoundVideoLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY), 2.0000000 * byte(123), 1.0000000));
    SoundVideoLabel.SetText(SoundVideoText);
    SoundVideoLabel.SetFont(3);
    SoundVideoLabel.TextColor = HeaderLabelTextColor;
    ctlY += 25;
    TextureDetailLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + buttonLabelTextDY), 123.0000000, 9.0000000));
    TextureDetailLabel.SetText(TextureDetailText);
    TextureDetailLabel.SetFont(1);
    TextureDetailLabel.TextColor = LabelTextColor;
    TextureDetailCombo = HPMenuOptionCombo(CreateControl(Class'HGame.HPMenuOptionCombo', byte(ctlX), byte(ctlY), 140.0000000, 32.0000000));
    TextureDetailCombo.SetFont(1);
    TextureDetailCombo.SetEditable(false);
    TextureDetailCombo.EditBoxWidth = 140.0000000;
    TextureDetailCombo.SetEditTextColor(ButtonTextColor);
    TextureDetailCombo.AddItem(DetailLevel[1], "High");
    TextureDetailCombo.AddItem(DetailLevel[2], "Medium");
    TextureDetailCombo.AddItem(DetailLevel[3], "Low");
    ctlY += (32 + 7);
    ObjectDetailLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(labelX), byte(ctlY + sliderLabelTextDY), 123.0000000, 9.0000000));
    ObjectDetailLabel.SetText(ObjectDetailText);
    ObjectDetailLabel.SetFont(1);
    ObjectDetailLabel.TextColor = LabelTextColor;
    ObjectDetailSlider = HPMenuOptionHSlider(CreateControl(Class'HGame.HPMenuOptionHSlider', byte(ctlX), byte(ctlY), 140.0000000, 32.0000000));
    ObjectDetailSlider.bNoSlidingNotify = true;
    ObjectDetailSlider.SetRange(0.0000000, 4.0000000, 1);
    ObjectDetailSlider.SliderWidth = 140.0000000;
    ctlY += (32 + 3);
    ObjectDetailLoLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte(ctlX), byte(ctlY), 123.0000000, 1.0000000));
    ObjectDetailLoLabel.SetText(LoText);
    ObjectDetailLoLabel.SetFont(0);
    ObjectDetailLoLabel.TextColor = ButtonTextColor;
    ObjectDetailHiLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', byte((ctlX + 140) - 21), byte(ctlY), 123.0000000, 1.0000000));
    ObjectDetailHiLabel.SetText(HiText);
    ObjectDetailHiLabel.SetFont(0);
    ObjectDetailHiLabel.TextColor = ButtonTextColor;
    ctlY += (28 + 12);
    ResetToDefaultsButton = HPMenuRaisedButton(CreateControl(Class'HGame.HPMenuRaisedButton', byte(ctlX), 350.0000000, 140.0000000, 32.0000000));
    ResetToDefaultsButton.UpTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButton", Class'Engine.Texture'));
    ResetToDefaultsButton.DownTexture = ResetToDefaultsButton.UpTexture;
    ResetToDefaultsButton.DisabledTexture = ResetToDefaultsButton.UpTexture;
    ResetToDefaultsButton.OverTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboButtonRO", Class'Engine.Texture'));
    ResetToDefaultsButton.TextColor = ButtonTextColor;
    ResetToDefaultsButton.SetFont(0);
    ResetToDefaultsButton.SetText(ResetToDefaultsText);
    CreateBackPageButton(537, 390);
    LoadDetailSettings();
    super(UWindowWindow).Created();
    return;
}

function LoadDetailSettings()
{
    bInitialized = false;
    OldTextureDetail = Max(0, TextureDetailCombo.FindItemIndex2(GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.ViewportManager TextureDetail")));
    TextureDetailCombo.SetSelectedIndex(OldTextureDetail);
    switch(GetPlayerOwner().ObjectDetail)
    {
        // End:0xA6
        case 4:
            ObjectDetailSlider.SetValue(0.0000000);
            // End:0x119
            break;
        // End:0xC2
        case 3:
            ObjectDetailSlider.SetValue(1.0000000);
            // End:0x119
            break;
        // End:0xDE
        case 2:
            ObjectDetailSlider.SetValue(2.0000000);
            // End:0x119
            break;
        // End:0xFA
        case 1:
            ObjectDetailSlider.SetValue(3.0000000);
            // End:0x119
            break;
        // End:0x116
        case 0:
            ObjectDetailSlider.SetValue(4.0000000);
            // End:0x119
            break;
        // End:0xFFFF
        default:
            break;
    }
    bInitialized = true;
    return;
}

function PreOpenBook()
{
    ShowWindow();
    return;
}

function TextureDetailChanged()
{
    // End:0x76
    if(bInitialized)
    {
        GetPlayerOwner().ConsoleCommand("set ini:Engine.Engine.ViewportManager TextureDetail " $ TextureDetailCombo.GetValue2());
        OldTextureDetail = TextureDetailCombo.GetSelectedIndex();
    }
    return;
}

function ObjectDetailChanged()
{
    switch(ObjectDetailSlider.GetValue())
    {
        // End:0x2E
        case 0.0000000:
            GetPlayerOwner().ObjectDetail = 4;
            // End:0xA5
            break;
        // End:0x4B
        case 1.0000000:
            GetPlayerOwner().ObjectDetail = 3;
            // End:0xA5
            break;
        // End:0x68
        case 2.0000000:
            GetPlayerOwner().ObjectDetail = 2;
            // End:0xA5
            break;
        // End:0x85
        case 3.0000000:
            GetPlayerOwner().ObjectDetail = 1;
            // End:0xA5
            break;
        // End:0xA2
        case 4.0000000:
            GetPlayerOwner().ObjectDetail = 0;
            // End:0xA5
            break;
        // End:0xFFFF
        default:
            break;
    }
    switch(GetPlayerOwner().ObjectDetail)
    {
        // End:0xD9
        case 0:
            GetPlayerOwner().ConsoleCommand("MLOD 0.1");
            // End:0x168
            break;
        // End:0xFC
        case 1:
            GetPlayerOwner().ConsoleCommand("MLOD 0.2");
            // End:0x168
            break;
        // End:0x11F
        case 2:
            GetPlayerOwner().ConsoleCommand("MLOD 0.5");
            // End:0x168
            break;
        // End:0x142
        case 3:
            GetPlayerOwner().ConsoleCommand("MLOD 0.8");
            // End:0x168
            break;
        // End:0x165
        case 4:
            GetPlayerOwner().ConsoleCommand("MLOD 1.0");
            // End:0x168
            break;
        // End:0xFFFF
        default:
            break;
    }
    GetPlayerOwner().ConsoleCommand("set ini:ObjectDetail " $ string(GetPlayerOwner().ObjectDetail));
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    local int I;

    // End:0x3B
    if(bool(E) == 1)
    {
        switch(C)
        {
            // End:0x24
            case TextureDetailCombo:
                TextureDetailChanged();
                // End:0x38
                break;
            // End:0x35
            case ObjectDetailSlider:
                ObjectDetailChanged();
                // End:0x38
                break;
            // End:0xFFFF
            default:
                break;
        }        
    }
    else
    {
        // End:0x155
        if(bool(E) == 2)
        {
            // End:0x82
            if(bPolling)
            {
                bPolling = false;
                SelectedButton.bDisabled = false;
                // End:0x82
                if(C == SelectedButton)
                {
                    ProcessKey(1);
                    return;
                }
            }
            // End:0x117
            if(UWindowButton(C) != none)
            {
                PlayClick();
                I = 0;
                J0x9F:

                // End:0x117 [Loop If]
                if(I < 9)
                {
                    // End:0x10D
                    if(KeyButtons[I] == C)
                    {
                        SelectedButton = UWindowButton(C);
                        Selection = I;
                        bPolling = true;
                        LogInternal("Polling set to true");
                        SelectedButton.bDisabled = true;
                        return;
                    }
                    I++;
                    // [Loop Continue]
                    goto J0x9F;
                }
            }
            // End:0x13D
            if(C == BackPageButton)
            {
                FEBook(book).DoEscapeFromPage();                
            }
            else
            {
                // End:0x152
                if(C == ResetToDefaultsButton)
                {
                    ResetToDefaults();
                }
            }            
        }
        else
        {
            // End:0x1A0
            if(bool(E) == 6)
            {
                // End:0x19D
                if(bPolling)
                {
                    bPolling = false;
                    SelectedButton.bDisabled = false;
                    // End:0x19D
                    if(C == SelectedButton)
                    {
                        ProcessKey(2);
                        return;
                    }
                }                
            }
            else
            {
                // End:0x1E8
                if(bool(E) == 5)
                {
                    // End:0x1E8
                    if(bPolling)
                    {
                        bPolling = false;
                        SelectedButton.bDisabled = false;
                        // End:0x1E8
                        if(C == SelectedButton)
                        {
                            ProcessKey(4);
                            return;
                        }
                    }
                }
            }
        }
    }
    super.Notify(C, E);
    return;
}

function ResetToDefaults()
{
    // End:0x27
    if(GetPlayerOwner().__NFUN_329__())
    {
        ObjectDetailSlider.SetValue(0.0000000);        
    }
    else
    {
        ObjectDetailSlider.SetValue(2.0000000);
    }
    ObjectDetailChanged();
    TextureDetailCombo.SetSelectedIndex(1);
    TextureDetailChanged();
    GetPlayerOwner().__NFUN_544__();
    LoadExistingKeys();
    return;
}

function HideWindow()
{
    super(UWindowWindow).HideWindow();
    TextureDetailCombo.CloseUpWithNoSound();
    GetPlayerOwner().SaveConfig();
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

function BeforePaint(Canvas C, float X, float Y)
{
    local int I, J;

    I = 0;
    J0x07:

    // End:0xC2 [Loop If]
    if(I < 9)
    {
        // End:0x3E
        if(BoundKey1[I] == 0)
        {
            KeyButtons[I].SetText("");
            // [Explicit Continue]
            goto J0xB8;
        }
        // End:0x78
        if(BoundKey2[I] == 0)
        {
            KeyButtons[I].SetText(LocalizedKeyName[BoundKey1[I]]);
            // [Explicit Continue]
            goto J0xB8;
        }
        KeyButtons[I].SetText((LocalizedKeyName[BoundKey1[I]] $ OrString) $ LocalizedKeyName[BoundKey2[I]]);
        J0xB8:

        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function LoadExistingKeys()
{
    local int I, J, Pos;
    local string KeyName, Alias;

    J = 0;
    J0x07:

    // End:0x36 [Loop If]
    if(J < 9)
    {
        AliasNames1[J] = Caps(AliasNames1[J]);
        J++;
        // [Loop Continue]
        goto J0x07;
    }
    I = 0;
    J0x3D:

    // End:0x6D [Loop If]
    if(I < 9)
    {
        BoundKey1[I] = 0;
        BoundKey2[I] = 0;
        I++;
        // [Loop Continue]
        goto J0x3D;
    }
    I = 0;
    J0x74:

    // End:0x1A8 [Loop If]
    if(I < 255)
    {
        KeyName = GetPlayerOwner().ConsoleCommand("KEYNAME " $ string(I));
        RealKeyName[I] = KeyName;
        // End:0x19E
        if(KeyName != "")
        {
            Alias = GetPlayerOwner().ConsoleCommand("KEYBINDING " $ KeyName);
            // End:0x19E
            if(Alias != "")
            {
                Alias = Caps(Alias);
                J = 0;
                J0x10F:

                // End:0x19E [Loop If]
                if(J < 9)
                {
                    // End:0x194
                    if((AliasNames1[J] != "") && InStr(Alias, Caps(AliasNames1[J])) != -1)
                    {
                        // End:0x172
                        if(BoundKey1[J] == 0)
                        {
                            BoundKey1[J] = I;
                            // [Explicit Continue]
                            goto J0x194;
                        }
                        // End:0x194
                        if(BoundKey2[J] == 0)
                        {
                            BoundKey2[J] = I;
                        }
                    }
                    J0x194:

                    J++;
                    // [Loop Continue]
                    goto J0x10F;
                }
            }
        }
        I++;
        // [Loop Continue]
        goto J0x74;
    }
    return;
}

function RemoveExistingKey(int KeyNo, string KeyName)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x117 [Loop If]
    if(I < 9)
    {
        // End:0x10D
        if(I != Selection)
        {
            // End:0x8C
            if(BoundKey2[I] == KeyNo)
            {
                BoundKey2[I] = 0;
                GetPlayerOwner().ConsoleCommand(("SET Input " @ RealKeyName[KeyNo]) @ (RemoveActionFromKey(RealKeyName[KeyNo], AliasNames1[I])));
            }
            // End:0x10D
            if(BoundKey1[I] == KeyNo)
            {
                BoundKey1[I] = BoundKey2[I];
                BoundKey2[I] = 0;
                GetPlayerOwner().ConsoleCommand(("SET Input " @ RealKeyName[KeyNo]) @ (RemoveActionFromKey(RealKeyName[KeyNo], AliasNames1[I])));
            }
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function string AddTokenToString(string InString, string InToken)
{
    local int J;

    InString = Caps(InString);
    InToken = Caps(InToken);
    // End:0x2C
    if(InToken == "")
    {
        return InString;
    }
    // End:0x48
    if(InStr(InString, InToken) != -1)
    {
        return InString;
    }
    J = Len(InString);
    // End:0xE1
    if(J > 0)
    {
        J--;
        J0x67:

        // End:0xCC [Loop If]
        if((J > 0) && (Mid(InString, J, 1) == "|") || Mid(InString, J, 1) == " ")
        {
            // End:0xC2
            if(Mid(InString, J, 1) == "=")
            {
                return InString @ InToken;
            }
            J--;
            // [Loop Continue]
            goto J0x67;
        }
        return (InString @ "|") @ InToken;        
    }
    else
    {
        return InToken;
    }
    return;
}

function string RemoveTokenFromString(string InString, string InToken)
{
    local string L, R;
    local int I, J;

    // End:0x20
    if((InString == "") || InToken == "")
    {
        return InString;
    }
    InString = Caps(InString);
    InToken = Caps(InToken);
    I = InStr(InString, InToken);
    // End:0x15A
    if(I != -1)
    {
        L = Left(InString, I);
        R = Right(InString, Len(InString) - (I + Len(InToken)));
        J = Len(L);
        J--;
        J0xA5:

        // End:0xF5 [Loop If]
        if((J > 0) && (Mid(L, J, 1) == "|") || Mid(L, J, 1) == " ")
        {
            L = Left(L, J--);
            // [Loop Continue]
            goto J0xA5;
        }
        L = L $ R;
        J0x107:

        // End:0x154 [Loop If]
        if((Len(L) > 0) && (Mid(L, 0, 1) == "|") || Mid(L, 0, 1) == " ")
        {
            L = Right(L, Len(L) - 1);
            // [Loop Continue]
            goto J0x107;
        }
        return L;
    }
    return InString;
    return;
}

function string RemoveActionFromKey(string KeyName, string ActionName)
{
    local string keybinding;

    keybinding = GetPlayerOwner().ConsoleCommand("KEYBINDING " $ KeyName);
    return RemoveTokenFromString(keybinding, ActionName);
    return;
}

function string AddActionToKey(string KeyName, string ActionName)
{
    local string keybinding;

    keybinding = GetPlayerOwner().ConsoleCommand("KEYBINDING " $ KeyName);
    return AddTokenToString(keybinding, ActionName);
    return;
}

function SetKey(int KeyNo, string KeyName)
{
    local string RemoveKeyName;

    // End:0x200
    if(BoundKey1[Selection] != 0)
    {
        // End:0x9A
        if(KeyNo == BoundKey1[Selection])
        {
            // End:0x97
            if(BoundKey2[Selection] != 0)
            {
                RemoveKeyName = RealKeyName[BoundKey2[Selection]];
                GetPlayerOwner().ConsoleCommand(("SET Input " @ RemoveKeyName) @ (RemoveActionFromKey(RemoveKeyName, AliasNames1[Selection])));
                BoundKey2[Selection] = 0;
            }            
        }
        else
        {
            // End:0x129
            if(KeyNo == BoundKey2[Selection])
            {
                RemoveKeyName = RealKeyName[BoundKey1[Selection]];
                GetPlayerOwner().ConsoleCommand(("SET Input " @ RemoveKeyName) @ (RemoveActionFromKey(RemoveKeyName, AliasNames1[Selection])));
                BoundKey1[Selection] = BoundKey2[Selection];
                BoundKey2[Selection] = 0;                
            }
            else
            {
                // End:0x19A
                if(BoundKey2[Selection] != 0)
                {
                    RemoveKeyName = RealKeyName[BoundKey2[Selection]];
                    GetPlayerOwner().ConsoleCommand(("SET Input " @ RemoveKeyName) @ (RemoveActionFromKey(RemoveKeyName, AliasNames1[Selection])));
                    BoundKey2[Selection] = 0;
                }
                BoundKey2[Selection] = BoundKey1[Selection];
                BoundKey1[Selection] = KeyNo;
                GetPlayerOwner().ConsoleCommand(("SET Input" @ KeyName) @ (AddActionToKey(KeyName, AliasNames1[Selection])));
            }
        }        
    }
    else
    {
        BoundKey1[Selection] = KeyNo;
        GetPlayerOwner().ConsoleCommand(("SET Input" @ KeyName) @ (AddActionToKey(KeyName, AliasNames1[Selection])));
    }
    return;
}

function ProcessKey(int KeyNo)
{
    local string KeyName;

    KeyName = RealKeyName[KeyNo];
    PlayClick();
    // End:0xB7
    if(((((((((KeyName == "") || KeyName == "Escape") || (KeyNo >= 112) && KeyNo <= 121) || (KeyNo >= 48) && KeyNo <= 57) || KeyNo == 91) || KeyNo == 92) || KeyNo == 93) || KeyNo == 236) || KeyNo == 237)
    {
        return;
    }
    RemoveExistingKey(KeyNo, KeyName);
    SetKey(KeyNo, KeyName);
    GetPlayerOwner().SaveConfig();
    return;
}

function bool KeyEvent(byte KeyNo, byte Action, float Delta)
{
    // End:0x4D
    if(((bool(Action) == 1) && bPolling) && bool(KeyNo) >= 5)
    {
        ProcessKey(bool(KeyNo));
        bPolling = false;
        SelectedButton.bDisabled = false;
        return true;
    }
    return super.KeyEvent(KeyNo, Action, Delta);
    return;
}

defaultproperties
{
    LocalizedKeyName(1)="LeftMouse"
    LocalizedKeyName(2)="RightMouse"
    LocalizedKeyName(3)="Cancel"
    LocalizedKeyName(4)="MiddleMouse"
    LocalizedKeyName(5)="Unknown05"
    LocalizedKeyName(6)="Unknown06"
    LocalizedKeyName(7)="Unknown07"
    LocalizedKeyName(8)="Backspace"
    LocalizedKeyName(9)="Tab"
    LocalizedKeyName(10)="Unknown0A"
    LocalizedKeyName(11)="Unknown0B"
    LocalizedKeyName(12)="Unknown0C"
    LocalizedKeyName(13)="Enter"
    LocalizedKeyName(14)="Unknown0E"
    LocalizedKeyName(15)="Unknown0F"
    LocalizedKeyName(16)="Shift"
    LocalizedKeyName(17)="Ctrl"
    LocalizedKeyName(18)="Alt"
    LocalizedKeyName(19)="Pause"
    LocalizedKeyName(20)="CapsLock"
    LocalizedKeyName(21)="Unknown15"
    LocalizedKeyName(22)="Unknown16"
    LocalizedKeyName(23)="Unknown17"
    LocalizedKeyName(24)="Unknown18"
    LocalizedKeyName(25)="Unknown19"
    LocalizedKeyName(26)="Unknown1A"
    LocalizedKeyName(27)="Escape"
    LocalizedKeyName(28)="Unknown1C"
    LocalizedKeyName(29)="Unknown1D"
    LocalizedKeyName(30)="Unknown1E"
    LocalizedKeyName(31)="Unknown1F"
    LocalizedKeyName(32)="Space"
    LocalizedKeyName(33)="PageUp"
    LocalizedKeyName(34)="PageDown"
    LocalizedKeyName(35)="End"
    LocalizedKeyName(36)="Home"
    LocalizedKeyName(37)="Left"
    LocalizedKeyName(38)="Up"
    LocalizedKeyName(39)="Right"
    LocalizedKeyName(40)="Down"
    LocalizedKeyName(41)="Select"
    LocalizedKeyName(42)="Print"
    LocalizedKeyName(43)="Execute"
    LocalizedKeyName(44)="PrintScrn"
    LocalizedKeyName(45)="Insert"
    LocalizedKeyName(46)="Delete"
    LocalizedKeyName(47)="Help"
    LocalizedKeyName(48)="0"
    LocalizedKeyName(49)="1"
    LocalizedKeyName(50)="2"
    LocalizedKeyName(51)="3"
    LocalizedKeyName(52)="4"
    LocalizedKeyName(53)="5"
    LocalizedKeyName(54)="6"
    LocalizedKeyName(55)="7"
    LocalizedKeyName(56)="8"
    LocalizedKeyName(57)="9"
    LocalizedKeyName(58)="Unknown3A"
    LocalizedKeyName(59)="Unknown3B"
    LocalizedKeyName(60)="Unknown3C"
    LocalizedKeyName(61)="Unknown3D"
    LocalizedKeyName(62)="Unknown3E"
    LocalizedKeyName(63)="Unknown3F"
    LocalizedKeyName(64)="Unknown40"
    LocalizedKeyName(65)="A"
    LocalizedKeyName(66)="B"
    LocalizedKeyName(67)="C"
    LocalizedKeyName(68)="D"
    LocalizedKeyName(69)="E"
    LocalizedKeyName(70)="F"
    LocalizedKeyName(71)="G"
    LocalizedKeyName(72)="H"
    LocalizedKeyName(73)="I"
    LocalizedKeyName(74)="J"
    LocalizedKeyName(75)="K"
    LocalizedKeyName(76)="L"
    LocalizedKeyName(77)="M"
    LocalizedKeyName(78)="N"
    LocalizedKeyName(79)="O"
    LocalizedKeyName(80)="P"
    LocalizedKeyName(81)="Q"
    LocalizedKeyName(82)="R"
    LocalizedKeyName(83)="S"
    LocalizedKeyName(84)="T"
    LocalizedKeyName(85)="U"
    LocalizedKeyName(86)="V"
    LocalizedKeyName(87)="W"
    LocalizedKeyName(88)="X"
    LocalizedKeyName(89)="Y"
    LocalizedKeyName(90)="Z"
    LocalizedKeyName(91)="Unknown5B"
    LocalizedKeyName(92)="Unknown5C"
    LocalizedKeyName(93)="Unknown5D"
    LocalizedKeyName(94)="Unknown5E"
    LocalizedKeyName(95)="Unknown5F"
    LocalizedKeyName(96)="NumPad0"
    LocalizedKeyName(97)="NumPad1"
    LocalizedKeyName(98)="NumPad2"
    LocalizedKeyName(99)="NumPad3"
    LocalizedKeyName(100)="NumPad4"
    LocalizedKeyName(101)="NumPad5"
    LocalizedKeyName(102)="NumPad6"
    LocalizedKeyName(103)="NumPad7"
    LocalizedKeyName(104)="NumPad8"
    LocalizedKeyName(105)="NumPad9"
    LocalizedKeyName(106)="GreyStar"
    LocalizedKeyName(107)="GreyPlus"
    LocalizedKeyName(108)="Separator"
    LocalizedKeyName(109)="GreyMinus"
    LocalizedKeyName(110)="NumPadPeriod"
    LocalizedKeyName(111)="GreySlash"
    LocalizedKeyName(112)="F1"
    LocalizedKeyName(113)="F2"
    LocalizedKeyName(114)="F3"
    LocalizedKeyName(115)="F4"
    LocalizedKeyName(116)="F5"
    LocalizedKeyName(117)="F6"
    LocalizedKeyName(118)="F7"
    LocalizedKeyName(119)="F8"
    LocalizedKeyName(120)="F9"
    LocalizedKeyName(121)="F10"
    LocalizedKeyName(122)="F11"
    LocalizedKeyName(123)="F12"
    LocalizedKeyName(124)="F13"
    LocalizedKeyName(125)="F14"
    LocalizedKeyName(126)="F15"
    LocalizedKeyName(127)="F16"
    LocalizedKeyName(128)="F17"
    LocalizedKeyName(129)="F18"
    LocalizedKeyName(130)="F19"
    LocalizedKeyName(131)="F20"
    LocalizedKeyName(132)="F21"
    LocalizedKeyName(133)="F22"
    LocalizedKeyName(134)="F23"
    LocalizedKeyName(135)="F24"
    LocalizedKeyName(136)="Unknown88"
    LocalizedKeyName(137)="Unknown89"
    LocalizedKeyName(138)="Unknown8A"
    LocalizedKeyName(139)="Unknown8B"
    LocalizedKeyName(140)="Unknown8C"
    LocalizedKeyName(141)="Unknown8D"
    LocalizedKeyName(142)="Unknown8E"
    LocalizedKeyName(143)="Unknown8F"
    LocalizedKeyName(144)="NumLock"
    LocalizedKeyName(145)="ScrollLock"
    LocalizedKeyName(146)="Unknown92"
    LocalizedKeyName(147)="Unknown93"
    LocalizedKeyName(148)="Unknown94"
    LocalizedKeyName(149)="Unknown95"
    LocalizedKeyName(150)="Unknown96"
    LocalizedKeyName(151)="Unknown97"
    LocalizedKeyName(152)="Unknown98"
    LocalizedKeyName(153)="Unknown99"
    LocalizedKeyName(154)="Unknown9A"
    LocalizedKeyName(155)="Unknown9B"
    LocalizedKeyName(156)="Unknown9C"
    LocalizedKeyName(157)="Unknown9D"
    LocalizedKeyName(158)="Unknown9E"
    LocalizedKeyName(159)="Unknown9F"
    LocalizedKeyName(160)="LShift"
    LocalizedKeyName(161)="RShift"
    LocalizedKeyName(162)="LControl"
    LocalizedKeyName(163)="RControl"
    LocalizedKeyName(164)="UnknownA4"
    LocalizedKeyName(165)="UnknownA5"
    LocalizedKeyName(166)="UnknownA6"
    LocalizedKeyName(167)="UnknownA7"
    LocalizedKeyName(168)="UnknownA8"
    LocalizedKeyName(169)="UnknownA9"
    LocalizedKeyName(170)="UnknownAA"
    LocalizedKeyName(171)="UnknownAB"
    LocalizedKeyName(172)="UnknownAC"
    LocalizedKeyName(173)="UnknownAD"
    LocalizedKeyName(174)="UnknownAE"
    LocalizedKeyName(175)="UnknownAF"
    LocalizedKeyName(176)="UnknownB0"
    LocalizedKeyName(177)="UnknownB1"
    LocalizedKeyName(178)="UnknownB2"
    LocalizedKeyName(179)="UnknownB3"
    LocalizedKeyName(180)="UnknownB4"
    LocalizedKeyName(181)="UnknownB5"
    LocalizedKeyName(182)="UnknownB6"
    LocalizedKeyName(183)="UnknownB7"
    LocalizedKeyName(184)="UnknownB8"
    LocalizedKeyName(185)="UnknownB9"
    LocalizedKeyName(186)="Semicolon"
    LocalizedKeyName(187)="Equals"
    LocalizedKeyName(188)="Comma"
    LocalizedKeyName(189)="Minus"
    LocalizedKeyName(190)="Period"
    LocalizedKeyName(191)="Slash"
    LocalizedKeyName(192)="Tilde"
    LocalizedKeyName(193)="UnknownC1"
    LocalizedKeyName(194)="UnknownC2"
    LocalizedKeyName(195)="UnknownC3"
    LocalizedKeyName(196)="UnknownC4"
    LocalizedKeyName(197)="UnknownC5"
    LocalizedKeyName(198)="UnknownC6"
    LocalizedKeyName(199)="UnknownC7"
    LocalizedKeyName(200)="Joy1"
    LocalizedKeyName(201)="Joy2"
    LocalizedKeyName(202)="Joy3"
    LocalizedKeyName(203)="Joy4"
    LocalizedKeyName(204)="Joy5"
    LocalizedKeyName(205)="Joy6"
    LocalizedKeyName(206)="Joy7"
    LocalizedKeyName(207)="Joy8"
    LocalizedKeyName(208)="Joy9"
    LocalizedKeyName(209)="Joy10"
    LocalizedKeyName(210)="Joy11"
    LocalizedKeyName(211)="Joy12"
    LocalizedKeyName(212)="Joy13"
    LocalizedKeyName(213)="Joy14"
    LocalizedKeyName(214)="Joy15"
    LocalizedKeyName(215)="Joy16"
    LocalizedKeyName(216)="UnknownD8"
    LocalizedKeyName(217)="UnknownD9"
    LocalizedKeyName(218)="UnknownDA"
    LocalizedKeyName(219)="LeftBracket"
    LocalizedKeyName(220)="Backslash"
    LocalizedKeyName(221)="RightBracket"
    LocalizedKeyName(222)="SingleQuote"
    LocalizedKeyName(223)="UnknownDF"
    LocalizedKeyName(224)="JoyX"
    LocalizedKeyName(225)="JoyY"
    LocalizedKeyName(226)="JoyZ"
    LocalizedKeyName(227)="JoyR"
    LocalizedKeyName(228)="MouseX"
    LocalizedKeyName(229)="MouseY"
    LocalizedKeyName(230)="MouseZ"
    LocalizedKeyName(231)="MouseW"
    LocalizedKeyName(232)="JoyU"
    LocalizedKeyName(233)="JoyV"
    LocalizedKeyName(234)="UnknownEA"
    LocalizedKeyName(235)="UnknownEB"
    LocalizedKeyName(236)="MouseWheelUp"
    LocalizedKeyName(237)="MouseWheelDown"
    LocalizedKeyName(238)="Unknown10E"
    LocalizedKeyName(239)="Unknown10F"
    LocalizedKeyName(240)="JoyPovUp"
    LocalizedKeyName(241)="JoyPovDown"
    LocalizedKeyName(242)="JoyPovLeft"
    LocalizedKeyName(243)="JoyPovRight"
    LocalizedKeyName(244)="UnknownF4"
    LocalizedKeyName(245)="UnknownF5"
    LocalizedKeyName(246)="Attn"
    LocalizedKeyName(247)="CrSel"
    LocalizedKeyName(248)="ExSel"
    LocalizedKeyName(249)="ErEof"
    LocalizedKeyName(250)="Play"
    LocalizedKeyName(251)="Zoom"
    LocalizedKeyName(252)="NoName"
    LocalizedKeyName(253)="PA1"
    LocalizedKeyName(254)="OEMClear"
    AliasNames1(0)="MoveForward"
    AliasNames1(1)="MoveBackward"
    AliasNames1(2)="RotLeft"
    AliasNames1(3)="RotRight"
    AliasNames1(4)="Jump"
    AliasNames1(5)="ActionButton"
    AliasNames1(6)="StrafeLeft"
    AliasNames1(7)="StrafeRight"
    AliasNames1(8)="button bSkipCutScene"
    KeyLabelText(0)="Forward"
    KeyLabelText(1)="Backward"
    KeyLabelText(2)="Turn Left"
    KeyLabelText(3)="Turn Right"
    KeyLabelText(4)="Jump"
    KeyLabelText(5)="Action"
    KeyLabelText(6)="Strafe Left"
    KeyLabelText(7)="Strafe Right"
    KeyLabelText(8)="Skip CutScene"
    KeyButtonClickSound=Sound'HPSounds.UI.Menu_Joystick'
    LabelTextColor=(R=182,G=209,B=217,A=0)
    HeaderLabelTextColor=(R=255,G=255,B=255,A=0)
    ButtonTextColor=(R=255,G=255,B=255,A=0)
}