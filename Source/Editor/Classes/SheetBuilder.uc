class SheetBuilder extends BrushBuilder;

enum ESheetAxis
{
    AX_Horizontal,                  // 0
    AX_XAxis,                       // 1
    AX_YAxis                        // 2
};

var() float Height;
var() float Width;
var() SheetBuilder.ESheetAxis Axis;
var() name GroupName;

event bool Build()
{
    // End:0x21
    if((Height <= byte(0)) || Width <= byte(0))
    {
        return BadParameters();
    }
    BeginBrush(false, GroupName);
    // End:0xC2
    if(bool(Axis) == bool(0))
    {
        Vertex3f(Width / byte(2), Height / byte(2), 0.0000000);
        Vertex3f(Width / byte(2), -Height / byte(2), 0.0000000);
        Vertex3f(-Width / byte(2), -Height / byte(2), 0.0000000);
        Vertex3f(-Width / byte(2), Height / byte(2), 0.0000000);        
    }
    else
    {
        // End:0x157
        if(bool(Axis) == bool(1))
        {
            Vertex3f(0.0000000, Width / byte(2), Height / byte(2));
            Vertex3f(0.0000000, Width / byte(2), -Height / byte(2));
            Vertex3f(0.0000000, -Width / byte(2), -Height / byte(2));
            Vertex3f(0.0000000, -Width / byte(2), Height / byte(2));            
        }
        else
        {
            Vertex3f(Width / byte(2), 0.0000000, Height / byte(2));
            Vertex3f(-Width / byte(2), 0.0000000, Height / byte(2));
            Vertex3f(-Width / byte(2), 0.0000000, -Height / byte(2));
            Vertex3f(Width / byte(2), 0.0000000, -Height / byte(2));
        }
    }
    Poly4i(1, 0, 1, 2, 3, 'Sheet', 264);
    return EndBrush();
    return;
}

defaultproperties
{
    Height=256.0000000
    Width=256.0000000
    GroupName="Sheet"
    BitmapFilename="BBSheet"
    ToolTip="Sheet"
}