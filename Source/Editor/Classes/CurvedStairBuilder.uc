class CurvedStairBuilder extends BrushBuilder;

var() int InnerRadius;
var() int StepHeight;
var() int StepWidth;
var() int AngleOfCurve;
var() int NumSteps;
var() int AddToFirstStep;
var() name GroupName;
var() bool CounterClockwise;

function BuildCurvedStair(int Direction)
{
    local Rotator RotStep;
    local Vector vtx, NewVtx;
    local int X, Z, InnerStart, OuterStart, BottomInnerStart, BottomOuterStart,
	    Adjustment;

    RotStep.Yaw = bool(byte(65536) * (byte(AngleOfCurve) / 360.0000000)) / NumSteps;
    // End:0x50
    if(CounterClockwise)
    {
        RotStep.Yaw *= byte(-1);
        Direction *= byte(-1);
    }
    InnerStart = GetVertexCount();
    vtx.X = byte(InnerRadius);
    X = 0;
    J0x74:

    // End:0x12E [Loop If]
    if(X < (NumSteps + 1))
    {
        // End:0x9F
        if(X == 0)
        {
            Adjustment = AddToFirstStep;            
        }
        else
        {
            Adjustment = 0;
        }
        NewVtx = vtx >> (RotStep * byte(X));
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z - byte(Adjustment));
        vtx.Z += byte(StepHeight);
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z);
        X++;
        // [Loop Continue]
        goto J0x74;
    }
    OuterStart = GetVertexCount();
    vtx.X = byte(InnerRadius + StepWidth);
    vtx.Z = 0.0000000;
    X = 0;
    J0x169:

    // End:0x223 [Loop If]
    if(X < (NumSteps + 1))
    {
        // End:0x194
        if(X == 0)
        {
            Adjustment = AddToFirstStep;            
        }
        else
        {
            Adjustment = 0;
        }
        NewVtx = vtx >> (RotStep * byte(X));
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z - byte(Adjustment));
        vtx.Z += byte(StepHeight);
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z);
        X++;
        // [Loop Continue]
        goto J0x169;
    }
    BottomInnerStart = GetVertexCount();
    vtx.X = byte(InnerRadius);
    vtx.Z = 0.0000000;
    X = 0;
    J0x257:

    // End:0x2BB [Loop If]
    if(X < (NumSteps + 1))
    {
        NewVtx = vtx >> (RotStep * byte(X));
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z - byte(AddToFirstStep));
        X++;
        // [Loop Continue]
        goto J0x257;
    }
    BottomOuterStart = GetVertexCount();
    vtx.X = byte(InnerRadius + StepWidth);
    X = 0;
    J0x2E6:

    // End:0x34A [Loop If]
    if(X < (NumSteps + 1))
    {
        NewVtx = vtx >> (RotStep * byte(X));
        Vertex3f(NewVtx.X, NewVtx.Y, vtx.Z - byte(AddToFirstStep));
        X++;
        // [Loop Continue]
        goto J0x2E6;
    }
    X = 0;
    J0x351:

    // End:0x508 [Loop If]
    if(X < NumSteps)
    {
        Poly4i(Direction, (InnerStart + (X * 2)) + 2, (InnerStart + (X * 2)) + 1, (OuterStart + (X * 2)) + 1, (OuterStart + (X * 2)) + 2, 'steptop');
        Poly4i(Direction, (InnerStart + (X * 2)) + 1, InnerStart + (X * 2), OuterStart + (X * 2), (OuterStart + (X * 2)) + 1, 'stepfront');
        Poly4i(Direction, BottomInnerStart + X, (InnerStart + (X * 2)) + 1, (InnerStart + (X * 2)) + 2, (BottomInnerStart + X) + 1, 'innercurve');
        Poly4i(Direction, (OuterStart + (X * 2)) + 1, BottomOuterStart + X, (BottomOuterStart + X) + 1, (OuterStart + (X * 2)) + 2, 'outercurve');
        Poly4i(Direction, BottomInnerStart + X, (BottomInnerStart + X) + 1, (BottomOuterStart + X) + 1, BottomOuterStart + X, 'Bottom');
        X++;
        // [Loop Continue]
        goto J0x351;
    }
    Poly4i(Direction, BottomInnerStart + NumSteps, InnerStart + (NumSteps * 2), OuterStart + (NumSteps * 2), BottomOuterStart + NumSteps, 'back');
    return;
}

function bool Build()
{
    local int I, J, k;

    // End:0x3B
    if((AngleOfCurve < 1) || AngleOfCurve > 360)
    {
        return BadParameters("Angle is out of range.");
    }
    // End:0x67
    if(((InnerRadius < 1) || StepWidth < 1) || NumSteps < 1)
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
    InnerRadius=240
    StepHeight=16
    StepWidth=256
    AngleOfCurve=90
    NumSteps=4
    GroupName="CStair"
    BitmapFilename="BBCurvedStair"
    ToolTip="Curved Staircase"
}