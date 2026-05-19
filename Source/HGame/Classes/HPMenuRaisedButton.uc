class HPMenuRaisedButton extends UWindowButton;

var int textOffsetX;

function Created()
{
    super.Created();
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H;

    WinWidth = 180.0000000;
    WinHeight = 32.0000000;
    TextSize(C, Text, W, H);
    TextY = (WinHeight - H) / byte(2);
    switch(Align)
    {
        // End:0x62
        case 0:
            TextX = byte(textOffsetX);
            // End:0xA6
            break;
        // End:0x84
        case 1:
            TextX = (WinWidth - W) - byte(textOffsetX);
            // End:0xA6
            break;
        // End:0xA3
        case 2:
            TextX = (WinWidth - W) / byte(2);
            // End:0xA6
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function Paint(Canvas C, float X, float Y)
{
    super.Paint(C, X, Y);
    return;
}

defaultproperties
{
    textOffsetX=11
}