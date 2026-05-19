class UWindowComboList extends UWindowListControl;

var UWindowComboControl Owner;
var UWindowVScrollBar VertSB;
var UWindowComboListItem Selected;
var int ItemHeight;
var int VBorder;
var int HBorder;
var int TextBorder;
var int MaxVisible;

function Sort()
{
    Items.Sort();
    return;
}

function WindowShown()
{
    super(UWindowWindow).WindowShown();
    FocusWindow();
    return;
}

function Clear()
{
    Items.Clear();
    return;
}

function Texture GetLookAndFeelTexture()
{
    return LookAndFeel.Active;
    return;
}

function Setup()
{
    VertSB = UWindowVScrollBar(CreateWindow(Class'UWindow.UWindowVScrollBar', 0.0000000, WinWidth - byte(16), 16.0000000, WinHeight));
    return;
}

function Created()
{
    ListClass = Class'UWindow.UWindowComboListItem';
    bAlwaysOnTop = true;
    bTransient = true;
    super.Created();
    ItemHeight = 15;
    VBorder = 3;
    HBorder = 3;
    TextBorder = 9;
    super.Created();
    return;
}

function int FindItemIndex(string Value, optional bool bIgnoreCase)
{
    local UWindowComboListItem I;
    local int Count;

    I = UWindowComboListItem(Items.Next);
    Count = 0;
    J0x20:

    // End:0x95 [Loop If]
    if(I != none)
    {
        // End:0x54
        if(bIgnoreCase && I.Value ~= Value)
        {
            return Count;
        }
        // End:0x72
        if(I.Value == Value)
        {
            return Count;
        }
        Count++;
        I = UWindowComboListItem(I.Next);
        // [Loop Continue]
        goto J0x20;
    }
    return -1;
    return;
}

function int FindItemIndex2(string Value2, optional bool bIgnoreCase)
{
    local UWindowComboListItem I;
    local int Count;

    I = UWindowComboListItem(Items.Next);
    Count = 0;
    J0x20:

    // End:0x95 [Loop If]
    if(I != none)
    {
        // End:0x54
        if(bIgnoreCase && I.Value2 ~= Value2)
        {
            return Count;
        }
        // End:0x72
        if(I.Value2 == Value2)
        {
            return Count;
        }
        Count++;
        I = UWindowComboListItem(I.Next);
        // [Loop Continue]
        goto J0x20;
    }
    return -1;
    return;
}

function string GetItemValue(int Index)
{
    local UWindowComboListItem I;
    local int Count;

    I = UWindowComboListItem(Items.Next);
    Count = 0;
    J0x20:

    // End:0x6C [Loop If]
    if(I != none)
    {
        // End:0x49
        if(Count == Index)
        {
            return I.Value;
        }
        Count++;
        I = UWindowComboListItem(I.Next);
        // [Loop Continue]
        goto J0x20;
    }
    return "";
    return;
}

function RemoveItem(int Index)
{
    local UWindowComboListItem I;
    local int Count;

    // End:0x11
    if(Index == -1)
    {
        return;
    }
    I = UWindowComboListItem(Items.Next);
    Count = 0;
    J0x31:

    // End:0x7F [Loop If]
    if(I != none)
    {
        // End:0x5C
        if(Count == Index)
        {
            I.Remove();
            return;
        }
        Count++;
        I = UWindowComboListItem(I.Next);
        // [Loop Continue]
        goto J0x31;
    }
    return;
}

function string GetItemValue2(int Index)
{
    local UWindowComboListItem I;
    local int Count;

    I = UWindowComboListItem(Items.Next);
    Count = 0;
    J0x20:

    // End:0x6C [Loop If]
    if(I != none)
    {
        // End:0x49
        if(Count == Index)
        {
            return I.Value2;
        }
        Count++;
        I = UWindowComboListItem(I.Next);
        // [Loop Continue]
        goto J0x20;
    }
    return "";
    return;
}

function AddItem(string Value, optional string Value2, optional int SortWeight)
{
    local UWindowComboListItem I;

    I = UWindowComboListItem(Items.Append(Class'UWindow.UWindowComboListItem'));
    I.Value = Value;
    I.Value2 = Value2;
    I.SortWeight = SortWeight;
    return;
}

function InsertItem(string Value, optional string Value2, optional int SortWeight)
{
    local UWindowComboListItem I;

    I = UWindowComboListItem(Items.Insert(Class'UWindow.UWindowComboListItem'));
    I.Value = Value;
    I.Value2 = Value2;
    I.SortWeight = SortWeight;
    return;
}

function SetSelected(float X, float Y)
{
    local UWindowComboListItem NewSelected, Item;
    local int I, Count;

    Count = 0;
    Item = UWindowComboListItem(Items.Next);
    J0x20:

    // End:0x4E [Loop If]
    if(Item != none)
    {
        Count++;
        Item = UWindowComboListItem(Item.Next);
        // [Loop Continue]
        goto J0x20;
    }
    I = bool(byte(bool(Y - byte(VBorder)) / ItemHeight) + VertSB.Pos);
    // End:0x8D
    if(I < 0)
    {
        I = 0;
    }
    // End:0xDD
    if(byte(I) >= (VertSB.Pos + byte(Min(Count, MaxVisible))))
    {
        I = bool((VertSB.Pos + byte(Min(Count, MaxVisible))) - byte(1));
    }
    NewSelected = UWindowComboListItem(Items.FindEntry(I));
    // End:0x12B
    if(NewSelected != Selected)
    {
        // End:0x120
        if(NewSelected == none)
        {
            Selected = none;            
        }
        else
        {
            Selected = NewSelected;
        }
    }
    return;
}

function MouseMove(float X, float Y)
{
    super(UWindowDialogControl).MouseMove(X, Y);
    // End:0x33
    if(Y > WinHeight)
    {
        VertSB.Scroll(1.0000000);
    }
    // End:0x53
    if(Y < byte(0))
    {
        VertSB.Scroll(-1.0000000);
    }
    SetSelected(X, Y);
    FocusWindow();
    return;
}

function LMouseUp(float X, float Y)
{
    // End:0x35
    if(((Y >= byte(0)) && Y <= WinHeight) && Selected != none)
    {
        ExecuteItem(Selected);
    }
    super(UWindowWindow).LMouseUp(X, Y);
    return;
}

function LMouseDown(float X, float Y)
{
    Root.CaptureMouse();
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H, MaxWidth;
    local int Count;
    local UWindowComboListItem I;
    local float ListX, ListY, ExtraWidth;

    C.Font = Root.Fonts[0];
    C.SetPos(0.0000000, 0.0000000);
    MaxWidth = Owner.EditBoxWidth;
    ExtraWidth = byte(HBorder + TextBorder) * byte(2);
    Count = Items.Count();
    // End:0xBF
    if(Count > MaxVisible)
    {
        ExtraWidth += LookAndFeel.Size_ScrollbarWidth;
        WinHeight = byte(ItemHeight * MaxVisible) + byte(VBorder * 2);        
    }
    else
    {
        VertSB.Pos = 0.0000000;
        WinHeight = byte(ItemHeight * Count) + byte(VBorder * 2);
    }
    I = UWindowComboListItem(Items.Next);
    J0x10B:

    // End:0x183 [Loop If]
    if(I != none)
    {
        TextSize(C, RemoveAmpersand(I.Value), W, H);
        // End:0x167
        if((W + ExtraWidth) > MaxWidth)
        {
            MaxWidth = W + ExtraWidth;
        }
        I = UWindowComboListItem(I.Next);
        // [Loop Continue]
        goto J0x10B;
    }
    WinWidth = MaxWidth;
    ListX = (Owner.EditAreaDrawX + Owner.EditBoxWidth) - WinWidth;
    ListY = Owner.Button.WinTop + Owner.Button.WinHeight;
    // End:0x2AE
    if(Count > MaxVisible)
    {
        VertSB.ShowWindow();
        VertSB.SetRange(0.0000000, byte(Count), byte(MaxVisible));
        VertSB.WinLeft = (WinWidth - LookAndFeel.Size_ScrollbarWidth) - byte(HBorder);
        VertSB.WinTop = byte(HBorder);
        VertSB.WinWidth = LookAndFeel.Size_ScrollbarWidth;
        VertSB.WinHeight = WinHeight - byte(2 * VBorder);        
    }
    else
    {
        VertSB.HideWindow();
    }
    Owner.WindowToGlobal(ListX, ListY, WinLeft, WinTop);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local int Count;
    local UWindowComboListItem I;

    DrawMenuBackground(C);
    Count = 0;
    I = UWindowComboListItem(Items.Next);
    J0x2B:

    // End:0x12B [Loop If]
    if(I != none)
    {
        // End:0xC7
        if(VertSB.bWindowVisible)
        {
            // End:0xC4
            if(byte(Count) >= VertSB.Pos)
            {
                DrawItem(C, I, byte(HBorder), byte(VBorder) + (byte(ItemHeight) * (byte(Count) - VertSB.Pos)), (WinWidth - byte(2 * HBorder)) - VertSB.WinWidth, byte(ItemHeight));
            }            
        }
        else
        {
            DrawItem(C, I, byte(HBorder), byte(VBorder + (ItemHeight * Count)), WinWidth - byte(2 * HBorder), byte(ItemHeight));
        }
        Count++;
        I = UWindowComboListItem(I.Next);
        // [Loop Continue]
        goto J0x2B;
    }
    return;
}

function DrawMenuBackground(Canvas C)
{
    LookAndFeel.ComboList_DrawBackground(self, C);
    return;
}

function DrawItem(Canvas C, UWindowList Item, float X, float Y, float W, float H)
{
    LookAndFeel.ComboList_DrawItem(self, C, X, Y, W, H, UWindowComboListItem(Item).Value, Selected == Item);
    return;
}

function ExecuteItem(UWindowComboListItem I)
{
    Owner.SetValue(I.Value, I.Value2);
    CloseUp();
    return;
}

function CloseUp()
{
    Owner.CloseUp();
    return;
}

function FocusOtherWindow(UWindowWindow W)
{
    super(UWindowWindow).FocusOtherWindow(W);
    // End:0x69
    if(((bWindowVisible && W.ParentWindow.ParentWindow != self) && W.ParentWindow != self) && W.ParentWindow != Owner)
    {
        CloseUp();
    }
    return;
}

defaultproperties
{
    MaxVisible=10
}