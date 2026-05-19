class FELangGrid extends UWindowGrid;

var UWindowGridColumn ngSecretColumn;
var FESoundBrowser browser;
var int SelectedRow;

function Created()
{
    super.Created();
    RowHeight = 12.0000000;
    AddColumn("Status", 50.0000000);
    AddColumn("Name", 200.0000000);
    AddColumn("Text", 380.0000000);
    return;
}

function PaintColumn(Canvas C, UWindowGridColumn Column, float MouseX, float MouseY)
{
    local int Visible, Count, Skipped, Y, TopMargin, BottomMargin,
	    Index;

    local Color colorCutTextBlue;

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
    Count = browser.MasterCount;
    C.Font = Root.Fonts[0];
    Visible = bool((WinHeight - byte(TopMargin + BottomMargin)) / RowHeight);
    VertSB.SetRange(0.0000000, byte(Count + 1), byte(Visible));
    TopRow = bool(VertSB.Pos);
    Skipped = 0;
    Y = 1;
    Index = 0;
    J0xDE:

    // End:0x2D4 [Loop If]
    if((byte(Y) < (((RowHeight + WinHeight) - RowHeight) - byte(TopMargin + BottomMargin))) && Index < browser.MasterCount)
    {
        // End:0x2C3
        if(byte(Skipped) >= VertSB.Pos)
        {
            // End:0x193
            if(Index == SelectedRow)
            {
                C.DrawColor.R = bool(255);
                C.DrawColor.G = 5;
                C.DrawColor.B = 5;                
            }
            else
            {
                C.DrawColor.R = bool(255);
                C.DrawColor.G = bool(255);
                C.DrawColor.B = bool(255);
            }
            switch(Column.ColumnNum)
            {
                // End:0x229
                case 0:
                    Column.ClipText(C, 2.0000000, byte(Y + TopMargin), browser.status[Index]);
                    // End:0x2AF
                    break;
                // End:0x26A
                case 1:
                    Column.ClipText(C, 2.0000000, byte(Y + TopMargin), browser.MasterList[Index]);
                    // End:0x2AF
                    break;
                // End:0x2AC
                case 2:
                    Column.ClipText(C, 2.0000000, byte(Y + TopMargin), browser.MasterText[Index]);
                    // End:0x2AF
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            Y = bool(byte(Y) + RowHeight);
        }
        Skipped++;
        Index++;
        // [Loop Continue]
        goto J0xDE;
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

function SelectRow(int Row)
{
    local Sound snd;

    // End:0xD9
    if(Row != SelectedRow)
    {
        SelectedRow = Row;
        HPHUD(Hero(Root.Console.Viewport.Actor).myHUD).SetSubtitleText(browser.MasterText[Row], 360.0000000);
        snd = Sound(DynamicLoadObject("AllDialog." $ browser.MasterList[Row], Class'Engine.Sound'));
        Hero(Root.Console.Viewport.Actor).__NFUN_264__(snd);
    }
    return;
}
