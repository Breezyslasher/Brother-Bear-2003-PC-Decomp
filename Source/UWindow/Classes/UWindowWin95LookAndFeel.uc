class UWindowWin95LookAndFeel extends UWindowLookAndFeel;

const SIZEBORDER = 3;
const BRSIZEBORDER = 15;

var() Region SBUpUp;
var() Region SBUpDown;
var() Region SBUpDisabled;
var() Region SBDownUp;
var() Region SBDownDown;
var() Region SBDownDisabled;
var() Region SBLeftUp;
var() Region SBLeftDown;
var() Region SBLeftDisabled;
var() Region SBRightUp;
var() Region SBRightDown;
var() Region SBRightDisabled;
var() Region SBBackground;
var() Region FrameSBL;
var() Region FrameSB;
var() Region FrameSBR;
var() Region CloseBoxUp;
var() Region CloseBoxDown;
var() int CloseBoxOffsetX;
var() int CloseBoxOffsetY;

function FW_DrawWindowFrame(UWindowFramedWindow W, Canvas C)
{
    local Texture t;
    local Region R, temp;

    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    t = W.GetLookAndFeelTexture();
    R = FrameTL;
    W.DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = FrameT;
    W.DrawStretchedTextureSegment(C, byte(FrameTL.W), 0.0000000, (W.WinWidth - byte(FrameTL.W)) - byte(FrameTR.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = FrameTR;
    W.DrawStretchedTextureSegment(C, W.WinWidth - byte(R.W), 0.0000000, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    // End:0x203
    if(W.bStatusBar)
    {
        temp = FrameSBL;        
    }
    else
    {
        temp = FrameBL;
    }
    R = FrameL;
    W.DrawStretchedTextureSegment(C, 0.0000000, byte(FrameTL.H), byte(R.W), (W.WinHeight - byte(FrameTL.H)) - byte(temp.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    R = FrameR;
    W.DrawStretchedTextureSegment(C, W.WinWidth - byte(R.W), byte(FrameTL.H), byte(R.W), (W.WinHeight - byte(FrameTL.H)) - byte(temp.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    // End:0x36A
    if(W.bStatusBar)
    {
        R = FrameSBL;        
    }
    else
    {
        R = FrameBL;
    }
    W.DrawStretchedTextureSegment(C, 0.0000000, W.WinHeight - byte(R.H), byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    // End:0x4AE
    if(W.bStatusBar)
    {
        R = FrameSB;
        W.DrawStretchedTextureSegment(C, byte(FrameBL.W), W.WinHeight - byte(R.H), (W.WinWidth - byte(FrameSBL.W)) - byte(FrameSBR.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);        
    }
    else
    {
        R = FrameB;
        W.DrawStretchedTextureSegment(C, byte(FrameBL.W), W.WinHeight - byte(R.H), (W.WinWidth - byte(FrameBL.W)) - byte(FrameBR.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    }
    // End:0x577
    if(W.bStatusBar)
    {
        R = FrameSBR;        
    }
    else
    {
        R = FrameBR;
    }
    W.DrawStretchedTextureSegment(C, W.WinWidth - byte(R.W), W.WinHeight - byte(R.H), byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    C.Font = W.Root.Fonts[W.0];
    // End:0x67C
    if(W.ParentWindow.ActiveWindow == W)
    {
        C.DrawColor = FrameActiveTitleColor;        
    }
    else
    {
        C.DrawColor = FrameInactiveTitleColor;
    }
    W.ClipTextWidth(C, byte(FrameTitleX), byte(FrameTitleY), W.WindowTitle, W.WinWidth - byte(22));
    // End:0x7B7
    if(W.bStatusBar)
    {
        C.DrawColor.R = 0;
        C.DrawColor.G = 0;
        C.DrawColor.B = 0;
        W.ClipTextWidth(C, 6.0000000, W.WinHeight - byte(13), W.StatusBarText, W.WinWidth - byte(22));
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
    }
    return;
}

function FW_SetupFrameButtons(UWindowFramedWindow W, Canvas C)
{
    local Texture t;

    t = W.GetLookAndFeelTexture();
    W.CloseBox.WinLeft = (W.WinWidth - byte(CloseBoxOffsetX)) - byte(CloseBoxUp.W);
    W.CloseBox.WinTop = byte(CloseBoxOffsetY);
    W.CloseBox.SetSize(byte(CloseBoxUp.W), byte(CloseBoxUp.H));
    W.CloseBox.bUseRegion = true;
    W.CloseBox.UpTexture = t;
    W.CloseBox.DownTexture = t;
    W.CloseBox.OverTexture = t;
    W.CloseBox.DisabledTexture = t;
    W.CloseBox.UpRegion = CloseBoxUp;
    W.CloseBox.DownRegion = CloseBoxDown;
    W.CloseBox.OverRegion = CloseBoxUp;
    W.CloseBox.DisabledRegion = CloseBoxUp;
    return;
}

function Region FW_GetClientArea(UWindowFramedWindow W)
{
    local Region R;

    R.X = FrameL.W;
    R.Y = FrameT.H;
    R.W = bool(W.WinWidth - byte(FrameL.W + FrameR.W));
    // End:0xA5
    if(W.bStatusBar)
    {
        R.H = bool(W.WinHeight - byte(FrameT.H + FrameSB.H));        
    }
    else
    {
        R.H = bool(W.WinHeight - byte(FrameT.H + FrameB.H));
    }
    return R;
    return;
}

function UWindowBase.FrameHitTest FW_HitTest(UWindowFramedWindow W, float X, float Y)
{
    // End:0x4D
    if((((X >= byte(3)) && X <= (W.WinWidth - byte(3))) && Y >= byte(3)) && Y <= byte(14))
    {
        return 8;
    }
    // End:0x8A
    if(((X < byte(15)) && Y < byte(3)) || (X < byte(3)) && Y < byte(15))
    {
        return 0;
    }
    // End:0xE7
    if(((X > (W.WinWidth - byte(3))) && Y < byte(15)) || (X > (W.WinWidth - byte(15))) && Y < byte(3))
    {
        return 2;
    }
    // End:0x144
    if(((X < byte(15)) && Y > (W.WinHeight - byte(3))) || (X < byte(3)) && Y > (W.WinHeight - byte(15)))
    {
        return 5;
    }
    // End:0x183
    if((X > (W.WinWidth - byte(15))) && Y > (W.WinHeight - byte(15)))
    {
        return 7;
    }
    // End:0x193
    if(Y < byte(3))
    {
        return 1;
    }
    // End:0x1B3
    if(Y > (W.WinHeight - byte(3)))
    {
        return 6;
    }
    // End:0x1C3
    if(X < byte(3))
    {
        return 3;
    }
    // End:0x1E3
    if(X > (W.WinWidth - byte(3)))
    {
        return 4;
    }
    return 10;
    return;
}

function DrawClientArea(UWindowClientWindow W, Canvas C)
{
    W.DrawStretchedTexture(C, 0.0000000, 0.0000000, W.WinWidth, W.WinHeight, Texture'UWindow.BlackTexture');
    return;
}

function Combo_SetupSizes(UWindowComboControl W, Canvas C)
{
    local float TW, TH;

    C.Font = W.Root.Fonts[W.Font];
    W.TextSize(C, W.Text, TW, TH);
    W.WinHeight = (12.0000000 + byte(MiscBevelT[2].H)) + byte(MiscBevelB[2].H);
    switch(W.Align)
    {
        // End:0xEE
        case 0:
            W.EditAreaDrawX = W.WinWidth - W.EditBoxWidth;
            W.TextX = 0.0000000;
            // End:0x194
            break;
        // End:0x12E
        case 1:
            W.EditAreaDrawX = 0.0000000;
            W.TextX = W.WinWidth - TW;
            // End:0x194
            break;
        // End:0x191
        case 2:
            W.EditAreaDrawX = (W.WinWidth - W.EditBoxWidth) / byte(2);
            W.TextX = (W.WinWidth - TW) / byte(2);
            // End:0x194
            break;
        // End:0xFFFF
        default:
            break;
    }
    W.EditAreaDrawY = (W.WinHeight - byte(2)) / byte(2);
    W.TextY = (W.WinHeight - TH) / byte(2);
    W.EditBox.WinLeft = W.EditAreaDrawX + byte(MiscBevelL[2].W);
    W.EditBox.WinTop = byte(MiscBevelT[2].H);
    W.Button.WinWidth = byte(ComboBtnUp.W);
    // End:0x534
    if(W.bButtons)
    {
        W.EditBox.WinWidth = ((((W.EditBoxWidth - byte(MiscBevelL[2].W)) - byte(MiscBevelR[2].W)) - byte(ComboBtnUp.W)) - byte(SBLeftUp.W)) - byte(SBRightUp.W);
        W.EditBox.WinHeight = (W.WinHeight - byte(MiscBevelT[2].H)) - byte(MiscBevelB[2].H);
        W.Button.WinLeft = (((W.WinWidth - byte(ComboBtnUp.W)) - byte(MiscBevelR[2].W)) - byte(SBLeftUp.W)) - byte(SBRightUp.W);
        W.Button.WinTop = W.EditBox.WinTop;
        W.LeftButton.WinLeft = ((W.WinWidth - byte(MiscBevelR[2].W)) - byte(SBLeftUp.W)) - byte(SBRightUp.W);
        W.LeftButton.WinTop = W.EditBox.WinTop;
        W.RightButton.WinLeft = (W.WinWidth - byte(MiscBevelR[2].W)) - byte(SBRightUp.W);
        W.RightButton.WinTop = W.EditBox.WinTop;
        W.LeftButton.WinWidth = byte(SBLeftUp.W);
        W.LeftButton.WinHeight = byte(SBLeftUp.H);
        W.RightButton.WinWidth = byte(SBRightUp.W);
        W.RightButton.WinHeight = byte(SBRightUp.H);        
    }
    else
    {
        W.EditBox.WinWidth = ((W.EditBoxWidth - byte(MiscBevelL[2].W)) - byte(MiscBevelR[2].W)) - byte(ComboBtnUp.W);
        W.EditBox.WinHeight = (W.WinHeight - byte(MiscBevelT[2].H)) - byte(MiscBevelB[2].H);
        W.Button.WinLeft = (W.WinWidth - byte(ComboBtnUp.W)) - byte(MiscBevelR[2].W);
        W.Button.WinTop = W.EditBox.WinTop;
    }
    W.Button.WinHeight = W.EditBox.WinHeight;
    return;
}

function Combo_Draw(UWindowComboControl W, Canvas C)
{
    W.DrawMiscBevel(C, W.EditAreaDrawX, 0.0000000, W.EditBoxWidth, W.WinHeight, Misc, 2);
    // End:0xFF
    if(W.Text != "")
    {
        C.DrawColor = W.TextColor;
        W.ClipText(C, W.TextX, W.TextY, W.Text);
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
    }
    return;
}

function ComboList_DrawBackground(UWindowComboList W, Canvas C)
{
    W.DrawClippedTexture(C, 0.0000000, 0.0000000, Texture'UWindow.Icons.MenuTL');
    W.DrawStretchedTexture(C, 4.0000000, 0.0000000, W.WinWidth - byte(8), 4.0000000, Texture'UWindow.Icons.MenuT');
    W.DrawClippedTexture(C, W.WinWidth - byte(4), 0.0000000, Texture'UWindow.Icons.MenuTR');
    W.DrawClippedTexture(C, 0.0000000, W.WinHeight - byte(4), Texture'UWindow.Icons.MenuBL');
    W.DrawStretchedTexture(C, 4.0000000, W.WinHeight - byte(4), W.WinWidth - byte(8), 4.0000000, Texture'UWindow.Icons.MenuB');
    W.DrawClippedTexture(C, W.WinWidth - byte(4), W.WinHeight - byte(4), Texture'UWindow.Icons.MenuBR');
    W.DrawStretchedTexture(C, 0.0000000, 4.0000000, 4.0000000, W.WinHeight - byte(8), Texture'UWindow.Icons.MenuL');
    W.DrawStretchedTexture(C, W.WinWidth - byte(4), 4.0000000, 4.0000000, W.WinHeight - byte(8), Texture'UWindow.Icons.MenuR');
    W.DrawStretchedTexture(C, 4.0000000, 4.0000000, W.WinWidth - byte(8), W.WinHeight - byte(8), Texture'UWindow.Icons.MenuArea');
    return;
}

function ComboList_DrawItem(UWindowComboList Combo, Canvas C, float X, float Y, float W, float H, string Text, bool bSelected)
{
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    // End:0xC0
    if(bSelected)
    {
        Combo.DrawStretchedTexture(C, X, Y, W, H, Texture'UWindow.Icons.MenuHighlight');
        C.DrawColor.R = 0;
        C.DrawColor.G = 0;
        C.DrawColor.B = 0;        
    }
    else
    {
        C.DrawColor.R = 0;
        C.DrawColor.G = 0;
        C.DrawColor.B = 0;
    }
    Combo.ClipText(C, (X + byte(Combo.TextBorder)) + byte(2), Y + byte(3), Text);
    return;
}

function Checkbox_SetupSizes(UWindowCheckbox W, Canvas C)
{
    local float TW, TH;

    W.TextSize(C, W.Text, TW, TH);
    W.WinHeight = byte(Max(bool(TH + byte(1)), 16));
    switch(W.Align)
    {
        // End:0x98
        case 0:
            W.ImageX = W.WinWidth - byte(16);
            W.TextX = 0.0000000;
            // End:0x133
            break;
        // End:0xD8
        case 1:
            W.ImageX = 0.0000000;
            W.TextX = W.WinWidth - TW;
            // End:0x133
            break;
        // End:0x130
        case 2:
            W.ImageX = (W.WinWidth - byte(16)) / byte(2);
            W.TextX = (W.WinWidth - TW) / byte(2);
            // End:0x133
            break;
        // End:0xFFFF
        default:
            break;
    }
    W.ImageY = (W.WinHeight - byte(16)) / byte(2);
    W.TextY = (W.WinHeight - TH) / byte(2);
    // End:0x1E8
    if(W.bChecked)
    {
        W.UpTexture = Texture'UWindow.Icons.ChkChecked';
        W.DownTexture = Texture'UWindow.Icons.ChkChecked';
        W.OverTexture = Texture'UWindow.Icons.ChkChecked';
        W.DisabledTexture = Texture'UWindow.Icons.ChkCheckedDisabled';        
    }
    else
    {
        W.UpTexture = Texture'UWindow.Icons.ChkUnchecked';
        W.DownTexture = Texture'UWindow.Icons.ChkUnchecked';
        W.OverTexture = Texture'UWindow.Icons.ChkUnchecked';
        W.DisabledTexture = Texture'UWindow.Icons.ChkUncheckedDisabled';
    }
    return;
}

function Combo_GetButtonBitmaps(UWindowComboButton W)
{
    local Texture t;

    t = W.GetLookAndFeelTexture();
    W.bUseRegion = true;
    W.UpTexture = t;
    W.DownTexture = t;
    W.OverTexture = t;
    W.DisabledTexture = t;
    W.UpRegion = ComboBtnUp;
    W.DownRegion = ComboBtnDown;
    W.OverRegion = ComboBtnUp;
    W.DisabledRegion = ComboBtnDisabled;
    return;
}

function Editbox_SetupSizes(UWindowEditControl W, Canvas C)
{
    local float TW, TH;
    local int B;

    B = EditBoxBevel;
    C.Font = W.Root.Fonts[W.Font];
    W.TextSize(C, W.Text, TW, TH);
    W.WinHeight = (12.0000000 + byte(MiscBevelT[B].H)) + byte(MiscBevelB[B].H);
    switch(W.Align)
    {
        // End:0xFF
        case 0:
            W.EditAreaDrawX = W.WinWidth - W.EditBoxWidth;
            W.TextX = 0.0000000;
            // End:0x1A5
            break;
        // End:0x13F
        case 1:
            W.EditAreaDrawX = 0.0000000;
            W.TextX = W.WinWidth - TW;
            // End:0x1A5
            break;
        // End:0x1A2
        case 2:
            W.EditAreaDrawX = (W.WinWidth - W.EditBoxWidth) / byte(2);
            W.TextX = (W.WinWidth - TW) / byte(2);
            // End:0x1A5
            break;
        // End:0xFFFF
        default:
            break;
    }
    W.EditAreaDrawY = (W.WinHeight - byte(2)) / byte(2);
    W.TextY = (W.WinHeight - TH) / byte(2);
    W.EditBox.WinLeft = W.EditAreaDrawX + byte(MiscBevelL[B].W);
    W.EditBox.WinTop = byte(MiscBevelT[B].H);
    W.EditBox.WinWidth = (W.EditBoxWidth - byte(MiscBevelL[B].W)) - byte(MiscBevelR[B].W);
    W.EditBox.WinHeight = (W.WinHeight - byte(MiscBevelT[B].H)) - byte(MiscBevelB[B].H);
    return;
}

function Editbox_Draw(UWindowEditControl W, Canvas C)
{
    W.DrawMiscBevel(C, W.EditAreaDrawX, 0.0000000, W.EditBoxWidth, W.WinHeight, Misc, EditBoxBevel);
    // End:0x102
    if(W.Text != "")
    {
        C.DrawColor = W.TextColor;
        W.ClipText(C, W.TextX, W.TextY, W.Text);
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
    }
    return;
}

function Tab_DrawTab(UWindowTabControlTabArea Tab, Canvas C, bool bActiveTab, bool bLeftmostTab, float X, float Y, float W, float H, string Text, bool bShowText)
{
    local Region R;
    local Texture t;
    local float TW, TH;

    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    t = Tab.GetLookAndFeelTexture();
    // End:0x2C6
    if(bActiveTab)
    {
        R = TabSelectedL;
        Tab.DrawStretchedTextureSegment(C, X, Y, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
        R = TabSelectedM;
        Tab.DrawStretchedTextureSegment(C, X + byte(TabSelectedL.W), Y, (W - byte(TabSelectedL.W)) - byte(TabSelectedR.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
        R = TabSelectedR;
        Tab.DrawStretchedTextureSegment(C, (X + W) - byte(R.W), Y, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
        C.Font = Tab.Root.Fonts[Tab.1];
        C.DrawColor.R = 0;
        C.DrawColor.G = 0;
        C.DrawColor.B = 0;
        // End:0x2C3
        if(bShowText)
        {
            Tab.TextSize(C, Text, TW, TH);
            Tab.ClipText(C, X + ((W - TW) / byte(2)), Y + byte(3), Text, true);
        }        
    }
    else
    {
        R = TabUnselectedL;
        Tab.DrawStretchedTextureSegment(C, X, Y, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
        R = TabUnselectedM;
        Tab.DrawStretchedTextureSegment(C, X + byte(TabUnselectedL.W), Y, (W - byte(TabUnselectedL.W)) - byte(TabUnselectedR.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
        R = TabUnselectedR;
        Tab.DrawStretchedTextureSegment(C, (X + W) - byte(R.W), Y, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
        C.Font = Tab.Root.Fonts[Tab.0];
        C.DrawColor.R = 0;
        C.DrawColor.G = 0;
        C.DrawColor.B = 0;
        // End:0x526
        if(bShowText)
        {
            Tab.TextSize(C, Text, TW, TH);
            Tab.ClipText(C, X + ((W - TW) / byte(2)), Y + byte(4), Text, true);
        }
    }
    return;
}

function SB_SetupUpButton(UWindowSBUpButton W)
{
    local Texture t;

    t = W.GetLookAndFeelTexture();
    W.bUseRegion = true;
    W.UpTexture = t;
    W.DownTexture = t;
    W.OverTexture = t;
    W.DisabledTexture = t;
    W.UpRegion = SBUpUp;
    W.DownRegion = SBUpDown;
    W.OverRegion = SBUpUp;
    W.DisabledRegion = SBUpDisabled;
    return;
}

function SB_SetupDownButton(UWindowSBDownButton W)
{
    local Texture t;

    t = W.GetLookAndFeelTexture();
    W.bUseRegion = true;
    W.UpTexture = t;
    W.DownTexture = t;
    W.OverTexture = t;
    W.DisabledTexture = t;
    W.UpRegion = SBDownUp;
    W.DownRegion = SBDownDown;
    W.OverRegion = SBDownUp;
    W.DisabledRegion = SBDownDisabled;
    return;
}

function SB_SetupLeftButton(UWindowSBLeftButton W)
{
    local Texture t;

    t = W.GetLookAndFeelTexture();
    W.bUseRegion = true;
    W.UpTexture = t;
    W.DownTexture = t;
    W.OverTexture = t;
    W.DisabledTexture = t;
    W.UpRegion = SBLeftUp;
    W.DownRegion = SBLeftDown;
    W.OverRegion = SBLeftUp;
    W.DisabledRegion = SBLeftDisabled;
    return;
}

function SB_SetupRightButton(UWindowSBRightButton W)
{
    local Texture t;

    t = W.GetLookAndFeelTexture();
    W.bUseRegion = true;
    W.UpTexture = t;
    W.DownTexture = t;
    W.OverTexture = t;
    W.DisabledTexture = t;
    W.UpRegion = SBRightUp;
    W.DownRegion = SBRightDown;
    W.OverRegion = SBRightUp;
    W.DisabledRegion = SBRightDisabled;
    return;
}

function SB_VDraw(UWindowVScrollBar W, Canvas C)
{
    local Region R;
    local Texture t;

    t = W.GetLookAndFeelTexture();
    R = SBBackground;
    W.DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, W.WinWidth, W.WinHeight, byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    // End:0xDE
    if(!W.bDisabled)
    {
        W.DrawUpBevel(C, 0.0000000, W.ThumbStart, Size_ScrollbarWidth, W.ThumbHeight, t);
    }
    return;
}

function SB_HDraw(UWindowHScrollBar W, Canvas C)
{
    local Region R;
    local Texture t;

    t = W.GetLookAndFeelTexture();
    R = SBBackground;
    W.DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, W.WinWidth, W.WinHeight, byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    // End:0xDE
    if(!W.bDisabled)
    {
        W.DrawUpBevel(C, W.ThumbStart, 0.0000000, W.ThumbWidth, Size_ScrollbarWidth, t);
    }
    return;
}

function Tab_SetupLeftButton(UWindowTabControlLeftButton W)
{
    local Texture t;

    t = W.GetLookAndFeelTexture();
    W.WinWidth = Size_ScrollbarButtonHeight;
    W.WinHeight = Size_ScrollbarWidth;
    W.WinTop = Size_TabAreaHeight - W.WinHeight;
    W.WinLeft = W.ParentWindow.WinWidth - (byte(2) * W.WinWidth);
    W.bUseRegion = true;
    W.UpTexture = t;
    W.DownTexture = t;
    W.OverTexture = t;
    W.DisabledTexture = t;
    W.UpRegion = SBLeftUp;
    W.DownRegion = SBLeftDown;
    W.OverRegion = SBLeftUp;
    W.DisabledRegion = SBLeftDisabled;
    return;
}

function Tab_SetupRightButton(UWindowTabControlRightButton W)
{
    local Texture t;

    t = W.GetLookAndFeelTexture();
    W.WinWidth = Size_ScrollbarButtonHeight;
    W.WinHeight = Size_ScrollbarWidth;
    W.WinTop = Size_TabAreaHeight - W.WinHeight;
    W.WinLeft = W.ParentWindow.WinWidth - W.WinWidth;
    W.bUseRegion = true;
    W.UpTexture = t;
    W.DownTexture = t;
    W.OverTexture = t;
    W.DisabledTexture = t;
    W.UpRegion = SBRightUp;
    W.DownRegion = SBRightDown;
    W.OverRegion = SBRightUp;
    W.DisabledRegion = SBRightDisabled;
    return;
}

function Tab_SetTabPageSize(UWindowPageControl W, UWindowPageWindow p)
{
    p.WinLeft = 2.0000000;
    p.WinTop = (W.TabArea.WinHeight - byte(TabSelectedM.H - TabUnselectedM.H)) + byte(3);
    p.SetSize(W.WinWidth - byte(4), (W.WinHeight - (W.TabArea.WinHeight - byte(TabSelectedM.H - TabUnselectedM.H))) - byte(6));
    return;
}

function Tab_DrawTabPageArea(UWindowPageControl W, Canvas C, UWindowPageWindow p)
{
    W.DrawUpBevel(C, 0.0000000, Size_TabAreaHeight, W.WinWidth, W.WinHeight - Size_TabAreaHeight, W.GetLookAndFeelTexture());
    return;
}

function Tab_GetTabSize(UWindowTabControlTabArea Tab, Canvas C, string Text, out float W, out float H)
{
    local float TW, TH;

    C.Font = Tab.Root.Fonts[Tab.0];
    Tab.TextSize(C, Text, TW, TH);
    W = TW + Size_TabSpacing;
    H = TH;
    return;
}

function Menu_DrawMenuBar(UWindowMenuBar W, Canvas C)
{
    W.DrawStretchedTexture(C, 16.0000000, 0.0000000, W.WinWidth - byte(32), 16.0000000, Texture'UWindow.Icons.MenuBar');
    return;
}

function Menu_DrawMenuBarItem(UWindowMenuBar B, UWindowMenuBarItem I, float X, float Y, float W, float H, Canvas C)
{
    // End:0x9F
    if(B.Selected == I)
    {
        B.DrawClippedTexture(C, X, 1.0000000, Texture'UWindow.Icons.MenuHighlightL');
        B.DrawClippedTexture(C, (X + W) - byte(1), 1.0000000, Texture'UWindow.Icons.MenuHighlightR');
        B.DrawStretchedTexture(C, X + byte(1), 1.0000000, W - byte(2), 16.0000000, Texture'UWindow.Icons.MenuHighlightM');
    }
    C.Font = B.Root.Fonts[0];
    C.DrawColor.R = 0;
    C.DrawColor.G = 0;
    C.DrawColor.B = 0;
    B.ClipText(C, X + byte(B.Spacing / 2), 2.0000000, I.Caption, true);
    return;
}

function Menu_DrawPulldownMenuBackground(UWindowPulldownMenu W, Canvas C)
{
    W.DrawClippedTexture(C, 0.0000000, 0.0000000, Texture'UWindow.Icons.MenuTL');
    W.DrawStretchedTexture(C, 2.0000000, 0.0000000, W.WinWidth - byte(4), 2.0000000, Texture'UWindow.Icons.MenuT');
    W.DrawClippedTexture(C, W.WinWidth - byte(2), 0.0000000, Texture'UWindow.Icons.MenuTR');
    W.DrawClippedTexture(C, 0.0000000, W.WinHeight - byte(2), Texture'UWindow.Icons.MenuBL');
    W.DrawStretchedTexture(C, 2.0000000, W.WinHeight - byte(2), W.WinWidth - byte(4), 2.0000000, Texture'UWindow.Icons.MenuB');
    W.DrawClippedTexture(C, W.WinWidth - byte(2), W.WinHeight - byte(2), Texture'UWindow.Icons.MenuBR');
    W.DrawStretchedTexture(C, 0.0000000, 2.0000000, 2.0000000, W.WinHeight - byte(4), Texture'UWindow.Icons.MenuL');
    W.DrawStretchedTexture(C, W.WinWidth - byte(2), 2.0000000, 2.0000000, W.WinHeight - byte(4), Texture'UWindow.Icons.MenuR');
    W.DrawStretchedTexture(C, 2.0000000, 2.0000000, W.WinWidth - byte(4), W.WinHeight - byte(4), Texture'UWindow.Icons.MenuArea');
    return;
}

function Menu_DrawPulldownMenuItem(UWindowPulldownMenu M, UWindowPulldownMenuItem Item, Canvas C, float X, float Y, float W, float H, bool bSelected)
{
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    Item.ItemTop = Y + M.WinTop;
    // End:0xF8
    if(Item.Caption == "-")
    {
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
        M.DrawStretchedTexture(C, X, Y + byte(5), W, 2.0000000, Texture'UWindow.Icons.MenuDivider');
        return;
    }
    C.Font = M.Root.Fonts[0];
    // End:0x156
    if(bSelected)
    {
        M.DrawStretchedTexture(C, X, Y, W, H, Texture'UWindow.Icons.MenuHighlight');
    }
    // End:0x1AD
    if(Item.bDisabled)
    {
        C.DrawColor.R = 96;
        C.DrawColor.G = 96;
        C.DrawColor.B = 96;        
    }
    else
    {
        C.DrawColor.R = 0;
        C.DrawColor.G = 0;
        C.DrawColor.B = 0;
    }
    // End:0x22D
    if(Item.bChecked)
    {
        M.DrawClippedTexture(C, X + byte(1), Y + byte(3), Texture'UWindow.Icons.MenuTick');
    }
    // End:0x275
    if(Item.SubMenu != none)
    {
        M.DrawClippedTexture(C, (X + W) - byte(9), Y + byte(3), Texture'UWindow.Icons.MenuSubArrow');
    }
    M.ClipText(C, (X + byte(M.TextBorder)) + byte(2), Y + byte(3), Item.Caption, true);
    return;
}

defaultproperties
{
    SBUpUp=(Zone=ObjectProperty'UWindow.WindowConsole.Root',iLeaf=268435456,ZoneNumber=0)
    SBUpDown=(Zone=Class'UWindow.UWindowSmallButton',iLeaf=268435456,ZoneNumber=0)
    SBUpDisabled=(Zone=StructProperty'UWindow.UWindowHTMLTextArea.AddText.CurrentStyle',iLeaf=268435456,ZoneNumber=0)
    SBDownUp=(Zone=ObjectProperty'UWindow.WindowConsole.Root',iLeaf=436207616,ZoneNumber=0)
    SBDownDown=(Zone=Class'UWindow.UWindowSmallButton',iLeaf=436207616,ZoneNumber=0)
    SBDownDisabled=(Zone=StructProperty'UWindow.UWindowHTMLTextArea.AddText.CurrentStyle',iLeaf=436207616,ZoneNumber=0)
    SBLeftUp=(Zone=ObjectProperty'UWindow.WindowConsole.Root',iLeaf=805306368,ZoneNumber=0)
    SBLeftDown=(Zone=IntProperty'UWindow.UWindowBase.Region.X',iLeaf=805306368,ZoneNumber=0)
    SBLeftDisabled=(Zone=Class'UWindow.UWindowComboList',iLeaf=805306368,ZoneNumber=0)
    SBRightUp=(Zone=ObjectProperty'UWindow.WindowConsole.Root',iLeaf=603979776,ZoneNumber=0)
    SBRightDown=(Zone=IntProperty'UWindow.UWindowBase.Region.X',iLeaf=603979776,ZoneNumber=0)
    SBRightDisabled=(Zone=Class'UWindow.UWindowComboList',iLeaf=603979776,ZoneNumber=0)
    SBBackground=(Zone=FloatProperty'UWindow.UWindowWindow.WinHeight',iLeaf=1325400064,ZoneNumber=0)
    FrameSBL=(Zone=none,iLeaf=1879048192,ZoneNumber=0)
    FrameSB=(Zone=Class'UWindow.UWindowSmallButton',iLeaf=1879048192,ZoneNumber=0)
    FrameSBR=(Zone=BoolProperty'UWindow.UWindowWindow.bMouseDown',iLeaf=7340032,ZoneNumber=0)
    CloseBoxUp=(Zone=FloatProperty'UWindow.UWindowWindow.WinHeight',iLeaf=536870912,ZoneNumber=0)
    CloseBoxDown=(Zone=FloatProperty'UWindow.UWindowWindow.WinHeight',iLeaf=721420288,ZoneNumber=0)
    CloseBoxOffsetX=3
    CloseBoxOffsetY=5
    Active=Texture'UWindow.Icons.ActiveFrame'
    Inactive=Texture'UWindow.Icons.InactiveFrame'
    ActiveS=Texture'UWindow.Icons.ActiveFrameS'
    InactiveS=Texture'UWindow.Icons.InactiveFrameS'
    Misc=Texture'UWindow.Icons.Misc'
    FrameTL=(Zone=none,iLeaf=0,ZoneNumber=0)
    FrameT=(Zone=Class'UWindow.UWindowSmallButton',iLeaf=0,ZoneNumber=0)
    FrameTR=(Zone=FloatProperty'UWindow.UWindowVScrollBar.Pos',iLeaf=0,ZoneNumber=0)
    FrameL=(Zone=none,iLeaf=536870912,ZoneNumber=0)
    FrameR=(Zone=FloatProperty'UWindow.UWindowVScrollBar.Pos',iLeaf=2097152,ZoneNumber=0)
    FrameBL=(Zone=none,iLeaf=2097152000,ZoneNumber=0)
    FrameB=(Zone=Class'UWindow.UWindowSmallButton',iLeaf=2097152000,ZoneNumber=0)
    FrameBR=(Zone=FloatProperty'UWindow.UWindowVScrollBar.Pos',iLeaf=8192000,ZoneNumber=0)
    FrameActiveTitleColor=(R=255,G=255,B=255,A=0)
    FrameInactiveTitleColor=(R=255,G=255,B=255,A=0)
    FrameTitleX=6
    FrameTitleY=4
    BevelUpTL=(Zone=FloatProperty'UWindow.UWindowWindow.WinHeight',iLeaf=268435456,ZoneNumber=0)
    BevelUpT=(Zone=IntProperty'UWindow.UWindowBase.Region.H',iLeaf=268435456,ZoneNumber=0)
    BevelUpTR=(Zone=Class'UWindow.UWindowMenuBarItem',iLeaf=268435456,ZoneNumber=0)
    BevelUpL=(Zone=FloatProperty'UWindow.UWindowWindow.WinHeight',iLeaf=335544320,ZoneNumber=0)
    BevelUpR=(Zone=Class'UWindow.UWindowMenuBarItem',iLeaf=335544320,ZoneNumber=0)
    BevelUpBL=(Zone=FloatProperty'UWindow.UWindowWindow.WinHeight',iLeaf=503316480,ZoneNumber=0)
    BevelUpB=(Zone=IntProperty'UWindow.UWindowBase.Region.H',iLeaf=503316480,ZoneNumber=0)
    BevelUpBR=(Zone=Class'UWindow.UWindowMenuBarItem',iLeaf=503316480,ZoneNumber=0)
    BevelUpArea=(Zone=ObjectProperty'UWindow.UWindowList.Next',iLeaf=335544320,ZoneNumber=0)
    MiscBevelTL(0)=(Zone=none,iLeaf=285212672,ZoneNumber=0)
    MiscBevelTL(1)=(Zone=none,iLeaf=0,ZoneNumber=0)
    MiscBevelTL(2)=(Zone=none,iLeaf=553648128,ZoneNumber=0)
    MiscBevelT(0)=(Zone=FloatProperty'UWindow.UWindowWindow.WinWidth',iLeaf=285212672,ZoneNumber=0)
    MiscBevelT(1)=(Zone=FloatProperty'UWindow.UWindowWindow.WinWidth',iLeaf=0,ZoneNumber=0)
    MiscBevelT(2)=(Zone=Class'UWindow.UWindowList',iLeaf=553648128,ZoneNumber=0)
    MiscBevelTR(0)=(Zone=Function'UWindow.UWindowWindow.LMouseDown',iLeaf=1114112,ZoneNumber=0)
    MiscBevelTR(1)=(Zone=Function'UWindow.UWindowWindow.LMouseDown',iLeaf=0,ZoneNumber=0)
    MiscBevelTR(2)=(Zone=ObjectProperty'UWindow.UWindowWindow.Root',iLeaf=553648128,ZoneNumber=0)
    MiscBevelL(0)=(Zone=none,iLeaf=335544320,ZoneNumber=0)
    MiscBevelL(1)=(Zone=none,iLeaf=50331648,ZoneNumber=0)
    MiscBevelL(2)=(Zone=none,iLeaf=603979776,ZoneNumber=0)
    MiscBevelR(0)=(Zone=Function'UWindow.UWindowWindow.LMouseDown',iLeaf=1310720,ZoneNumber=0)
    MiscBevelR(1)=(Zone=Function'UWindow.UWindowWindow.LMouseDown',iLeaf=196608,ZoneNumber=0)
    MiscBevelR(2)=(Zone=ObjectProperty'UWindow.UWindowWindow.Root',iLeaf=603979776,ZoneNumber=0)
    MiscBevelBL(0)=(Zone=none,iLeaf=503316480,ZoneNumber=0)
    MiscBevelBL(1)=(Zone=none,iLeaf=234881024,ZoneNumber=0)
    MiscBevelBL(2)=(Zone=none,iLeaf=738197504,ZoneNumber=0)
    MiscBevelB(0)=(Zone=FloatProperty'UWindow.UWindowWindow.WinWidth',iLeaf=503316480,ZoneNumber=0)
    MiscBevelB(1)=(Zone=FloatProperty'UWindow.UWindowWindow.WinWidth',iLeaf=234881024,ZoneNumber=0)
    MiscBevelB(2)=(Zone=Class'UWindow.UWindowList',iLeaf=738197504,ZoneNumber=0)
    MiscBevelBR(0)=(Zone=Function'UWindow.UWindowWindow.LMouseDown',iLeaf=1966080,ZoneNumber=0)
    MiscBevelBR(1)=(Zone=Function'UWindow.UWindowWindow.LMouseDown',iLeaf=917504,ZoneNumber=0)
    MiscBevelBR(2)=(Zone=ObjectProperty'UWindow.UWindowWindow.Root',iLeaf=738197504,ZoneNumber=0)
    MiscBevelArea(0)=(Zone=FloatProperty'UWindow.UWindowWindow.WinWidth',iLeaf=335544320,ZoneNumber=0)
    MiscBevelArea(1)=(Zone=FloatProperty'UWindow.UWindowWindow.WinWidth',iLeaf=50331648,ZoneNumber=0)
    MiscBevelArea(2)=(Zone=Class'UWindow.UWindowList',iLeaf=587202560,ZoneNumber=0)
    ComboBtnUp=(Zone=ObjectProperty'UWindow.WindowConsole.Root',iLeaf=1006632960,ZoneNumber=0)
    ComboBtnDown=(Zone=Class'UWindow.UWindowSmallButton',iLeaf=1006632960,ZoneNumber=0)
    ComboBtnDisabled=(Zone=StructProperty'UWindow.UWindowHTMLTextArea.AddText.CurrentStyle',iLeaf=1006632960,ZoneNumber=0)
    ColumnHeadingHeight=16
    HLine=(Zone=Class'UWindow.UWindowLookAndFeel',iLeaf=1308622848,ZoneNumber=0)
    EditBoxBevel=2
    TabSelectedL=(Zone=FloatProperty'UWindow.UWindowWindow.WinHeight',iLeaf=1342177280,ZoneNumber=0)
    TabSelectedM=(Zone=Class'UWindow.UWindowRootWindow',iLeaf=1342177280,ZoneNumber=0)
    TabSelectedR=(Zone=Function'UWindow.UWindowWindow.LMouseDown',iLeaf=1342177280,ZoneNumber=0)
    TabUnselectedL=(Zone=Class'UWindow.UWindowGrid',iLeaf=1342177280,ZoneNumber=0)
    TabUnselectedM=(Zone=ObjectProperty'UWindow.UWindowWin95LookAndFeel.FW_DrawWindowFrame.W',iLeaf=1342177280,ZoneNumber=0)
    TabUnselectedR=(Zone=FloatProperty'UWindow.UWindowLookAndFeel.Size_ScrollbarWidth',iLeaf=5242880,ZoneNumber=0)
    TabBackground=(Zone=FloatProperty'UWindow.UWindowWindow.WinHeight',iLeaf=1325400064,ZoneNumber=0)
    Size_ScrollbarWidth=12.0000000
    Size_ScrollbarButtonHeight=10.0000000
    Size_MinScrollbarHeight=6.0000000
    Size_TabAreaHeight=15.0000000
    Size_TabAreaOverhangHeight=2.0000000
    Size_TabSpacing=20.0000000
    Size_TabXOffset=1.0000000
    Pulldown_ItemHeight=15.0000000
    Pulldown_VBorder=3.0000000
    Pulldown_HBorder=3.0000000
    Pulldown_TextBorder=9.0000000
}