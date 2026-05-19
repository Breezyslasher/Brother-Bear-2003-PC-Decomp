class UWindowTabControl extends UWindowListControl;

var UWindowTabControlLeftButton LeftButton;
var UWindowTabControlRightButton RightButton;
var UWindowTabControlTabArea TabArea;
var UWindowTabControlItem SelectedTab;
var bool bMultiLine;
var bool bSelectNearestTabOnRemove;

function Created()
{
    super.Created();
    SelectedTab = none;
    TabArea = UWindowTabControlTabArea(CreateWindow(Class'UWindow.UWindowTabControlTabArea', 0.0000000, 0.0000000, ((WinWidth - LookAndFeel.Size_ScrollbarWidth) - LookAndFeel.Size_ScrollbarWidth) - byte(10), LookAndFeel.Size_TabAreaHeight + LookAndFeel.Size_TabAreaOverhangHeight));
    TabArea.bAlwaysOnTop = true;
    LeftButton = UWindowTabControlLeftButton(CreateWindow(Class'UWindow.UWindowTabControlLeftButton', WinWidth - byte(20), 0.0000000, 10.0000000, 12.0000000));
    RightButton = UWindowTabControlRightButton(CreateWindow(Class'UWindow.UWindowTabControlRightButton', WinWidth - byte(10), 0.0000000, 10.0000000, 12.0000000));
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    TabArea.WinTop = 0.0000000;
    TabArea.WinLeft = 0.0000000;
    // End:0x48
    if(bMultiLine)
    {
        TabArea.WinWidth = WinWidth;        
    }
    else
    {
        TabArea.WinWidth = ((WinWidth - LookAndFeel.Size_ScrollbarWidth) - LookAndFeel.Size_ScrollbarWidth) - byte(10);
    }
    TabArea.LayoutTabs(C);
    WinHeight = (LookAndFeel.Size_TabAreaHeight * byte(TabArea.TabRows)) + LookAndFeel.Size_TabAreaOverhangHeight;
    TabArea.WinHeight = WinHeight;
    super(UWindowDialogControl).BeforePaint(C, X, Y);
    return;
}

function SetMultiLine(bool InMultiLine)
{
    bMultiLine = InMultiLine;
    // End:0x37
    if(bMultiLine)
    {
        LeftButton.HideWindow();
        RightButton.HideWindow();        
    }
    else
    {
        LeftButton.ShowWindow();
        RightButton.ShowWindow();
    }
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local Region R;
    local Texture t;

    t = GetLookAndFeelTexture();
    R = LookAndFeel.TabBackground;
    DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, WinWidth, LookAndFeel.Size_TabAreaHeight * byte(TabArea.TabRows), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
    return;
}

function UWindowTabControlItem AddTab(string Caption)
{
    local UWindowTabControlItem I;

    I = UWindowTabControlItem(Items.Append(ListClass));
    I.Owner = self;
    I.SetCaption(Caption);
    // End:0x59
    if(SelectedTab == none)
    {
        SelectedTab = I;
    }
    return I;
    return;
}

function UWindowTabControlItem InsertTab(UWindowTabControlItem BeforeTab, string Caption)
{
    local UWindowTabControlItem I;

    I = UWindowTabControlItem(BeforeTab.InsertBefore(ListClass));
    I.Owner = self;
    I.SetCaption(Caption);
    // End:0x59
    if(SelectedTab == none)
    {
        SelectedTab = I;
    }
    return I;
    return;
}

function GotoTab(UWindowTabControlItem NewSelected, optional bool bByUser)
{
    // End:0x2C
    if((SelectedTab != NewSelected) && bByUser)
    {
        LookAndFeel.PlayMenuSound(self, 5);
    }
    SelectedTab = NewSelected;
    TabArea.bShowSelected = true;
    return;
}

function UWindowTabControlItem GetTab(string Caption)
{
    local UWindowTabControlItem I;

    I = UWindowTabControlItem(Items.Next);
    J0x19:

    // End:0x5E [Loop If]
    if(I != none)
    {
        // End:0x42
        if(I.Caption == Caption)
        {
            return I;
        }
        I = UWindowTabControlItem(I.Next);
        // [Loop Continue]
        goto J0x19;
    }
    return none;
    return;
}

function DeleteTab(UWindowTabControlItem Tab)
{
    local UWindowTabControlItem NextTab, PrevTab;

    NextTab = UWindowTabControlItem(Tab.Next);
    PrevTab = UWindowTabControlItem(Tab.Prev);
    Tab.Remove();
    // End:0xA1
    if(SelectedTab == Tab)
    {
        // End:0x88
        if(bSelectNearestTabOnRemove)
        {
            Tab = NextTab;
            // End:0x7A
            if(Tab == none)
            {
                Tab = PrevTab;
            }
            GotoTab(Tab);            
        }
        else
        {
            GotoTab(UWindowTabControlItem(Items.Next));
        }
    }
    return;
}

defaultproperties
{
    ListClass=Class'UWindow.UWindowTabControlItem'
}