class SpiralStairBuilder extends BrushBuilder;

var() int InnerRadius;
var() int StepWidth;
var() int StepHeight;
var() int StepThickness;
var() int NumStepsPer360;
var() int NumSteps;
var() name GroupName;
var() bool SlopedCeiling;
var() bool SlopedFloor;
var() bool CounterClockwise;

function BuildCurvedStair(int Direction)
{
    local Rotator RotStep, NewRot;
    local Vector vtx, NewVtx, Template;
    local int X, Y, idx, VertexStart;

    RotStep.Yaw = bool(byte(65536) * ((360.0000000 / byte(NumStepsPer360)) / 360.0000000));
    // End:0x50
    if(CounterClockwise)
    {
        RotStep.Yaw *= byte(-1);
        Direction *= byte(-1);
    }
    idx = 0;
    VertexStart = GetVertexCount();
    vtx.X = byte(InnerRadius);
    X = 0;
    J0x7B:

    // End:0x215 [Loop If]
    if(X < 2)
    {
        NewVtx = vtx >> (RotStep * byte(X));
        vtx.Z = 0.0000000;
        // End:0xDA
        if(SlopedCeiling && X == 1)
        {
            vtx.Z = byte(StepHeight);
        }
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z);
        Template[idx].X = NewVtx.X;
        Template[idx].Y = NewVtx.Y;
        Template[idx].Z = vtx.Z;
        idx++;
        vtx.Z = byte(StepThickness);
        // End:0x18F
        if(SlopedFloor && X == 0)
        {
            vtx.Z -= byte(StepHeight);
        }
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z);
        Template[idx].X = NewVtx.X;
        Template[idx].Y = NewVtx.Y;
        Template[idx].Z = vtx.Z;
        idx++;
        X++;
        // [Loop Continue]
        goto J0x7B;
    }
    vtx.X = byte(InnerRadius + StepWidth);
    X = 0;
    J0x234:

    // End:0x3CE [Loop If]
    if(X < 2)
    {
        NewVtx = vtx >> (RotStep * byte(X));
        vtx.Z = 0.0000000;
        // End:0x293
        if(SlopedCeiling && X == 1)
        {
            vtx.Z = byte(StepHeight);
        }
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z);
        Template[idx].X = NewVtx.X;
        Template[idx].Y = NewVtx.Y;
        Template[idx].Z = vtx.Z;
        idx++;
        vtx.Z = byte(StepThickness);
        // End:0x348
        if(SlopedFloor && X == 0)
        {
            vtx.Z -= byte(StepHeight);
        }
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z);
        Template[idx].X = NewVtx.X;
        Template[idx].Y = NewVtx.Y;
        Template[idx].Z = vtx.Z;
        idx++;
        X++;
        // [Loop Continue]
        goto J0x234;
    }
    X = 0;
    J0x3D5:

    // End:0x668 [Loop If]
    if(X < (NumSteps - 1))
    {
        // End:0x448
        if(SlopedFloor)
        {
            Poly3i(Direction, VertexStart + 3, VertexStart + 1, VertexStart + 5, 'steptop');
            Poly3i(Direction, VertexStart + 3, VertexStart + 5, VertexStart + 7, 'steptop');            
        }
        else
        {
            Poly4i(Direction, VertexStart + 3, VertexStart + 1, VertexStart + 5, VertexStart + 7, 'steptop');
        }
        Poly4i(Direction, VertexStart + 0, VertexStart + 1, VertexStart + 3, VertexStart + 2, 'inner');
        Poly4i(Direction, VertexStart + 5, VertexStart + 4, VertexStart + 6, VertexStart + 7, 'Outer');
        Poly4i(Direction, VertexStart + 1, VertexStart + 0, VertexStart + 4, VertexStart + 5, 'stepfront');
        Poly4i(Direction, VertexStart + 2, VertexStart + 3, VertexStart + 7, VertexStart + 6, 'stepback');
        // End:0x5A7
        if(SlopedCeiling)
        {
            Poly3i(Direction, VertexStart + 0, VertexStart + 2, VertexStart + 6, 'stepbottom');
            Poly3i(Direction, VertexStart + 0, VertexStart + 6, VertexStart + 4, 'stepbottom');            
        }
        else
        {
            Poly4i(Direction, VertexStart + 0, VertexStart + 2, VertexStart + 6, VertexStart + 4, 'stepbottom');
        }
        VertexStart = GetVertexCount();
        Y = 0;
        J0x5ED:

        // End:0x65E [Loop If]
        if(Y < 8)
        {
            NewVtx = Template[Y] >> (RotStep * byte(X + 1));
            Vertex3f(NewVtx.X, NewVtx.Y, NewVtx.Z + byte(StepHeight * (X + 1)));
            Y++;
            // [Loop Continue]
            goto J0x5ED;
        }
        X++;
        // [Loop Continue]
        goto J0x3D5;
    }
    return;
}

function bool Build()
{
    // End:0x3A
    if((((InnerRadius < 1) || StepWidth < 1) || NumSteps < 1) || NumStepsPer360 < 3)
    {
        return BadParameters();
    }
    BeginBrush(false, GroupName);
    BuildCurvedStair(1);
    return EndBrush();
    return;
}

defaultproperties
{
    InnerRadius=64
    StepWidth=256
    StepHeight=16
    StepThickness=32
    NumStepsPer360=8
    NumSteps=8
    GroupName="Spiral"
    SlopedCeiling=true
    BitmapFilename="BBSpiralStair"
    ToolTip="Spiral Staircase"
}