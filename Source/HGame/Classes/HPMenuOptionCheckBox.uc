class HPMenuOptionCheckBox extends UWindowCheckbox;

const CHECK_WIDTH = 29;
const CHECK_HEIGHT = 28;

var Texture UncheckedTex;
var Texture UncheckedTexRO;
var Texture CheckedTex;
var Texture CheckedTexRO;

function Created()
{
    UncheckedTex = Texture(DynamicLoadObject("Bears_Interface.Controls.Unchecked", Class'Engine.Texture'));
    UncheckedTexRO = Texture(DynamicLoadObject("Bears_Interface.Controls.UncheckedRO", Class'Engine.Texture'));
    CheckedTex = Texture(DynamicLoadObject("Bears_Interface.Controls.Checked", Class'Engine.Texture'));
    CheckedTexRO = Texture(DynamicLoadObject("Bears_Interface.Controls.CheckedRO", Class'Engine.Texture'));
    super(UWindowButton).Created();
    return;
}

function Checkbox_SetupSizes(UWindowCheckbox W, Canvas C)
{
    local float TW, TH;

    W.TextSize(C, W.Text, TW, TH);
    W.WinHeight = byte(Max(bool(TH + byte(1)), 29));
    W.ImageX = 0.0000000;
    W.TextX = 29.0000000 + byte(4);
    W.TextY = (W.WinHeight - TH) / byte(2);
    // End:0x101
    if(W.bChecked)
    {
        W.UpTexture = CheckedTex;
        W.DownTexture = CheckedTexRO;
        W.OverTexture = CheckedTexRO;
        W.DisabledTexture = none;        
    }
    else
    {
        W.UpTexture = UncheckedTex;
        W.DownTexture = UncheckedTexRO;
        W.OverTexture = UncheckedTexRO;
        W.DisabledTexture = none;
    }
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    Checkbox_SetupSizes(self, C);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    super.Paint(C, X, Y);
    return;
}
