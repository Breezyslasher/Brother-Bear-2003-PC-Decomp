class ShortCutListLevels extends ShortCutList;

var array<int> lableNumbers;
var array<string> lableMapNames;

function Reset()
{
    local string FirstMap, NextMap, TestMap;
    local int I;

    FirstMap = GetPlayerOwner().__NFUN_539__("", "", 0);
    NextMap = FirstMap;
    I = 0;
    J0x2A:

    // End:0x8D [Loop If]
    if(!FirstMap ~= TestMap)
    {
        lableNumbers[I] = I;
        lableMapNames[I] = NextMap;
        NextMap = GetPlayerOwner().__NFUN_539__("", NextMap, 1);
        TestMap = NextMap;
        ++I;
        // [Loop Continue]
        goto J0x2A;
    }
    NumRows = I;
    return;
}

function LaunchShortcut(int Row)
{
    baseConsole(Root.Console).ChangeLevel(lableMapNames[Row], true);
    return;
}

function Created()
{
    super.Created();
    AddColumn(" Level", 40.0000000);
    AddColumn(" MapName", 512.0000000);
    NumRows = 0;
    Reset();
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
    CurOffset = 0;
    // End:0xC8
    if(LastRow > NumRows)
    {
        LastRow = NumRows;
    }
    C.DrawColor.G = bool(255);
    J0xDF:

    // End:0x1F5 [Loop If]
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
            // End:0x1A3
            case 0:
                Column.ClipText(C, 2.0000000, byte(TopMargin + CurOffset), string(lableNumbers[CurRow]));
                // End:0x1DE
                break;
            // End:0x1DB
            case 1:
                Column.ClipText(C, 2.0000000, byte(TopMargin + CurOffset), lableMapNames[CurRow]);
                // End:0x1DE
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
