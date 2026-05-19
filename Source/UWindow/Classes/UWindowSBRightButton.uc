class UWindowSBRightButton extends UWindowButton;

var float NextClickTime;

function Created()
{
    bNoKeyboard = true;
    super.Created();
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    LookAndFeel.SB_SetupRightButton(self);
    return;
}

function LMouseDown(float X, float Y)
{
    super(UWindowWindow).LMouseDown(X, Y);
    // End:0x1B
    if(bDisabled)
    {
        return;
    }
    UWindowHScrollBar(ParentWindow).Scroll(UWindowHScrollBar(ParentWindow).ScrollAmount);
    NextClickTime = GetLevel().TimeSeconds + 0.5000000;
    return;
}

function Tick(float Delta)
{
    // End:0x75
    if((bMouseDown && NextClickTime > byte(0)) && NextClickTime < GetLevel().TimeSeconds)
    {
        UWindowHScrollBar(ParentWindow).Scroll(UWindowHScrollBar(ParentWindow).ScrollAmount);
        NextClickTime = GetLevel().TimeSeconds + 0.1000000;
    }
    // End:0x8B
    if(!bMouseDown)
    {
        NextClickTime = 0.0000000;
    }
    return;
}
