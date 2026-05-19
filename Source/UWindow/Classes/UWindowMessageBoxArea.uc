class UWindowMessageBoxArea extends UWindowWindow;

var string Message;

function float GetHeight(Canvas C)
{
    local float TW, TH, H;
    local int L;
    local float OldWinHeight;

    OldWinHeight = WinHeight;
    WinHeight = 1000.0000000;
    C.Font = Root.Fonts[0];
    TextSize(C, "A", TW, TH);
    L = WrapClipText(C, 0.0000000, 0.0000000, Message,,,, true);
    H = TH * byte(L);
    WinHeight = OldWinHeight;
    return H;
    return;
}

function Paint(Canvas C, float X, float Y)
{
    C.Font = Root.Fonts[0];
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    WrapClipText(C, 0.0000000, 0.0000000, Message);
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    return;
}
