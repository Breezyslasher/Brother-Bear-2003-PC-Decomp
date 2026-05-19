class UWindowPageControl extends UWindowTabControl;

function ResolutionChanged(float W, float H)
{
    local UWindowPageControlPage I;

    I = UWindowPageControlPage(Items.Next);
    J0x19:

    // End:0x87 [Loop If]
    if(I != none)
    {
        // End:0x6B
        if((I.Page != none) && I != SelectedTab)
        {
            I.Page.ResolutionChanged(W, H);
        }
        I = UWindowPageControlPage(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    // End:0xB9
    if(SelectedTab != none)
    {
        UWindowPageControlPage(SelectedTab).Page.ResolutionChanged(W, H);
    }
    return;
}

function NotifyQuitUnreal()
{
    local UWindowPageControlPage I;

    I = UWindowPageControlPage(Items.Next);
    J0x19:

    // End:0x6C [Loop If]
    if(I != none)
    {
        // End:0x50
        if(I.Page != none)
        {
            I.Page.NotifyQuitUnreal();
        }
        I = UWindowPageControlPage(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    return;
}

function NotifyBeforeLevelChange()
{
    local UWindowPageControlPage I;

    I = UWindowPageControlPage(Items.Next);
    J0x19:

    // End:0x6C [Loop If]
    if(I != none)
    {
        // End:0x50
        if(I.Page != none)
        {
            I.Page.NotifyBeforeLevelChange();
        }
        I = UWindowPageControlPage(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    return;
}

function NotifyAfterLevelChange()
{
    local UWindowPageControlPage I;

    I = UWindowPageControlPage(Items.Next);
    J0x19:

    // End:0x6C [Loop If]
    if(I != none)
    {
        // End:0x50
        if(I.Page != none)
        {
            I.Page.NotifyAfterLevelChange();
        }
        I = UWindowPageControlPage(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    return;
}

function GetDesiredDimensions(out float W, out float H)
{
    local float MaxW, MaxH, TW, TH;
    local UWindowPageControlPage I;

    MaxW = 0.0000000;
    MaxH = 0.0000000;
    I = UWindowPageControlPage(Items.Next);
    J0x2F:

    // End:0xC0 [Loop If]
    if(I != none)
    {
        // End:0x70
        if(I.Page != none)
        {
            I.Page.GetDesiredDimensions(TW, TH);
        }
        // End:0x8A
        if(TW > MaxW)
        {
            MaxW = TW;
        }
        // End:0xA4
        if(TH > MaxH)
        {
            MaxH = TH;
        }
        I = UWindowPageControlPage(I.Next);
        // [Loop Continue]
        goto J0x2F;
    }
    W = MaxW;
    H = MaxH + TabArea.WinHeight;
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float OldWinHeight;
    local UWindowPageControlPage I;

    OldWinHeight = WinHeight;
    super.BeforePaint(C, X, Y);
    WinHeight = OldWinHeight;
    I = UWindowPageControlPage(Items.Next);
    J0x44:

    // End:0x89 [Loop If]
    if(I != none)
    {
        LookAndFeel.Tab_SetTabPageSize(self, I.Page);
        I = UWindowPageControlPage(I.Next);
        // [Loop Continue]
        goto J0x44;
    }
    return;
}

function Paint(Canvas C, float X, float Y)
{
    super.Paint(C, X, Y);
    LookAndFeel.Tab_DrawTabPageArea(self, C, UWindowPageControlPage(SelectedTab).Page);
    return;
}

function UWindowPageControlPage AddPage(string Caption, Class<UWindowPageWindow> PageClass, optional name ObjectName)
{
    local UWindowPageControlPage p;

    p = UWindowPageControlPage(AddTab(Caption));
    p.Page = UWindowPageWindow(CreateWindow(PageClass, 0.0000000, TabArea.WinHeight - byte(LookAndFeel.TabSelectedM.H - LookAndFeel.TabUnselectedM.H), WinWidth, WinHeight - (TabArea.WinHeight - byte(LookAndFeel.TabSelectedM.H - LookAndFeel.TabUnselectedM.H)),,, ObjectName));
    p.Page.OwnerTab = p;
    // End:0x106
    if(p != SelectedTab)
    {
        p.Page.HideWindow();        
    }
    else
    {
        // End:0x15B
        if((UWindowPageControlPage(SelectedTab) != none) && WindowIsVisible())
        {
            UWindowPageControlPage(SelectedTab).Page.ShowWindow();
            UWindowPageControlPage(SelectedTab).Page.BringToFront();
        }
    }
    return p;
    return;
}

function UWindowPageControlPage InsertPage(UWindowPageControlPage BeforePage, string Caption, Class<UWindowPageWindow> PageClass, optional name ObjectName)
{
    local UWindowPageControlPage p;

    // End:0x1C
    if(BeforePage == none)
    {
        return AddPage(Caption, PageClass);
    }
    p = UWindowPageControlPage(InsertTab(BeforePage, Caption));
    p.Page = UWindowPageWindow(CreateWindow(PageClass, 0.0000000, TabArea.WinHeight - byte(LookAndFeel.TabSelectedM.H - LookAndFeel.TabUnselectedM.H), WinWidth, WinHeight - (TabArea.WinHeight - byte(LookAndFeel.TabSelectedM.H - LookAndFeel.TabUnselectedM.H)),,, ObjectName));
    p.Page.OwnerTab = p;
    // End:0x127
    if(p != SelectedTab)
    {
        p.Page.HideWindow();        
    }
    else
    {
        // End:0x17C
        if((UWindowPageControlPage(SelectedTab) != none) && WindowIsVisible())
        {
            UWindowPageControlPage(SelectedTab).Page.ShowWindow();
            UWindowPageControlPage(SelectedTab).Page.BringToFront();
        }
    }
    return p;
    return;
}

function UWindowPageControlPage GetPage(string Caption)
{
    return UWindowPageControlPage(GetTab(Caption));
    return;
}

function DeletePage(UWindowPageControlPage p)
{
    p.Page.Close(true);
    p.Page.HideWindow();
    DeleteTab(p);
    return;
}

function Close(optional bool bByParent)
{
    local UWindowPageControlPage I;

    I = UWindowPageControlPage(Items.Next);
    J0x19:

    // End:0x6D [Loop If]
    if(I != none)
    {
        // End:0x51
        if(I.Page != none)
        {
            I.Page.Close(true);
        }
        I = UWindowPageControlPage(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    super(UWindowWindow).Close(bByParent);
    return;
}

function GotoTab(UWindowTabControlItem NewSelected, optional bool bByUser)
{
    local UWindowPageControlPage I;

    super.GotoTab(NewSelected, bByUser);
    I = UWindowPageControlPage(Items.Next);
    J0x2A:

    // End:0x78 [Loop If]
    if(I != none)
    {
        // End:0x5C
        if(I != NewSelected)
        {
            I.Page.HideWindow();
        }
        I = UWindowPageControlPage(I.Next);
        // [Loop Continue]
        goto J0x2A;
    }
    // End:0xA5
    if(UWindowPageControlPage(NewSelected) != none)
    {
        UWindowPageControlPage(NewSelected).Page.ShowWindow();
    }
    return;
}

function UWindowPageControlPage FirstPage()
{
    return UWindowPageControlPage(Items.Next);
    return;
}

defaultproperties
{
    ListClass=Class'UWindow.UWindowPageControlPage'
}