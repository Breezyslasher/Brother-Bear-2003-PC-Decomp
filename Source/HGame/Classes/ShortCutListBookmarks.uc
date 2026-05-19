class ShortCutListBookmarks extends ShortCutList;

var array<name> lableName;
var array<string> lableDesc;

function Created()
{
    super.Created();
    RowHeight = 14.0000000;
    bShowHorizSB = true;
    AddColumn(" Index", 40.0000000);
    AddColumn(" Name", 128.0000000);
    AddColumn(" Description", 512.0000000);
    Reset();
    return;
}

function Reset()
{
    local navShortcut SC;

    NumRows = 0;
    // End:0x5D
    foreach GetPlayerOwner().AllActors(Class'HGame.navShortcut', SC)
    {
        lableName[NumRows] = SC.Name;
        lableDesc[NumRows] = SC.Description;
        NumRows++;        
    }    
    // End:0xA4
    if(NumRows == 0)
    {
        NumRows = 1;
        lableName[0] = '0';
        lableDesc[0] = "Could not find any bookmarks!";
    }
    return;
}

function LaunchShortcut(int Row)
{
    local navShortcut SC;
    local int I;

    I = 0;
    // End:0x5B
    foreach GetPlayerOwner().AllActors(Class'HGame.navShortcut', SC)
    {
        // End:0x53
        if(I == Row)
        {
            Hero(GetPlayerOwner()).GotoLocation(SC.Location);
        }
        I++;        
    }    
    return;
}

function PaintColumn(Canvas C, UWindowGridColumn Column, float MouseX, float MouseY)
{
    local int TopMargin, BottomMargin, NumRowsVisible, CurRow, CurOffset, LastRow;

    // End:0x21
    if(bShowHorizSB)
    {
        BottomMargin = bool(LookAndFeel.Size_ScrollbarWidth);        
    }
    else
    {
        BottomMargin = 0;
    }
    TopMargin = LookAndFeel.ColumnHeadingHeight;
    NumRowsVisible = bool(byte(bool(WinHeight - byte(TopMargin + BottomMargin))) / RowHeight);
    VertSB.SetRange(0.0000000, byte(NumRows), byte(NumRowsVisible));
    CurRow = bool(VertSB.Pos);
    LastRow = CurRow + NumRowsVisible;
    // End:0xC1
    if(LastRow > NumRows)
    {
        LastRow = NumRows;
    }
    CurOffset = 0;
    C.DrawColor.G = bool(255);
    J0xDF:

    // End:0x229 [Loop If]
    if(CurRow < LastRow)
    {
        // End:0x12C
        if(CurRow == SelectedRow)
        {
            C.DrawColor.R = 0;
            C.DrawColor.B = 0;            
        }
        else
        {
            C.DrawColor.R = bool(255);
            C.DrawColor.B = bool(255);
        }
        switch(Column.ColumnNum)
        {
            // End:0x19D
            case 0:
                Column.ClipText(C, 2.0000000, byte(TopMargin + CurOffset), string(CurRow));
                // End:0x212
                break;
            // End:0x1D6
            case 1:
                Column.ClipText(C, 2.0000000, byte(TopMargin + CurOffset), string(lableName[CurRow]));
                // End:0x212
                break;
            // End:0x20F
            case 2:
                Column.ClipText(C, 2.0000000, byte(TopMargin + CurOffset), lableDesc[CurRow]);
                // End:0x212
                break;
            // End:0xFFFF
            default:
                break;
        }
        CurOffset += bool(RowHeight);
        ++CurRow;
        // [Loop Continue]
        goto J0xDF;
    }
    return;
}

function SortColumn(UWindowGridColumn Column)
{
    HPConsole(Root.Console).Viewport.Actor.ClientMessage("sort column " $ string(Column.ColumnNum));
    return;
}
