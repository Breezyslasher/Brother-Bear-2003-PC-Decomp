class Texture extends Bitmap
    native
    noexport
    safereplace;

enum EFootstepSound
{
    FOOTSTEP_Stone,                 // 0
    FOOTSTEP_Rug,                   // 1
    FOOTSTEP_Wood,                  // 2
    FOOTSTEP_cave,                  // 3
    FOOTSTEP_cloud,                 // 4
    FOOTSTEP_wet,                   // 5
    FOOTSTEP_grass,                 // 6
    FOOTSTEP_metal,                 // 7
    FOOTSTEP_snow,                  // 8
    FOOTSTEP_dirt,                  // 9
    FOOTSTEP_leaves,                // 10
    FOOTSTEP_lava,                  // 11
    FOOTSTEP_drylava                // 12
};

enum ELODSet
{
    LODSET_None,                    // 0
    LODSET_World,                   // 1
    LODSET_Skin                     // 2
};

var() Texture BumpMap;
var() Texture DetailTexture;
var() Texture MacroTexture;
var() float Diffuse;
var() float Specular;
var() float Alpha;
var() float DrawScale;
var() float Friction;
var() float MipMult;
var() Texture.EFootstepSound FootstepSound;
var() Sound HitSound;
var bool bInvisible;
var(Surface) editconst bool bMasked;
var(Surface) bool bTransparent;
var bool bNotSolid;
var(Surface) bool bEnvironment;
var bool bSemisolid;
var(Surface) bool bModulate;
var(Surface) bool bFakeBackdrop;
var(Surface) bool bTwoSided;
var(Surface) bool bAutoUPan;
var(Surface) bool bAutoVPan;
var(Surface) bool bNoSmooth;
var(Surface) bool bBigWavy;
var(Surface) bool bSmallWavy;
var(Surface) bool bWaterWavy;
var bool bLowShadowDetail;
var bool bNoMerge;
var(Surface) bool bCloudWavy;
var bool bDirtyShadows;
var bool bHighLedge;
var bool bSpecialLit;
var bool bGouraud;
var(Surface) bool bUnlit;
var bool bHighShadowDetail;
var bool bPortal;
var const bool bMirrored;
var const bool bX2;
var const bool bX3;
var const bool bX4;
var const bool bX5;
var const bool bX6;
var const bool bX7;
var(Quality) private bool bHighColorQuality;
var(Quality) private bool bHighTextureQuality;
var private bool bRealtime;
var private bool bParametric;
var private transient bool bRealtimeChanged;
var private bool bHasComp;
var(Quality) Texture.ELODSet LODSet;
var(Animation) Texture AnimNext;
var transient Texture AnimCurrent;
var(Animation) byte PrimeCount;
var transient byte PrimeCurrent;
var(Animation) float MinFrameRate;
var(Animation) float MaxFrameRate;
var transient float Accumulator;
var native const array<int> Mips;
var native const array<int> CompMips;
var native const array<int> LowColorMips;
var const Bitmap.ETextureFormat CompFormat;
var const Color LowColorMipZero;

defaultproperties
{
    Diffuse=1.0000000
    Specular=1.0000000
    DrawScale=1.0000000
    Friction=1.0000000
    MipMult=1.0000000
    LODSet=1
}