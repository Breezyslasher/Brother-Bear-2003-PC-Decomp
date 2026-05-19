class UWindowListBox extends UWindowListControl;

var float ItemHeight;
var UWindowVScrollBar VertSB;
var UWindowListBoxItem SelectedItem;
var bool bCanDrag;
var bool bCanDragExternal;
var string DefaultHelpText;
var bool bDragging;
var float DragY;
var UWindowListBox DoubleClickList;

function Created()
{
    ListClass = Class'UWindow.UWindowListBoxItem';
    super.Created();
    VertSB = UWindowVScrollBar(CreateWindow(Class'UWindow.UWindowVScrollBar', WinWidth - byte(12), 0.0000000, 12.0000000, WinHeight));
    return;
}

function BeforePaint(Canvas C, float MouseX, float MouseY)
{
    local UWindowListBoxItem OverItem;
    local string NewHelpText;

    VertSB.SetRange(0.0000000, byte(Items.CountShown()), byte(bool(WinHeight / ItemHeight)));
    NewHelpText = DefaultHelpText;
    // End:0x98
    if(SelectedItem != none)
    {
        OverItem = GetItemAt(MouseX, MouseY);
        // End:0x98
        if((OverItem == SelectedItem) && OverItem.HelpText != "")
        {
            NewHelpText = OverItem.HelpText;
        }
    }
    // End:0xBA
    if(NewHelpText != HelpText)
    {
        HelpText = NewHelpText;
        Notify(13);
    }
    return;
}

function SetHelpText(string t)
{
    super(UWindowDialogControl).SetHelpText(t);
    DefaultHelpText = t;
    return;
}

function Sort()
{
    Items.Sort();
    return;
}

function Paint(Canvas C, float MouseX, float MouseY)
{
    local float Y;
    local UWindowList CurItem;
    local int I;

    CurItem = Items.Next;
    I = 0;
    J0x1B:

    // End:0x71 [Loop If]
    if((CurItem != none) && byte(I) < VertSB.Pos)
    {
        // End:0x5A
        if(CurItem.ShowThisItem())
        {
            I++;
        }
        CurItem = CurItem.Next;
        // [Loop Continue]
        goto J0x1B;
    }
    Y = 0.0000000;
    J0x7C:

    // End:0xFC [Loop If]
    if((Y < WinHeight) && CurItem != none)
    {
        // End:0xE5
        if(CurItem.ShowThisItem())
        {
            DrawItem(C, CurItem, 0.0000000, Y, WinWidth - byte(12), ItemHeight);
            Y = Y + ItemHeight;
        }
        CurItem = CurItem.Next;
        // [Loop Continue]
        goto J0x7C;
    }
    return;
}

function Resized()
{
    super(UWindowWindow).Resized();
    VertSB.WinLeft = WinWidth - byte(12);
    VertSB.WinTop = 0.0000000;
    VertSB.SetSize(12.0000000, WinHeight);
    return;
}

function UWindowListBoxItem GetItemAt(float MouseX, float MouseY)
{
    local float Y;
    local UWindowList CurItem;
    local int I;

    // End:0x1F
    if((MouseX < byte(0)) || MouseX > WinWidth)
    {
        return none;
    }
    CurItem = Items.Next;
    I = 0;
    J0x3A:

    // End:0x90 [Loop If]
    if((CurItem != none) && byte(I) < VertSB.Pos)
    {
        // End:0x79
        if(CurItem.ShowThisItem())
        {
            I++;
        }
        CurItem = CurItem.Next;
        // [Loop Continue]
        goto J0x3A;
    }
    Y = 0.0000000;
    J0x9B:

    // End:0x124 [Loop If]
    if((Y < WinHeight) && CurItem != none)
    {
        // End:0x10D
        if(CurItem.ShowThisItem())
        {
            // End:0xFB
            if((MouseY >= Y) && MouseY <= (Y + ItemHeight))
            {
                return UWindowListBoxItem(CurItem);
            }
            Y = Y + ItemHeight;
        }
        CurItem = CurItem.Next;
        // [Loop Continue]
        goto J0x9B;
    }
    return none;
    return;
}

function MakeSelectedVisible()
{
    local UWindowList CurItem;
    local int I;

    VertSB.SetRange(0.0000000, byte(Items.CountShown()), byte(bool(WinHeight / ItemHeight)));
    // End:0x3F
    if(SelectedItem == none)
    {
        return;
    }
    I = 0;
    CurItem = Items.Next;
    J0x5A:

    // End:0xA7 [Loop If]
    if(CurItem != none)
    {
        // End:0x77
        if(CurItem == SelectedItem)
        {
            // [Explicit Break]
            goto J0xA7;
        }
        // End:0x90
        if(CurItem.ShowThisItem())
        {
            I++;
        }
        CurItem = CurItem.Next;
        // [Loop Continue]
        goto J0x5A;
    }
    J0xA7:

    VertSB.Show(byte(I));
    return;
}

function SetSelectedItem(UWindowListBoxItem NewSelected)
{
    // End:0x67
    if((NewSelected != none) && SelectedItem != NewSelected)
    {
        // End:0x38
        if(SelectedItem != none)
        {
            SelectedItem.bSelected = false;
        }
        SelectedItem = NewSelected;
        // End:0x5F
        if(SelectedItem != none)
        {
            SelectedItem.bSelected = true;
        }
        Notify(2);
    }
    return;
}

function SetSelected(float X, float Y)
{
    local UWindowListBoxItem NewSelected;

    NewSelected = GetItemAt(X, Y);
    SetSelectedItem(NewSelected);
    return;
}

function LMouseDown(float X, float Y)
{
    super(UWindowWindow).LMouseDown(X, Y);
    SetSelected(X, Y);
    // End:0x56
    if(bCanDrag || bCanDragExternal)
    {
        bDragging = true;
        Root.CaptureMouse();
        DragY = Y;
    }
    return;
}

function DoubleClick(float X, float Y)
{
    super(UWindowWindow).DoubleClick(X, Y);
    // End:0x35
    if((GetItemAt(X, Y)) == SelectedItem)
    {
        DoubleClickItem(SelectedItem);
    }
    return;
}

function ReceiveDoubleClickItem(UWindowListBox L, UWindowListBoxItem I)
{
    I.Remove();
    Items.AppendItem(I);
    SetSelectedItem(I);
    L.SelectedItem = none;
    L.Notify(1);
    Notify(1);
    return;
}

function DoubleClickItem(UWindowListBoxItem I)
{
    // End:0x2D
    if((DoubleClickList != none) && I != none)
    {
        DoubleClickList.ReceiveDoubleClickItem(self, I);
    }
    return;
}

function MouseMove(float X, float Y)
{
    local UWindowListBoxItem OverItem;

    super(UWindowDialogControl).MouseMove(X, Y);
    // End:0xFA
    if(bDragging && bMouseDown)
    {
        OverItem = GetItemAt(X, Y);
        // End:0xCE
        if(((bCanDrag && OverItem != SelectedItem) && OverItem != none) && SelectedItem != none)
        {
            SelectedItem.Remove();
            // End:0xA3
            if(Y < DragY)
            {
                OverItem.InsertItemBefore(SelectedItem);                
            }
            else
            {
                OverItem.InsertItemAfter(SelectedItem, true);
            }
            Notify(1);
            DragY = Y;            
        }
        else
        {
            // End:0xF7
            if(bCanDragExternal && (CheckExternalDrag(X, Y)) != none)
            {
                bDragging = false;
            }
        }        
    }
    else
    {
        bDragging = false;
    }
    return;
}

function bool ExternalDragOver(UWindowDialogControl ExternalControl, float X, float Y)
{
    local UWindowListBox B;
    local UWindowListBoxItem OverItem;

    B = UWindowListBox(ExternalControl);
    // End:0x134
    if((B != none) && B.SelectedItem != none)
    {
        OverItem = GetItemAt(X, Y);
        B.SelectedItem.Remove();
        // End:0x8A
        if(OverItem != none)
        {
            OverItem.InsertItemBefore(B.SelectedItem);            
        }
        else
        {
            Items.AppendItem(B.SelectedItem);
        }
        SetSelectedItem(B.SelectedItem);
        B.SelectedItem = none;
        B.Notify(1);
        Notify(1);
        // End:0x132
        if(bCanDrag || bCanDragExternal)
        {
            Root.CancelCapture();
            bDragging = true;
            bMouseDown = true;
            Root.CaptureMouse(self);
            DragY = Y;
        }
        return true;
    }
    return false;
    return;
}

defaultproperties
{
    ItemHeight=10.0000000
}