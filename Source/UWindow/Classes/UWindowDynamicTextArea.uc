class UWindowDynamicTextArea extends UWindowDialogControl
    config;

var config int MaxLines;
var bool bTopCentric;
var float DefaultTextHeight;
var bool bScrollOnResize;
var bool bVCenter;
var bool bHCenter;
var bool bAutoScrollbar;
var bool bVariableRowHeight;
var float WrapWidth;
var UWindowDynamicTextRow List;
var UWindowVScrollBar VertSB;
var float OldW;
var float OldH;
var bool bDirty;
var int Count;
var int VisibleRows;
var int Font;
var Font AbsoluteFont;
var Color TextColor;
var Class<UWindowDynamicTextRow> RowClass;

function Created()
{
    super.Created();
    VertSB = UWindowVScrollBar(CreateWindow(Class'UWindow.UWindowVScrollBar', WinWidth - byte(12), 0.0000000, 12.0000000, WinHeight));
    VertSB.bAlwaysOnTop = true;
    Clear();
    return;
}

function Clear()
{
    bDirty = true;
    // End:0x38
    if(List != none)
    {
        // End:0x29
        if(List.Next == none)
        {
            return;
        }
        List.DestroyList();
    }
    List = new RowClass;
    List.SetupSentinel();
    return;
}

function SetAbsoluteFont(Font f)
{
    AbsoluteFont = f;
    return;
}

function SetFont(int f)
{
    Font = f;
    return;
}

function SetTextColor(Color C)
{
    TextColor = C;
    return;
}

function TextAreaClipText(Canvas C, float DrawX, float DrawY, coerce string S, optional bool bCheckHotKey)
{
    ClipText(C, DrawX, DrawY, S, bCheckHotKey);
    return;
}

function TextAreaTextSize(Canvas C, string Text, out float W, out float H)
{
    TextSize(C, Text, W, H);
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super.BeforePaint(C, X, Y);
    VertSB.WinTop = 0.0000000;
    VertSB.WinHeight = WinHeight;
    VertSB.WinWidth = LookAndFeel.Size_ScrollbarWidth;
    VertSB.WinLeft = WinWidth - LookAndFeel.Size_ScrollbarWidth;
    return;
}

function Paint(Canvas C, float MouseX, float MouseY)
{
    local UWindowDynamicTextRow L;
    local int SkipCount, DrawCount, I;
    local float Y, Junk;
    local bool bWrapped;

    C.DrawColor = TextColor;
    // End:0x36
    if(AbsoluteFont != none)
    {
        C.Font = AbsoluteFont;        
    }
    else
    {
        C.Font = Root.Fonts[Font];
    }
    // End:0xA6
    if((OldW != WinWidth) || OldH != WinHeight)
    {
        WordWrap(C, true);
        OldW = WinWidth;
        OldH = WinHeight;
        bWrapped = true;        
    }
    else
    {
        // End:0xC3
        if(bDirty)
        {
            WordWrap(C, false);
            bWrapped = true;
        }
    }
    // End:0x1B8
    if(bWrapped)
    {
        TextAreaTextSize(C, "A", Junk, DefaultTextHeight);
        VisibleRows = bool(WinHeight / DefaultTextHeight);
        Count = List.Count();
        VertSB.SetRange(0.0000000, byte(Count), byte(VisibleRows));
        // End:0x172
        if(bScrollOnResize)
        {
            // End:0x155
            if(bTopCentric)
            {
                VertSB.Pos = 0.0000000;                
            }
            else
            {
                VertSB.Pos = VertSB.MaxPos;
            }
        }
        // End:0x1B8
        if(bAutoScrollbar && !bVariableRowHeight)
        {
            // End:0x1A9
            if(Count <= VisibleRows)
            {
                VertSB.HideWindow();                
            }
            else
            {
                VertSB.ShowWindow();
            }
        }
    }
    // End:0x38B
    if(bTopCentric)
    {
        SkipCount = bool(VertSB.Pos);
        L = UWindowDynamicTextRow(List.Next);
        I = 0;
        J0x1F6:

        // End:0x235 [Loop If]
        if((I < SkipCount) && L != none)
        {
            L = UWindowDynamicTextRow(L.Next);
            I++;
            // [Loop Continue]
            goto J0x1F6;
        }
        // End:0x273
        if(bVCenter && Count <= VisibleRows)
        {
            Y = byte(bool((WinHeight - (byte(Count) * DefaultTextHeight)) / byte(2)));            
        }
        else
        {
            Y = 1.0000000;
        }
        DrawCount = 0;
        J0x285:

        // End:0x2ED [Loop If]
        if(Y < WinHeight)
        {
            DrawCount++;
            // End:0x2DE
            if(L != none)
            {
                Y += (DrawTextLine(C, L, Y));
                L = UWindowDynamicTextRow(L.Next);                
            }
            else
            {
                Y += DefaultTextHeight;
            }
            // [Loop Continue]
            goto J0x285;
        }
        // End:0x388
        if(bVariableRowHeight)
        {
            VisibleRows = DrawCount - 1;
            J0x304:

            // End:0x32F [Loop If]
            if((VertSB.Pos + byte(VisibleRows)) > byte(Count))
            {
                VisibleRows--;
                // [Loop Continue]
                goto J0x304;
            }
            VertSB.SetRange(0.0000000, byte(Count), byte(VisibleRows));
            // End:0x388
            if(bAutoScrollbar)
            {
                // End:0x379
                if(Count <= VisibleRows)
                {
                    VertSB.HideWindow();                    
                }
                else
                {
                    VertSB.ShowWindow();
                }
            }
        }        
    }
    else
    {
        SkipCount = Max(0, bool(byte(Count) - (byte(VisibleRows) + VertSB.Pos)));
        L = UWindowDynamicTextRow(List.Last);
        I = 0;
        J0x3D3:

        // End:0x416 [Loop If]
        if((I < SkipCount) && L != List)
        {
            L = UWindowDynamicTextRow(L.Prev);
            I++;
            // [Loop Continue]
            goto J0x3D3;
        }
        Y = WinHeight - DefaultTextHeight;
        J0x428:

        // End:0x49A [Loop If]
        if(((L != List) && L != none) && Y > -DefaultTextHeight)
        {
            DrawTextLine(C, L, Y);
            Y = Y - DefaultTextHeight;
            L = UWindowDynamicTextRow(L.Prev);
            // [Loop Continue]
            goto J0x428;
        }
    }
    return;
}

function UWindowDynamicTextRow AddText(string NewLine)
{
    local UWindowDynamicTextRow L;
    local string temp;
    local int I;

    bDirty = true;
    I = InStr(NewLine, "\\n");
    // End:0x53
    if(I != -1)
    {
        temp = Mid(NewLine, I + 2);
        NewLine = Left(NewLine, I);        
    }
    else
    {
        temp = "";
    }
    L = CheckMaxRows();
    // End:0x89
    if(L != none)
    {
        List.AppendItem(L);        
    }
    else
    {
        L = UWindowDynamicTextRow(List.Append(RowClass));
    }
    L.Text = NewLine;
    L.WrapParent = none;
    L.bRowDirty = true;
    // End:0xF4
    if(temp != "")
    {
        AddText(temp);
    }
    return L;
    return;
}

function UWindowDynamicTextRow CheckMaxRows()
{
    local UWindowDynamicTextRow L;

    L = none;
    J0x07:

    // End:0x7C [Loop If]
    if(((MaxLines > 0) && List.Count() > (MaxLines - 1)) && List.Next != none)
    {
        L = UWindowDynamicTextRow(List.Next);
        RemoveWrap(L);
        L.Remove();
        // [Loop Continue]
        goto J0x07;
    }
    return L;
    return;
}

function WordWrap(Canvas C, bool bForce)
{
    local UWindowDynamicTextRow L;

    L = UWindowDynamicTextRow(List.Next);
    J0x19:

    // End:0x83 [Loop If]
    if(L != none)
    {
        // End:0x67
        if((L.WrapParent == none) && L.bRowDirty || bForce)
        {
            WrapRow(C, L);
        }
        L = UWindowDynamicTextRow(L.Next);
        // [Loop Continue]
        goto J0x19;
    }
    bDirty = false;
    return;
}

function WrapRow(Canvas C, UWindowDynamicTextRow L)
{
    local UWindowDynamicTextRow CurrentRow, N;
    local float MaxWidth;
    local int WrapPos;

    // End:0x55
    if(WrapWidth == byte(0))
    {
        // End:0x47
        if(VertSB.bWindowVisible || bAutoScrollbar)
        {
            MaxWidth = WinWidth - VertSB.WinWidth;            
        }
        else
        {
            MaxWidth = WinWidth;
        }        
    }
    else
    {
        MaxWidth = WrapWidth;
    }
    L.bRowDirty = false;
    N = UWindowDynamicTextRow(L.Next);
    // End:0xD0
    if((N == none) || N.WrapParent != L)
    {
        // End:0xD0
        if((GetWrapPos(C, L, MaxWidth)) == -1)
        {
            return;
        }
    }
    RemoveWrap(L);
    CurrentRow = L;
    J0xE6:

    // End:0x130 [Loop If]
    if(true)
    {
        WrapPos = GetWrapPos(C, CurrentRow, MaxWidth);
        // End:0x117
        if(WrapPos == -1)
        {
            // [Explicit Break]
            goto J0x130;
        }
        CurrentRow = SplitRowAt(CurrentRow, WrapPos);
        // [Loop Continue]
        goto J0xE6;
    }
    J0x130:

    return;
}

function float DrawTextLine(Canvas C, UWindowDynamicTextRow L, float Y)
{
    local float X, W, H;

    // End:0x86
    if(bHCenter)
    {
        TextAreaTextSize(C, L.Text, W, H);
        // End:0x6A
        if(VertSB.bWindowVisible)
        {
            X = byte(bool(((WinWidth - VertSB.WinWidth) - W) / byte(2)));            
        }
        else
        {
            X = byte(bool((WinWidth - W) / byte(2)));
        }        
    }
    else
    {
        X = 2.0000000;
    }
    TextAreaClipText(C, X, Y, L.Text);
    return DefaultTextHeight;
    return;
}

function int GetWrapPos(Canvas C, UWindowDynamicTextRow L, float MaxWidth)
{
    local float W, H, LineWidth, NextWordWidth;
    local string Input, NextWord;
    local int WordsThisRow, WrapPos;

    TextAreaTextSize(C, L.Text, W, H);
    // End:0x38
    if(W <= MaxWidth)
    {
        return -1;
    }
    Input = L.Text;
    WordsThisRow = 0;
    LineWidth = 0.0000000;
    WrapPos = 0;
    NextWord = "";
    J0x6D:

    // End:0x115 [Loop If]
    if((Input != "") || NextWord != "")
    {
        // End:0xBD
        if(NextWord == "")
        {
            RemoveNextWord(Input, NextWord);
            TextAreaTextSize(C, NextWord, NextWordWidth, H);
        }
        // End:0xE9
        if((WordsThisRow > 0) && (LineWidth + NextWordWidth) > MaxWidth)
        {
            return WrapPos;            
        }
        else
        {
            WrapPos += Len(NextWord);
            LineWidth += NextWordWidth;
            NextWord = "";
            WordsThisRow++;
        }
        // [Loop Continue]
        goto J0x6D;
    }
    return -1;
    return;
}

function UWindowDynamicTextRow SplitRowAt(UWindowDynamicTextRow L, int SplitPos)
{
    local UWindowDynamicTextRow N;

    N = UWindowDynamicTextRow(L.InsertAfter(RowClass));
    // End:0x4A
    if(L.WrapParent == none)
    {
        N.WrapParent = L;        
    }
    else
    {
        N.WrapParent = L.WrapParent;
    }
    N.Text = Mid(L.Text, SplitPos);
    L.Text = Left(L.Text, SplitPos);
    return N;
    return;
}

function RemoveNextWord(out string Text, out string NextWord)
{
    local int I;

    I = InStr(Text, " ");
    // End:0x35
    if(I == -1)
    {
        NextWord = Text;
        Text = "";        
    }
    else
    {
        J0x35:

        // End:0x54 [Loop If]
        if(Mid(Text, I, 1) == " ")
        {
            I++;
            // [Loop Continue]
            goto J0x35;
        }
        NextWord = Left(Text, I);
        Text = Mid(Text, I);
    }
    return;
}

function RemoveWrap(UWindowDynamicTextRow L)
{
    local UWindowDynamicTextRow N;

    N = UWindowDynamicTextRow(L.Next);
    J0x19:

    // End:0x96 [Loop If]
    if((N != none) && N.WrapParent == L)
    {
        L.Text = L.Text $ N.Text;
        N.Remove();
        N = UWindowDynamicTextRow(L.Next);
        // [Loop Continue]
        goto J0x19;
    }
    return;
}

defaultproperties
{
    bScrollOnResize=true
    TextColor=(R=255,G=255,B=255,A=0)
    RowClass=Class'UWindow.UWindowDynamicTextRow'
    bNoKeyboard=true
}