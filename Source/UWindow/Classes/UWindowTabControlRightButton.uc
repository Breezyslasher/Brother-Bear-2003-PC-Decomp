class UWindowTabControlRightButton extends UWindowButton;

function BeforePaint(Canvas C, float X, float Y)
{
    LookAndFeel.Tab_SetupRightButton(self);
    return;
}

function LMouseDown(float X, float Y)
{
    super(UWindowWindow).LMouseDown(X, Y);
    // End:0x39
    if(!bDisabled)
    {
        UWindowTabControl(ParentWindow).TabArea.TabOffset++;
    }
    return;
}

defaultproperties
{
    bNoKeyboard=true
}