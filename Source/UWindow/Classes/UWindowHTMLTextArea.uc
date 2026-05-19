class UWindowHTMLTextArea extends UWindowDynamicTextArea
    config;

var Color TextColor;
var Color BGColor;
var Color LinkColor;
var Color ALinkColor;
var float LastBlinkTime;
var bool bShowBlink;
var bool bReleased;

function SetHTML(string HTML)
{
    Clear();
    ReplaceText(HTML, Chr(13) $ Chr(10), " ");
    ReplaceText(HTML, Chr(13), " ");
    ReplaceText(HTML, Chr(10), " ");
    AddText(HTML);
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super.BeforePaint(C, X, Y);
    Cursor = Root.NormalCursor;
    return;
}

function Paint(Canvas C, float X, float Y)
{
    C.DrawColor = BGColor;
    DrawStretchedTexture(C, 0.0000000, 0.0000000, WinWidth, WinHeight, Texture'UWindow.WhiteTexture');
    super.Paint(C, X, Y);
    bReleased = false;
    return;
}

function Click(float X, float Y)
{
    super(UWindowWindow).Click(X, Y);
    bReleased = true;
    return;
}

function ProcessURL(string URL)
{
    LogInternal(("Clicked Link: >>" $ URL) $ "<<");
    // End:0x58
    if(Left(URL, 7) ~= "mailto:")
    {
        GetPlayerOwner().ConsoleCommand("start " $ URL);
    }
    // End:0x8F
    if(Left(URL, 7) ~= "http://")
    {
        GetPlayerOwner().ConsoleCommand("start " $ URL);
    }
    // End:0xC5
    if(Left(URL, 6) ~= "ftp://")
    {
        GetPlayerOwner().ConsoleCommand("start " $ URL);
    }
    // End:0xFE
    if(Left(URL, 9) ~= "telnet://")
    {
        GetPlayerOwner().ConsoleCommand("start " $ URL);
    }
    // End:0x137
    if(Left(URL, 9) ~= "gopher://")
    {
        GetPlayerOwner().ConsoleCommand("start " $ URL);
    }
    // End:0x172
    if(Left(URL, 4) ~= "www.")
    {
        GetPlayerOwner().ConsoleCommand("start http://" $ URL);
    }
    // End:0x1AF
    if(Left(URL, 4) ~= "ftp.")
    {
        GetPlayerOwner().ConsoleCommand("start ftp://" $ URL);        
    }
    else
    {
        // End:0x1D3
        if(Left(URL, 9) ~= "unreal://")
        {
            LaunchUnrealURL(URL);
        }
    }
    return;
}

function OverURL(string URL)
{
    return;
}

function LaunchUnrealURL(string URL)
{
    GetPlayerOwner().ClientTravel(URL, 0, false);
    return;
}

function TextAreaTextSize(Canvas C, string Text, out float W, out float H)
{
    ReplaceText(Text, "&nbsp;", " ");
    ReplaceText(Text, "&gt;", ">");
    ReplaceText(Text, "&lt;", "<");
    ReplaceText(Text, "&amp;", "&");
    TextSize(C, Text, W, H);
    return;
}

function TextAreaClipText(Canvas C, float DrawX, float DrawY, coerce string Text, optional bool bCheckHotKey)
{
    ReplaceText(Text, "&nbsp;", " ");
    ReplaceText(Text, "&gt;", ">");
    ReplaceText(Text, "&lt;", "<");
    ReplaceText(Text, "&amp;", "&");
    ClipText(C, DrawX, DrawY, Text, bCheckHotKey);
    return;
}

function WrapRow(Canvas C, UWindowDynamicTextRow L)
{
    local HTMLStyle CurrentStyle;
    local UWindowHTMLTextRow R;
    local string Input, LeftText, HTML, RightText;

    super.WrapRow(C, L);
    R = UWindowHTMLTextRow(L);
    J0x20:

    // End:0x188 [Loop If]
    if((R != none) && (R == L) || R.WrapParent == L)
    {
        R.DisplayString = "";
        R.StyleString = "";
        CurrentStyle = R.StartStyle;
        Input = R.Text;
        J0xA0:

        // End:0x16C [Loop If]
        if(Input != "")
        {
            ParseHTML(Input, LeftText, HTML, RightText);
            // End:0x13E
            if((LeftText != "") || R.DisplayString == "")
            {
                R.DisplayString = R.DisplayString $ LeftText;
                R.StyleString = R.StyleString $ (WriteStyleText(CurrentStyle, Len(LeftText)));
            }
            ProcessInlineHTML(HTML, CurrentStyle);
            SetCanvasStyle(C, CurrentStyle);
            Input = RightText;
            // [Loop Continue]
            goto J0xA0;
        }
        R = UWindowHTMLTextRow(R.Next);
        // [Loop Continue]
        goto J0x20;
    }
    return;
}

function float DrawTextLine(Canvas C, UWindowDynamicTextRow L, float Y)
{
    local float X, W, H, MouseX, MouseY;

    local HTMLStyle CurrentStyle;
    local float RowHeight;
    local Color OldColor;
    local int StylePos, DisplayPos, I;
    local string S;

    RowHeight = 0.0000000;
    CurrentStyle = UWindowHTMLTextRow(L).StartStyle;
    // End:0xB0
    if(CurrentStyle.bCenter)
    {
        W = CalcHTMLTextWidth(C, L.Text, CurrentStyle);
        // End:0x94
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
    // End:0xFF
    if(GetEntryLevel().TimeSeconds > (LastBlinkTime + 0.5000000))
    {
        bShowBlink = !bShowBlink;
        LastBlinkTime = GetEntryLevel().TimeSeconds;
    }
    // End:0x12C
    if(UWindowHTMLTextRow(L).DisplayString == "")
    {
        SetCanvasStyle(C, CurrentStyle);        
    }
    else
    {
        J0x12C:

        // End:0x3D4 [Loop If]
        if(DisplayPos < Len(UWindowHTMLTextRow(L).DisplayString))
        {
            I = ReadStyleText(UWindowHTMLTextRow(L).StyleString, StylePos, CurrentStyle);
            S = Mid(UWindowHTMLTextRow(L).DisplayString, DisplayPos, I);
            DisplayPos += I;
            SetCanvasStyle(C, CurrentStyle);
            TextAreaTextSize(C, S, W, H);
            // End:0x1E9
            if(H > RowHeight)
            {
                RowHeight = H;
            }
            // End:0x2C7
            if(CurrentStyle.bLink)
            {
                GetMouseXY(MouseX, MouseY);
                // End:0x2C7
                if((((X < MouseX) && (X + W) > MouseX) && Y < MouseY) && (Y + H) > MouseY)
                {
                    Cursor = Root.HandCursor;
                    OverURL(CurrentStyle.LinkDestination);
                    // End:0x2C7
                    if(bMouseDown || bReleased)
                    {
                        // End:0x2B3
                        if(bReleased)
                        {
                            ProcessURL(CurrentStyle.LinkDestination);
                            bReleased = false;                            
                        }
                        else
                        {
                            C.DrawColor = ALinkColor;
                        }
                    }
                }
            }
            // End:0x343
            if(CurrentStyle.BGColor != BGColor)
            {
                OldColor = C.DrawColor;
                C.DrawColor = CurrentStyle.BGColor;
                DrawStretchedTexture(C, X, Y, W, H, Texture'UWindow.WhiteTexture');
                C.DrawColor = OldColor;
            }
            // End:0x378
            if(!CurrentStyle.bBlink || bShowBlink)
            {
                TextAreaClipText(C, X, Y, S);
            }
            // End:0x3C5
            if(CurrentStyle.bLink || CurrentStyle.bUnderline)
            {
                DrawStretchedTexture(C, X, (Y + H) - byte(1), W, 1.0000000, Texture'UWindow.WhiteTexture');
            }
            X += W;
            // [Loop Continue]
            goto J0x12C;
        }
    }
    // End:0x3F8
    if(RowHeight == byte(0))
    {
        TextAreaTextSize(C, "A", W, RowHeight);
    }
    return RowHeight;
    return;
}

function UWindowDynamicTextRow SplitRowAt(UWindowDynamicTextRow L, int SplitPos)
{
    local UWindowDynamicTextRow N;
    local HTMLStyle CurrentStyle;

    N = super.SplitRowAt(L, SplitPos);
    UWindowHTMLTextRow(N).EndStyle = UWindowHTMLTextRow(L).EndStyle;
    CurrentStyle = UWindowHTMLTextRow(L).StartStyle;
    HTMLUpdateStyle(L.Text, CurrentStyle);
    UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
    UWindowHTMLTextRow(N).StartStyle = CurrentStyle;
    return N;
    return;
}

function RemoveWrap(UWindowDynamicTextRow L)
{
    local UWindowDynamicTextRow N;

    N = UWindowDynamicTextRow(L.Next);
    J0x19:

    // End:0x81 [Loop If]
    if((N != none) && N.WrapParent == L)
    {
        UWindowHTMLTextRow(L).EndStyle = UWindowHTMLTextRow(N).EndStyle;
        N = UWindowDynamicTextRow(N.Next);
        // [Loop Continue]
        goto J0x19;
    }
    super.RemoveWrap(L);
    return;
}

function int GetWrapPos(Canvas C, UWindowDynamicTextRow L, float MaxWidth)
{
    local float W, LineWidth, NextWordWidth;
    local string Input, NextWord;
    local int WordsThisRow, WrapPos;
    local HTMLStyle CurrentStyle;

    CurrentStyle = UWindowHTMLTextRow(L).StartStyle;
    // End:0x47
    if((CalcHTMLTextWidth(C, L.Text, CurrentStyle)) <= MaxWidth)
    {
        return -1;
    }
    Input = L.Text;
    WordsThisRow = 0;
    LineWidth = 0.0000000;
    WrapPos = 0;
    NextWord = "";
    CurrentStyle = UWindowHTMLTextRow(L).StartStyle;
    J0x95:

    // End:0x13E [Loop If]
    if((Input != "") || NextWord != "")
    {
        // End:0xE6
        if(NextWord == "")
        {
            RemoveNextWord(Input, NextWord);
            NextWordWidth = CalcHTMLTextWidth(C, NextWord, CurrentStyle);
        }
        // End:0x112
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
        goto J0x95;
    }
    return -1;
    return;
}

function RemoveNextWord(out string Text, out string NextWord)
{
    local int I;
    local bool bInsideTag;
    local string Ch;

    bInsideTag = false;
    I = 0;
    J0x0F:

    // End:0x84 [Loop If]
    if(I < Len(Text))
    {
        Ch = Mid(Text, I, 1);
        // End:0x48
        if(Ch == ">")
        {
            bInsideTag = false;
        }
        // End:0x5D
        if(Ch == "<")
        {
            bInsideTag = true;
        }
        // End:0x7A
        if((Ch == " ") && !bInsideTag)
        {
            // [Explicit Break]
            goto J0x84;
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    J0x84:

    // End:0xA3 [Loop If]
    if(Mid(Text, I, 1) == " ")
    {
        I++;
        // [Loop Continue]
        goto J0x84;
    }
    NextWord = Left(Text, I);
    Text = Mid(Text, I);
    return;
}

function UWindowDynamicTextRow AddText(string NewLine)
{
    local string Input, Output, LeftText, RightText, HTML, temp;

    local int I;
    local UWindowDynamicTextRow L;
    local HTMLStyle CurrentStyle, StartStyle;

    // End:0xB4
    if(List.Last == List)
    {
        CurrentStyle.BulletLevel = 0;
        CurrentStyle.LinkDestination = "";
        CurrentStyle.TextColor = TextColor;
        CurrentStyle.BGColor = BGColor;
        CurrentStyle.bCenter = bHCenter;
        CurrentStyle.bLink = false;
        CurrentStyle.bUnderline = false;
        CurrentStyle.bNoBR = false;
        CurrentStyle.bHeading = false;
        CurrentStyle.bBold = false;
        CurrentStyle.bBlink = false;        
    }
    else
    {
        CurrentStyle = UWindowHTMLTextRow(List.Last).EndStyle;
    }
    StartStyle = CurrentStyle;
    I = InStr(NewLine, "\\n");
    J0xF2:

    // End:0x141 [Loop If]
    if(I != -1)
    {
        NewLine = (Left(NewLine, I) $ "<br>") $ Mid(NewLine, I + 2);
        I = InStr(NewLine, "\\n");
        // [Loop Continue]
        goto J0xF2;
    }
    Input = NewLine;
    Output = "";
    J0x154:

    // End:0x8E9 [Loop If]
    if(Input != "")
    {
        ParseHTML(Input, LeftText, HTML, RightText);
        switch(GetTag(HTML))
        {
            // End:0x240
            case "P":
                // End:0x1F2
                if((Output $ LeftText) != "")
                {
                    L = super.AddText(Output $ LeftText);
                    Output = "";
                    UWindowHTMLTextRow(L).StartStyle = StartStyle;
                    UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
                }
                StartStyle = CurrentStyle;
                L = super.AddText("");
                UWindowHTMLTextRow(L).StartStyle = StartStyle;
                UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
                // End:0x8DB
                break;
            // End:0x2A7
            case "BR":
                L = super.AddText(Output $ LeftText);
                Output = "";
                UWindowHTMLTextRow(L).StartStyle = StartStyle;
                UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
                StartStyle = CurrentStyle;
                // End:0x8DB
                break;
            // End:0x3CD
            case "BODY":
                temp = GetOption(HTML, "BGCOLOR=");
                // End:0x308
                if(temp != "")
                {
                    BGColor = ParseColor(temp);
                    CurrentStyle.BGColor = BGColor;
                    StartStyle.BGColor = BGColor;
                }
                temp = GetOption(HTML, "LINK=");
                // End:0x33D
                if(temp != "")
                {
                    LinkColor = ParseColor(temp);
                }
                temp = GetOption(HTML, "ALINK=");
                // End:0x373
                if(temp != "")
                {
                    ALinkColor = ParseColor(temp);
                }
                temp = GetOption(HTML, "TEXT=");
                // End:0x3B8
                if(temp != "")
                {
                    TextColor = ParseColor(temp);
                    CurrentStyle.TextColor = TextColor;
                }
                Output = Output $ LeftText;
                // End:0x8DB
                break;
            // End:0x458
            case "CENTER":
                // End:0x43D
                if((Output $ LeftText) != "")
                {
                    L = super.AddText(Output $ LeftText);
                    Output = "";
                    UWindowHTMLTextRow(L).StartStyle = StartStyle;
                    UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
                }
                CurrentStyle.bCenter = true;
                StartStyle = CurrentStyle;
                // End:0x8DB
                break;
            // End:0x4D1
            case "/CENTER":
                L = super.AddText(Output $ LeftText);
                Output = "";
                UWindowHTMLTextRow(L).StartStyle = StartStyle;
                UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
                CurrentStyle.bCenter = false;
                StartStyle = CurrentStyle;
                // End:0x8DB
                break;
            // End:0x558
            case "H1":
                // End:0x53D
                if((Output $ LeftText) != "")
                {
                    L = super.AddText(Output $ LeftText);
                    Output = "";
                    UWindowHTMLTextRow(L).StartStyle = StartStyle;
                    UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
                }
                CurrentStyle.bHeading = true;
                StartStyle = CurrentStyle;
                // End:0x8DB
                break;
            // End:0x5CD
            case "/H1":
                L = super.AddText(Output $ LeftText);
                Output = "";
                UWindowHTMLTextRow(L).StartStyle = StartStyle;
                UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
                CurrentStyle.bHeading = false;
                StartStyle = CurrentStyle;
                // End:0x8DB
                break;
            // End:0x66A
            case "FONT":
                Output = (Output $ LeftText) $ HTML;
                temp = GetOption(HTML, "COLOR=");
                // End:0x62A
                if(temp != "")
                {
                    CurrentStyle.TextColor = ParseColor(temp);
                }
                temp = GetOption(HTML, "BGCOLOR=");
                // End:0x667
                if(temp != "")
                {
                    CurrentStyle.BGColor = ParseColor(temp);
                }
                // End:0x8DB
                break;
            // End:0x6B0
            case "/FONT":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.TextColor = TextColor;
                CurrentStyle.BGColor = BGColor;
                // End:0x8DB
                break;
            // End:0x6DF
            case "B":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bBold = true;
                // End:0x8DB
                break;
            // End:0x70F
            case "/B":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bBold = false;
                // End:0x8DB
                break;
            // End:0x73E
            case "U":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bUnderline = true;
                // End:0x8DB
                break;
            // End:0x76E
            case "/U":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bUnderline = false;
                // End:0x8DB
                break;
            // End:0x7BA
            case "A":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bLink = true;
                CurrentStyle.LinkDestination = GetOption(HTML, "HREF=");
                // End:0x8DB
                break;
            // End:0x7F7
            case "/A":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bLink = false;
                CurrentStyle.LinkDestination = "";
                // End:0x8DB
                break;
            // End:0x829
            case "NOBR":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bNoBR = true;
                // End:0x8DB
                break;
            // End:0x85C
            case "/NOBR":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bNoBR = false;
                // End:0x8DB
                break;
            // End:0x88F
            case "BLINK":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bBlink = true;
                // End:0x8DB
                break;
            // End:0x8C3
            case "/BLINK":
                Output = (Output $ LeftText) $ HTML;
                CurrentStyle.bBlink = false;
                // End:0x8DB
                break;
            // End:0xFFFF
            default:
                Output = Output $ LeftText;
                // End:0x8DB
                break;
                break;
        }
        Input = RightText;
        // [Loop Continue]
        goto J0x154;
    }
    L = super.AddText(Output);
    UWindowHTMLTextRow(L).StartStyle = StartStyle;
    UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
    return L;
    return;
}

function ParseHTML(string Input, out string LeftText, out string HTML, out string RightText)
{
    local int I;

    I = InStr(Input, "<");
    // End:0x3C
    if(I == -1)
    {
        LeftText = Input;
        HTML = "";
        RightText = "";
        return;
    }
    LeftText = Left(Input, I);
    HTML = Mid(Input, I);
    I = InStr(HTML, ">");
    // End:0x89
    if(I == -1)
    {
        RightText = "";
        return;
    }
    RightText = Mid(HTML, I + 1);
    HTML = Left(HTML, I + 1);
    return;
}

function float CalcHTMLTextWidth(Canvas C, string Text, out HTMLStyle CurrentStyle)
{
    local string Input, LeftText, HTML, RightText;
    local float W, H, Width;

    Width = 0.0000000;
    Input = Text;
    J0x16:

    // End:0x90 [Loop If]
    if(Input != "")
    {
        ParseHTML(Input, LeftText, HTML, RightText);
        SetCanvasStyle(C, CurrentStyle);
        TextAreaTextSize(C, LeftText, W, H);
        Width += W;
        ProcessInlineHTML(HTML, CurrentStyle);
        Input = RightText;
        // [Loop Continue]
        goto J0x16;
    }
    return Width;
    return;
}

function ProcessInlineHTML(string HTML, out HTMLStyle CurrentStyle)
{
    local string temp;

    // End:0x0E
    if(HTML == "")
    {
        return;
    }
    switch(GetTag(HTML))
    {
        // End:0x32
        case "H1":
            CurrentStyle.bHeading = true;
            // End:0x217
            break;
        // End:0x4A
        case "/H1":
            CurrentStyle.bHeading = false;
            // End:0x217
            break;
        // End:0xCE
        case "FONT":
            temp = GetOption(HTML, "COLOR=");
            // End:0x8E
            if(temp != "")
            {
                CurrentStyle.TextColor = ParseColor(temp);
            }
            temp = GetOption(HTML, "BGCOLOR=");
            // End:0xCB
            if(temp != "")
            {
                CurrentStyle.BGColor = ParseColor(temp);
            }
            // End:0x217
            break;
        // End:0xFB
        case "/FONT":
            CurrentStyle.TextColor = TextColor;
            CurrentStyle.BGColor = BGColor;
            // End:0x217
            break;
        // End:0x111
        case "B":
            CurrentStyle.bBold = true;
            // End:0x217
            break;
        // End:0x128
        case "/B":
            CurrentStyle.bBold = false;
            // End:0x217
            break;
        // End:0x13E
        case "U":
            CurrentStyle.bUnderline = true;
            // End:0x217
            break;
        // End:0x155
        case "/U":
            CurrentStyle.bUnderline = false;
            // End:0x217
            break;
        // End:0x188
        case "A":
            CurrentStyle.bLink = true;
            CurrentStyle.LinkDestination = GetOption(HTML, "HREF=");
            // End:0x217
            break;
        // End:0x1AC
        case "/A":
            CurrentStyle.bLink = false;
            CurrentStyle.LinkDestination = "";
            // End:0x217
            break;
        // End:0x1C5
        case "NOBR":
            CurrentStyle.bNoBR = true;
            // End:0x217
            break;
        // End:0x1DF
        case "/NOBR":
            CurrentStyle.bNoBR = false;
            // End:0x217
            break;
        // End:0x1F9
        case "BLINK":
            CurrentStyle.bBlink = true;
            // End:0x217
            break;
        // End:0x214
        case "/BLINK":
            CurrentStyle.bBlink = false;
            // End:0x217
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function HTMLUpdateStyle(string Input, out HTMLStyle CurrentStyle)
{
    local string LeftText, HTML, RightText;

    J0x00:
    // End:0x44 [Loop If]
    if(Input != "")
    {
        ParseHTML(Input, LeftText, HTML, RightText);
        ProcessInlineHTML(HTML, CurrentStyle);
        Input = RightText;
        // [Loop Continue]
        goto J0x00;
    }
    return;
}

function string GetOption(string HTML, string Option)
{
    local int I, J;
    local string S;

    I = InStr(Caps(HTML), Caps(Option));
    // End:0xD3
    if((I == 1) || Mid(HTML, I - 1, 1) == " ")
    {
        S = Mid(HTML, I + Len(Option));
        J = FirstMatching(InStr(S, ">"), InStr(S, " "));
        S = Left(S, J);
        // End:0xA6
        if(Left(S, 1) == "\"")
        {
            S = Mid(S, 1);
        }
        // End:0xCD
        if(Right(S, 1) == "\"")
        {
            S = Left(S, Len(S) - 1);
        }
        return S;
    }
    return "";
    return;
}

function string GetTag(string HTML)
{
    local int I;

    // End:0x0F
    if(HTML == "")
    {
        return "";
    }
    HTML = Mid(HTML, 1);
    I = FirstMatching(InStr(HTML, ">"), InStr(HTML, " "));
    // End:0x57
    if(I == -1)
    {
        return Caps(HTML);        
    }
    else
    {
        return Caps(Left(HTML, I));
    }
    return;
}

function Color ParseColor(string S)
{
    local Color C;

    // End:0x1E
    if(Left(S, 1) == "#")
    {
        S = Mid(S, 1);
    }
    C.R = bool((bool(16) * (GetHexDigit(Mid(S, 0, 1)))) + (GetHexDigit(Mid(S, 1, 1))));
    C.G = bool((bool(16) * (GetHexDigit(Mid(S, 2, 1)))) + (GetHexDigit(Mid(S, 3, 1))));
    C.B = bool((bool(16) * (GetHexDigit(Mid(S, 4, 1)))) + (GetHexDigit(Mid(S, 5, 1))));
    return C;
    return;
}

function int GetHexDigit(string D)
{
    switch(Caps(D))
    {
        // End:0x11
        case "0":
            return 0;
        // End:0x19
        case "1":
            return 1;
        // End:0x22
        case "2":
            return 2;
        // End:0x2B
        case "3":
            return 3;
        // End:0x34
        case "4":
            return 4;
        // End:0x3D
        case "5":
            return 5;
        // End:0x46
        case "6":
            return 6;
        // End:0x4F
        case "7":
            return 7;
        // End:0x58
        case "8":
            return 8;
        // End:0x61
        case "9":
            return 9;
        // End:0x6A
        case "A":
            return 10;
        // End:0x73
        case "B":
            return 11;
        // End:0x7C
        case "C":
            return 12;
        // End:0x85
        case "D":
            return 13;
        // End:0x8E
        case "E":
            return 14;
        // End:0x97
        case "F":
            return 15;
        // End:0xFFFF
        default:
            return 0;
            break;
    }
    return;
}

function int FirstMatching(int I, int J)
{
    // End:0x15
    if(I == -1)
    {
        return J;
    }
    // End:0x2D
    if(J == -1)
    {
        return I;        
    }
    else
    {
        return Min(I, J);
    }
    return;
}

function SetCanvasStyle(Canvas C, HTMLStyle CurrentStyle)
{
    // End:0x25
    if(CurrentStyle.bLink)
    {
        C.DrawColor = LinkColor;        
    }
    else
    {
        C.DrawColor = CurrentStyle.TextColor;
    }
    // End:0x6F
    if(CurrentStyle.bHeading)
    {
        C.Font = Root.Fonts[3];        
    }
    else
    {
        // End:0x9F
        if(CurrentStyle.bBold)
        {
            C.Font = Root.Fonts[1];            
        }
        else
        {
            C.Font = Root.Fonts[0];
        }
    }
    return;
}

function string WriteStyleText(HTMLStyle CurrentStyle, int CharCount)
{
    local string Pad, temp, Output;

    Pad = "0000";
    temp = string(CharCount);
    Output = Left(Pad, 4 - Len(temp)) $ temp;
    temp = string(Len(CurrentStyle.LinkDestination));
    Output = ((Output $ Left(Pad, 4 - Len(temp))) $ temp) $ CurrentStyle.LinkDestination;
    temp = string(CurrentStyle.TextColor.R);
    Output = (Output $ Left(Pad, 3 - Len(temp))) $ temp;
    temp = string(CurrentStyle.TextColor.G);
    Output = (Output $ Left(Pad, 3 - Len(temp))) $ temp;
    temp = string(CurrentStyle.TextColor.B);
    Output = (Output $ Left(Pad, 3 - Len(temp))) $ temp;
    temp = string(CurrentStyle.BGColor.R);
    Output = (Output $ Left(Pad, 3 - Len(temp))) $ temp;
    temp = string(CurrentStyle.BGColor.G);
    Output = (Output $ Left(Pad, 3 - Len(temp))) $ temp;
    temp = string(CurrentStyle.BGColor.B);
    Output = (Output $ Left(Pad, 3 - Len(temp))) $ temp;
    // End:0x205
    if(CurrentStyle.bCenter)
    {
        Output = Output $ "T";        
    }
    else
    {
        Output = Output $ "F";
    }
    // End:0x236
    if(CurrentStyle.bLink)
    {
        Output = Output $ "T";        
    }
    else
    {
        Output = Output $ "F";
    }
    // End:0x267
    if(CurrentStyle.bUnderline)
    {
        Output = Output $ "T";        
    }
    else
    {
        Output = Output $ "F";
    }
    // End:0x298
    if(CurrentStyle.bNoBR)
    {
        Output = Output $ "T";        
    }
    else
    {
        Output = Output $ "F";
    }
    // End:0x2C9
    if(CurrentStyle.bHeading)
    {
        Output = Output $ "T";        
    }
    else
    {
        Output = Output $ "F";
    }
    // End:0x2FA
    if(CurrentStyle.bBold)
    {
        Output = Output $ "T";        
    }
    else
    {
        Output = Output $ "F";
    }
    // End:0x32B
    if(CurrentStyle.bBlink)
    {
        Output = Output $ "T";        
    }
    else
    {
        Output = Output $ "F";
    }
    return Output;
    return;
}

function int ReadStyleText(string StyleString, out int StylePos, out HTMLStyle CurrentStyle)
{
    local string temp;
    local int CharCount, I;

    CharCount = int(Mid(StyleString, StylePos, 4));
    StylePos += 4;
    I = int(Mid(StyleString, StylePos, 4));
    StylePos += 4;
    CurrentStyle.LinkDestination = Mid(StyleString, StylePos, I);
    StylePos += I;
    CurrentStyle.TextColor.R = bool(int(Mid(StyleString, StylePos, 3)));
    StylePos += 3;
    CurrentStyle.TextColor.G = bool(int(Mid(StyleString, StylePos, 3)));
    StylePos += 3;
    CurrentStyle.TextColor.B = bool(int(Mid(StyleString, StylePos, 3)));
    StylePos += 3;
    CurrentStyle.BGColor.R = bool(int(Mid(StyleString, StylePos, 3)));
    StylePos += 3;
    CurrentStyle.BGColor.G = bool(int(Mid(StyleString, StylePos, 3)));
    StylePos += 3;
    CurrentStyle.BGColor.B = bool(int(Mid(StyleString, StylePos, 3)));
    StylePos += 3;
    CurrentStyle.bCenter = Mid(StyleString, StylePos++, 1) == "T";
    CurrentStyle.bLink = Mid(StyleString, StylePos++, 1) == "T";
    CurrentStyle.bUnderline = Mid(StyleString, StylePos++, 1) == "T";
    CurrentStyle.bNoBR = Mid(StyleString, StylePos++, 1) == "T";
    CurrentStyle.bHeading = Mid(StyleString, StylePos++, 1) == "T";
    CurrentStyle.bBold = Mid(StyleString, StylePos++, 1) == "T";
    CurrentStyle.bBlink = Mid(StyleString, StylePos++, 1) == "T";
    return CharCount;
    return;
}

defaultproperties
{
    TextColor=(R=255,G=255,B=255,A=0)
    LinkColor=(R=255,G=0,B=0,A=0)
    ALinkColor=(R=0,G=0,B=255,A=0)
    bTopCentric=true
    bAutoScrollbar=true
    bVariableRowHeight=true
    RowClass=Class'UWindow.UWindowHTMLTextRow'
    bIgnoreLDoubleClick=true
}