class HPMenuOptionHSlider extends UWindowHSliderControl;

var Texture Image;
var Texture overImage;
var Texture knobImage;
var float fSliderOffsetX;

function Created()
{
    super.Created();
    SliderWidth = 150.0000000;
    Image = Texture(DynamicLoadObject("Bears_Interface.Controls.SliderBar", Class'Engine.Texture'));
    overImage = Texture(DynamicLoadObject("Bears_Interface.Controls.SliderBarRO", Class'Engine.Texture'));
    knobImage = Texture(DynamicLoadObject("Bears_Interface.Controls.SliderThumb", Class'Engine.Texture'));
    WinHeight = 32.0000000;
    fSliderOffsetX = 2.0000000;
    TrackWidth = 27.0000000;
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H;

    TextSize(C, Text, W, H);
    SliderDrawX = fSliderOffsetX + (WinWidth - SliderWidth);
    TextX = (SliderDrawX - W) - byte(23);
    SliderDrawY = (WinHeight - byte(2)) / byte(2);
    TextY = (WinHeight - H) / byte(2);
    TrackStart = SliderDrawX + ((SliderWidth - TrackWidth) * ((Value - MinValue) / (MaxValue - MinValue)));
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local Texture t;
    local Region R;

    t = GetLookAndFeelTexture();
    // End:0x8B
    if(Text != "")
    {
        C.DrawColor = TextColor;
        ClipText(C, TextX, TextY, Text);
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
    }
    R = LookAndFeel.HLine;
    DrawClippedTexture(C, SliderDrawX - fSliderOffsetX, 0.0000000, Image);
    // End:0xEA
    if(MouseIsOver())
    {
        DrawClippedTexture(C, SliderDrawX - fSliderOffsetX, 0.0000000, overImage);
    }
    DrawClippedTexture(C, TrackStart, 0.0000000, knobImage);
    return;
}
