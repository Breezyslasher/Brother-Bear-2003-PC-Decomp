class VolumetricBuilder extends BrushBuilder;

var() float Height;
var() float Radius;
var() int NumSheets;
var() name GroupName;

function BuildVolumetric(int Direction, int NumSheets, float Height, float Radius)
{
    local int N, X, Y;
    local Rotator RotStep;
    local Vector vtx, NewVtx;

    N = GetVertexCount();
    RotStep.Yaw = 65536 / (NumSheets * 2);
    vtx.X = Radius;
    vtx.Z = Height / byte(2);
    X = 0;
    J0x53:

    // End:0xDB [Loop If]
    if(X < (NumSheets * 2))
    {
        NewVtx = vtx >> (RotStep * byte(X));
        Vertex3f(NewVtx.X, NewVtx.Y, NewVtx.Z);
        Vertex3f(NewVtx.X, NewVtx.Y, NewVtx.Z - Height);
        X++;
        // [Loop Continue]
        goto J0x53;
    }
    X = 0;
    J0xE2:

    // End:0x193 [Loop If]
    if(X < NumSheets)
    {
        Y = (X * 2) + 1;
        // End:0x126
        if(Y >= (NumSheets * 2))
        {
            Y -= (NumSheets * 2);
        }
        Poly4i(Direction, N + (X * 2), N + Y, (N + Y) + (NumSheets * 2), (N + (X * 2)) + (NumSheets * 2), 'Sheets', 264);
        X++;
        // [Loop Continue]
        goto J0xE2;
    }
    return;
}

function bool Build()
{
    // End:0x13
    if(NumSheets < 2)
    {
        return BadParameters();
    }
    // End:0x34
    if((Height <= byte(0)) || Radius <= byte(0))
    {
        return BadParameters();
    }
    BeginBrush(true, GroupName);
    BuildVolumetric(1, NumSheets, Height, Radius);
    return EndBrush();
    return;
}

defaultproperties
{
    Height=128.0000000
    Radius=64.0000000
    NumSheets=2
    GroupName="Volumetric"
    BitmapFilename="BBVolumetric"
    ToolTip="Volumetric (Torches, Chains, etc)"
}