class UWindowPulldownMenu extends UWindowListControl;

var UWindowPulldownMenuItem Selected;
var UWindowList Owner;
var int ItemHeight;
var int VBorder;
var int HBorder;
var int TextBorder;

function UWindowPulldownMenuItem AddMenuItem(string C, Texture G)
{
    local UWindowPulldownMenuItem I;

    I = UWindowPulldownMenuItem(Items.Append(Class'UWindow.UWindowPulldownMenuItem'));
    I.Owner = self;
    I.SetCaption(C);
    I.Graphic = G;
    return I;
    return;
}

function Created()
{
    ListClass = Class'UWindow.UWindowPulldownMenuItem';
    SetAcceptsFocus();
    super.Created();
    ItemHeight = bool(LookAndFeel.Pulldown_ItemHeight);
    VBorder = bool(LookAndFeel.Pulldown_VBorder);
    HBorder = bool(LookAndFeel.Pulldown_HBorder);
    TextBorder = bool(LookAndFeel.Pulldown_TextBorder);
    return;
}

function Clear()
{
    Items.Clear();
    Selected = none;
    return;
}

function DeSelect()
{
    // End:0x21
    if(Selected != none)
    {
        Selected.DeSelect();
        Selected = none;
    }
    return;
}

function Select(UWindowPulldownMenuItem I)
{
    return;
}

function PerformSelect(UWindowPulldownMenuItem NewSelected)
{
    // End:0x2B
    if((Selected != none) && NewSelected != Selected)
    {
        Selected.DeSelect();
    }
    // End:0x40
    if(NewSelected == none)
    {
        Selected = none;        
    }
    else
    {
        // End:0x8F
        if(((Selected != NewSelected) && NewSelected.Caption != "-") && !NewSelected.bDisabled)
        {
            LookAndFeel.PlayMenuSound(self, 2);
        }
        Selected = NewSelected;
        // End:0xBF
        if(Selected != none)
        {
            Selected.Select();
            Select(Selected);
        }
    }
    return;
}

function SetSelected(float X, float Y)
{
    local UWindowPulldownMenuItem NewSelected;

    NewSelected = UWindowPulldownMenuItem(Items.FindEntry(bool(Y - byte(VBorder)) / ItemHeight));
    PerformSelect(NewSelected);
    return;
}

function ShowWindow()
{
    local UWindowPulldownMenuItem I;

    super(UWindowWindow).ShowWindow();
    PerformSelect(none);
    FocusWindow();
    return;
}

function MouseMove(float X, float Y)
{
    super(UWindowDialogControl).MouseMove(X, Y);
    SetSelected(X, Y);
    FocusWindow();
    return;
}

function LMouseUp(float X, float Y)
{
    // End:0x4F
    if(((Selected != none) && Selected.Caption != "-") && !Selected.bDisabled)
    {
        BeforeExecuteItem(Selected);
        ExecuteItem(Selected);
    }
    super(UWindowWindow).LMouseUp(X, Y);
    return;
}

function LMouseDown(float X, float Y)
{
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H, MaxWidth;
    local int Count;
    local UWindowPulldownMenuItem I;

    MaxWidth = 100.0000000;
    Count = 0;
    C.Font = Root.Fonts[0];
    C.SetPos(0.0000000, 0.0000000);
    I = UWindowPulldownMenuItem(Items.Next);
    J0x63:

    // End:0xD4 [Loop If]
    if(I != none)
    {
        Count++;
        TextSize(C, RemoveAmpersand(I.Caption), W, H);
        // End:0xB8
        if(W > MaxWidth)
        {
            MaxWidth = W;
        }
        I = UWindowPulldownMenuItem(I.Next);
        // [Loop Continue]
        goto J0x63;
    }
    WinWidth = MaxWidth + byte((HBorder + TextBorder) * 2);
    WinHeight = byte(ItemHeight * Count) + byte(VBorder * 2);
    // End:0x176
    if(((UWindowMenuBarItem(Owner) != none) && UWindowMenuBarItem(Owner).bHelp) || (WinLeft + WinWidth) > ParentWindow.WinWidth)
    {
        WinLeft = ParentWindow.WinWidth - WinWidth;
    }
    // End:0x1F3
    if(UWindowPulldownMenuItem(Owner) != none)
    {
        I = UWindowPulldownMenuItem(Owner);
        // End:0x1F3
        if((WinWidth + WinLeft) > ParentWindow.WinWidth)
        {
            WinLeft = (I.Owner.WinLeft + byte(I.Owner.HBorder)) - WinWidth;
        }
    }
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local int Count;
    local UWindowPulldownMenuItem I;

    DrawMenuBackground(C);
    Count = 0;
    I = UWindowPulldownMenuItem(Items.Next);
    J0x2B:

    // End:0x9A [Loop If]
    if(I != none)
    {
        DrawItem(C, I, byte(HBorder), byte(VBorder + (ItemHeight * Count)), WinWidth - byte(2 * HBorder), byte(ItemHeight));
        Count++;
        I = UWindowPulldownMenuItem(I.Next);
        // [Loop Continue]
        goto J0x2B;
    }
    return;
}

function DrawMenuBackground(Canvas C)
{
    LookAndFeel.Menu_DrawPulldownMenuBackground(self, C);
    return;
}

function DrawItem(Canvas C, UWindowList Item, float X, float Y, float W, float H)
{
    LookAndFeel.Menu_DrawPulldownMenuItem(self, UWindowPulldownMenuItem(Item), C, X, Y, W, H, Selected == Item);
    return;
}

function BeforeExecuteItem(UWindowPulldownMenuItem I)
{
    LookAndFeel.PlayMenuSound(self, 3);
    return;
}

function ExecuteItem(UWindowPulldownMenuItem I)
{
    CloseUp();
    return;
}

function CloseUp(optional bool bByOwner)
{
    local UWindowPulldownMenuItem I;

    // End:0x53
    if(!bByOwner)
    {
        // End:0x2F
        if(UWindowPulldownMenuItem(Owner) != none)
        {
            UWindowPulldownMenuItem(Owner).CloseUp();
        }
        // End:0x53
        if(UWindowMenuBarItem(Owner) != none)
        {
            UWindowMenuBarItem(Owner).CloseUp();
        }
    }
    I = UWindowPulldownMenuItem(Items.Next);
    J0x6C:

    // End:0xC0 [Loop If]
    if(I != none)
    {
        // End:0xA4
        if(I.SubMenu != none)
        {
            I.SubMenu.CloseUp(true);
        }
        I = UWindowPulldownMenuItem(I.Next);
        // [Loop Continue]
        goto J0x6C;
    }
    return;
}

function UWindowMenuBar GetMenuBar()
{
    // End:0x25
    if(UWindowPulldownMenuItem(Owner) != none)
    {
        return UWindowPulldownMenuItem(Owner).GetMenuBar();
    }
    // End:0x4A
    if(UWindowMenuBarItem(Owner) != none)
    {
        return UWindowMenuBarItem(Owner).GetMenuBar();
    }
    return;
}

function FocusOtherWindow(UWindowWindow W)
{
    super(UWindowWindow).FocusOtherWindow(W);
    // End:0x30
    if(Selected != none)
    {
        // End:0x30
        if(W == Selected.SubMenu)
        {
            return;
        }
    }
    // End:0x5F
    if(UWindowPulldownMenuItem(Owner) != none)
    {
        // End:0x5F
        if(UWindowPulldownMenuItem(Owner).Owner == W)
        {
            return;
        }
    }
    // End:0x6E
    if(bWindowVisible)
    {
        CloseUp();
    }
    return;
}

function KeyDown(int Key, float X, float Y)
{
    local UWindowPulldownMenuItem I;

    I = Selected;
    switch(Key)
    {
        // End:0x11B
        case 38:
            // End:0x58
            if((I == none) || I == Items.Next)
            {
                I = UWindowPulldownMenuItem(Items.Last);                
            }
            else
            {
                I = UWindowPulldownMenuItem(I.Prev);
            }
            // End:0x98
            if(I == none)
            {
                I = UWindowPulldownMenuItem(Items.Last);                
            }
            else
            {
                // End:0xC7
                if(I.Caption == "-")
                {
                    I = UWindowPulldownMenuItem(I.Prev);
                }
            }
            // End:0xEB
            if(I == none)
            {
                I = UWindowPulldownMenuItem(Items.Last);
            }
            // End:0x10D
            if(I.SubMenu == none)
            {
                PerformSelect(I);                
            }
            else
            {
                Selected = I;
            }
            // End:0x437
            break;
        // End:0x20A
        case 40:
            // End:0x147
            if(I == none)
            {
                I = UWindowPulldownMenuItem(Items.Next);                
            }
            else
            {
                I = UWindowPulldownMenuItem(I.Next);
            }
            // End:0x187
            if(I == none)
            {
                I = UWindowPulldownMenuItem(Items.Next);                
            }
            else
            {
                // End:0x1B6
                if(I.Caption == "-")
                {
                    I = UWindowPulldownMenuItem(I.Next);
                }
            }
            // End:0x1DA
            if(I == none)
            {
                I = UWindowPulldownMenuItem(Items.Next);
            }
            // End:0x1FC
            if(I.SubMenu == none)
            {
                PerformSelect(I);                
            }
            else
            {
                Selected = I;
            }
            // End:0x437
            break;
        // End:0x2A3
        case 37:
            // End:0x264
            if(UWindowPulldownMenuItem(Owner) != none)
            {
                UWindowPulldownMenuItem(Owner).Owner.PerformSelect(none);
                UWindowPulldownMenuItem(Owner).Owner.Selected = UWindowPulldownMenuItem(Owner);
            }
            // End:0x2A0
            if(UWindowMenuBarItem(Owner) != none)
            {
                UWindowMenuBarItem(Owner).Owner.KeyDown(Key, X, Y);
            }
            // End:0x437
            break;
        // End:0x3B4
        case 39:
            // End:0x31B
            if((I != none) && I.SubMenu != none)
            {
                Selected = none;
                PerformSelect(I);
                I.SubMenu.Selected = UWindowPulldownMenuItem(I.SubMenu.Items.Next);                
            }
            else
            {
                // End:0x375
                if(UWindowPulldownMenuItem(Owner) != none)
                {
                    UWindowPulldownMenuItem(Owner).Owner.PerformSelect(none);
                    UWindowPulldownMenuItem(Owner).Owner.KeyDown(Key, X, Y);
                }
                // End:0x3B1
                if(UWindowMenuBarItem(Owner) != none)
                {
                    UWindowMenuBarItem(Owner).Owner.KeyDown(Key, X, Y);
                }
            }
            // End:0x437
            break;
        // End:0x434
        case 13:
            // End:0x3E2
            if(I.SubMenu != none)
            {
                Selected = none;
                PerformSelect(I);                
            }
            else
            {
                // End:0x431
                if(((Selected != none) && Selected.Caption != "-") && !Selected.bDisabled)
                {
                    BeforeExecuteItem(Selected);
                    ExecuteItem(Selected);
                }
            }
            // End:0x437
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function KeyUp(int Key, float X, float Y)
{
    local UWindowPulldownMenuItem I;

    // End:0xCD
    if((Key >= 65) && Key <= 96)
    {
        I = UWindowPulldownMenuItem(Items.Next);
        J0x33:

        // End:0xCD [Loop If]
        if(I != none)
        {
            // End:0xB1
            if(Key == bool(I.HotKey))
            {
                PerformSelect(I);
                // End:0xB1
                if(((I != none) && I.Caption != "-") && !I.bDisabled)
                {
                    BeforeExecuteItem(I);
                    ExecuteItem(I);
                }
            }
            I = UWindowPulldownMenuItem(I.Next);
            // [Loop Continue]
            goto J0x33;
        }
    }
    return;
}

function MenuCmd(int Item)
{
    local int J;
    local UWindowPulldownMenuItem I;

    I = UWindowPulldownMenuItem(Items.Next);
    J0x19:

    // End:0xA5 [Loop If]
    if(I != none)
    {
        // End:0x82
        if(J == Item)
        {
            PerformSelect(I);
            // End:0x80
            if((I.Caption != "-") && !I.bDisabled)
            {
                BeforeExecuteItem(I);
                ExecuteItem(I);
            }
            return;
        }
        J++;
        I = UWindowPulldownMenuItem(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    return;
}

defaultproperties
{
    bAlwaysOnTop=true
}