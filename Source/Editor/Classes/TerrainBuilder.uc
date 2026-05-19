class TerrainBuilder extends BrushBuilder;

var() float Height;
var() float Width;
var() float Breadth;
var() int WidthSegments;
var() int DepthSegments;
var() name GroupName;

function BuildTerrain(int Direction, float dx, float dy, float dz, int WidthSeg, int DepthSeg)
{
    local int N, nbottom, I, J, k, X,
	    Y, idx;

    local float WidthStep, DepthStep;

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
    Poly3i(Direction, N + 3, N + 1, N + 5, 'sky');
    Poly3i(Direction, N + 3, N + 5, N + 7, 'sky');
    Poly3i(Direction, N + 0, N + 1, N + 3, 'sky');
    Poly3i(Direction, N + 2, N + 3, N + 7, 'sky');
    Poly3i(Direction, N + 6, N + 7, N + 5, 'sky');
    Poly3i(Direction, N + 4, N + 5, N + 1, 'sky');
    nbottom = GetVertexCount();
    WidthStep = dx / byte(WidthSeg);
    DepthStep = dy / byte(DepthSeg);
    X = 0;
    J0x1E8:

    // End:0x26B [Loop If]
    if(X < (WidthSeg + 1))
    {
        Y = 0;
        J0x201:

        // End:0x261 [Loop If]
        if(Y < (DepthSeg + 1))
        {
            Vertex3f((WidthStep * byte(X)) - (dx / byte(2)), (DepthStep * byte(Y)) - (dy / byte(2)), -dz / byte(2));
            Y++;
            // [Loop Continue]
            goto J0x201;
        }
        X++;
        // [Loop Continue]
        goto J0x1E8;
    }
    X = 0;
    J0x272:

    // End:0x38F [Loop If]
    if(X < WidthSeg)
    {
        Y = 0;
        J0x288:

        // End:0x385 [Loop If]
        if(Y < DepthSeg)
        {
            Poly3i(-Direction, (nbottom + Y) + ((DepthSeg + 1) * X), (nbottom + Y) + ((DepthSeg + 1) * (X + 1)), ((nbottom + 1) + Y) + ((DepthSeg + 1) * (X + 1)), 'ground');
            Poly3i(-Direction, (nbottom + Y) + ((DepthSeg + 1) * X), ((nbottom + 1) + Y) + ((DepthSeg + 1) * (X + 1)), ((nbottom + 1) + Y) + ((DepthSeg + 1) * X), 'ground');
            Y++;
            // [Loop Continue]
            goto J0x288;
        }
        X++;
        // [Loop Continue]
        goto J0x272;
    }
    X = 0;
    J0x396:

    // End:0x450 [Loop If]
    if(X < WidthSeg)
    {
        Poly3i(-Direction, N + 7, (nbottom + DepthSeg) + ((DepthSeg + 1) * X), (nbottom + DepthSeg) + ((DepthSeg + 1) * (X + 1)), 'sky');
        Poly3i(-Direction, N + 1, nbottom + ((DepthSeg + 1) * (X + 1)), nbottom + ((DepthSeg + 1) * X), 'sky');
        X++;
        // [Loop Continue]
        goto J0x396;
    }
    Y = 0;
    J0x457:

    // End:0x4FE [Loop If]
    if(Y < DepthSeg)
    {
        Poly3i(-Direction, N + 3, nbottom + Y, nbottom + (Y + 1), 'sky');
        Poly3i(-Direction, N + 5, (nbottom + ((DepthSeg + 1) * WidthSeg)) + (Y + 1), (nbottom + ((DepthSeg + 1) * WidthSeg)) + Y, 'sky');
        Y++;
        // [Loop Continue]
        goto J0x457;
    }
    return;
}

event bool Build()
{
    // End:0x49
    if(((((Height <= byte(0)) || Width <= byte(0)) || Breadth <= byte(0)) || WidthSegments <= 0) || DepthSegments <= 0)
    {
        return BadParameters();
    }
    BeginBrush(false, GroupName);
    BuildTerrain(1, Breadth, Width, Height, WidthSegments, DepthSegments);
    return EndBrush();
    return;
}

defaultproperties
{
    Height=256.0000000
    Width=256.0000000
    Breadth=512.0000000
    WidthSegments=4
    DepthSegments=2
    GroupName="Terrain"
    BitmapFilename="BBTerrain"
    ToolTip="BSP Based Terrain"
}