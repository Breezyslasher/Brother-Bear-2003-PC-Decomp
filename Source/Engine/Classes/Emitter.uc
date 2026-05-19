class Emitter extends Actor
    native
    notplaceable;

const NUM_EMITTERS = 4;
const NUM_SUBARRAYS = 8;

enum EParticleType
{
    ET_None,                        // 0
    ET_Sprite                       // 1
};

enum EParticleDirectionUsage
{
    PTDU_None,                      // 0
    PTDU_Up,                        // 1
    PTDU_Right,                     // 2
    PTDU_Forward,                   // 3
    PTDU_Normal,                    // 4
    PTDU_UpAndNormal,               // 5
    PTDU_RightAndNormal,            // 6
    PTDU_Scale                      // 7
};

enum ESkelLocationUpdate
{
    PTSU_None,                      // 0
    PTSU_SpawnOffset,               // 1
    PTSU_Location                   // 2
};

enum EParticleMeshSpawning
{
    PTMS_None,                      // 0
    PTMS_Linear,                    // 1
    PTMS_Random,                    // 2
    PTMS_OwnerMesh                  // 3
};

enum EParticleCollisionSound
{
    PTSC_None,                      // 0
    PTSC_LinearGlobal,              // 1
    PTSC_LinearLocal,               // 2
    PTSC_Random                     // 3
};

enum EParticleEffectAxis
{
    PTEA_NegativeX,                 // 0
    PTEA_PositiveZ                  // 1
};

enum EParticleStartLocationShape
{
    PTLS_Box,                       // 0
    PTLS_Sphere,                    // 1
    PTLS_Polar,                     // 2
    PTLS_All                        // 3
};

enum EParticleVelocityDirection
{
    PTVD_None,                      // 0
    PTVD_StartPositionAndOwner,     // 1
    PTVD_OwnerAndStartPosition,     // 2
    PTVD_AddRadial                  // 3
};

enum EParticleRotationSource
{
    PTRS_None,                      // 0
    PTRS_Actor,                     // 1
    PTRS_Offset,                    // 2
    PTRS_Normal                     // 3
};

enum EParticleCoordinateSystem
{
    PTCS_Independent,               // 0
    PTCS_Relative,                  // 1
    PTCS_Absolute                   // 2
};

enum EParticleDrawStyle
{
    PTDS_Regular,                   // 0
    PTDS_AlphaBlend,                // 1
    PTDS_Modulated,                 // 2
    PTDS_Translucent,               // 3
    PTDS_AlphaModulate_MightNotFogCorrectly,// 4
    PTDS_Darken,                    // 5
    PTDS_Brighten                   // 6
};

struct ParticleTimeScale
{
    var() bool bUse;
    var() float RelativeTime;
    var() float RelativeSize;
};

struct ParticleRevolutionScale
{
    var() bool bUse;
    var() float RelativeTime;
    var() Vector RelativeRevolution;
};

struct ParticleSubdivisionScale
{
    var() bool bUse;
    var() float RelativeTime;
};

struct ParticleColorScale
{
    var() bool bUse;
    var() float RelativeTime;
    var() Color Color;
};

struct ParticleVelocityScale
{
    var() bool bUse;
    var() float RelativeTime;
    var() Vector RelativeVelocity;
};

struct ParticleSound
{
    var() Sound Sound;
    var() Range Radius;
    var() Range Pitch;
    var() int Weight;
    var() Range Volume;
    var() Range Probability;
};

struct ParticlePlane
{
    var() bool bUse;
    var() Plane CollisionPlane;
};

struct PAcceleration
{
    var() Vector Acceleration;
    var() name AttractingActorTag;
};

struct PCollision
{
    var() bool UseCollision;
    var() Vector ExtentMultiplier;
    var() RangeVector DampingFactorRange;
    var() bool UseCollisionPlanes;
    var() ParticlePlane CollisionPlanes[8];
    var() bool UseMaxCollisions;
    var() Range MaxCollisions;
    var() int SpawnFromOtherEmitter;
    var() int SpawnAmount;
    var() RangeVector SpawnedVelocityScaleRange;
    var() bool UseSpawnedVelocityScale;
};

struct PColor
{
    var() bool UseColorScale;
    var() ParticleColorScale ColorScale[8];
    var() float ColorScaleRepeats;
    var() RangeVector ColorMultiplierRange;
};

struct PFading
{
    var() Plane FadeOutFactor;
    var() float FadeOutStartTime;
    var() bool FadeOut;
    var() Plane FadeInFactor;
    var() float FadeInEndTime;
    var() bool FadeIn;
};

struct PForces
{
    var() bool UseActorForces;
};

struct PGeneral
{
    var() Emitter.EParticleType ClassType;
    var() Emitter.EParticleCoordinateSystem CoordinateSystem;
    var() int MaxParticles;
    var() bool ResetAfterChange;
    var() Emitter.EParticleEffectAxis EffectAxis;
};

struct PLocal
{
    var() bool RespawnDeadParticles;
    var() bool AutoDestroy;
    var() bool AutoReset;
    var() bool Disabled;
    var() bool DisableFogging;
    var() Range AutoResetTimeRange;
    var() name Name;
};

struct PLocation
{
    var() Vector StartLocationOffset;
    var() RangeVector StartLocationRange;
    var() int AddLocationFromOtherEmitter;
    var() Emitter.EParticleStartLocationShape StartLocationShape;
    var() Range SphereRadiusRange;
    var() RangeVector StartLocationPolarRange;
};

struct PMass
{
    var() Range StartMassRange;
};

struct PMeshSpawning
{
    var() Mesh MeshSpawningStaticMesh;
    var() Emitter.EParticleMeshSpawning MeshSpawning;
    var() bool VelocityFromMesh;
    var() RangeVector VelocityScaleRange;
    var() RangeVector MeshScaleRange;
    var() bool UniformMeshScale;
    var() bool UniformVelocityScale;
    var() bool UseColorFromMesh;
    var() bool SpawnOnlyInDirectionOfNormal;
    var() Vector MeshNormal;
    var() Range MeshNormalThresholdRange;
};

struct PRendering
{
    var() int AlphaRef;
    var() bool AlphaTest;
    var() bool AcceptsProjectors;
    var() bool ZTest;
    var() bool ZWrite;
};

struct PRevolution
{
    var() bool UseRevolution;
    var() RangeVector RevolutionCenterOffsetRange;
    var() RangeVector RevolutionsPerSecondRange;
    var() bool UseRevolutionScale;
    var() ParticleRevolutionScale RevolutionScale[8];
    var() float RevolutionScaleRepeats;
};

struct PRotation
{
    var() Emitter.EParticleRotationSource UseRotationFrom;
    var() bool SpinParticles;
    var() Rotator RotationOffset;
    var() Vector SpinCCWorCW;
    var() RangeVector SpinsPerSecondRange;
    var() RangeVector StartSpinRange;
    var() bool DampRotation;
    var() RangeVector RotationDampingFactorRange;
    var() Vector RotationNormal;
};

struct PSize
{
    var() bool UseSizeScale;
    var() bool UseRegularSizeScale;
    var() ParticleTimeScale SizeScale[8];
    var() float SizeScaleRepeats;
    var() RangeVector StartSizeRange;
    var() bool UniformSize;
};

struct PSkeletalMesh
{
    var() Emitter.ESkelLocationUpdate UseSkeletalLocationAs;
    var() Actor SkeletalMeshActor;
    var() Vector SkeletalScale;
    var() Range RelativeBoneIndexRange;
};

struct PSound
{
    var() ParticleSound Sounds[8];
    var() Emitter.EParticleCollisionSound SpawningSound;
    var() Range SpawningSoundIndex;
    var() Range SpawningSoundProbability;
    var() Emitter.EParticleCollisionSound CollisionSound;
    var() Range CollisionSoundIndex;
    var() Range CollisionSoundProbability;
};

struct PSpawning
{
    var() float ParticlesPerSecond;
    var() float InitialParticlesPerSecond;
    var() bool AutomaticInitialSpawning;
};

struct PTexture
{
    var() Emitter.EParticleDrawStyle DrawStyle;
    var() float Opacity;
    var() Texture Texture;
    var() int TextureUSubdivisions;
    var() int TextureVSubdivisions;
    var() bool BlendBetweenSubdivisions;
    var() bool UseSubdivisionScale;
    var() ParticleSubdivisionScale SubdivisionScale[8];
    var() int SubdivisionStart;
    var() int SubdivisionEnd;
    var() bool UseRandomSubdivision;
};

struct PTick
{
    var() float SecondsBeforeInactive;
    var() float MinSquaredVelocity;
};

struct PTime
{
    var() Range InitialTimeRange;
    var() Range LifetimeRange;
    var() Range InitialDelayRange;
};

struct PTrigger
{
    var() bool TriggerDisabled;
    var() bool ResetOnTrigger;
    var() Range SpawnOnTriggerRange;
    var() float SpawnOnTriggerPPS;
};

struct PVelocity
{
    var() RangeVector StartVelocityRange;
    var() Range StartVelocityRadialRange;
    var() Vector MaxAbsVelocity;
    var() RangeVector VelocityLossRange;
    var() int AddVelocityFromOtherEmitter;
    var() RangeVector AddVelocityMultiplierRange;
    var() Emitter.EParticleVelocityDirection GetVelocityDirectionFrom;
    var() bool UseVelocityScale;
    var() ParticleVelocityScale VelocityScale[8];
    var() float VelocityScaleRepeats;
    var() float Damping;
    var() float Chaos;
    var() float ChaosDelay;
};

struct PWarmup
{
    var() float WarmupTicksPerSecond;
    var() float RelativeWarmupTime;
};

struct PSprite
{
    var() Emitter.EParticleDirectionUsage UseDirectionAs;
    var() Vector ProjectionNormal;
};

var(Emitters) PAcceleration AccelerationInfo[4];
var(Emitters) PCollision CollisionInfo[4];
var(Emitters) PColor ColorInfo[4];
var(Emitters) PFading FadingInfo[4];
var(Emitters) PGeneral GeneralInfo[4];
var(Emitters) PLocal LocalInfo[4];
var(Emitters) PLocation LocationInfo[4];
var(Emitters) PMass MassInfo[4];
var(Emitters) PMeshSpawning MeshSpawningInfo[4];
var(Emitters) PRendering RenderingInfo[4];
var(Emitters) PSize SizeInfo[4];
var(Emitters) PSkeletalMesh SkeletalMeshInfo[4];
var(Emitters) PForces ForcesInfo[4];
var(Emitters) PRevolution RevolutionInfo[4];
var(Emitters) PRotation RotationInfo[4];
var(Emitters) PVelocity VelocityInfo[4];
var(Emitters) PSound SoundInfo[4];
var(Emitters) PSpawning SpawningInfo[4];
var(Emitters) PTexture TextureInfo[4];
var(Emitters) PTick TickInfo[4];
var(Emitters) PTime TimeInfo[4];
var(Emitters) PTrigger TriggerInfo[4];
var(Emitters) PWarmup WarmupInfo[4];
var(Emitters) PSprite SpriteInfo[4];
var transient int iNumEmitters;
var transient ParticleEmitter Emitters[4];
var(Global) bool AutoDestroy;
var(Global) bool AutoReset;
var(Global) bool DisableFogging;
var(Global) RangeVector GlobalOffsetRange;
var(Global) Range TimeTillResetRange;
var(Global) float LowEndScale;
var transient int Initialized;
var transient BoundingBox BoundingBox;
var transient float EmitterRadius;
var transient float EmitterHeight;
var transient bool ActorForcesEnabled;
var transient Vector GlobalOffset;
var transient float TimeTillReset;
var transient bool UseParticleProjectors;
var transient bool DeleteParticleEmitters;

// Export UEmitter::execKill(FFrame&, void* const)
native function Kill();

// Export UEmitter::execAddParticleEmitter(FFrame&, void* const)
native function AddParticleEmitter(Emitter.EParticleType Type);

// Export UEmitter::execTriggerParticleEmitters(FFrame&, void* const)
native(573) final function TriggerParticleEmitters();

function PreBeginPlay()
{
    local int I;

    iNumEmitters = 0;
    I = 0;
    J0x0E:

    // End:0x31 [Loop If]
    if(I < 4)
    {
        Emitters[I] = none;
        I++;
        // [Loop Continue]
        goto J0x0E;
    }
    Initialized = 0;
    BoundingBox.Min = Vec(0.0000000, 0.0000000, 0.0000000);
    BoundingBox.Max = Vec(0.0000000, 0.0000000, 0.0000000);
    BoundingBox.IsValid = 0;
    EmitterRadius = 0.0000000;
    EmitterHeight = 0.0000000;
    ActorForcesEnabled = false;
    GlobalOffset = Vec(0.0000000, 0.0000000, 0.0000000);
    TimeTillReset = 0.0000000;
    UseParticleProjectors = false;
    DeleteParticleEmitters = false;
    return;
}

simulated function UpdatePrecacheMaterials()
{
    return;
}

event Trigger(Actor Other, Pawn EventInstigator)
{
    LogInternal(string(self) $ " TriggerParticleEmitters ");
    __NFUN_573__();
    return;
}

auto state StateBegin
{
    function BeginState()
    {
        return;
    }
    stop;
}

defaultproperties
{
    CollisionInfo(0)=()
    CollisionInfo(1)=()
    CollisionInfo(2)=()
    CollisionInfo(3)=()
    ColorInfo(0)=()
    ColorInfo(1)=()
    ColorInfo(2)=()
    ColorInfo(3)=()
    FadingInfo(0)=()
    FadingInfo(1)=()
    FadingInfo(2)=()
    FadingInfo(3)=()
    GeneralInfo(0)=()
    GeneralInfo(1)=()
    GeneralInfo(2)=()
    GeneralInfo(3)=()
    LocalInfo(0)=()
    LocalInfo(1)=()
    LocalInfo(2)=()
    LocalInfo(3)=()
    LocationInfo(0)=()
    LocationInfo(1)=()
    LocationInfo(2)=()
    LocationInfo(3)=()
    MassInfo(0)=()
    MassInfo(1)=()
    MassInfo(2)=()
    MassInfo(3)=()
    MeshSpawningInfo(0)=()
    MeshSpawningInfo(1)=()
    MeshSpawningInfo(2)=()
    MeshSpawningInfo(3)=()
    RenderingInfo(0)=()
    RenderingInfo(1)=()
    RenderingInfo(2)=()
    RenderingInfo(3)=()
    SizeInfo(0)=()
    SizeInfo(1)=()
    SizeInfo(2)=()
    SizeInfo(3)=()
    SkeletalMeshInfo(0)=()
    SkeletalMeshInfo(1)=()
    SkeletalMeshInfo(2)=()
    SkeletalMeshInfo(3)=()
    RotationInfo(0)=()
    RotationInfo(1)=()
    RotationInfo(2)=()
    RotationInfo(3)=()
    VelocityInfo(0)=()
    VelocityInfo(1)=()
    VelocityInfo(2)=()
    VelocityInfo(3)=()
    SpawningInfo(0)=()
    SpawningInfo(1)=()
    SpawningInfo(2)=()
    SpawningInfo(3)=()
    TextureInfo(0)=()
    TextureInfo(1)=()
    TextureInfo(2)=()
    TextureInfo(3)=()
    TickInfo(0)=()
    TickInfo(1)=()
    TickInfo(2)=()
    TickInfo(3)=()
    TimeInfo(0)=()
    TimeInfo(1)=()
    TimeInfo(2)=()
    TimeInfo(3)=()
    LowEndScale=0.5000000
    RemoteRole=0
    DrawType=9
    Sprite=Texture'Engine.S_Particle'
    Texture=Texture'Engine.S_Particle'
    VisibilityRadius=3600.0000000
    bUnlit=true
    CollisionRadius=100.0000000
    CollisionHeight=100.0000000
}