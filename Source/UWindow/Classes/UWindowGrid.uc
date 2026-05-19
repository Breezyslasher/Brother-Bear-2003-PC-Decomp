class UWindowGrid extends UWindowWindow;

var UWindowGridColumn FirstColumn;
var UWindowGridColumn LastColumn;
var UWindowGridClient ClientArea;
var int TopRow;
var float RowHeight;
var UWindowVScrollBar VertSB;
var UWindowHScrollBar HorizSB;
var bool bShowHorizSB;
var bool bSizingColumn;
var bool bNoKeyboard;

function Created()
{
    ClientArea = UWindowGridClient(CreateWindow(Class'UWindow.UWindowGridClient', 0.0000000, 0.0000000, WinWidth - byte(12), WinHeight));
    VertSB = UWindowVScrollBar(CreateWindow(Class'UWindow.UWindowVScrollBar', WinWidth - byte(12), 0.0000000, 12.0000000, WinHeight));
    VertSB.bAlwaysOnTop = true;
    HorizSB = UWindowHScrollBar(CreateWindow(Class'UWindow.UWindowHScrollBar', 0.0000000, WinHeight - byte(12), WinWidth, 12.0000000));
    HorizSB.bAlwaysOnTop = true;
    HorizSB.HideWindow();
    bShowHorizSB = false;
    // End:0xD7
    if(!bNoKeyboard)
    {
        SetAcceptsFocus();
    }
    super.Created();
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super.BeforePaint(C, X, Y);
    Resized();
    return;
}

function Resized()
{
    local float Offset;
    local UWindowGridColumn colColumn;
    local float TotalWidth;

    TotalWidth = 0.0000000;
    colColumn = FirstColumn;
    J0x16:

    // End:0x53 [Loop If]
    if(colColumn != none)
    {
        TotalWidth = TotalWidth + colColumn.WinWidth;
        colColumn = colColumn.NextColumn;
        // [Loop Continue]
        goto J0x16;
    }
    // End:0x91
    if(!bSizingColumn)
    {
        HorizSB.SetRange(0.0000000, TotalWidth, WinWidth - LookAndFeel.Size_ScrollbarWidth, 10.0000000);
    }
    // End:0xBF
    if(!HorizSB.bDisabled)
    {
        HorizSB.ShowWindow();
        bShowHorizSB = true;        
    }
    else
    {
        HorizSB.HideWindow();
        bShowHorizSB = false;
        HorizSB.Pos = 0.0000000;
    }
    ClientArea.WinTop = 0.0000000;
    ClientArea.WinLeft = 0.0000000;
    ClientArea.WinWidth = WinWidth - LookAndFeel.Size_ScrollbarWidth;
    // End:0x166
    if(bShowHorizSB)
    {
        ClientArea.WinHeight = WinHeight - LookAndFeel.Size_ScrollbarWidth;        
    }
    else
    {
        ClientArea.WinHeight = WinHeight;
    }
    // End:0x1FC
    if(bShowHorizSB)
    {
        HorizSB.WinTop = WinHeight - LookAndFeel.Size_ScrollbarWidth;
        HorizSB.WinLeft = 0.0000000;
        HorizSB.WinWidth = WinWidth - LookAndFeel.Size_ScrollbarWidth;
        HorizSB.WinHeight = LookAndFeel.Size_ScrollbarWidth;
    }
    VertSB.WinTop = 0.0000000;
    VertSB.WinLeft = WinWidth - LookAndFeel.Size_ScrollbarWidth;
    VertSB.WinWidth = LookAndFeel.Size_ScrollbarWidth;
    // End:0x281
    if(bShowHorizSB)
    {
        VertSB.WinHeight = WinHeight - LookAndFeel.Size_ScrollbarWidth;        
    }
    else
    {
        VertSB.WinHeight = WinHeight;
    }
    // End:0x2BC
    if(bShowHorizSB)
    {
        Offset = 1.0000000 - HorizSB.Pos;        
    }
    else
    {
        Offset = 1.0000000;
    }
    colColumn = FirstColumn;
    J0x2D2:

    // End:0x34B [Loop If]
    if(colColumn != none)
    {
        colColumn.WinLeft = Offset;
        colColumn.WinTop = 0.0000000;
        colColumn.WinHeight = WinHeight;
        Offset = Offset + colColumn.WinWidth;
        colColumn = colColumn.NextColumn;
        // [Loop Continue]
        goto J0x2D2;
    }
    return;
}

function UWindowGridColumn AddColumn(string ColumnHeading, float DefaultWidth)
{
    local UWindowGridColumn NewColumn, OldLastColumn;

    OldLastColumn = LastColumn;
    // End:0x67
    if(LastColumn == none)
    {
        NewColumn = UWindowGridColumn(ClientArea.CreateWindow(Class'UWindow.UWindowGridColumn', 0.0000000, 0.0000000, DefaultWidth, WinHeight));
        FirstColumn = NewColumn;
        NewColumn.ColumnNum = 0;        
    }
    else
    {
        NewColumn = UWindowGridColumn(ClientArea.CreateWindow(Class'UWindow.UWindowGridColumn', LastColumn.WinLeft + LastColumn.WinWidth, 0.0000000, DefaultWidth, WinHeight));
        LastColumn.NextColumn = NewColumn;
        NewColumn.ColumnNum = LastColumn.ColumnNum + 1;
    }
    LastColumn = NewColumn;
    NewColumn.NextColumn = none;
    NewColumn.PrevColumn = OldLastColumn;
    NewColumn.ColumnHeading = ColumnHeading;
    return NewColumn;
    return;
}

function Paint(Canvas C, float MouseX, float MouseY)
{
    local float X;
    local Texture t;
    local Region R;

    X = LastColumn.WinWidth + LastColumn.WinLeft;
    t = GetLookAndFeelTexture();
    DrawUpBevel(C, X, 0.0000000, WinWidth - X, byte(LookAndFeel.ColumnHeadingHeight), t);
    // End:0xF0
    if(bShowHorizSB)
    {
        DrawStretchedTextureSegment(C, WinWidth - LookAndFeel.Size_ScrollbarWidth, WinHeight - LookAndFeel.Size_ScrollbarWidth, LookAndFeel.Size_ScrollbarWidth, LookAndFeel.Size_ScrollbarWidth, byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    }
    return;
}

function PaintColumn(Canvas C, UWindowGridColumn Column, float MouseX, float MouseY)
{
    return;
}

function SortColumn(UWindowGridColumn Column)
{
    return;
}

function SelectRow(int Row)
{
    return;
}

function RightClickRow(int Row, float X, float Y)
{
    return;
}

function RightClickRowDown(int Row, float X, float Y)
{
    return;
}

function DoubleClickRow(int Row)
{
    return;
}

function MouseLeaveColumn(UWindowGridColumn Column)
{
    return;
}

function KeyDown(int Key, float X, float Y)
{
    switch(Key)
    {
        // End:0x0C
        case 38:
        // End:0x28
        case 236:
            VertSB.Scroll(-1.0000000);
            // End:0xA0
            break;
        // End:0x2D
        case 40:
        // End:0x49
        case 237:
            VertSB.Scroll(1.0000000);
            // End:0xA0
            break;
        // End:0x74
        case 33:
            VertSB.Scroll(-VertSB.MaxVisible - byte(1));
            // End:0xA0
            break;
        // End:0x9D
        case 34:
            VertSB.Scroll(VertSB.MaxVisible - byte(1));
            // End:0xA0
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

defaultproperties
{
    RowHeight=10.0000000
}