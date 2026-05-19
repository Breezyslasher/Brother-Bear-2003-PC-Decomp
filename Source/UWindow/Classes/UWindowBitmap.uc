class UWindowBitmap extends UWindowWindow;

var Texture t;
var Region R;
var bool bStretch;
var bool bCenter;

function Paint(Canvas C, float X, float Y)
{
    // End:0x5C
    if(bStretch)
    {
        DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, WinWidth, WinHeight, byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);        
    }
    else
    {
        // End:0xE8
        if(bCenter)
        {
            DrawStretchedTextureSegment(C, (WinWidth - byte(R.W)) / byte(2), (WinHeight - byte(R.H)) / byte(2), byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);            
        }
        else
        {
            DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, byte(R.W), byte(R.H), byte(R.X), byte(R.Y), byte(R.W), byte(R.H), t);
        }
    }
    return;
}
