class ShortCutListSounds extends ShortCutList;

const MAX_ROWS = 100;

var string MasterList[100];
var string status[100];
var string MasterText[100];
var int MasterCount;

function Created()
{
    super.Created();
    RowHeight = 14.0000000;
    bShowHorizSB = true;
    AddColumn(" Index", 40.0000000);
    AddColumn(" Status", 54.0000000);
    AddColumn(" Name", 160.0000000);
    AddColumn(" Description", 1024.0000000);
    NumRows = 0;
    Reset();
    return;
}

function Reset()
{
    local Sound Sound;
    local int I;

    NumRows = MasterCount;
    I = 0;
    J0x12:

    // End:0xFF [Loop If]
    if(I < NumRows)
    {
        MasterText[I] = Localize("all", MasterList[I], "HPdialog");
        Sound = Sound(DynamicLoadObject("AllDialog." $ MasterList[I], Class'Engine.Sound'));
        // End:0xC4
        if(MasterText[I] == "")
        {
            // End:0xAE
            if(Sound == none)
            {
                status[I] = "MISS";                
            }
            else
            {
                status[I] = "NOTXT";
            }
            // [Explicit Continue]
            goto J0xF5;
        }
        // End:0xE5
        if(Sound == none)
        {
            status[I] = "NOSND";
            // [Explicit Continue]
            goto J0xF5;
        }
        status[I] = "OK";
        J0xF5:

        I++;
        // [Loop Continue]
        goto J0x12;
    }
    return;
}

function LaunchShortcut(int Row)
{
    local Sound Sound;

    Sound = Sound(DynamicLoadObject("AllDialog." $ MasterList[Row], Class'Engine.Sound'));
    // End:0x4E
    if(Sound != none)
    {
        GetPlayerOwner().__NFUN_264__(Sound, 6);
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

    // End:0x261 [Loop If]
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
                // End:0x24A
                break;
            // End:0x1D5
            case 1:
                Column.ClipText(C, 2.0000000, byte(TopMargin + CurOffset), status[CurRow]);
                // End:0x24A
                break;
            // End:0x20E
            case 2:
                Column.ClipText(C, 2.0000000, byte(TopMargin + CurOffset), MasterList[CurRow]);
                // End:0x24A
                break;
            // End:0x247
            case 3:
                Column.ClipText(C, 2.0000000, byte(TopMargin + CurOffset), MasterText[CurRow]);
                // End:0x24A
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

function MouseMove(float X, float Y)
{
    // End:0x6A
    if(bMouseDown)
    {
        HPConsole(Root.Console).Viewport.Actor.ClientMessage((("mmove " $ string(X)) $ " ") $ string(Y));
        SelectedRow = bool(VertSB.Pos);
    }
    super(UWindowWindow).MouseMove(X, Y);
    return;
}

function SortColumn(UWindowGridColumn Column)
{
    return;
}

defaultproperties
{
    MasterList(0)="pc_tuk_CS1Intro_109"
    MasterList(1)="pc_rut_CS1Intro_111"
    MasterList(2)="PC_KOD_AspFTut1_18"
    MasterList(3)="PC_KEN_AspFTut1_24"
    MasterList(4)="pc_ra1_VOF_RAMMeet1_44"
    MasterList(5)="pc_ra2_VOF_RAMMeet1_36"
    MasterList(6)="pc_tug_SalRun_Intro_15"
    MasterList(7)="pc_tug_SalRun_Intro_17"
    MasterCount=8
}