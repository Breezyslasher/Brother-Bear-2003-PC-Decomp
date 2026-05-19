class CylinderBuilder extends BrushBuilder;

var() float Height;
var() float OuterRadius;
var() float InnerRadius;
var() int Sides;
var() name GroupName;
var() bool AlignToSide;
var() bool Hollow;

function BuildCylinder(int Direction, bool AlignToSide, int Sides, float Height, float Radius)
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

    // End:0xE7 [Loop If]
    if(I < Sides)
    {
        J = -1;
        J0x53:

        // End:0xDD [Loop If]
        if(J < 2)
        {
            Vertex3f(Radius * Sin((((2.0000000 * byte(I)) + byte(Ofs)) * 3.1415930) / byte(Sides)), Radius * Cos((((2.0000000 * byte(I)) + byte(Ofs)) * 3.1415930) / byte(Sides)), (byte(J) * Height) / byte(2));
            J += 2;
            // [Loop Continue]
            goto J0x53;
        }
        I++;
        // [Loop Continue]
        goto J0x39;
    }
    I = 0;
    J0xEE:

    // End:0x180 [Loop If]
    if(I < Sides)
    {
        Poly4i(Direction, N + (I * 2), (N + (I * 2)) + 1, bool(byte(N) + (byte((I * 2) + 3) % byte(2 * Sides))), bool(byte(N) + (byte((I * 2) + 2) % byte(2 * Sides))), 'Wall');
        I++;
        // [Loop Continue]
        goto J0xEE;
    }
    return;
}

function bool Build()
{
    local int I, J, k;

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
    BeginBrush(false, GroupName);
    BuildCylinder(1, AlignToSide, Sides, Height, OuterRadius);
    // End:0x196
    if(Hollow)
    {
        BuildCylinder(-1, AlignToSide, Sides, Height, InnerRadius);
        J = -1;
        J0xBF:

        // End:0x193 [Loop If]
        if(J < 2)
        {
            I = 0;
            J0xD2:

            // End:0x187 [Loop If]
            if(I < Sides)
            {
                Poly4i(J, (I * 2) + ((1 - J) / 2), (bool(byte(I + 1) % byte(Sides)) * 2) + ((1 - J) / 2), ((bool(byte(I + 1) % byte(Sides)) * 2) + ((1 - J) / 2)) + (Sides * 2), ((I * 2) + ((1 - J) / 2)) + (Sides * 2), 'Cap');
                I++;
                // [Loop Continue]
                goto J0xD2;
            }
            J += 2;
            // [Loop Continue]
            goto J0xBF;
        }        
    }
    else
    {
        J = -1;
        J0x1A1:

        // End:0x20C [Loop If]
        if(J < 2)
        {
            PolyBegin(J, 'Cap');
            I = 0;
            J0x1C4:

            // End:0x1FA [Loop If]
            if(I < Sides)
            {
                Polyi((I * 2) + ((1 - J) / 2));
                I++;
                // [Loop Continue]
                goto J0x1C4;
            }
            PolyEnd();
            J += 2;
            // [Loop Continue]
            goto J0x1A1;
        }
    }
    return EndBrush();
    return;
}

defaultproperties
{
    Height=256.0000000
    OuterRadius=512.0000000
    InnerRadius=384.0000000
    Sides=8
    GroupName="Cylinder"
    AlignToSide=true
    BitmapFilename="BBCylinder"
    ToolTip="Cylinder"
}