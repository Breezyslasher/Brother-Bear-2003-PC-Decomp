class UWindowComboRightButton extends UWindowButton;

function BeforePaint(Canvas C, float X, float Y)
{
    LookAndFeel.Combo_SetupRightButton(self);
    return;
}

function LMouseDown(float X, float Y)
{
    local int I;

    super(UWindowWindow).LMouseDown(X, Y);
    // End:0x8C
    if(!bDisabled)
    {
        I = UWindowComboControl(OwnerWindow).GetSelectedIndex();
        I++;
        // End:0x73
        if(I >= UWindowComboControl(OwnerWindow).List.Items.Count())
        {
            I = 0;
        }
        UWindowComboControl(OwnerWindow).SetSelectedIndex(I);
    }
    return;
}

defaultproperties
{
    bNoKeyboard=true
}