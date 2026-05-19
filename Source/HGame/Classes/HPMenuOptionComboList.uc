class HPMenuOptionComboList extends UWindowComboList;

var Texture bgImage;
var Texture ComboListLargeTexture;
var Texture ComboListSmallTexture;
var Texture ComboListBoxTexture;

function Created()
{
    ComboListLargeTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.LargeComboList", Class'Engine.Texture'));
    ComboListSmallTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.SmallComboList", Class'Engine.Texture'));
    ComboListBoxTexture = Texture(DynamicLoadObject("Bears_Interface.Controls.ComboHilight", Class'Engine.Texture'));
    super.Created();
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H, MaxWidth;
    local int Count;
    local UWindowComboListItem I;
    local float ListX, ListY, ExtraWidth;

    C.Font = Root.Fonts[0];
    C.SetPos(0.0000000, 0.0000000);
    MaxWidth = 145.0000000;
    ExtraWidth = byte(HBorder + TextBorder) * byte(2);
    Count = Items.Count();
    // End:0x95
    if(Count > 3)
    {
        WinHeight = 89.0000000;
        bgImage = ComboListLargeTexture;        
    }
    else
    {
        WinHeight = 61.0000000;
        bgImage = ComboListSmallTexture;
    }
    ItemHeight = bool(WinHeight - byte(7)) / Count;
    VertSB.Pos = 0.0000000;
    I = UWindowComboListItem(Items.Next);
    J0xF0:

    // End:0x168 [Loop If]
    if(I != none)
    {
        TextSize(C, RemoveAmpersand(I.Value), W, H);
        // End:0x14C
        if((W + ExtraWidth) > MaxWidth)
        {
            MaxWidth = W + ExtraWidth;
        }
        I = UWindowComboListItem(I.Next);
        // [Loop Continue]
        goto J0xF0;
    }
    WinWidth = MaxWidth;
    ListX = Owner.EditAreaDrawX;
    ListY = Owner.Button.WinTop + Owner.Button.WinHeight;
    VertSB.HideWindow();
    Owner.WindowToGlobal(ListX, ListY, WinLeft, WinTop);
    return;
}

function DrawMenuBackground(Canvas C)
{
    DrawClippedTexture(C, 0.0000000, 0.0000000, bgImage);
    return;
}

function ComboList_DrawItem(UWindowComboList Combo, Canvas C, float X, float Y, float W, float H, string Text, bool bSelected)
{
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    // End:0xCA
    if(bSelected)
    {
        Combo.DrawStretchedTexture(C, X + byte(2), Y, W - byte(11), H, ComboListBoxTexture);
        C.DrawColor.R = 0;
        C.DrawColor.G = 0;
        C.DrawColor.B = 0;        
    }
    else
    {
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
    }
    Combo.ClipText(C, (X + byte(Combo.TextBorder)) + byte(2), Y + byte(5), Text);
    return;
}

function DrawItem(Canvas C, UWindowList Item, float X, float Y, float W, float H)
{
    ComboList_DrawItem(self, C, X, Y, W, H, UWindowComboListItem(Item).Value, Selected == Item);
    return;
}
