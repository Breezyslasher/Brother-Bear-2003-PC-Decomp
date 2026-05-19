class UWindowSBDownButton extends UWindowButton;

var float NextClickTime;

function Created()
{
    bNoKeyboard = true;
    super.Created();
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    LookAndFeel.SB_SetupDownButton(self);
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
    UWindowVScrollBar(ParentWindow).Scroll(UWindowVScrollBar(ParentWindow).ScrollAmount);
    NextClickTime = Root.GetPlayerOwner().Level.TimeSeconds + 0.5000000;
    return;
}

function Tick(float Delta)
{
    // End:0x99
    if((bMouseDown && NextClickTime > byte(0)) && NextClickTime < Root.GetPlayerOwner().Level.TimeSeconds)
    {
        UWindowVScrollBar(ParentWindow).Scroll(UWindowVScrollBar(ParentWindow).ScrollAmount);
        NextClickTime = Root.GetPlayerOwner().Level.TimeSeconds + 0.1000000;
    }
    // End:0xAF
    if(!bMouseDown)
    {
        NextClickTime = 0.0000000;
    }
    return;
}
