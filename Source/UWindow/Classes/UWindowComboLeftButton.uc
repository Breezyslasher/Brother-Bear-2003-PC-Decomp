class UWindowComboLeftButton extends UWindowButton;

function BeforePaint(Canvas C, float X, float Y)
{
    LookAndFeel.Combo_SetupLeftButton(self);
    return;
}

function LMouseDown(float X, float Y)
{
    local int I;

    super(UWindowWindow).LMouseDown(X, Y);
    // End:0x8F
    if(!bDisabled)
    {
        I = UWindowComboControl(OwnerWindow).GetSelectedIndex();
        I--;
        // End:0x76
        if(I < 0)
        {
            I = UWindowComboControl(OwnerWindow).List.Items.Count() - 1;
        }
        UWindowComboControl(OwnerWindow).SetSelectedIndex(I);
    }
    return;
}

defaultproperties
{
    bNoKeyboard=true
}