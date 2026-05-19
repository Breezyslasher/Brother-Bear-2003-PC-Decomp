class HPMenuOptionEditBox extends UWindowEditBox;

function Created()
{
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local float W, H, TextY;

    C.Font = Root.Fonts[Font];
    TextSize(C, "A", W, H);
    TextY = (WinHeight - H) / byte(2);
    TextSize(C, Left(Value, CaretOffset), W, H);
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    // End:0xD8
    if((W + Offset) < byte(0))
    {
        Offset = -W;
    }
    // End:0x121
    if((W + Offset) > (WinWidth - byte(2)))
    {
        Offset = (WinWidth - byte(2)) - W;
        // End:0x121
        if(Offset > byte(0))
        {
            Offset = 0.0000000;
        }
    }
    C.DrawColor = TextColor;
    // End:0x1ED
    if(bAllSelected)
    {
        DrawStretchedTexture(C, Offset + byte(1), TextY, W, H, Texture'UWindow.WhiteTexture');
        C.DrawColor.R = bool(255 ^ bool(C.DrawColor.R));
        C.DrawColor.G = bool(255 ^ bool(C.DrawColor.G));
        C.DrawColor.B = bool(255 ^ bool(C.DrawColor.B));
    }
    ClippingRegion.H += 5;
    ClipText(C, Offset + byte(11), TextY, Value);
    // End:0x23D
    if(!bHasKeyboardFocus || !bCanEdit)
    {
        bShowCaret = false;        
    }
    else
    {
        // End:0x29C
        if((GetLevel().TimeSeconds > (LastDrawTime + 0.3000000)) || GetLevel().TimeSeconds < LastDrawTime)
        {
            LastDrawTime = GetLevel().TimeSeconds;
            bShowCaret = !bShowCaret;
        }
    }
    // End:0x2C8
    if(bShowCaret)
    {
        ClipText(C, (Offset + W) - byte(1), TextY, "|");
    }
    return;
}
