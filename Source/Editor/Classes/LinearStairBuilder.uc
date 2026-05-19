class LinearStairBuilder extends BrushBuilder;

var() int StepLength;
var() int StepHeight;
var() int StepWidth;
var() int NumSteps;
var() int AddToFirstStep;
var() name GroupName;

event bool Build()
{
    local int I, LastIdx, CurrentX, CurrentY, CurrentZ, Adjustment;

    // End:0x2C
    if(((StepLength <= 0) || StepHeight <= 0) || StepWidth <= 0)
    {
        return BadParameters();
    }
    // End:0x7F
    if((NumSteps <= 1) || NumSteps > 45)
    {
        return BadParameters("NumSteps must be greater than 1 and less than 45.");
    }
    BeginBrush(false, GroupName);
    CurrentX = 0;
    CurrentY = 0;
    CurrentZ = 0;
    LastIdx = GetVertexCount();
    Vertex3f(0.0000000, 0.0000000, byte(-StepHeight));
    Vertex3f(0.0000000, byte(StepWidth), byte(-StepHeight));
    Vertex3f(byte(StepLength * NumSteps), byte(StepWidth), byte(-StepHeight));
    Vertex3f(byte(StepLength * NumSteps), 0.0000000, byte(-StepHeight));
    Poly4i(1, 0, 1, 2, 3, 'Base');
    LastIdx += 4;
    Vertex3f(byte(StepLength * NumSteps), byte(StepWidth), byte(-StepHeight));
    Vertex3f(byte(StepLength * NumSteps), byte(StepWidth), byte(StepHeight * (NumSteps - 1)) + byte(AddToFirstStep));
    Vertex3f(byte(StepLength * NumSteps), 0.0000000, byte(StepHeight * (NumSteps - 1)) + byte(AddToFirstStep));
    Vertex3f(byte(StepLength * NumSteps), 0.0000000, byte(-StepHeight));
    Poly4i(1, 4, 5, 6, 7, 'back');
    LastIdx += 4;
    I = 0;
    J0x1FF:

    // End:0x316 [Loop If]
    if(I < NumSteps)
    {
        CurrentX = I * StepLength;
        CurrentZ = (I * StepHeight) + AddToFirstStep;
        Vertex3f(byte(CurrentX), byte(CurrentY), byte(CurrentZ));
        Vertex3f(byte(CurrentX), byte(CurrentY + StepWidth), byte(CurrentZ));
        Vertex3f(byte(CurrentX + StepLength), byte(CurrentY + StepWidth), byte(CurrentZ));
        Vertex3f(byte(CurrentX + StepLength), byte(CurrentY), byte(CurrentZ));
        Poly4i(1, (LastIdx + (I * 4)) + 3, (LastIdx + (I * 4)) + 2, (LastIdx + (I * 4)) + 1, LastIdx + (I * 4), 'step');
        I++;
        // [Loop Continue]
        goto J0x1FF;
    }
    LastIdx += (NumSteps * 4);
    I = 0;
    J0x32D:

    // End:0x692 [Loop If]
    if(I < NumSteps)
    {
        CurrentX = I * StepLength;
        CurrentZ = (I * StepHeight) + AddToFirstStep;
        // End:0x380
        if(I == 0)
        {
            Adjustment = AddToFirstStep;            
        }
        else
        {
            Adjustment = 0;
        }
        Vertex3f(byte(CurrentX), byte(CurrentY), byte(CurrentZ));
        Vertex3f(byte(CurrentX), byte(CurrentY), byte((CurrentZ - StepHeight) - Adjustment));
        Vertex3f(byte(CurrentX), byte(CurrentY + StepWidth), byte((CurrentZ - StepHeight) - Adjustment));
        Vertex3f(byte(CurrentX), byte(CurrentY + StepWidth), byte(CurrentZ));
        Poly4i(1, (LastIdx + (I * 12)) + 3, (LastIdx + (I * 12)) + 2, (LastIdx + (I * 12)) + 1, LastIdx + (I * 12), 'Rise');
        Vertex3f(byte(CurrentX), byte(CurrentY), byte(CurrentZ));
        Vertex3f(byte(CurrentX), byte(CurrentY), byte((CurrentZ - StepHeight) - Adjustment));
        Vertex3f(byte(CurrentX + (StepLength * (NumSteps - I))), byte(CurrentY), byte((CurrentZ - StepHeight) - Adjustment));
        Vertex3f(byte(CurrentX + (StepLength * (NumSteps - I))), byte(CurrentY), byte(CurrentZ));
        Poly4i(1, (LastIdx + (I * 12)) + 4, (LastIdx + (I * 12)) + 5, (LastIdx + (I * 12)) + 6, (LastIdx + (I * 12)) + 7, 'Side');
        Vertex3f(byte(CurrentX), byte(CurrentY + StepWidth), byte(CurrentZ));
        Vertex3f(byte(CurrentX), byte(CurrentY + StepWidth), byte((CurrentZ - StepHeight) - Adjustment));
        Vertex3f(byte(CurrentX + (StepLength * (NumSteps - I))), byte(CurrentY + StepWidth), byte((CurrentZ - StepHeight) - Adjustment));
        Vertex3f(byte(CurrentX + (StepLength * (NumSteps - I))), byte(CurrentY + StepWidth), byte(CurrentZ));
        Poly4i(1, (LastIdx + (I * 12)) + 11, (LastIdx + (I * 12)) + 10, (LastIdx + (I * 12)) + 9, (LastIdx + (I * 12)) + 8, 'Side');
        I++;
        // [Loop Continue]
        goto J0x32D;
    }
    return EndBrush();
    return;
}

defaultproperties
{
    StepLength=32
    StepHeight=16
    StepWidth=256
    NumSteps=8
    GroupName="LinearStair"
    BitmapFilename="BBLinearStair"
    ToolTip="Linear Staircase"
}