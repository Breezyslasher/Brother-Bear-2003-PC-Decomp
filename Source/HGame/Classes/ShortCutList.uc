class ShortCutList extends UWindowGrid;

var int SelectedRow;
var int NumRows;

function Reset()
{
    return;
}

function LaunchShortcut(int Row)
{
    return;
}

function OnLaunchButton()
{
    LaunchShortcut(SelectedRow);
    return;
}

function Created()
{
    super.Created();
    RowHeight = 14.0000000;
    bShowHorizSB = true;
    bAlwaysOnTop = true;
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    return;
}

function PaintColumn(Canvas C, UWindowGridColumn Column, float MouseX, float MouseY)
{
    return;
}

function DoubleClickRow(int Row)
{
    LaunchShortcut(SelectedRow);
    return;
}

function SelectRow(int Row)
{
    local int CurRow;

    CurRow = bool(VertSB.Pos + byte(Row));
    // End:0x48
    if((Row != SelectedRow) && CurRow < NumRows)
    {
        SelectedRow = CurRow;
    }
    return;
}

function RightClickRow(int Row, float X, float Y)
{
    return;
}

function SortColumn(UWindowGridColumn Column)
{
    return;
}
