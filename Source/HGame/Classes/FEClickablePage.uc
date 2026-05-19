class FEClickablePage extends baseFEPage;

struct TextEventButtonInfo
{
    var bool bInUse;
    var UWindowButton Button;
    var name nameEvent;
};

var TextEventButtonInfo TextEventButtons[20];
var ClickablePageDirector ClickablePageDir;
var name HilitedNameEvent;
var UWindowButton ClickableButton;
var UWindowButton NextPageButton;
var Sound soundBottomRO;
var Sound soundBottomClick;
var Hero playerHero;
var bool bEverythingDisabled;

function DrawScreenMouse(Canvas Canvas, int nCurrX, int nCurrY)
{
    local float Scale;

    // End:0x0D
    if(ClickablePageDir == none)
    {
        return;
    }
    // End:0x23
    if(!ClickablePageDir.bUse2DCursor)
    {
        return;
    }
    // End:0x39
    if(!ClickablePageDir.bActive)
    {
        return;
    }
    // End:0x4D
    if(ClickablePageDir.bStoryBook)
    {
        return;
    }
    Scale = Root.GUIScale;
    Canvas.SetPos(byte(nCurrX) * Scale, byte(nCurrY) * Scale);
    Canvas.DrawIcon(ClickablePageDir.GetCursorTexture(), ClickablePageDir.GetCursorScale());
    return;
}

function DisableAllButtons()
{
    local int I;

    ClickableButton.bDisabled = true;
    NextPageButton.bDisabled = true;
    I = 0;
    J0x29:

    // End:0x5B [Loop If]
    if(I < 20)
    {
        TextEventButtons[I].Button.bDisabled = true;
        I++;
        // [Loop Continue]
        goto J0x29;
    }
    ClickableButton.ToolTip("");
    NextPageButton.ToolTip("");
    I = 0;
    J0x84:

    // End:0xB6 [Loop If]
    if(I < 20)
    {
        TextEventButtons[I].Button.ToolTip("");
        I++;
        // [Loop Continue]
        goto J0x84;
    }
    Root.DisableMouse();
    ClickablePageDir.DisableEverything();
    ClearRollover();
    bEverythingDisabled = true;
    return;
}

function EnableAllButtons()
{
    local int I;

    ClickableButton.bDisabled = false;
    NextPageButton.bDisabled = false;
    Root.EnableMouse();
    ClickablePageDir.EnableEverything();
    I = 0;
    J0x47:

    // End:0x8D [Loop If]
    if(I < 20)
    {
        // End:0x83
        if(TextEventButtons[I].bInUse)
        {
            TextEventButtons[I].Button.bDisabled = false;
        }
        I++;
        // [Loop Continue]
        goto J0x47;
    }
    bEverythingDisabled = false;
    return;
}

function GoToTheNextPage()
{
    local int localPageIndex;

    // End:0x0D
    if(ClickablePageDir == none)
    {
        return;
    }
    localPageIndex = ClickablePageDir.PageIndex;
    // End:0x41
    if(ClickablePageDir.ClickableEvent[localPageIndex] == 'None')
    {
        return;
    }
    // End:0x61
    if(ClickablePageDir.ClickableEvent[localPageIndex] == 'None')
    {
        return;
    }
    // End:0x87
    if(ClickablePageDir.PageIndex < 15)
    {
        ClickablePageDir.PageIndex += 1;
    }
    DisableAllButtons();
    ClickablePageDir.TriggerEvent(ClickablePageDir.ClickableEvent[localPageIndex], none, none);
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    local int I;
    local bool bClickHandledByDirector;

    // End:0xE3
    if(bool(E) == 12)
    {
        // End:0x48
        if((C == NextPageButton) && !NextPageButton.bDisabled)
        {
            SetRollover(NextPageButton, textureReturnRO, soundBottomRO, true);
        }
        I = 0;
        J0x4F:

        // End:0xE0 [Loop If]
        if(I < 20)
        {
            // End:0xD6
            if(((C == TextEventButtons[I].Button) && !TextEventButtons[I].Button.bDisabled) && TextEventButtons[I].bInUse)
            {
                HilitedNameEvent = TextEventButtons[I].nameEvent;
                Root.bShowMouseSparkle = true;
                // [Explicit Break]
                goto J0xE0;
            }
            I++;
            // [Loop Continue]
            goto J0x4F;
        }
        J0xE0:
        
    }
    else
    {
        // End:0x1C4
        if(bool(E) == 9)
        {
            // End:0x11B
            if((C == NextPageButton) && !NextPageButton.bDisabled)
            {
                ClearRollover();
            }
            // End:0x1C1
            if(FEBook(book).curPage == self)
            {
                I = 0;
                J0x13B:

                // End:0x1C1 [Loop If]
                if(I < 20)
                {
                    // End:0x1B7
                    if(((C == TextEventButtons[I].Button) && !TextEventButtons[I].Button.bDisabled) && TextEventButtons[I].bInUse)
                    {
                        HilitedNameEvent = 'None';
                        Root.bShowMouseSparkle = false;
                        // [Explicit Break]
                        goto J0x1C1;
                    }
                    I++;
                    // [Loop Continue]
                    goto J0x13B;
                }
            }
            J0x1C1:
            
        }
        else
        {
            // End:0x269
            if(bool(E) == 8)
            {
                I = 0;
                J0x1D8:

                // End:0x269 [Loop If]
                if(I < 20)
                {
                    // End:0x25F
                    if(((C == TextEventButtons[I].Button) && !TextEventButtons[I].Button.bDisabled) && TextEventButtons[I].bInUse)
                    {
                        HilitedNameEvent = TextEventButtons[I].nameEvent;
                        Root.bShowMouseSparkle = true;
                        // [Explicit Break]
                        goto J0x269;
                    }
                    I++;
                    // [Loop Continue]
                    goto J0x1D8;
                }
            }
        }
    }
    J0x269:

    // End:0x37A
    if(bool(E) == 2)
    {
        // End:0x2A1
        if((C == NextPageButton) && !NextPageButton.bDisabled)
        {
            GoToTheNextPage();
        }
        bClickHandledByDirector = false;
        // End:0x2CA
        if(ClickablePageDir != none)
        {
            bClickHandledByDirector = ClickablePageDir.OnMouseClick();
        }
        // End:0x37A
        if(!bClickHandledByDirector)
        {
            I = 0;
            J0x2DC:

            // End:0x37A [Loop If]
            if(I < 20)
            {
                // End:0x370
                if(((C == TextEventButtons[I].Button) && !TextEventButtons[I].Button.bDisabled) && TextEventButtons[I].bInUse)
                {
                    // End:0x370
                    if(ClickablePageDir != none)
                    {
                        HilitedNameEvent = 'None';
                        ClickablePageDir.TriggerEvent(TextEventButtons[I].nameEvent, none, none);
                    }
                }
                I++;
                // [Loop Continue]
                goto J0x2DC;
            }
        }
    }
    return;
}

function SetClickablePageDirector()
{
    playerHero = Hero(HPConsole(Root.Console).Viewport.Actor);
    ClickablePageDir = playerHero.ClickablePageDir;
    return;
}

function Created()
{
    local int I;

    SetClickablePageDirector();
    ClickableButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 0.0000000, 0.0000000, 8.0000000, 8.0000000));
    ClickableButton.SetText("");
    ClickableButton.ToolTipString = "";
    ClickableButton.DownSound = soundBottomClick;
    NextPageButton = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 560.0000000, 420.0000000, 64.0000000, 64.0000000));
    NextPageButton.ToolTipString = "";
    NextPageButton.DownTexture = NextPageButton.OverTexture;
    NextPageButton.DisabledTexture = NextPageButton.UpTexture;
    NextPageButton.DownSound = soundBottomClick;
    I = 0;
    J0xF6:

    // End:0x1A2 [Loop If]
    if(I < 20)
    {
        TextEventButtons[I].Button = UWindowButton(CreateControl(Class'UWindow.UWindowButton', 0.0000000, 0.0000000, 8.0000000, 8.0000000));
        TextEventButtons[I].Button.SetText("");
        TextEventButtons[I].Button.ToolTipString = "";
        TextEventButtons[I].bInUse = false;
        TextEventButtons[I].nameEvent = 'None';
        I++;
        // [Loop Continue]
        goto J0xF6;
    }
    super(UWindowWindow).Created();
    return;
}

function ResetClickableButtonPos(float X, float Y, string Str)
{
    ClickableButton.WinLeft = X;
    ClickableButton.WinTop = Y;
    ClickableButton.ToolTipString = "  ";
    return;
}

function PreSwitchPage()
{
    SetClickablePageDirector();
    Root.bShowMouseSparkle = false;
    super.PreSwitchPage();
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    super(UWindowWindow).BeforePaint(C, X, Y);
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    local Actor FocusedActor;
    local float mX, mY, GUIScale;

    FocusedActor = ClickablePageDir.FocusedActor;
    Root.GetMouseXY(mX, mY);
    GUIScale = Root.GUIScale;
    ClickablePageDir.GetCursorEndLocation(byte(Canvas.SizeX), byte(Canvas.SizeY), mX, mY, GUIScale, bEverythingDisabled);
    ResetClickableButtonPos(-100.0000000, -100.0000000, "  ");
    // End:0xD3
    if(ClickablePageDir.FocusedActor != none)
    {
        ResetClickableButtonPos(mX, mY, string(ClickablePageDir.FocusedActor.Name));
    }
    // End:0x114
    if(playerHero.bIsCaptured || (FocusedActor != none) && HPawn(FocusedActor).bClickableClicked)
    {
        DisableAllButtons();        
    }
    else
    {
        EnableAllButtons();
    }
    super.Paint(Canvas, X, Y);
    return;
}

function SetTextEventButton(int nLeft, int nTop, int nWidth, int nHeight, name nameEvent)
{
    local int I;

    I = 0;
    J0x07:

    // End:0xE0 [Loop If]
    if(I < 20)
    {
        // End:0xD6
        if(TextEventButtons[I].bInUse == false)
        {
            TextEventButtons[I].Button.WinLeft = byte(nLeft);
            TextEventButtons[I].Button.WinTop = byte(nTop);
            TextEventButtons[I].Button.WinWidth = byte(nWidth);
            TextEventButtons[I].Button.WinHeight = byte(nHeight);
            TextEventButtons[I].bInUse = true;
            TextEventButtons[I].nameEvent = nameEvent;
            // [Explicit Break]
            goto J0xE0;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0xE0:

    return;
}

function ClearTextEventButtons(bool bDisable)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x6B [Loop If]
    if(I < 20)
    {
        TextEventButtons[I].bInUse = false;
        TextEventButtons[I].nameEvent = 'None';
        // End:0x61
        if(bDisable)
        {
            TextEventButtons[I].Button.bDisabled = true;
        }
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

defaultproperties
{
    soundBottomRO=Sound'HPSounds.menu_sfx.GUI_Esc_Rollover4'
    soundBottomClick=Sound'HPSounds.menu_sfx.GUI_Esc_Click5'
}