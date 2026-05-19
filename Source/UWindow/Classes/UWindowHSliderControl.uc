class UWindowHSliderControl extends UWindowDialogControl;

var float MinValue;
var float MaxValue;
var float Value;
var int step;
var float SliderWidth;
var float SliderDrawX;
var float SliderDrawY;
var float TrackStart;
var float TrackWidth;
var bool bSliding;
var bool bNoSlidingNotify;

function Created()
{
    super.Created();
    SliderWidth = WinWidth / byte(2);
    TrackWidth = 4.0000000;
    return;
}

function SetRange(float Min, float Max, int NewStep)
{
    MinValue = Min;
    MaxValue = Max;
    step = NewStep;
    Value = CheckValue(Value);
    return;
}

function float GetValue()
{
    return Value;
    return;
}

function SetValue(float NewValue, optional bool bNoNotify)
{
    local float OldValue;

    OldValue = Value;
    Value = CheckValue(NewValue);
    // End:0x40
    if((Value != OldValue) && !bNoNotify)
    {
        Notify(1);
    }
    return;
}

function float CheckValue(float Test)
{
    local float TempF, NewValue;

    NewValue = Test;
    // End:0x44
    if(step != 0)
    {
        TempF = NewValue / byte(step);
        NewValue = byte(bool(TempF + 0.5000000) * step);
    }
    // End:0x5E
    if(NewValue < MinValue)
    {
        NewValue = MinValue;
    }
    // End:0x78
    if(NewValue > MaxValue)
    {
        NewValue = MaxValue;
    }
    return NewValue;
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H;

    super.BeforePaint(C, X, Y);
    TextSize(C, Text, W, H);
    WinHeight = H + byte(1);
    switch(Align)
    {
        // End:0x6A
        case 0:
            SliderDrawX = WinWidth - SliderWidth;
            TextX = 0.0000000;
            // End:0xC8
            break;
        // End:0x8F
        case 1:
            SliderDrawX = 0.0000000;
            TextX = WinWidth - W;
            // End:0xC8
            break;
        // End:0xC5
        case 2:
            SliderDrawX = (WinWidth - SliderWidth) / byte(2);
            TextX = (WinWidth - W) / byte(2);
            // End:0xC8
            break;
        // End:0xFFFF
        default:
            break;
    }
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
    DrawStretchedTextureSegment(C, SliderDrawX, SliderDrawY, SliderWidth, byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    DrawUpBevel(C, TrackStart, SliderDrawY - byte(4), TrackWidth, 10.0000000, t);
    return;
}

function LMouseUp(float X, float Y)
{
    super(UWindowWindow).LMouseUp(X, Y);
    // End:0x21
    if(bNoSlidingNotify)
    {
        Notify(1);
    }
    return;
}

function LMouseDown(float X, float Y)
{
    super(UWindowWindow).LMouseDown(X, Y);
    // End:0x4E
    if((X >= TrackStart) && X <= (TrackStart + TrackWidth))
    {
        bSliding = true;
        Root.CaptureMouse();
    }
    // End:0x9E
    if((X < TrackStart) && X > SliderDrawX)
    {
        // End:0x8F
        if(step != 0)
        {
            SetValue(Value - byte(step));            
        }
        else
        {
            SetValue(Value - byte(1));
        }
    }
    // End:0xFC
    if((X > (TrackStart + TrackWidth)) && X < (SliderDrawX + SliderWidth))
    {
        // End:0xED
        if(step != 0)
        {
            SetValue(Value + byte(step));            
        }
        else
        {
            SetValue(Value + byte(1));
        }
    }
    return;
}

function MouseMove(float X, float Y)
{
    super.MouseMove(X, Y);
    // End:0x62
    if(bSliding && bMouseDown)
    {
        SetValue((((X - SliderDrawX) / (SliderWidth - TrackWidth)) * (MaxValue - MinValue)) + MinValue, bNoSlidingNotify);        
    }
    else
    {
        bSliding = false;
    }
    return;
}

function KeyDown(int Key, float X, float Y)
{
    local PlayerPawn p;

    p = GetPlayerOwner();
    switch(Key)
    {
        // End:0x55
        case bool(p.37):
            // End:0x43
            if(step != 0)
            {
                SetValue(Value - byte(step));                
            }
            else
            {
                SetValue(Value - byte(1));
            }
            // End:0xEC
            break;
        // End:0x97
        case bool(p.39):
            // End:0x85
            if(step != 0)
            {
                SetValue(Value + byte(step));                
            }
            else
            {
                SetValue(Value + byte(1));
            }
            // End:0xEC
            break;
        // End:0xB4
        case bool(p.36):
            SetValue(MinValue);
            // End:0xEC
            break;
        // End:0xD1
        case bool(p.35):
            SetValue(MaxValue);
            // End:0xEC
            break;
        // End:0xFFFF
        default:
            super.KeyDown(Key, X, Y);
            // End:0xEC
            break;
            break;
    }
    return;
}
