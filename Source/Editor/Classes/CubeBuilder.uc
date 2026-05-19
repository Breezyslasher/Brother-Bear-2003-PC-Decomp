class CubeBuilder extends BrushBuilder;

var() float Height;
var() float Width;
var() float Breadth;
var() float WallThickness;
var() name GroupName;
var() bool Hollow;
var() bool Tessellated;

function BuildCube(int Direction, float dx, float dy, float dz, bool _tessellated)
{
    local int N, I, J, k;

    N = GetVertexCount();
    I = -1;
    J0x17:

    // End:0xB1 [Loop If]
    if(I < 2)
    {
        J = -1;
        J0x2E:

        // End:0xA5 [Loop If]
        if(J < 2)
        {
            k = -1;
            J0x45:

            // End:0x99 [Loop If]
            if(k < 2)
            {
                Vertex3f((byte(I) * dx) / byte(2), (byte(J) * dy) / byte(2), (byte(k) * dz) / byte(2));
                k += 2;
                // [Loop Continue]
                goto J0x45;
            }
            J += 2;
            // [Loop Continue]
            goto J0x2E;
        }
        I += 2;
        // [Loop Continue]
        goto J0x17;
    }
    // End:0x27C
    if(_tessellated)
    {
        Poly3i(Direction, N + 0, N + 1, N + 3);
        Poly3i(Direction, N + 0, N + 3, N + 2);
        Poly3i(Direction, N + 2, N + 3, N + 7);
        Poly3i(Direction, N + 2, N + 7, N + 6);
        Poly3i(Direction, N + 6, N + 7, N + 5);
        Poly3i(Direction, N + 6, N + 5, N + 4);
        Poly3i(Direction, N + 4, N + 5, N + 1);
        Poly3i(Direction, N + 4, N + 1, N + 0);
        Poly3i(Direction, N + 3, N + 1, N + 5);
        Poly3i(Direction, N + 3, N + 5, N + 7);
        Poly3i(Direction, N + 0, N + 2, N + 6);
        Poly3i(Direction, N + 0, N + 6, N + 4);        
    }
    else
    {
        Poly4i(Direction, N + 0, N + 1, N + 3, N + 2);
        Poly4i(Direction, N + 2, N + 3, N + 7, N + 6);
        Poly4i(Direction, N + 6, N + 7, N + 5, N + 4);
        Poly4i(Direction, N + 4, N + 5, N + 1, N + 0);
        Poly4i(Direction, N + 3, N + 1, N + 5, N + 7);
        Poly4i(Direction, N + 0, N + 2, N + 6, N + 4);
    }
    return;
}

event bool Build()
{
    // End:0x2F
    if(((Height <= byte(0)) || Width <= byte(0)) || Breadth <= byte(0))
    {
        return BadParameters();
    }
    // End:0x72
    if(Hollow && ((Height <= WallThickness) || Width <= WallThickness) || Breadth <= WallThickness)
    {
        return BadParameters();
    }
    // End:0xD4
    if(Hollow && Tessellated)
    {
        return BadParameters("The 'Tessellated' option can't be specified with the 'Hollow' option.");
    }
    BeginBrush(false, GroupName);
    BuildCube(1, Breadth, Width, Height, Tessellated);
    // End:0x13A
    if(Hollow)
    {
        BuildCube(-1, Breadth - WallThickness, Width - WallThickness, Height - WallThickness, Tessellated);
    }
    return EndBrush();
    return;
}

defaultproperties
{
    Height=256.0000000
    Width=256.0000000
    Breadth=256.0000000
    WallThickness=16.0000000
    GroupName="Cube"
    BitmapFilename="BBCube"
    ToolTip="Cube"
}