class ConeBuilder extends BrushBuilder;

var() float Height;
var() float CapHeight;
var() float OuterRadius;
var() float InnerRadius;
var() int Sides;
var() name GroupName;
var() bool AlignToSide;
var() bool Hollow;

function BuildCone(int Direction, bool AlignToSide, int Sides, float Height, float Radius, name Item)
{
    local int N, I, J, q, Ofs;

    N = GetVertexCount();
    // End:0x32
    if(AlignToSide)
    {
        Radius /= Cos(3.1415930 / byte(Sides));
        Ofs = 1;
    }
    I = 0;
    J0x39:

    // End:0xB7 [Loop If]
    if(I < Sides)
    {
        Vertex3f(Radius * Sin((((2.0000000 * byte(I)) + byte(Ofs)) * 3.1415930) / byte(Sides)), Radius * Cos((((2.0000000 * byte(I)) + byte(Ofs)) * 3.1415930) / byte(Sides)), 0.0000000);
        I++;
        // [Loop Continue]
        goto J0x39;
    }
    Vertex3f(0.0000000, 0.0000000, Height);
    I = 0;
    J0xD3:

    // End:0x12E [Loop If]
    if(I < Sides)
    {
        Poly3i(Direction, N + I, N + Sides, bool(byte(N) + (byte(I + 1) % byte(Sides))), Item);
        I++;
        // [Loop Continue]
        goto J0xD3;
    }
    return;
}

function bool Build()
{
    local int I;

    // End:0x13
    if(Sides < 3)
    {
        return BadParameters();
    }
    // End:0x34
    if((Height <= byte(0)) || OuterRadius <= byte(0))
    {
        return BadParameters();
    }
    // End:0x63
    if(Hollow && (InnerRadius <= byte(0)) || InnerRadius >= OuterRadius)
    {
        return BadParameters();
    }
    // End:0x84
    if(Hollow && CapHeight > Height)
    {
        return BadParameters();
    }
    // End:0xB6
    if(Hollow && (CapHeight == Height) && InnerRadius == OuterRadius)
    {
        return BadParameters();
    }
    BeginBrush(false, GroupName);
    BuildCone(1, AlignToSide, Sides, Height, OuterRadius, 'Top');
    // End:0x192
    if(Hollow)
    {
        BuildCone(-1, AlignToSide, Sides, CapHeight, InnerRadius, 'Cap');
        // End:0x18F
        if(OuterRadius != InnerRadius)
        {
            I = 0;
            J0x127:

            // End:0x18F [Loop If]
            if(I < Sides)
            {
                Poly4i(1, I, bool(byte(I + 1) % byte(Sides)), bool(byte(Sides + 1) + (byte(I + 1) % byte(Sides))), (Sides + 1) + I, 'Bottom');
                I++;
                // [Loop Continue]
                goto J0x127;
            }
        }        
    }
    else
    {
        PolyBegin(1, 'Bottom');
        I = 0;
        J0x1A5:

        // End:0x1C9 [Loop If]
        if(I < Sides)
        {
            Polyi(I);
            I++;
            // [Loop Continue]
            goto J0x1A5;
        }
        PolyEnd();
    }
    return EndBrush();
    return;
}

defaultproperties
{
    Height=256.0000000
    CapHeight=256.0000000
    OuterRadius=512.0000000
    InnerRadius=384.0000000
    Sides=8
    GroupName="Cone"
    AlignToSide=true
    BitmapFilename="BBCone"
    ToolTip="Cone"
}