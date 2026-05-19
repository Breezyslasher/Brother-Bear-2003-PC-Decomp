class UWindowGridColumn extends UWindowWindow;

var UWindowGridColumn NextColumn;
var UWindowGridColumn PrevColumn;
var bool bSizing;
var string ColumnHeading;
var int ColumnNum;

function Created()
{
    super.Created();
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super.BeforePaint(C, X, Y);
    // End:0x2C
    if(WinWidth < byte(1))
    {
        WinWidth = 1.0000000;
    }
    return;
}

function LMouseDown(float X, float Y)
{
    super.LMouseDown(X, Y);
    // End:0x88
    if((X > byte(Min(bool(WinWidth - byte(5)), bool((ParentWindow.WinWidth - WinLeft) - byte(5))))) && Y < byte(12))
    {
        bSizing = true;
        UWindowGrid(ParentWindow.ParentWindow).bSizingColumn = true;
        Root.CaptureMouse();
    }
    return;
}

function LMouseUp(float X, float Y)
{
    super.LMouseUp(X, Y);
    UWindowGrid(ParentWindow.ParentWindow).bSizingColumn = false;
    return;
}

function MouseMove(float X, float Y)
{
    // End:0x59
    if((X > byte(Min(bool(WinWidth - byte(5)), bool((ParentWindow.WinWidth - WinLeft) - byte(5))))) && Y < byte(12))
    {
        Cursor = Root.HSplitCursor;        
    }
    else
    {
        Cursor = Root.NormalCursor;
    }
    // End:0xE8
    if(bSizing && bMouseDown)
    {
        WinWidth = X;
        // End:0xA3
        if(WinWidth < byte(1))
        {
            WinWidth = 1.0000000;
        }
        // End:0xE5
        if(WinWidth > ((ParentWindow.WinWidth - WinLeft) - byte(1)))
        {
            WinWidth = (ParentWindow.WinWidth - WinLeft) - byte(1);
        }        
    }
    else
    {
        bSizing = false;
        UWindowGrid(ParentWindow.ParentWindow).bSizingColumn = false;
    }
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local Region R;
    local Texture t;
    local Color FC;

    UWindowGrid(ParentWindow.ParentWindow).PaintColumn(C, self, X, Y);
    // End:0x61
    if(IsActive())
    {
        t = LookAndFeel.Active;
        FC = LookAndFeel.HeadingActiveTitleColor;        
    }
    else
    {
        t = LookAndFeel.Inactive;
        FC = LookAndFeel.HeadingInActiveTitleColor;
    }
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    DrawUpBevel(C, 0.0000000, 0.0000000, WinWidth, byte(LookAndFeel.ColumnHeadingHeight), t);
    C.DrawColor = FC;
    ClipText(C, 2.0000000, 1.0000000, ColumnHeading);
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    return;
}

function Click(float X, float Y)
{
    local int Row;

    // End:0x61
    if(Y < byte(12))
    {
        // End:0x5E
        if(X <= byte(Min(bool(WinWidth - byte(5)), bool((ParentWindow.WinWidth - WinLeft) - byte(5)))))
        {
            UWindowGrid(ParentWindow.ParentWindow).SortColumn(self);
        }        
    }
    else
    {
        Row = bool(byte(bool(Y - byte(12))) / UWindowGrid(ParentWindow.ParentWindow).RowHeight) + UWindowGrid(ParentWindow.ParentWindow).TopRow;
        UWindowGrid(ParentWindow.ParentWindow).SelectRow(Row);
    }
    return;
}

function RMouseDown(float X, float Y)
{
    local int Row;

    super.RMouseDown(X, Y);
    // End:0xC8
    if(Y > byte(12))
    {
        Row = bool(byte(bool(Y - byte(12))) / UWindowGrid(ParentWindow.ParentWindow).RowHeight) + UWindowGrid(ParentWindow.ParentWindow).TopRow;
        UWindowGrid(ParentWindow.ParentWindow).SelectRow(Row);
        UWindowGrid(ParentWindow.ParentWindow).RightClickRowDown(Row, X + WinLeft, Y + WinTop);
    }
    return;
}

function RMouseUp(float X, float Y)
{
    local int Row;

    super.RMouseUp(X, Y);
    // End:0xC8
    if(Y > byte(12))
    {
        Row = bool(byte(bool(Y - byte(12))) / UWindowGrid(ParentWindow.ParentWindow).RowHeight) + UWindowGrid(ParentWindow.ParentWindow).TopRow;
        UWindowGrid(ParentWindow.ParentWindow).SelectRow(Row);
        UWindowGrid(ParentWindow.ParentWindow).RightClickRow(Row, X + WinLeft, Y + WinTop);
    }
    return;
}

function DoubleClick(float X, float Y)
{
    local int Row;

    // End:0x20
    if(Y < byte(12))
    {
        Click(X, Y);        
    }
    else
    {
        Row = bool(byte(bool(Y - byte(12))) / UWindowGrid(ParentWindow.ParentWindow).RowHeight) + UWindowGrid(ParentWindow.ParentWindow).TopRow;
        UWindowGrid(ParentWindow.ParentWindow).DoubleClickRow(Row);
    }
    return;
}

function MouseLeave()
{
    super.MouseLeave();
    UWindowGrid(ParentWindow.ParentWindow).MouseLeaveColumn(self);
    return;
}
