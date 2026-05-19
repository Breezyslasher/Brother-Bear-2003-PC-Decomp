class UWindowProgressBar extends UWindowWindow;

const BlockWidth = 7;

var float Percent;

function SetPercent(float NewPercent)
{
    Percent = NewPercent;
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local float BlockX, BlockW;

    DrawMiscBevel(C, 0.0000000, 0.0000000, WinWidth, WinHeight, LookAndFeel.Misc, 2);
    C.DrawColor.R = 192;
    C.DrawColor.G = 192;
    C.DrawColor.B = 192;
    DrawStretchedTextureSegment(C, byte(LookAndFeel.MiscBevelL[2].W), byte(LookAndFeel.MiscBevelT[2].H), (WinWidth - byte(LookAndFeel.MiscBevelL[2].W)) - byte(LookAndFeel.MiscBevelR[2].W), (WinHeight - byte(LookAndFeel.MiscBevelT[2].H)) - byte(LookAndFeel.MiscBevelB[2].H), 0.0000000, 0.0000000, 1.0000000, 1.0000000, Texture'UWindow.WhiteTexture');
    C.DrawColor.R = 0;
    C.DrawColor.G = 0;
    C.DrawColor.B = bool(255);
    BlockX = byte(LookAndFeel.MiscBevelL[2].W + 1);
    J0x194:

    // End:0x2CA [Loop If]
    if(BlockX < (byte(1 + LookAndFeel.MiscBevelL[2].W) + ((Percent * (((WinWidth - byte(LookAndFeel.MiscBevelL[2].W)) - byte(LookAndFeel.MiscBevelR[2].W)) - byte(2))) / byte(100))))
    {
        BlockW = byte(Min(7, bool(((WinWidth - byte(LookAndFeel.MiscBevelR[2].W)) - BlockX) - byte(1))));
        DrawStretchedTextureSegment(C, BlockX, byte(LookAndFeel.MiscBevelT[2].H + 1), BlockW, ((WinHeight - byte(LookAndFeel.MiscBevelT[2].H)) - byte(LookAndFeel.MiscBevelB[2].H)) - byte(1), 0.0000000, 0.0000000, 1.0000000, 1.0000000, Texture'UWindow.WhiteTexture');
        BlockX += byte(7 + 1);
        // [Loop Continue]
        goto J0x194;
    }
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    return;
}
