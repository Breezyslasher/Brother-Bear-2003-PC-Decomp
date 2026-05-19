class UWindowButton extends UWindowDialogControl;

var bool bDisabled;
var bool bStretched;
var Texture UpTexture;
var Texture DownTexture;
var Texture DisabledTexture;
var Texture OverTexture;
var Region UpRegion;
var Region DownRegion;
var Region DisabledRegion;
var Region OverRegion;
var bool bUseRegion;
var float RegionScale;
var string ToolTipString;
var float ImageX;
var float ImageY;
var Sound OverSound;
var Sound DownSound;
var bool bShadowText;
var bool bColorOver;
var Color OverColor;

function Created()
{
    super.Created();
    ImageX = 0.0000000;
    ImageY = 0.0000000;
    TextX = 0.0000000;
    TextY = 0.0000000;
    RegionScale = 1.0000000;
    DownSound = none;
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local float W, H;

    C.Font = Root.Fonts[Font];
    TextSize(C, RemoveAmpersand(Text), W, H);
    switch(Align)
    {
        // End:0x5D
        case 0:
            TextX = 0.0000000;
            // End:0x99
            break;
        // End:0x77
        case 1:
            TextX = WinWidth - W;
            // End:0x99
            break;
        // End:0x96
        case 2:
            TextX = (WinWidth - W) / byte(2);
            // End:0x99
            break;
        // End:0xFFFF
        default:
            break;
    }
    TextY = (WinHeight - H) / byte(2);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    C.Font = Root.Fonts[Font];
    // End:0xFA
    if(bDisabled)
    {
        // End:0xF7
        if(DisabledTexture != none)
        {
            // End:0xAD
            if(bUseRegion)
            {
                DrawStretchedTextureSegment(C, ImageX, ImageY, byte(DisabledRegion.W) * RegionScale, byte(DisabledRegion.H) * RegionScale, byte(DisabledRegion.X), byte(DisabledRegion.Y), byte(DisabledRegion.W), byte(DisabledRegion.H), DisabledTexture);                
            }
            else
            {
                // End:0xDD
                if(bStretched)
                {
                    DrawStretchedTexture(C, ImageX, ImageY, WinWidth, WinHeight, DisabledTexture);                    
                }
                else
                {
                    DrawClippedTexture(C, ImageX, ImageY, DisabledTexture);
                }
            }
        }        
    }
    else
    {
        // End:0x1D1
        if(bMouseDown)
        {
            // End:0x1CE
            if(DownTexture != none)
            {
                // End:0x184
                if(bUseRegion)
                {
                    DrawStretchedTextureSegment(C, ImageX, ImageY, byte(DownRegion.W) * RegionScale, byte(DownRegion.H) * RegionScale, byte(DownRegion.X), byte(DownRegion.Y), byte(DownRegion.W), byte(DownRegion.H), DownTexture);                    
                }
                else
                {
                    // End:0x1B4
                    if(bStretched)
                    {
                        DrawStretchedTexture(C, ImageX, ImageY, WinWidth, WinHeight, DownTexture);                        
                    }
                    else
                    {
                        DrawClippedTexture(C, ImageX, ImageY, DownTexture);
                    }
                }
            }            
        }
        else
        {
            // End:0x2A8
            if(MouseIsOver())
            {
                // End:0x2A5
                if(OverTexture != none)
                {
                    // End:0x25B
                    if(bUseRegion)
                    {
                        DrawStretchedTextureSegment(C, ImageX, ImageY, byte(OverRegion.W) * RegionScale, byte(OverRegion.H) * RegionScale, byte(OverRegion.X), byte(OverRegion.Y), byte(OverRegion.W), byte(OverRegion.H), OverTexture);                        
                    }
                    else
                    {
                        // End:0x28B
                        if(bStretched)
                        {
                            DrawStretchedTexture(C, ImageX, ImageY, WinWidth, WinHeight, OverTexture);                            
                        }
                        else
                        {
                            DrawClippedTexture(C, ImageX, ImageY, OverTexture);
                        }
                    }
                }                
            }
            else
            {
                // End:0x373
                if(UpTexture != none)
                {
                    // End:0x329
                    if(bUseRegion)
                    {
                        DrawStretchedTextureSegment(C, ImageX, ImageY, byte(UpRegion.W) * RegionScale, byte(UpRegion.H) * RegionScale, byte(UpRegion.X), byte(UpRegion.Y), byte(UpRegion.W), byte(UpRegion.H), UpTexture);                        
                    }
                    else
                    {
                        // End:0x359
                        if(bStretched)
                        {
                            DrawStretchedTexture(C, ImageX, ImageY, WinWidth, WinHeight, UpTexture);                            
                        }
                        else
                        {
                            DrawClippedTexture(C, ImageX, ImageY, UpTexture);
                        }
                    }
                }
            }
        }
    }
    // End:0x48C
    if(Text != "")
    {
        // End:0x3ED
        if(bShadowText)
        {
            C.DrawColor.R = 0;
            C.DrawColor.G = 0;
            C.DrawColor.B = 0;
            ClipText(C, TextX + byte(1), TextY + byte(1), Text, true);
        }
        // End:0x418
        if(MouseIsOver() && bColorOver)
        {
            C.DrawColor = OverColor;            
        }
        else
        {
            C.DrawColor = TextColor;
        }
        ClipText(C, TextX, TextY, Text, true);
        C.DrawColor.R = bool(255);
        C.DrawColor.G = bool(255);
        C.DrawColor.B = bool(255);
    }
    return;
}

function MouseLeave()
{
    super.MouseLeave();
    // End:0x1A
    if(ToolTipString != "")
    {
        ToolTip("");
    }
    return;
}

simulated function MouseEnter()
{
    super.MouseEnter();
    // End:0x1D
    if(ToolTipString != "")
    {
        ToolTip(ToolTipString);
    }
    // End:0x52
    if(!bDisabled && OverSound != none)
    {
        GetPlayerOwner().__NFUN_264__(OverSound, 6,,, 100000.0000000,, true);
    }
    return;
}

simulated function Click(float X, float Y)
{
    Notify(2);
    // End:0x3D
    if(!bDisabled && DownSound != none)
    {
        GetPlayerOwner().__NFUN_264__(DownSound, 0,,, 100000.0000000,, true);
    }
    return;
}

function DoubleClick(float X, float Y)
{
    Notify(11);
    return;
}

function RClick(float X, float Y)
{
    Notify(6);
    return;
}

function MClick(float X, float Y)
{
    Notify(5);
    return;
}

function KeyDown(int Key, float X, float Y)
{
    local PlayerPawn p;

    p = Root.GetPlayerOwner();
    switch(Key)
    {
        // End:0x2E
        case bool(p.32):
            // End:0x49
            break;
        // End:0xFFFF
        default:
            super.KeyDown(Key, X, Y);
            // End:0x49
            break;
            break;
    }
    return;
}

defaultproperties
{
    bIgnoreLDoubleClick=true
    bIgnoreMDoubleClick=true
    bIgnoreRDoubleClick=true
}