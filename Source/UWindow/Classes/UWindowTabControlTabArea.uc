class UWindowTabControlTabArea extends UWindowWindow
    config;

var int TabOffset;
var bool bShowSelected;
var UWindowTabControlItem FirstShown;
var bool bDragging;
var UWindowTabControlItem DragTab;
var int TabRows;
var globalconfig bool bArrangeRowsLikeTimHates;
var float UnFlashTime;
var bool bFlashShown;

function Created()
{
    TabOffset = 0;
    super.Created();
    return;
}

function SizeTabsSingleLine(Canvas C)
{
    local UWindowTabControlItem I, Selected, LastHidden;
    local int Count, TabCount;
    local float ItemX, W, H;
    local bool bHaveMore;

    ItemX = LookAndFeel.Size_TabXOffset;
    TabCount = 0;
    I = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
    J0x42:

    // End:0xF3 [Loop If]
    if(I != none)
    {
        LookAndFeel.Tab_GetTabSize(self, C, RemoveAmpersand(I.Caption), W, H);
        I.TabWidth = W;
        I.TabHeight = H + byte(1);
        I.TabTop = 0.0000000;
        I.RowNumber = 0;
        TabCount++;
        I = UWindowTabControlItem(I.Next);
        // [Loop Continue]
        goto J0x42;
    }
    Selected = UWindowTabControl(ParentWindow).SelectedTab;
    J0x10C:

    // End:0x2F5 [Loop If]
    if(true)
    {
        ItemX = LookAndFeel.Size_TabXOffset;
        Count = 0;
        LastHidden = none;
        FirstShown = none;
        I = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
        J0x160:

        // End:0x233 [Loop If]
        if(I != none)
        {
            // End:0x19C
            if(Count < TabOffset)
            {
                I.TabLeft = -1.0000000;
                LastHidden = I;                
            }
            else
            {
                // End:0x1B2
                if(FirstShown == none)
                {
                    FirstShown = I;
                }
                I.TabLeft = ItemX;
                // End:0x1FB
                if((I.TabLeft + I.TabWidth) >= (WinWidth + byte(5)))
                {
                    bHaveMore = true;
                }
                ItemX += I.TabWidth;
            }
            Count++;
            I = UWindowTabControlItem(I.Next);
            // [Loop Continue]
            goto J0x160;
        }
        // End:0x27B
        if(((TabOffset > 0) && LastHidden != none) && (LastHidden.TabWidth + byte(5)) < (WinWidth - ItemX))
        {
            TabOffset--;            
        }
        else
        {
            // End:0x2EF
            if((((bShowSelected && TabOffset < (TabCount - 1)) && Selected != none) && Selected != FirstShown) && (Selected.TabLeft + Selected.TabWidth) > (WinWidth - byte(5)))
            {
                TabOffset++;                
            }
            else
            {
                // [Explicit Break]
                goto J0x2F5;
            }
        }
        // [Loop Continue]
        goto J0x10C;
    }
    J0x2F5:

    bShowSelected = false;
    UWindowTabControl(ParentWindow).LeftButton.bDisabled = TabOffset <= 0;
    UWindowTabControl(ParentWindow).RightButton.bDisabled = !bHaveMore;
    TabRows = 1;
    return;
}

function SizeTabsMultiLine(Canvas C)
{
    local UWindowTabControlItem I, Selected;
    local float W, H;
    local int MinRow;
    local float RowWidths[10];
    local int TabCounts[10], J;
    local bool bTryAnotherRow;

    TabOffset = 0;
    FirstShown = none;
    TabRows = 1;
    bTryAnotherRow = true;
    J0x1D:

    // End:0x1D7 [Loop If]
    if(bTryAnotherRow && TabRows <= 10)
    {
        bTryAnotherRow = false;
        J = 0;
        J0x43:

        // End:0x7A [Loop If]
        if(J < TabRows)
        {
            RowWidths[J] = 0.0000000;
            TabCounts[J] = 0;
            J++;
            // [Loop Continue]
            goto J0x43;
        }
        I = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
        J0xA1:

        // End:0x1D4 [Loop If]
        if(I != none)
        {
            LookAndFeel.Tab_GetTabSize(self, C, RemoveAmpersand(I.Caption), W, H);
            I.TabWidth = W;
            I.TabHeight = H;
            MinRow = 0;
            J = 1;
            J0x115:

            // End:0x154 [Loop If]
            if(J < TabRows)
            {
                // End:0x14A
                if(RowWidths[J] < RowWidths[MinRow])
                {
                    MinRow = J;
                }
                J++;
                // [Loop Continue]
                goto J0x115;
            }
            // End:0x185
            if((RowWidths[MinRow] + W) > WinWidth)
            {
                TabRows++;
                bTryAnotherRow = true;
                // [Explicit Break]
                goto J0x1D4;                
            }
            else
            {
                RowWidths[MinRow] += W;
                TabCounts[MinRow]++;
                I.RowNumber = MinRow;
            }
            I = UWindowTabControlItem(I.Next);
            // [Loop Continue]
            goto J0xA1;
        }
        J0x1D4:

        // [Loop Continue]
        goto J0x1D;
    }
    Selected = UWindowTabControl(ParentWindow).SelectedTab;
    // End:0x28B
    if(TabRows > 1)
    {
        I = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
        J0x222:

        // End:0x28B [Loop If]
        if(I != none)
        {
            I.TabWidth += ((WinWidth - RowWidths[I.RowNumber]) / byte(TabCounts[I.RowNumber]));
            I = UWindowTabControlItem(I.Next);
            // [Loop Continue]
            goto J0x222;
        }
    }
    J = 0;
    J0x292:

    // End:0x2BC [Loop If]
    if(J < TabRows)
    {
        RowWidths[J] = 0.0000000;
        J++;
        // [Loop Continue]
        goto J0x292;
    }
    I = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
    J0x2E3:

    // End:0x3DB [Loop If]
    if(I != none)
    {
        I.TabLeft = RowWidths[I.RowNumber];
        // End:0x36D
        if(bArrangeRowsLikeTimHates)
        {
            I.TabTop = (byte(I.RowNumber + ((TabRows - 1) - Selected.RowNumber)) % byte(TabRows)) * I.TabHeight;            
        }
        else
        {
            I.TabTop = byte(I.RowNumber) * I.TabHeight;
        }
        RowWidths[I.RowNumber] += I.TabWidth;
        I = UWindowTabControlItem(I.Next);
        // [Loop Continue]
        goto J0x2E3;
    }
    return;
}

function LayoutTabs(Canvas C)
{
    // End:0x25
    if(UWindowTabControl(ParentWindow).bMultiLine)
    {
        SizeTabsMultiLine(C);        
    }
    else
    {
        SizeTabsSingleLine(C);
    }
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local UWindowTabControlItem I;
    local int Count, Row;
    local float t;

    t = GetEntryLevel().TimeSeconds;
    // End:0x63
    if(UnFlashTime < t)
    {
        bFlashShown = !bFlashShown;
        // End:0x51
        if(bFlashShown)
        {
            UnFlashTime = t + 0.5000000;            
        }
        else
        {
            UnFlashTime = t + 0.3000000;
        }
    }
    Row = 0;
    J0x6A:

    // End:0x16D [Loop If]
    if(Row < TabRows)
    {
        Count = 0;
        I = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
        J0xA7:

        // End:0x163 [Loop If]
        if(I != none)
        {
            // End:0xCB
            if(Count < TabOffset)
            {
                Count++;                
            }
            else
            {
                // End:0x147
                if(I.RowNumber == Row)
                {
                    DrawItem(C, I, I.TabLeft, I.TabTop, I.TabWidth, I.TabHeight, !I.bFlash || bFlashShown);
                }
            }
            I = UWindowTabControlItem(I.Next);
            // [Loop Continue]
            goto J0xA7;
        }
        Row++;
        // [Loop Continue]
        goto J0x6A;
    }
    return;
}

function LMouseDown(float X, float Y)
{
    local UWindowTabControlItem I;
    local int Count;

    super.LMouseDown(X, Y);
    Count = 0;
    I = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
    J0x3E:

    // End:0x166 [Loop If]
    if(I != none)
    {
        // End:0x62
        if(Count < TabOffset)
        {
            Count++;            
        }
        else
        {
            // End:0x14A
            if(((X >= I.TabLeft) && X <= (I.TabLeft + I.TabWidth)) && (TabRows == 1) || (Y >= I.TabTop) && Y <= (I.TabTop + I.TabHeight))
            {
                // End:0x130
                if(!UWindowTabControl(ParentWindow).bMultiLine)
                {
                    bDragging = true;
                    DragTab = I;
                    Root.CaptureMouse();
                }
                UWindowTabControl(ParentWindow).GotoTab(I, true);
            }
        }
        I = UWindowTabControlItem(I.Next);
        // [Loop Continue]
        goto J0x3E;
    }
    return;
}

function MouseMove(float X, float Y)
{
    // End:0x72
    if(bDragging && bMouseDown)
    {
        // End:0x33
        if(X < DragTab.TabLeft)
        {
            TabOffset++;
        }
        // End:0x6F
        if((X > (DragTab.TabLeft + DragTab.TabWidth)) && TabOffset > 0)
        {
            TabOffset--;
        }        
    }
    else
    {
        bDragging = false;
    }
    return;
}

function RMouseDown(float X, float Y)
{
    local UWindowTabControlItem I;
    local int Count;

    LMouseDown(X, Y);
    Count = 0;
    I = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
    J0x3E:

    // End:0xCF [Loop If]
    if(I != none)
    {
        // End:0x62
        if(Count < TabOffset)
        {
            Count++;            
        }
        else
        {
            // End:0xB3
            if((X >= I.TabLeft) && X <= (I.TabLeft + I.TabWidth))
            {
                I.RightClickTab();
            }
        }
        I = UWindowTabControlItem(I.Next);
        // [Loop Continue]
        goto J0x3E;
    }
    return;
}

function DrawItem(Canvas C, UWindowList Item, float X, float Y, float W, float H, bool bShowText)
{
    // End:0x6F
    if(Item == UWindowTabControl(ParentWindow).SelectedTab)
    {
        LookAndFeel.Tab_DrawTab(self, C, true, FirstShown == Item, X, Y, W, H, UWindowTabControlItem(Item).Caption, bShowText);        
    }
    else
    {
        LookAndFeel.Tab_DrawTab(self, C, false, FirstShown == Item, X, Y, W, H, UWindowTabControlItem(Item).Caption, bShowText);
    }
    return;
}

function bool CheckMousePassThrough(float X, float Y)
{
    return Y >= (LookAndFeel.Size_TabAreaHeight * byte(TabRows));
    return;
}
