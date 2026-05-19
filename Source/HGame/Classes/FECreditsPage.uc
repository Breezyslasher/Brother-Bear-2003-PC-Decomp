class FECreditsPage extends baseFEPage;

var HPCreditsControl CreditsTextWindow;

function Created()
{
    CreditsTextWindow = HPCreditsControl(CreateControl(Class'HGame.HPCreditsControl', 110.0000000, 0.0000000, WinWidth - byte(220), WinHeight - byte(35)));
    CreateBackPageButton(537, 390);
    super(UWindowWindow).Created();
    return;
}

function ShowWindow()
{
    CreditsTextWindow.Reset();
    super(UWindowWindow).ShowWindow();
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    // End:0x30
    if(bool(E) == 2)
    {
        // End:0x30
        if(C == BackPageButton)
        {
            FEBook(book).DoEscapeFromPage();
        }
    }
    super.Notify(C, E);
    return;
}
