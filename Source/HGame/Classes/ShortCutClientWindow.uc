class ShortCutClientWindow extends UWindowDialogClientWindow;

var ShortCutBrowser browser;

function Created()
{
    local string curToken;
    local int I;

    super(UWindowWindow).Created();
    browser = ShortCutBrowser(CreateWindow(Class'HGame.ShortCutBrowser', 0.0000000, 0.0000000, WinWidth, WinHeight));
    browser.AddList("Levels", ShortCutListLevels(CreateWindow(Class'HGame.ShortCutListLevels', 0.0000000, 16.0000000, WinWidth, WinHeight - byte(14))));
    browser.AddList("Bookmarks", ShortCutListBookmarks(CreateWindow(Class'HGame.ShortCutListBookmarks', 0.0000000, 16.0000000, WinWidth, WinHeight - byte(14))));
    browser.AddList("Sounds", ShortCutListSounds(CreateWindow(Class'HGame.ShortCutListSounds', 0.0000000, 16.0000000, WinWidth, WinHeight - byte(14))));
    I = 0;
    curToken = GetPlayerOwner().GetGameStateMasterListToken(0);
    J0x111:

    // End:0x151 [Loop If]
    if(curToken != "")
    {
        browser.AddGameState(curToken);
        curToken = GetPlayerOwner().GetGameStateMasterListToken(++I);
        // [Loop Continue]
        goto J0x111;
    }
    browser.UpdateCurrentGameStateSelection();
    return;
}

function Activated()
{
    // End:0x1A
    if(browser != none)
    {
        browser.Activated();
    }
    return;
}

function Resized()
{
    super(UWindowWindow).Resized();
    browser.WinWidth = WinWidth;
    browser.WinHeight = WinHeight;
    browser.Resized();
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    super.Paint(Canvas, X, Y);
    browser.Paint(Canvas, X, Y);
    return;
}
