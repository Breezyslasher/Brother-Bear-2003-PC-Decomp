class Bitmap extends Object
    native
    noexport;

enum ETextureFormat
{
    TEXF_P8,                        // 0
    TEXF_RGB32,                     // 1
    TEXF_RGB64,                     // 2
    TEXF_DXT1,                      // 3
    TEXF_RGB24                      // 4
};

var const Bitmap.ETextureFormat Format;
var(Texture) Palette Palette;
var const byte UBits;
var const byte VBits;
var const int USize;
var const int VSize;
var(Texture) const int UClamp;
var(Texture) const int VClamp;
var const Color MipZero;
var const Color MaxColor;
var const int InternalTime[2];

defaultproperties
{
    MipZero=(R=64,G=128,B=64,A=0)
    MaxColor=(R=255,G=255,B=255,A=255)
}