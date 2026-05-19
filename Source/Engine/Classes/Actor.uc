class Actor extends Object
    abstract
    native
    nativereplication;

enum EPhysics
{
    PHYS_None,                      // 0
    PHYS_Walking,                   // 1
    PHYS_Falling,                   // 2
    PHYS_Swimming,                  // 3
    PHYS_Flying,                    // 4
    PHYS_Rotating,                  // 5
    PHYS_Projectile,                // 6
    PHYS_Rolling,                   // 7
    PHYS_Interpolating,             // 8
    PHYS_MovingBrush,               // 9
    PHYS_Spider,                    // 10
    PHYS_Trailer                    // 11
};

enum ENetRole
{
    ROLE_None,                      // 0
    ROLE_DumbProxy,                 // 1
    ROLE_SimulatedProxy,            // 2
    ROLE_AutonomousProxy,           // 3
    ROLE_Authority                  // 4
};

enum ESpellType
{
    SPELL_None,                     // 0
    SPELL_Alohomora,                // 1
    SPELL_Incendio,                 // 2
    SPELL_LocomotorWibbly,          // 3
    SPELL_Lumos,                    // 4
    SPELL_Nox,                      // 5
    SPELL_PetrificusTotalus,        // 6
    SPELL_WingardiumLeviosa,        // 7
    SPELL_Verdimillious,            // 8
    SPELL_Vermillious,              // 9
    SPELL_Flintifores,              // 10
    SPELL_Reparo,                   // 11
    SPELL_MucorAdNauseum,           // 12
    SPELL_Flipendo,                 // 13
    SPELL_Ectomatic,                // 14
    SPELL_Avifores,                 // 15
    SPELL_Lapifors,                 // 16
    SPELL_FireCracker,              // 17
    SPELL_Transfiguration,          // 18
    SPELL_WingSustain,              // 19
    SPELL_Diffindo,                 // 20
    SPELL_Skurge,                   // 21
    SPELL_Spongify,                 // 22
    SPELL_Rictusempra,              // 23
    SPELL_Ecto,                     // 24
    SPELL_Fire,                     // 25
    SPELL_DuelRictusempra,          // 26
    SPELL_DuelMimblewimble,         // 27
    SPELL_DuelExpelliarmus          // 28
};

enum EDrawType
{
    DT_None,                        // 0
    DT_Sprite,                      // 1
    DT_Mesh,                        // 2
    DT_Brush,                       // 3
    DT_RopeSprite,                  // 4
    DT_VerticalSprite,              // 5
    DT_Terraform,                   // 6
    DT_SpriteAnimOnce,              // 7
    DT_Particles,                   // 8
    DT_Emitter                      // 9
};

enum ERenderStyle
{
    STY_None,                       // 0
    STY_Normal,                     // 1
    STY_Masked,                     // 2
    STY_Translucent,                // 3
    STY_Modulated                   // 4
};

enum ESoundOcclusion
{
    OCCLUSION_Default,              // 0
    OCCLUSION_None,                 // 1
    OCCLUSION_BSP,                  // 2
    OCCLUSION_StaticMeshes          // 3
};

enum ESoundSlot
{
    SLOT_None,                      // 0
    SLOT_Misc,                      // 1
    SLOT_Pain,                      // 2
    SLOT_Interact,                  // 3
    SLOT_Ambient,                   // 4
    SLOT_Talk,                      // 5
    SLOT_Interface                  // 6
};

enum EMusicTransition
{
    MTRAN_None,                     // 0
    MTRAN_Instant,                  // 1
    MTRAN_Segue,                    // 2
    MTRAN_Fade,                     // 3
    MTRAN_FastFade,                 // 4
    MTRAN_SlowFade                  // 5
};

enum ECollideType
{
    CT_AlignedCylinder,             // 0
    CT_OrientedCylinder,            // 1
    CT_Box,                         // 2
    CT_Shape,                       // 3
    CT_AlignedOvalCylinder,         // 4
    CT_OrientedOvalCylinder         // 5
};

enum ELightType
{
    LT_None,                        // 0
    LT_Steady,                      // 1
    LT_Pulse,                       // 2
    LT_Blink,                       // 3
    LT_Flicker,                     // 4
    LT_Strobe,                      // 5
    LT_BackdropLight,               // 6
    LT_SubtlePulse,                 // 7
    LT_TexturePaletteOnce,          // 8
    LT_TexturePaletteLoop           // 9
};

enum ELightEffect
{
    LE_None,                        // 0
    LE_TorchWaver,                  // 1
    LE_FireWaver,                   // 2
    LE_WateryShimmer,               // 3
    LE_Searchlight,                 // 4
    LE_SlowWave,                    // 5
    LE_FastWave,                    // 6
    LE_CloudCast,                   // 7
    LE_StaticSpot,                  // 8
    LE_Shock,                       // 9
    LE_Disco,                       // 10
    LE_Warp,                        // 11
    LE_Spotlight,                   // 12
    LE_NonIncidence,                // 13
    LE_Shell,                       // 14
    LE_OmniBumpMap,                 // 15
    LE_Interference,                // 16
    LE_Cylinder,                    // 17
    LE_Rotor,                       // 18
    LE_Unused,                      // 19
    LE_Sunlight                     // 20
};

enum ELightSource
{
    LD_Point,                       // 0
    LD_Plane,                       // 1
    LD_Ambient                      // 2
};

enum EDodgeDir
{
    DODGE_None,                     // 0
    DODGE_Left,                     // 1
    DODGE_Right,                    // 2
    DODGE_Forward,                  // 3
    DODGE_Back,                     // 4
    DODGE_Active,                   // 5
    DODGE_Done                      // 6
};

enum ETravelType
{
    TRAVEL_Absolute,                // 0
    TRAVEL_Partial,                 // 1
    TRAVEL_Relative                 // 2
};

enum EInputAction
{
    IST_None,                       // 0
    IST_Press,                      // 1
    IST_Hold,                       // 2
    IST_Release,                    // 3
    IST_Axis                        // 4
};

enum EAnimType
{
    AT_Replace,                     // 0
    AT_Combine                      // 1
};

enum EInputKey
{
    IK_None,                        // 0
    IK_LeftMouse,                   // 1
    IK_RightMouse,                  // 2
    IK_Cancel,                      // 3
    IK_MiddleMouse,                 // 4
    IK_Unknown05,                   // 5
    IK_Unknown06,                   // 6
    IK_Unknown07,                   // 7
    IK_Backspace,                   // 8
    IK_Tab,                         // 9
    IK_Unknown0A,                   // 10
    IK_Unknown0B,                   // 11
    IK_Unknown0C,                   // 12
    IK_Enter,                       // 13
    IK_Unknown0E,                   // 14
    IK_Unknown0F,                   // 15
    IK_Shift,                       // 16
    IK_Ctrl,                        // 17
    IK_Alt,                         // 18
    IK_Pause,                       // 19
    IK_CapsLock,                    // 20
    IK_Unknown15,                   // 21
    IK_Unknown16,                   // 22
    IK_Unknown17,                   // 23
    IK_Unknown18,                   // 24
    IK_Unknown19,                   // 25
    IK_Unknown1A,                   // 26
    IK_Escape,                      // 27
    IK_Unknown1C,                   // 28
    IK_Unknown1D,                   // 29
    IK_Unknown1E,                   // 30
    IK_Unknown1F,                   // 31
    IK_Space,                       // 32
    IK_PageUp,                      // 33
    IK_PageDown,                    // 34
    IK_End,                         // 35
    IK_Home,                        // 36
    IK_Left,                        // 37
    IK_Up,                          // 38
    IK_Right,                       // 39
    IK_Down,                        // 40
    IK_Select,                      // 41
    IK_Print,                       // 42
    IK_Execute,                     // 43
    IK_PrintScrn,                   // 44
    IK_Insert,                      // 45
    IK_Delete,                      // 46
    IK_Help,                        // 47
    IK_0,                           // 48
    IK_1,                           // 49
    IK_2,                           // 50
    IK_3,                           // 51
    IK_4,                           // 52
    IK_5,                           // 53
    IK_6,                           // 54
    IK_7,                           // 55
    IK_8,                           // 56
    IK_9,                           // 57
    IK_Unknown3A,                   // 58
    IK_Unknown3B,                   // 59
    IK_Unknown3C,                   // 60
    IK_Unknown3D,                   // 61
    IK_Unknown3E,                   // 62
    IK_Unknown3F,                   // 63
    IK_Unknown40,                   // 64
    IK_A,                           // 65
    IK_B,                           // 66
    IK_C,                           // 67
    IK_D,                           // 68
    IK_E,                           // 69
    IK_F,                           // 70
    IK_G,                           // 71
    IK_H,                           // 72
    IK_I,                           // 73
    IK_J,                           // 74
    IK_K,                           // 75
    IK_L,                           // 76
    IK_M,                           // 77
    IK_N,                           // 78
    IK_O,                           // 79
    IK_P,                           // 80
    IK_Q,                           // 81
    IK_R,                           // 82
    IK_S,                           // 83
    IK_T,                           // 84
    IK_U,                           // 85
    IK_V,                           // 86
    IK_W,                           // 87
    IK_X,                           // 88
    IK_Y,                           // 89
    IK_Z,                           // 90
    IK_Unknown5B,                   // 91
    IK_Unknown5C,                   // 92
    IK_Unknown5D,                   // 93
    IK_Unknown5E,                   // 94
    IK_Unknown5F,                   // 95
    IK_NumPad0,                     // 96
    IK_NumPad1,                     // 97
    IK_NumPad2,                     // 98
    IK_NumPad3,                     // 99
    IK_NumPad4,                     // 100
    IK_NumPad5,                     // 101
    IK_NumPad6,                     // 102
    IK_NumPad7,                     // 103
    IK_NumPad8,                     // 104
    IK_NumPad9,                     // 105
    IK_GreyStar,                    // 106
    IK_GreyPlus,                    // 107
    IK_Separator,                   // 108
    IK_GreyMinus,                   // 109
    IK_NumPadPeriod,                // 110
    IK_GreySlash,                   // 111
    IK_F1,                          // 112
    IK_F2,                          // 113
    IK_F3,                          // 114
    IK_F4,                          // 115
    IK_F5,                          // 116
    IK_F6,                          // 117
    IK_F7,                          // 118
    IK_F8,                          // 119
    IK_F9,                          // 120
    IK_F10,                         // 121
    IK_F11,                         // 122
    IK_F12,                         // 123
    IK_F13,                         // 124
    IK_F14,                         // 125
    IK_F15,                         // 126
    IK_F16,                         // 127
    IK_F17,                         // 128
    IK_F18,                         // 129
    IK_F19,                         // 130
    IK_F20,                         // 131
    IK_F21,                         // 132
    IK_F22,                         // 133
    IK_F23,                         // 134
    IK_F24,                         // 135
    IK_Unknown88,                   // 136
    IK_Unknown89,                   // 137
    IK_Unknown8A,                   // 138
    IK_Unknown8B,                   // 139
    IK_Unknown8C,                   // 140
    IK_Unknown8D,                   // 141
    IK_Unknown8E,                   // 142
    IK_Unknown8F,                   // 143
    IK_NumLock,                     // 144
    IK_ScrollLock,                  // 145
    IK_Unknown92,                   // 146
    IK_Unknown93,                   // 147
    IK_Unknown94,                   // 148
    IK_Unknown95,                   // 149
    IK_Unknown96,                   // 150
    IK_Unknown97,                   // 151
    IK_Unknown98,                   // 152
    IK_Unknown99,                   // 153
    IK_Unknown9A,                   // 154
    IK_Unknown9B,                   // 155
    IK_Unknown9C,                   // 156
    IK_Unknown9D,                   // 157
    IK_Unknown9E,                   // 158
    IK_Unknown9F,                   // 159
    IK_LShift,                      // 160
    IK_RShift,                      // 161
    IK_LControl,                    // 162
    IK_RControl,                    // 163
    IK_UnknownA4,                   // 164
    IK_UnknownA5,                   // 165
    IK_UnknownA6,                   // 166
    IK_UnknownA7,                   // 167
    IK_UnknownA8,                   // 168
    IK_UnknownA9,                   // 169
    IK_UnknownAA,                   // 170
    IK_UnknownAB,                   // 171
    IK_UnknownAC,                   // 172
    IK_UnknownAD,                   // 173
    IK_UnknownAE,                   // 174
    IK_UnknownAF,                   // 175
    IK_UnknownB0,                   // 176
    IK_UnknownB1,                   // 177
    IK_UnknownB2,                   // 178
    IK_UnknownB3,                   // 179
    IK_UnknownB4,                   // 180
    IK_UnknownB5,                   // 181
    IK_UnknownB6,                   // 182
    IK_UnknownB7,                   // 183
    IK_UnknownB8,                   // 184
    IK_UnknownB9,                   // 185
    IK_Semicolon,                   // 186
    IK_Equals,                      // 187
    IK_Comma,                       // 188
    IK_Minus,                       // 189
    IK_Period,                      // 190
    IK_Slash,                       // 191
    IK_Tilde,                       // 192
    IK_UnknownC1,                   // 193
    IK_UnknownC2,                   // 194
    IK_UnknownC3,                   // 195
    IK_UnknownC4,                   // 196
    IK_UnknownC5,                   // 197
    IK_UnknownC6,                   // 198
    IK_UnknownC7,                   // 199
    IK_Joy1,                        // 200
    IK_Joy2,                        // 201
    IK_Joy3,                        // 202
    IK_Joy4,                        // 203
    IK_Joy5,                        // 204
    IK_Joy6,                        // 205
    IK_Joy7,                        // 206
    IK_Joy8,                        // 207
    IK_Joy9,                        // 208
    IK_Joy10,                       // 209
    IK_Joy11,                       // 210
    IK_Joy12,                       // 211
    IK_Joy13,                       // 212
    IK_Joy14,                       // 213
    IK_Joy15,                       // 214
    IK_Joy16,                       // 215
    IK_UnknownD8,                   // 216
    IK_UnknownD9,                   // 217
    IK_UnknownDA,                   // 218
    IK_LeftBracket,                 // 219
    IK_Backslash,                   // 220
    IK_RightBracket,                // 221
    IK_SingleQuote,                 // 222
    IK_UnknownDF,                   // 223
    IK_JoyX,                        // 224
    IK_JoyY,                        // 225
    IK_JoyZ,                        // 226
    IK_JoyR,                        // 227
    IK_MouseX,                      // 228
    IK_MouseY,                      // 229
    IK_MouseZ,                      // 230
    IK_MouseW,                      // 231
    IK_JoyU,                        // 232
    IK_JoyV,                        // 233
    IK_UnknownEA,                   // 234
    IK_UnknownEB,                   // 235
    IK_MouseWheelUp,                // 236
    IK_MouseWheelDown,              // 237
    IK_Unknown10E,                  // 238
    UK_Unknown10F,                  // 239
    IK_JoyPovUp,                    // 240
    IK_JoyPovDown,                  // 241
    IK_JoyPovLeft,                  // 242
    IK_JoyPovRight,                 // 243
    IK_UnknownF4,                   // 244
    IK_UnknownF5,                   // 245
    IK_Attn,                        // 246
    IK_CrSel,                       // 247
    IK_ExSel,                       // 248
    IK_ErEof,                       // 249
    IK_Play,                        // 250
    IK_Zoom,                        // 251
    IK_NoName,                      // 252
    IK_PA1,                         // 253
    IK_OEMClear                     // 254
};

enum ESoundParam
{
    SOUND_Volume,                   // 0
    SOUND_Radius,                   // 1
    SOUND_Pitch                     // 2
};

struct PointRegion
{
    var ZoneInfo Zone;
    var int iLeaf;
    var byte ZoneNumber;
};

var(Advanced) const bool bStatic;
var(Advanced) bool bHidden;
var(Advanced) const bool bNoDelete;
var bool bAnimFinished;
var(Display) bool bAnimLoop;
var(Display) bool bAnimMove;
var bool bAnimNotify;
var bool bAnimByOwner;
var bool bAnimTransient;
var bool bAnimNotReplaceable;
var const bool bDeleteMe;
var const transient bool bAssimilated;
var const transient bool bTicked;
var transient bool bLightChanged;
var bool bDynamicLight;
var bool bTimerLoop;
var(Advanced) bool bLabel;
var(Advanced) bool bCanTeleport;
var(Advanced) bool bHiddenEdGroup;
var(Advanced) bool bOwnerNoSee;
var(Advanced) bool bOnlyOwnerSee;
var const bool bIsMover;
var(Advanced) bool bAlwaysRelevant;
var const bool bAlwaysTick;
var(Advanced) bool bHighDetail;
var(Advanced) bool bStasis;
var(Advanced) bool bForceStasis;
var const bool bIsPawn;
var(Advanced) const bool bNetTemporary;
var(Advanced) const bool bNetOptional;
var bool bReplicateInstigator;
var(Advanced) bool bTrailerSameRotation;
var bool bTrailerPrePivot;
var(Advanced) Rotator rTrailerRotationOffset;
var bool bClientAnim;
var bool bSimFall;
var bool bCanMoveInSpecialPause;
var bool bInSpecialPause;
var(Movement) const Actor.EPhysics Physics;
var Actor.ENetRole Role;
var(Networking) Actor.ENetRole RemoteRole;
var const transient int NetTag;
var const Actor Owner;
var Actor TickParent;
var Actor TickParent2;
var(Object) name InitialState;
var(Object) name Group;
var(Object) string ExcludeGameStates;
var float TimerRate;
var const float TimerCounter;
var(Advanced) float LifeSpan;
var(Display) name AnimSequence;
var(Display) float AnimFrame;
var(Display) float AnimRate;
var float TweenRate;
var float TweenAlpha;
var byte AnimBone;
var transient Animation SkelAnim;
var array<Actor> AuxAnims;
var(Display) float LODBias;
var const LevelInfo Level;
var const transient Level XLevel;
var(Events) name Tag;
var(Events) name Event;
var Actor Target;
var Pawn Instigator;
var Inventory Inventory;
var const Actor Base;
var const PointRegion Region;
var(Movement) name AttachTag;
var(Spells) Actor.ESpellType eVulnerableToSpell;
var(GameState) bool bPersistent;
var const bool bInCurrentGameState;
var(Targeting) float SizeModifier;
var(Targeting) Vector CentreOffset;
var(Targeting) float GestureDistance;
var(Targeting) bool bGestureFaceHorizOnly;
var const byte StandingCount;
var const byte MiscNumber;
var const byte LatentByte;
var const int LatentInt;
var const float LatentFloat;
var const Actor LatentActor;
var const Actor Touching[4];
var const Actor Deleted;
var const transient int CollisionTag;
var const transient int LightingTag;
var const transient int OtherTag;
var const transient int ExtraTag;
var const transient int SpecialTag;
var(Movement) const Vector Location;
var(Movement) const Rotator Rotation;
var const Vector OldLocation;
var const Vector ColLocation;
var(Movement) Vector Velocity;
var(Movement) float IPSpeed;
var Vector Acceleration;
var(Filter) float OddsOfAppearing;
var(Advanced) bool bHiddenEd;
var(Advanced) bool bDirectional;
var const bool bSelected;
var const bool bMemorized;
var const bool bHighlighted;
var bool bEdLocked;
var(Advanced) bool bEdShouldSnap;
var transient bool bEdSnap;
var const transient bool bTempEditor;
var(Filter) bool bDifficulty0;
var(Filter) bool bDifficulty1;
var(Filter) bool bDifficulty2;
var(Filter) bool bDifficulty3;
var(Filter) bool bSinglePlayer;
var(Filter) bool bNet;
var(Filter) bool bNetSpecial;
var(Filter) bool bRelevantInSoftwareRenderer;
var bool bScriptInitialized;
var Actor HitActor;
var(Display) Actor.EDrawType DrawType;
var(Display) Actor.ERenderStyle Style;
var(Display) Texture Sprite;
var(Display) Texture Texture;
var(Display) Texture Skin;
var(Display) Mesh Mesh;
var const export Model Brush;
var(Display) float DrawScale;
var Vector PrePivot;
var float SavedPrePivotX;
var float SavedPrePivotY;
var float SavedPrePivotZ;
var(Display) float ScaleGlow;
var(Display) float SpecularGlow;
var(Display) float VisibilityRadius;
var(Display) float VisibilityHeight;
var(Display) byte AmbientGlow;
var(Display) byte SpecularWidth;
var(Display) byte Fatness;
var(Display) byte Wideness;
var(Display) float SpriteProjForward;
var(Display) float Opacity;
var(Display) bool bUnlit;
var(Display) bool bNoSmooth;
var(Display) bool bRandomFrame;
var(Display) bool bMeshEnviroMap;
var(Display) bool bMeshCurvy;
var(Display) bool bFilterByVolume;
var(Display) bool bTwoSidedBias;
var(Display) bool bShadowCast;
var bool bHurtEntry;
var(Advanced) bool bGameRelevant;
var bool bCarriedItem;
var bool bForcePhysicsUpdate;
var(Advanced) bool bIsSecretGoal;
var(Advanced) bool bIsKillGoal;
var(Advanced) bool bIsItemGoal;
var(Advanced) bool bCollideWhenPlacing;
var(Advanced) bool bTravel;
var(Advanced) bool bMovable;
var(Display) Texture MultiSkins[8];
var(Sound) Sound AmbientSound;
var(Sound) Actor.ESoundOcclusion SoundOcclusion;
var(Sound) float SoundPitch;
var(Sound) float SoundPitchVariance;
var(Sound) float SoundRadius;
var(Sound) float SoundVolume;
var(Sound) float SoundRollOff;
var(Sound) bool SoundIs3D;
var(Sound) float SoundFadeInTime;
var(Sound) float TransientSoundVolume;
var(Sound) float TransientSoundRadius;
var(Sound) float TransientSoundPitch;
var name MouthRootBoneName;
var name MouthAnimName;
var name MouthRestAnimName;
var(Collision) const float CollisionRadius;
var(Collision) const float CollisionWidth;
var(Collision) const float CollisionHeight;
var(Collision) Actor.ECollideType CollideType;
var(Collision) const bool bCollideActors;
var(Collision) bool bCollideWorld;
var(Collision) const bool bBlockActors;
var(Collision) const bool bBlockPlayers;
var(Collision) bool bProjTarget;
var(Collision) bool bDoNotBlockProjectiles;
var(Collision) bool bAlignBottom;
var(Collision) bool bAlignBottomAlways;
var(Collision) bool bBlockCamera;
var(Collision) bool bDontBlockCameraView;
var float DesiredOpacity;
var(Lighting) Actor.ELightType LightType;
var(Lighting) Actor.ELightEffect LightEffect;
var(LightColor) byte LightBrightness;
var(LightColor) byte LightHue;
var(LightColor) byte LightSaturation;
var(Lighting) byte LightRadius;
var(Lighting) byte LightRadiusInner;
var(Lighting) byte LightPeriod;
var(Lighting) byte LightPhase;
var(Lighting) byte LightCone;
var(Lighting) byte VolumeBrightness;
var(Lighting) byte VolumeRadius;
var(Lighting) byte VolumeFog;
var(Lighting) bool bSpecialLit;
var(Lighting) bool bActorShadows;
var(Lighting) bool bCorona;
var(Lighting) bool bLensFlare;
var(LightColor) bool bDarkLight;
var(Lighting) Actor.ELightSource LightSource;
var(Movement) bool bBounce;
var(Movement) bool bFixedRotationDir;
var(Movement) bool bRotateToDesired;
var bool bInterpolating;
var(Movement) bool bInterpolating_IgnoreRot;
var const bool bJustTeleported;
var Actor.EDodgeDir DodgeDir;
var(Movement) float Mass;
var(Movement) float Buoyancy;
var(Movement) Rotator RotationRate;
var(Movement) Rotator DesiredRotation;
var float PhysAlpha;
var float PhysRate;
var Actor PendingTouch;
var float AnimLast;
var float AnimMinRate;
var Plane SimAnim;
var(Networking) float NetPriority;
var(Networking) float NetUpdateFrequency;
var const bool bNetInitial;
var const bool bNetOwner;
var const bool bNetRelevant;
var const bool bNetSee;
var const bool bNetHear;
var const bool bNetFeel;
var const bool bSimulatedPawn;
var const bool bDemoRecording;
var const bool bClientDemoRecording;
var const bool bClientDemoNetFunc;
var(Display) Class<RenderIterator> RenderIteratorClass;
var transient RenderIterator RenderInterface;
var Decal Shadow;
var(CutScene) string CutName;
var Actor CutNotifyActor;
var string CutErrorString;
var string sCutNotifyCue;
var bool bIgnoreWaterWhenFalling;

replication
{
    // Pos:0x09E
    unreliable if(bDemoRecording)
        DemoPlaySound;

    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        Owner, RemoteRole, 
        Role;

    // Pos:0x00B
    reliable if(bNetOwner && bool(Role) == bool(ROLE_Authority))
        Inventory, bNetOwner;

    // Pos:0x021
    reliable if((bReplicateInstigator && bool(RemoteRole) >= bool(ROLE_SimulatedProxy)) && bool(Role) == bool(ROLE_Authority))
        Instigator;

    // Pos:0x047
    reliable if((bool(Role) == bool(ROLE_Authority)) && !bNetOwner || !bClientAnim)
        AmbientSound;

    // Pos:0x06C
    reliable if(((AmbientSound != none) && bool(Role) == bool(ROLE_Authority)) && !bNetOwner || !bClientAnim)
        SoundPitch, SoundRadius, 
        SoundVolume;

    // Pos:0x0A4
    reliable if(bool(Role) == bool(ROLE_Authority))
        bCollideActors, bCollideWorld;

    // Pos:0x0AF
    reliable if((bCollideActors || bCollideWorld) && bool(Role) == bool(ROLE_Authority))
        CollideType, CollisionHeight, 
        CollisionRadius, CollisionWidth, 
        bBlockActors, bBlockPlayers, 
        bProjTarget;

    // Pos:0x0D0
    reliable if((!bCarriedItem && (bNetInitial || bSimulatedPawn) || bool(RemoteRole) < bool(ROLE_SimulatedProxy)) && bool(Role) == bool(ROLE_Authority))
        Location;

    // Pos:0x10E
    reliable if(((!bCarriedItem && (bool(DrawType) == bool(2)) || bool(DrawType) == bool(3)) && (bNetInitial || bSimulatedPawn) || bool(RemoteRole) < bool(ROLE_SimulatedProxy)) && bool(Role) == bool(ROLE_Authority))
        Rotation;

    // Pos:0x16C
    reliable if(bool(RemoteRole) == bool(ROLE_SimulatedProxy))
        Base;

    // Pos:0x177
    reliable if(bSimFall || ((bool(RemoteRole) == bool(ROLE_SimulatedProxy)) && bNetInitial || bSimulatedPawn) || bIsMover)
        Velocity;

    // Pos:0x1AE
    reliable if(bSimFall || ((bool(RemoteRole) == bool(ROLE_SimulatedProxy)) && bNetInitial) && !bSimulatedPawn)
        Acceleration, Physics, 
        bBounce;

    // Pos:0x1DC
    reliable if(((bool(RemoteRole) == bool(ROLE_SimulatedProxy)) && bool(Physics) == bool(5)) && bNetInitial)
        DesiredRotation, RotationRate, 
        bFixedRotationDir, bRotateToDesired;

    // Pos:0x202
    reliable if((bool(DrawType) == bool(2)) && ((bool(RemoteRole) <= bool(ROLE_SimulatedProxy)) && !bNetOwner || !bClientAnim) || bDemoRecording)
        AnimMinRate, AnimSequence, 
        SimAnim, bAnimNotify;

    // Pos:0x242
    reliable if(bool(Role) == bool(ROLE_Authority))
        bHidden, bOnlyOwnerSee;

    // Pos:0x24D
    reliable if(bool(Role) == bool(ROLE_Authority))
        DrawScale, DrawType, 
        Style, Texture;

    // Pos:0x258
    reliable if((((bool(DrawType) == bool(1)) && !bHidden) && !bOnlyOwnerSee || bNetOwner) && bool(Role) == bool(ROLE_Authority))
        Sprite;

    // Pos:0x298
    reliable if((bool(DrawType) == bool(2)) && bool(Role) == bool(ROLE_Authority))
        AmbientGlow, Fatness, 
        Mesh, MultiSkins, 
        PrePivot, ScaleGlow, 
        Skin, SpecularGlow, 
        SpecularWidth, Wideness, 
        bMeshEnviroMap, bUnlit;

    // Pos:0x2B3
    reliable if((bool(DrawType) == bool(3)) && bool(Role) == bool(ROLE_Authority))
        Brush;

    // Pos:0x2CE
    reliable if(bool(Role) == bool(ROLE_Authority))
        LightType;

    // Pos:0x2D9
    reliable if((bool(LightType) != bool(0)) && bool(Role) == bool(ROLE_Authority))
        LightBrightness, LightEffect, 
        LightHue, LightPeriod, 
        LightPhase, LightRadius, 
        LightRadiusInner, LightSaturation, 
        VolumeBrightness, VolumeRadius, 
        bDarkLight, bSpecialLit;

    // Pos:0x2F4
    reliable if(bool(Role) < bool(ROLE_Authority))
        BroadcastLocalizedMessage, BroadcastMessage;
}

function name StringToAnimName(string AnimName)
{
    // End:0x16
    if(__NFUN_263__(, AnimName))
    {
        /* Statement decompilation error: Object reference not set to an instance of an object.
            
        */

        // BadToken (0x5A)
        /*@Error*/;
        AnimName        
    }
    else
    {
        return 'None';
    }
    return;
}

function float DeliverLocalizedDialog(string dlgId, bool bPlaySound, float fDisplayDuration, optional string intFileName, optional string ExplicitString)
{
    local Sound dlgSound;
    local string dlgString;
    local float sndLen;
    local int I;

    // End:0x8B
    if(ExplicitString == "")
    {
        // End:0x3B
        if(intFileName == "")
        {
            dlgString = Localize("all", dlgId, "HPdialog");            
        }
        else
        {
            dlgString = Localize("all", dlgId, intFileName);
        }
        // End:0x88
        if(bPlaySound)
        {
            dlgSound = Sound(DynamicLoadObject("AllDialog." $ dlgId, Class'Engine.Sound'));
        }        
    }
    else
    {
        dlgString = ExplicitString;
    }
    // End:0xCC
    if(dlgSound != none)
    {
        sndLen = GetSoundDuration(dlgSound);
        __NFUN_264__(dlgSound, 5, 1.4000000,, 10000.0000000,, true);        
    }
    else
    {
        sndLen = FMax(byte((Len(dlgString) * 3) / 20), 3.0000000);
    }
    // End:0x100
    if(fDisplayDuration > byte(0))
    {
        sndLen = fDisplayDuration;
    }
    dlgString = HandleFacialExpression(dlgString, bool(sndLen));
    Level.PlayerHeroActor.myHUD.SetSubtitleText(dlgString, sndLen);
    return sndLen;
    return;
}

function bool CutCommand_Say(string Command, optional string cue, optional bool bFastFlag)
{
    local string sSayText, sSayTextID;
    local Sound dlgSound;
    local float sndLen;
    local TimedCue tcue;
    local bool bIndefiniteText;
    local string sString;
    local int I;
    local bool bNoSubtitle;

    // End:0x1F
    if(bFastFlag)
    {
        CutNotifyActor.CutCue(cue);
        return true;
    }
    sSayTextID = ParseDelimitedString(Command, " ", 2, false);
    sSayText = Localize("all", sSayTextID, "HPdialog");
    dlgSound = Sound(DynamicLoadObject("AllDialog." $ sSayTextID, Class'Engine.Sound'));
    // End:0xB5
    if(dlgSound != none)
    {
        sndLen = GetSoundDuration(dlgSound);
        __NFUN_264__(dlgSound, 5, 1.4000000,, 100000.0000000,, true);        
    }
    else
    {
        sndLen = (byte(Len(sSayText)) * 0.0100000) + 3.0000000;
    }
    bNoSubtitle = false;
    I = 0;
    J0xE0:

    // End:0x189 [Loop If]
    if(I < 20)
    {
        sString = ParseDelimitedString(Command, " ", I, false);
        // End:0x118
        if(sString == "")
        {
            // [Explicit Break]
            goto J0x189;
            // [Explicit Continue]
            goto J0x17F;
        }
        // End:0x151
        if(Left(sString, Len("IndefiniteText")) ~= "IndefiniteText")
        {
            bIndefiniteText = true;
            // [Explicit Continue]
            goto J0x17F;
        }
        // End:0x17F
        if(Left(sString, Len("NoSubtitle")) ~= "NoSubtitle")
        {
            bNoSubtitle = true;
        }
        J0x17F:

        I++;
        // [Loop Continue]
        goto J0xE0;
    }
    J0x189:

    sSayText = HandleFacialExpression(sSayText, bool(sndLen));
    tcue = __NFUN_278__(Class'Engine.TimedCue');
    tcue.CutNotifyActor = self;
    tcue.SetupTimer(sndLen + 0.5000000, cue);
    // End:0x24B
    if(!bNoSubtitle)
    {
        // End:0x220
        if(bIndefiniteText)
        {
            Level.PlayerHeroActor.myHUD.SetSubtitleText(sSayText, 0.0000000);            
        }
        else
        {
            Level.PlayerHeroActor.myHUD.SetSubtitleText(sSayText, sndLen);
        }
    }
    return true;
    return;
}

function string HandleFacialExpression(string dlgString, int sndLen, optional bool bDONTdoFacialAnim)
{
    local int I;

    // End:0x8A
    if(Left(dlgString, 1) == "[")
    {
        I = InStr(dlgString, "]");
        // End:0x8A
        if(I != -1)
        {
            // End:0x75
            if(!bDONTdoFacialAnim && Pawn(self) != none)
            {
                // BadToken (0x5A)
                Pawn(self).PlayFacialAnim(, Mid(dlgString, 1, I - 1), false, 0.0000000, byte(sndLen));
            }
            dlgString = Mid(dlgString, I + 1);
        }
    }
    return dlgString;
    return;
}

function bool SetLocation2(Vector V)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x48 [Loop If]
    if(I <= 50)
    {
        // End:0x38
        if(SetLocation(V + Vec(0.0000000, 0.0000000, byte(I))))
        {
            return true;
        }
        I += bool(2.5000000);
        // [Loop Continue]
        goto J0x07;
    }
    return false;
    return;
}

function Actor FancySpawn(Class<Actor> Type, optional Actor Owner, optional name SpawnTag, optional Vector SpawnLocation, optional Rotator SpawnRotation, optional bool bZOnly)
{
    local float R;
    local Actor A;
    local Vector V;

    V = SpawnLocation;
    // End:0x2D
    if(V == vect(0.0000000, 0.0000000, 0.0000000))
    {
        V = Location;
    }
    R = 0.0000000;
    R = 0.0000000;
    J0x43:

    // End:0x24E [Loop If]
    if(R < byte(70))
    {
        // End:0x1D3
        if(!bZOnly)
        {
            A = __NFUN_278__(Type, Owner, SpawnTag, V + Vec(R, 0.0000000, 0.0000000), SpawnRotation);
            // End:0xA5
            if(A != none)
            {
                return A;
            }
            A = __NFUN_278__(Type, Owner, SpawnTag, V + Vec(-R, 0.0000000, 0.0000000), SpawnRotation);
            // End:0xF1
            if(A != none)
            {
                return A;
            }
            A = __NFUN_278__(Type, Owner, SpawnTag, V + Vec(0.0000000, R, 0.0000000), SpawnRotation);
            // End:0x13B
            if(A != none)
            {
                return A;
            }
            A = __NFUN_278__(Type, Owner, SpawnTag, V + Vec(0.0000000, -R, 0.0000000), SpawnRotation);
            // End:0x187
            if(A != none)
            {
                return A;
            }
            A = __NFUN_278__(Type, Owner, SpawnTag, V + Vec(0.0000000, 0.0000000, -R), SpawnRotation);
            // End:0x1D3
            if(A != none)
            {
                return A;
            }
        }
        A = __NFUN_278__(Type, Owner, SpawnTag, V + Vec(0.0000000, 0.0000000, R), SpawnRotation);
        // End:0x21D
        if(A != none)
        {
            return A;
        }
        LogInternal("*******FancySpawn r = " $ string(R));
        R += 2.5000000;
        // [Loop Continue]
        goto J0x43;
    }
    return none;
    return;
}

function CutBypass()
{
    return;
}

function GlobalCutBypass()
{
    local TimedCue TC;
    local int I;

    // End:0x34
    foreach AllActors(Class'Engine.TimedCue', TC)
    {
        // End:0x33
        if(TC.CutNotifyActor == self)
        {
            TC.Timer();
        }        
    }    
    __NFUN_568__(none, 5);
    return;
}

function bool CutQuestion(string question)
{
    CutErrorString = (string(self) $ " Doesn't know the answer to the question:") $ question;
    return false;
    return;
}

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, targetName;
    local Actor TempActor;
    local Sound tempSound;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x3F
    if(sActualCommand ~= "Say")
    {
        return CutCommand_Say(Command, cue, bFastFlag);        
    }
    else
    {
        // End:0x161
        if(sActualCommand ~= "Teleport")
        {
            targetName = ParseDelimitedString(Command, " ", 2, false);
            // End:0x96
            foreach AllActors(Class'Engine.Actor', TempActor)
            {
                // End:0x95
                if(TempActor.CutName ~= targetName)
                {
                    // End:0x96
                    break;
                }                
            }            
            // End:0x125
            if(TempActor != none)
            {
                // End:0x115
                if(!SetLocation2(TempActor.Location))
                {
                    cm(("*********** ERROR Teleport:SetLocation2 for " $ string(Name)) $ " failed.  No room for move");
                }
                CutCue(cue);
                return true;                
            }
            else
            {
                CutErrorString = "Can't find Teleport location:" $ targetName;
                CutCue(cue);
                return false;
            }            
        }
        else
        {
            // End:0x20C
            if(sActualCommand ~= "PlaySound")
            {
                targetName = ParseDelimitedString(Command, " ", 2, false);
                tempSound = Sound(DynamicLoadObject(targetName, Class'Engine.Sound'));
                // End:0x1F7
                if(tempSound == none)
                {
                    CutErrorString = "Can't play a sound. Can't find sound:" $ targetName;
                    CutCue(cue);
                    return false;                    
                }
                else
                {
                    __NFUN_264__(tempSound);
                    CutCue(cue);
                    return true;
                }
            }
        }
    }
    // End:0x2C6
    if(sActualCommand ~= "SetAmbientSound")
    {
        targetName = ParseDelimitedString(Command, " ", 2, false);
        tempSound = Sound(DynamicLoadObject(targetName, Class'Engine.Sound'));
        // End:0x2AB
        if(tempSound == none)
        {
            CutErrorString = "Can't SetAmbientSound. Can't find sound:" $ targetName;
            CutCue(cue);
            return false;            
        }
        else
        {
            AmbientSound = tempSound;
            CutCue(cue);
            return true;
        }        
    }
    else
    {
        // End:0x2E1
        if(sActualCommand ~= "Destroy")
        {
            Destroy();
            return true;            
        }
        else
        {
            // End:0x32E
            if(sActualCommand ~= "ShadowOn")
            {
                cm("Turning ShadowOn for " $ string(self));
                bShadowCast = true;
                CutCue(cue);
                return true;                
            }
            else
            {
                // End:0x37A
                if(sActualCommand ~= "ShadowOff")
                {
                    cm("Turning ShadowOff for " $ string(self));
                    bShadowCast = false;
                    CutCue(cue);
                    return true;
                }
            }
        }
    }
    CutErrorString = (string(self) $ "->CutCommand not supported:") $ Command;
    CutCue(cue);
    return false;
    return;
}

function CutCue(string cue)
{
    // End:0x2C
    if((CutNotifyActor != none) && CutNotifyActor != self)
    {
        CutNotifyActor.CutCue(cue);
    }
    return;
    return;
}

function DoCutCueNotify()
{
    // End:0x2D
    if((CutNotifyActor != none) && sCutNotifyCue != "")
    {
        CutNotifyActor.CutCue(sCutNotifyCue);
    }
    sCutNotifyCue = "";
    return;
}

function string ParseDelimitedString(string Text, string Delimiter, int Count, optional bool bToEndOfLine)
{
    local string Result;
    local int Found, I;
    local string S;

    Result = "";
    Found = 1;
    I = 0;
    J0x16:

    // End:0xBA [Loop If]
    if(I < Len(Text))
    {
        S = Mid(Text, I, 1);
        // End:0x8F
        if(InStr(Delimiter, S) != -1)
        {
            // End:0x85
            if(Found == Count)
            {
                // End:0x7F
                if(bToEndOfLine)
                {
                    return Result $ Mid(Text, I);                    
                }
                else
                {
                    return Result;
                }
            }
            Found++;
            // [Explicit Continue]
            goto J0xB0;
        }
        // End:0xB0
        if(Found >= Count)
        {
            Result = Result $ S;
        }
        J0xB0:

        I++;
        // [Loop Continue]
        goto J0x16;
    }
    return Result;
    return;
}

// Export UActor::execConsoleCommand(FFrame&, void* const)
native function string ConsoleCommand(string Command);

// Export UActor::execError(FFrame&, void* const)
native(233) final function Error(coerce string S);

// Export UActor::execSleep(FFrame&, void* const)
native(256) final latent function Sleep(float Seconds);

// Export UActor::execSetCollision(FFrame&, void* const)
native(262) final function SetCollision(optional bool NewColActors, optional bool NewBlockActors, optional bool NewBlockPlayers);

// Export UActor::execSetCollisionSize(FFrame&, void* const)
native(283) final function bool SetCollisionSize(float NewRadius, float NewHeight, optional float NewWidth);

// Export UActor::execGetWorldCollisionBox(FFrame&, void* const)
native(286) final function BoundingBox GetWorldCollisionBox(optional bool bVisual);

// Export UActor::execGetRenderExtent(FFrame&, void* const)
native(274) final function Vector GetRenderExtent();

// Export UActor::execMove(FFrame&, void* const)
native(266) final function bool Move(Vector Delta);

// Export UActor::execSetLocation(FFrame&, void* const)
native(267) final function bool SetLocation(Vector NewLocation);

// Export UActor::execSetRotation(FFrame&, void* const)
native(299) final function bool SetRotation(Rotator NewRotation);

// Export UActor::execMoveSmooth(FFrame&, void* const)
native(3969) final function bool MoveSmooth(Vector Delta);

// Export UActor::execAutonomousPhysics(FFrame&, void* const)
native(3971) final function AutonomousPhysics(float DeltaSeconds);

// Export UActor::execSetBase(FFrame&, void* const)
native(298) final function SetBase(Actor NewBase);

// Export UActor::execSetOwner(FFrame&, void* const)
native(272) final function SetOwner(Actor NewOwner);

// Export UActor::execSaveGameExists(FFrame&, void* const)
native(3972) final function bool SaveGameExists();

// Export UActor::execPlayAnim(FFrame&, void* const)
native(259) final function PlayAnim(name Sequence, optional float Rate, optional float TweenTime, optional Actor.EAnimType Type, optional name RootBone);

// Export UActor::execLoopAnim(FFrame&, void* const)
native(260) final function LoopAnim(name Sequence, optional float Rate, optional float TweenTime, optional float MinRate, optional Actor.EAnimType Type, optional name RootBone);

// Export UActor::execTweenAnim(FFrame&, void* const)
native(294) final function TweenAnim(name Sequence, float Time);

// Export UActor::execIsAnimating(FFrame&, void* const)
native(282) final function bool IsAnimating(optional name RootBone);

// Export UActor::execGetAnimGroup(FFrame&, void* const)
native(293) final function name GetAnimGroup(name Sequence);

// Export UActor::execFinishAnim(FFrame&, void* const)
native(261) final latent function FinishAnim(optional name RootBone);

// Export UActor::execHasAnim(FFrame&, void* const)
native(263) final function bool HasAnim(name Sequence);

// Export UActor::execCreateAnimChannel(FFrame&, void* const)
native(265) final function Actor CreateAnimChannel(Class NewClass, Actor.EAnimType Type, name RootBone, optional bool bTransient, optional bool bNotReplaceable);

// Export UActor::execBoneNumber(FFrame&, void* const)
native(268) final function int BoneNumber(name Bone);

// Export UActor::execBoneName(FFrame&, void* const)
native(269) final function name BoneName(int Bone);

// Export UActor::execBonePos(FFrame&, void* const)
native(257) final function Vector BonePos(name Bone);

// Export UActor::execBoneRot(FFrame&, void* const)
native(328) final function Rotator BoneRot(name Bone);

event AnimEnd()
{
    return;
}

// Export UActor::execLinkSkelAnim(FFrame&, void* const)
native final function LinkSkelAnim(Animation Anim);

// Export UActor::execFinishInterpolation(FFrame&, void* const)
native(301) final latent function FinishInterpolation();

// Export UActor::execSetPhysics(FFrame&, void* const)
native(3970) final function SetPhysics(Actor.EPhysics newPhysics);

function AttachToOwner(optional name OwnerBone)
{
    SetPhysics(11);
    AnimBone = bool(Owner.__NFUN_268__(OwnerBone) + 1);
    return;
}

// Export UActor::execPlayMusic(FFrame&, void* const)
native final function int PlayMusic(string Song, float FadeInTime, optional bool bLoopMusic);

// Export UActor::execStopMusic(FFrame&, void* const)
native final function StopMusic(int SongHandle, float FadeOutTime);

// Export UActor::execStopAllMusic(FFrame&, void* const)
native final function StopAllMusic(float FadeOutTime);

event Spawned()
{
    return;
}

event Destroyed()
{
    return;
}

event Expired()
{
    return;
}

event GainedChild(Actor Other)
{
    return;
}

event LostChild(Actor Other)
{
    return;
}

event Tick(float DeltaTime)
{
    return;
}

event Trigger(Actor Other, Pawn EventInstigator)
{
    return;
}

event UnTrigger(Actor Other, Pawn EventInstigator)
{
    return;
}

event BeginEvent()
{
    return;
}

event EndEvent()
{
    return;
}

event Timer()
{
    return;
}

event HitWall(Vector HitNormal, Actor HitWall)
{
    return;
}

event Falling()
{
    return;
}

event Landed(Vector HitNormal)
{
    return;
}

event ZoneChange(ZoneInfo NewZone)
{
    return;
}

event Touch(Actor Other)
{
    return;
}

event PostTouch(Actor Other)
{
    return;
}

event UnTouch(Actor Other)
{
    return;
}

event Bump(Actor Other)
{
    return;
}

event BaseChange()
{
    return;
}

event Attach(Actor Other)
{
    return;
}

event Detach(Actor Other)
{
    return;
}

event KillCredit(Actor Other)
{
    return;
}

event Actor SpecialHandling(Pawn Other)
{
    return;
}

event NodeReached(Pawn Other)
{
    return;
}

event bool EncroachingOn(Actor Other)
{
    return;
}

event EncroachedBy(Actor Other)
{
    return;
}

event FinishedInterpolation(InterpolationPoint Other)
{
    return;
}

event EndedRotation()
{
    return;
}

event FellOutOfWorld()
{
    SetPhysics(0);
    Destroy();
    return;
}

event KilledBy(Pawn EventInstigator)
{
    return;
}

event TakeDamage(int Damage, Pawn EventInstigator, Vector HitLocation, Vector Momentum, name DamageType)
{
    return;
}

event targeted()
{
    return;
}

// Export UActor::execTraceWaterSurface(FFrame&, void* const)
native(667) final function Vector TraceWaterSurface(out Vector WaterSurf, Vector StartTrace, Vector EndTrace);

// Export UActor::execTrace(FFrame&, void* const)
native(277) final function Actor Trace(out Vector HitLocation, out Vector HitNormal, Vector TraceEnd, optional Vector TraceStart, optional bool bTraceActors, optional Vector Extent);

// Export UActor::execFastTrace(FFrame&, void* const)
native(548) final function bool FastTrace(Vector TraceEnd, optional Vector TraceStart);

// Export UActor::execTraceTexture(FFrame&, void* const)
native(285) final function Texture TraceTexture(Vector TraceEnd, Vector TraceStart, out int Flags, optional bool bTraceDecals);

// Export UActor::execSpawn(FFrame&, void* const)
native(278) final function Actor Spawn(Class<Actor> SpawnClass, optional Actor SpawnOwner, optional name SpawnTag, optional Vector SpawnLocation, optional Rotator SpawnRotation);

// Export UActor::execDestroy(FFrame&, void* const)
native(279) final function bool Destroy();

// Export UActor::execSetTimer(FFrame&, void* const)
native(280) final function SetTimer(float NewTimerRate, bool bLoop);

// Export UActor::execPlaySound(FFrame&, void* const)
native(264) final function PlaySound(Sound Sound, optional Actor.ESoundSlot Slot, optional float Volume, optional bool bNoOverride, optional float Radius, optional float Pitch, optional bool Disable3D, optional bool Loop, optional float PitchVariance, optional float RollOff);

// Export UActor::execPlayOwnedSound(FFrame&, void* const)
native final simulated function PlayOwnedSound(Sound Sound, optional Actor.ESoundSlot Slot, optional float Volume, optional bool bNoOverride, optional float Radius, optional float Pitch, optional bool Disable3D, optional bool Loop, optional float PitchVariance, optional float RollOff);

// Export UActor::execDemoPlaySound(FFrame&, void* const)
native simulated event DemoPlaySound(Sound Sound, optional Actor.ESoundSlot Slot, optional float Volume, optional bool bNoOverride, optional float Radius, optional float Pitch, optional bool Disable3D, optional bool Loop, optional float PitchVariance, optional float RollOff);

// Export UActor::execModifySound(FFrame&, void* const)
native(567) final function bool ModifySound(Actor.ESoundParam parameter, float Value, optional Sound Sound, optional Actor.ESoundSlot Slot);

// Export UActor::execStopSound(FFrame&, void* const)
native(568) final function StopSound(optional Sound Sound, optional Actor.ESoundSlot Slot, optional float FadeOutTime);

// Export UActor::execGetSoundDuration(FFrame&, void* const)
native final function float GetSoundDuration(Sound Sound);

// Export UActor::execMakeNoise(FFrame&, void* const)
native(512) final function MakeNoise(float Loudness);

// Export UActor::execPlayerCanSeeMe(FFrame&, void* const)
native(532) final function bool PlayerCanSeeMe();

event bool PreTeleport(Teleporter InTeleporter)
{
    return;
}

event PostTeleport(Teleporter OutTeleporter)
{
    return;
}

event BeginPlay()
{
    return;
}

// Export UActor::execGetMapName(FFrame&, void* const)
native(539) final function string GetMapName(string NameEnding, string MapName, int Dir);

// Export UActor::execGetNextSkin(FFrame&, void* const)
native(545) final function GetNextSkin(string Prefix, string CurrentSkin, int Dir, out string SkinName, out string SkinDesc);

// Export UActor::execGetURLMap(FFrame&, void* const)
native(547) final function string GetURLMap();

// Export UActor::execGetNextInt(FFrame&, void* const)
native final function string GetNextInt(string ClassName, int Num);

// Export UActor::execGetNextIntDesc(FFrame&, void* const)
native final function GetNextIntDesc(string ClassName, int Num, out string Entry, out string Description);

// Export UActor::execGetCacheEntry(FFrame&, void* const)
native final function bool GetCacheEntry(int Num, out string GUID, out string FileName);

// Export UActor::execMoveCacheEntry(FFrame&, void* const)
native final function bool MoveCacheEntry(string GUID, optional string NewFilename);

// Export UActor::execAllActors(FFrame&, void* const)
native(304) final iterator function AllActors(Class<Actor> BaseClass, out Actor Actor, optional name MatchTag);

// Export UActor::execChildActors(FFrame&, void* const)
native(305) final iterator function ChildActors(Class<Actor> BaseClass, out Actor Actor);

// Export UActor::execBasedActors(FFrame&, void* const)
native(306) final iterator function BasedActors(Class<Actor> BaseClass, out Actor Actor);

// Export UActor::execTouchingActors(FFrame&, void* const)
native(307) final iterator function TouchingActors(Class<Actor> BaseClass, out Actor Actor);

// Export UActor::execTraceActors(FFrame&, void* const)
native(309) final iterator function TraceActors(Class<Actor> BaseClass, out Actor Actor, out Vector HitLoc, out Vector HitNorm, Vector End, optional Vector Start, optional Vector Extent);

// Export UActor::execRadiusActors(FFrame&, void* const)
native(310) final iterator function RadiusActors(Class<Actor> BaseClass, out Actor Actor, float Radius, optional Vector Loc);

// Export UActor::execVisibleActors(FFrame&, void* const)
native(311) final iterator function VisibleActors(Class<Actor> BaseClass, out Actor Actor, optional float Radius, optional Vector Loc);

// Export UActor::execVisibleCollidingActors(FFrame&, void* const)
native(312) final iterator function VisibleCollidingActors(Class<Actor> BaseClass, out Actor Actor, optional float Radius, optional Vector Loc, optional bool bIgnoreHidden);

// Export UActor::execSubtract_ColorColor(FFrame&, void* const)
native(549) static final operator(20) Color -(Color A, Color B);

// Export UActor::execMultiply_FloatColor(FFrame&, void* const)
native(550) static final operator(16) Color *(float A, Color B);

// Export UActor::execAdd_ColorColor(FFrame&, void* const)
native(551) static final operator(20) Color +(Color A, Color B);

// Export UActor::execMultiply_ColorFloat(FFrame&, void* const)
native(552) static final operator(16) Color *(Color A, float B);

event RenderOverlays(Canvas Canvas)
{
    return;
}

event PreBeginPlay()
{
    // End:0x47
    if((!bGameRelevant && bool(Level.NetMode) != bool(NM_Client)) && !Level.Game.IsRelevant(self))
    {
        Destroy();
    }
    return;
}

event BroadcastMessage(coerce string Msg, optional bool bBeep, optional name Type)
{
    local Pawn P;

    // End:0x1A
    if(Type == 'None')
    {
        Type = 'Event';
    }
    // End:0x149
    if(Level.Game.AllowsBroadcast(self, Len(Msg)))
    {
        P = Level.PawnList;
        J0x51:

        // End:0x149 [Loop If]
        if(P != none)
        {
            // End:0x132
            if(P.bIsPlayer || P.__NFUN_303__('MessagingSpectator'))
            {
                // End:0x113
                if((Level.Game != none) && Level.Game.MessageMutator != none)
                {
                    // End:0x110
                    if(Level.Game.MessageMutator.MutatorBroadcastMessage(self, P, Msg, bBeep, Type))
                    {
                        P.ClientMessage(Msg, Type, bBeep);
                    }                    
                }
                else
                {
                    P.ClientMessage(Msg, Type, bBeep);
                }
            }
            P = P.nextPawn;
            // [Loop Continue]
            goto J0x51;
        }
    }
    return;
}

event BroadcastLocalizedMessage(Class<LocalMessage> Message, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
    local Pawn P;

    P = Level.PawnList;
    J0x14:

    // End:0x127 [Loop If]
    if(P != none)
    {
        // End:0x110
        if(P.bIsPlayer || P.__NFUN_303__('MessagingSpectator'))
        {
            // End:0xE8
            if((Level.Game != none) && Level.Game.MessageMutator != none)
            {
                // End:0xE5
                if(Level.Game.MessageMutator.MutatorBroadcastLocalizedMessage(self, P, Message, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject))
                {
                    P.ReceiveLocalizedMessage(Message, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
                }                
            }
            else
            {
                P.ReceiveLocalizedMessage(Message, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
            }
        }
        P = P.nextPawn;
        // [Loop Continue]
        goto J0x14;
    }
    return;
}

event PostBeginPlay()
{
    return;
}

simulated event SetInitialState()
{
    bScriptInitialized = true;
    // End:0x21
    if(InitialState != 'None')
    {
        GotoState(InitialState);        
    }
    else
    {
        GotoState('Auto');
    }
    return;
}

simulated event PostNetBeginPlay()
{
    return;
}

final function bool IsLowerDetail()
{
    // End:0x21
    if(!Level.bHighDetailMode || __NFUN_329__())
    {
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

final function HurtRadius(float DamageAmount, float DamageRadius, name DamageName, float Momentum, Vector HitLocation)
{
    local Actor Victims;
    local float damageScale, Dist;
    local Vector Dir;

    // End:0x0B
    if(bHurtEntry)
    {
        return;
    }
    bHurtEntry = true;
    // End:0x12D
    foreach VisibleCollidingActors(Class'Engine.Actor', Victims, DamageRadius, HitLocation)
    {
        // End:0x12C
        if(Victims != self)
        {
            // End:0x12C
            if(HurtRadiusCallBack(Victims))
            {
                Dir = Victims.Location - HitLocation;
                Dist = FMax(1.0000000, VSize(Dir));
                Dir = Dir / Dist;
                damageScale = 1.0000000 - FMax(0.0000000, (Dist - Victims.CollisionRadius) / DamageRadius);
                Victims.TakeDamage(bool(damageScale * DamageAmount), Instigator, Victims.Location - ((0.5000000 * (Victims.CollisionHeight + Victims.CollisionRadius)) * Dir), (damageScale * Momentum) * Dir, DamageName);
            }
        }        
    }    
    bHurtEntry = false;
    return;
}

function bool HurtRadiusCallBack(Actor A)
{
    return true;
    return;
}

event PreSaveGame()
{
    return;
}

event PostSaveGame()
{
    return;
}

event TravelPreAccept()
{
    return;
}

event TravelPostAccept()
{
    return;
}

event RenderTexture(ScriptedTexture Tex)
{
    return;
}

function BecomeViewTarget()
{
    return;
}

function DrawDebugInfo(Canvas Canvas)
{
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.5800000);
    Canvas.__NFUN_465__("Tracking...." $ string(self));
    Canvas.SetPos(byte(Canvas.SizeX) * 0.0200000, byte(Canvas.SizeY) * 0.6000000);
    Canvas.__NFUN_465__("State......." $ string(GetStateName()));
    return;
}

function string GetItemName(string FullName)
{
    local int Pos;

    Pos = InStr(FullName, ".");
    J0x10:

    // End:0x50 [Loop If]
    if(Pos != -1)
    {
        FullName = Right(FullName, (Len(FullName) - Pos) - 1);
        Pos = InStr(FullName, ".");
        // [Loop Continue]
        goto J0x10;
    }
    return FullName;
    return;
}

function TriggerEvent(name EventName, Actor Other, Pawn EventInstigator)
{
    local Actor A;

    // End:0x22
    if((EventName == 'None') || EventName == 'None')
    {
        return;
    }
    // End:0x51
    foreach AllActors(Class'Engine.Actor', A, EventName)
    {
        A.Trigger(Other, EventInstigator);        
    }    
    return;
}

function UntriggerEvent(name EventName, Actor Other, Pawn EventInstigator)
{
    local Actor A;

    // End:0x22
    if((EventName == 'None') || EventName == 'None')
    {
        return;
    }
    // End:0x51
    foreach AllActors(Class'Engine.Actor', A, EventName)
    {
        A.UnTrigger(Other, EventInstigator);        
    }    
    return;
}

function TriggerDisable()
{
    return;
    return;
}

simulated function StartInterpolation(InterpolationPoint Dest, float Rate, bool bJumpToStart, optional InterpolationPoint Last)
{
    local InterpolationManager IM;

    GotoState('None');
    SetCollision(true, false, false);
    bCollideWorld = false;
    bInterpolating = true;
    SetPhysics(0);
    IM = __NFUN_278__(Class'Engine.InterpolationManager', self);
    IM.Init(Dest, Rate, bJumpToStart, Last);
    return;
}

function string GetHumanName()
{
    return GetItemName(string(Class));
    return;
}

function SetDisplayProperties(Actor.ERenderStyle NewStyle, Texture NewTexture, bool bLighting, bool bEnviroMap)
{
    Style = NewStyle;
    Texture = NewTexture;
    bUnlit = bLighting;
    bMeshEnviroMap = bEnviroMap;
    return;
}

function SetDefaultDisplayProperties()
{
    Style = default.Style;
    Texture = default.Texture;
    bUnlit = default.bUnlit;
    bMeshEnviroMap = default.bMeshEnviroMap;
    return;
}

// Export UActor::execCreateTextureFromScreenShot(FFrame&, void* const)
native(322) final function Texture CreateTextureFromScreenShot(Viewport vport);

// Export UActor::execCreateTextureFromBMP(FFrame&, void* const)
native(321) final function Texture CreateTextureFromBMP(string Name, string FileName);

// Export UActor::execSaveObjectAsFile(FFrame&, void* const)
native(323) final function bool SaveObjectAsFile(string Dir, Object Object);

// Export UActor::execLoadObjectAsFile(FFrame&, void* const)
native(324) final function bool LoadObjectAsFile(string Dir, Object Object);

// Export UActor::execSaveGameSaveInfo(FFrame&, void* const)
native(325) final function bool SaveGameSaveInfo(string Dir, Object Object);

// Export UActor::execLoadGameSaveInfo(FFrame&, void* const)
native(326) final function bool LoadGameSaveInfo(string Dir, Object Object);

// Export UActor::execIsOSVer2kOrXP(FFrame&, void* const)
native(327) final function bool IsOSVer2kOrXP();

// Export UActor::execIsSoftwareRendering(FFrame&, void* const)
native(329) final function bool IsSoftwareRendering();

// Export UActor::execGetCurrentKeyState(FFrame&, void* const)
native(330) final function bool GetCurrentKeyState(Actor.EInputKey Key);

function OnLumosOn()
{
    return;
}

function OnLumosOff()
{
    return;
}

event OnResolveGameState()
{
    return;
}

function Vector NewScreenToWorld(Vector ScreenLoc, float ScreenWidth, float ScreenHeight, float FOV, Vector CamLoc, Rotator CamRot)
{
    local float ScreenWidthHalf, ScreenHeightHalf, tanFOV, Scale;
    local Vector tmpWorldLoc, vLook, WorldLoc, axesX, axesY, axesZ;

    ScreenWidthHalf = ScreenWidth / byte(2);
    ScreenHeightHalf = ScreenHeight / byte(2);
    tanFOV = Tan((FOV * 3.1415930) / 360.0000000);
    Scale = tanFOV / ScreenWidthHalf;
    tmpWorldLoc.Y = (ScreenLoc.X - ScreenWidthHalf) * Scale;
    tmpWorldLoc.Z = (ScreenHeightHalf - ScreenLoc.Y) * Scale;
    tmpWorldLoc.X = 1.0000000;
    GetAxes(CamRot, axesX, axesY, axesZ);
    vLook = ((tmpWorldLoc.X * axesX) + (tmpWorldLoc.Y * axesY)) + (tmpWorldLoc.Z * axesZ);
    vLook = Normal(vLook);
    WorldLoc = CamLoc + (vLook / Scale);
    return WorldLoc;
    return;
}

function Vector NewWorldToScreen(Vector WorldLoc, float ScreenWidth, float ScreenHeight, float FOV, Vector CamLoc, Rotator CamRot)
{
    local float ScreenWidthHalf, ScreenHeightHalf, tanFOV, Scale, A, B,
	    C;

    local Vector tmpWorldLoc, vLook, ScreenLoc, axesX, axesY, axesZ;

    ScreenWidthHalf = ScreenWidth / byte(2);
    ScreenHeightHalf = ScreenHeight / byte(2);
    tanFOV = Tan((FOV * 3.1415930) / 360.0000000);
    Scale = tanFOV / ScreenWidthHalf;
    GetAxes(CamRot, axesX, axesY, axesZ);
    vLook = WorldLoc - CamLoc;
    A = (vLook Dot axesX) * Scale;
    B = vLook Dot axesY;
    C = vLook Dot axesZ;
    ScreenLoc.X = ScreenWidthHalf + (B / A);
    ScreenLoc.Y = ScreenHeightHalf - (C / A);
    ScreenLoc.Z = 1.0000000;
    return ScreenLoc;
    return;
}

function Vector ComputeTrajectoryByVelocity(Vector vPosStart, Vector vPosEnd, float fStartVelocity, optional float AlternateZAccel)
{
    local Vector Velocity, vDelta;
    local float ZAccel, D, DeltaXY, sinB, cosB, A,
	    B, C, angle, tanA, tanA1,
	    tanA2, sqrtOfD, fNewStartVelocity;

    // End:0x1A
    if(AlternateZAccel != byte(0))
    {
        ZAccel = AlternateZAccel;        
    }
    else
    {
        ZAccel = Region.Zone.ZoneGravity.Z;
    }
    vDelta = vPosEnd - vPosStart;
    // End:0x1BB
    if(VSize2D(vDelta) == byte(0))
    {
        Velocity.X = 0.0000000;
        Velocity.Y = 0.0000000;
        D = (fStartVelocity * fStartVelocity) + ((byte(2) * ZAccel) * vDelta.Z);
        // End:0x1A5
        if(D < 0.0000000)
        {
            Velocity.Z = Sqrt((-2.0000000 * ZAccel) * vDelta.Z);
            Level.PlayerHeroActor.ClientMessage((("Start Velocity = " $ string(fStartVelocity)) $ " is too small! Shot Up/Down using velocity ") $ string(Velocity.Z));
            LogInternal((("Start Velocity = " $ string(fStartVelocity)) $ " is too small! Shot Up/Down using velocity ") $ string(Velocity.Z));            
        }
        else
        {
            Velocity.Z = fStartVelocity;
        }
        return Velocity;
    }
    DeltaXY = VSize2D(vDelta);
    cosB = vDelta.X / DeltaXY;
    sinB = vDelta.Y / DeltaXY;
    A = (((0.5000000 * ZAccel) * DeltaXY) * DeltaXY) / (fStartVelocity * fStartVelocity);
    B = DeltaXY;
    C = ((((0.5000000 * ZAccel) * DeltaXY) * DeltaXY) / (fStartVelocity * fStartVelocity)) - vDelta.Z;
    D = (B * B) - ((byte(4) * A) * C);
    // End:0x41A
    if(D < 0.0000000)
    {
        fNewStartVelocity = DeltaXY * Sqrt(ZAccel / (vDelta.Z - VSize(vDelta)));
        Level.PlayerHeroActor.ClientMessage(("Start Velocity = " $ string(fStartVelocity)) $ " is too small!");
        LogInternal((("Start Velocity = " $ string(fStartVelocity)) $ " is too small! Use new velocity = ") $ string(fNewStartVelocity));
        A = (((0.5000000 * ZAccel) * DeltaXY) * DeltaXY) / (fNewStartVelocity * fNewStartVelocity);
        B = DeltaXY;
        tanA = (0.5000000 * -B) / A;
        angle = Atan(tanA);
        Velocity.X = (fNewStartVelocity * Cos(angle)) * cosB;
        Velocity.Y = (fNewStartVelocity * Cos(angle)) * sinB;
        Velocity.Z = fNewStartVelocity * Sin(angle);
        return Velocity;
    }
    sqrtOfD = Sqrt(D);
    tanA1 = (0.5000000 * (-B + sqrtOfD)) / A;
    tanA2 = (0.5000000 * (-B - sqrtOfD)) / A;
    // End:0x48C
    if(Abs(tanA1) < Abs(tanA2))
    {
        tanA = tanA1;        
    }
    else
    {
        tanA = tanA2;
    }
    angle = Atan(tanA);
    Velocity.X = (fStartVelocity * Cos(angle)) * cosB;
    Velocity.Y = (fStartVelocity * Cos(angle)) * sinB;
    Velocity.Z = fStartVelocity * Sin(angle);
    return Velocity;
    return;
}

function Vector ComputeTrajectoryByAngle(Vector vPosStart, Vector vPosEnd, float fStartAngle, optional float AlternateZAccel)
{
    local Vector Velocity, vDelta;
    local float ZAccel, DeltaXY, angle, fCoefficient, ratio, sinB,
	    cosB, tanA;

    angle = (fStartAngle * 3.1415930) / 180.0000000;
    // End:0x42
    if(angle >= (3.1415930 / byte(2)))
    {
        angle = 3.1415930 * 0.4900000;        
    }
    else
    {
        // End:0x6C
        if(angle <= (-3.1415930 / byte(2)))
        {
            angle = -3.1415930 * 0.4900000;
        }
    }
    // End:0x86
    if(AlternateZAccel != byte(0))
    {
        ZAccel = AlternateZAccel;        
    }
    else
    {
        ZAccel = Region.Zone.ZoneGravity.Z;
    }
    vDelta = vPosEnd - vPosStart;
    DeltaXY = VSize2D(vDelta);
    cosB = vDelta.X / DeltaXY;
    sinB = vDelta.Y / DeltaXY;
    tanA = Tan(angle);
    ratio = vDelta.Z / DeltaXY;
    // End:0x18F
    if(tanA < ratio)
    {
        angle = Atan(ratio);
        // End:0x156
        if(angle > byte(0))
        {
            angle = 1.1000000 * angle;            
        }
        else
        {
            // End:0x177
            if(angle < byte(0))
            {
                angle = 0.9000000 * angle;                
            }
            else
            {
                angle = 0.1000000;
            }
        }
        tanA = Tan(angle);
    }
    fCoefficient = DeltaXY * Sqrt((0.5000000 * ZAccel) / (vDelta.Z - (DeltaXY * tanA)));
    Velocity.X = fCoefficient * cosB;
    Velocity.Y = fCoefficient * sinB;
    Velocity.Z = fCoefficient * tanA;
    return Velocity;
    return;
}

function Vector ComputeTrajectoryByTime(Vector vPosStart, Vector vPosEnd, float fTimeEnd, optional float AlternateZAccel)
{
    local Vector Velocity;
    local float ZAccel, DeltaXY;

    // End:0x1A
    if(AlternateZAccel != byte(0))
    {
        ZAccel = AlternateZAccel;        
    }
    else
    {
        ZAccel = Region.Zone.ZoneGravity.Z;
    }
    fTimeEnd = FMax(0.0001000, fTimeEnd);
    Velocity = (vPosEnd - vPosStart) / fTimeEnd;
    Velocity.Z = ((vPosEnd.Z - vPosStart.Z) - ((0.5000000 * ZAccel) * (fTimeEnd * fTimeEnd))) / fTimeEnd;
    return Velocity;
    return;
}

function cm(string S)
{
    Level.PlayerHeroActor.ClientMessage(S);
    return;
}

function int RotationDir(int A, int B)
{
    A = (B - A) & 65535;
    // End:0x3D
    if((A & 32768) != 0)
    {
        A = A | -32768;
    }
    return A;
    return;
}

function SetTranslucent(float fScaleGlow)
{
    // End:0x36
    if((fScaleGlow >= 0.0000000) && fScaleGlow < 1.0000000)
    {
        Style = 3;
        ScaleGlow = fScaleGlow;        
    }
    else
    {
        Style = default.Style;
        ScaleGlow = default.ScaleGlow;
    }
    return;
}

defaultproperties
{
    Role=4
    RemoteRole=1
    LODBias=1.0000000
    bInCurrentGameState=true
    SizeModifier=1.0000000
    bGestureFaceHorizOnly=true
    OddsOfAppearing=1.0000000
    bDifficulty0=true
    bDifficulty1=true
    bDifficulty2=true
    bDifficulty3=true
    bSinglePlayer=true
    bNet=true
    bNetSpecial=true
    bRelevantInSoftwareRenderer=true
    DrawType=1
    Style=1
    Texture=Texture'Engine.S_Actor'
    DrawScale=1.0000000
    ScaleGlow=1.0000000
    SpecularGlow=1.0000000
    SpecularWidth=170
    Fatness=128
    Wideness=128
    SpriteProjForward=32.0000000
    Opacity=1.0000000
    bTwoSidedBias=true
    bMovable=true
    SoundPitch=1.0000000
    SoundRadius=800.0000000
    SoundVolume=0.5000000
    SoundRollOff=1.0000000
    SoundIs3D=true
    TransientSoundVolume=1.0000000
    TransientSoundPitch=1.0000000
    MouthRootBoneName="Body_mouth_root"
    MouthAnimName="mouth_anim"
    MouthRestAnimName="mouth_rest"
    CollisionRadius=22.0000000
    CollisionHeight=22.0000000
    bAlignBottom=true
    DesiredOpacity=1.0000000
    bJustTeleported=true
    Mass=100.0000000
    NetPriority=1.0000000
    NetUpdateFrequency=100.0000000
}