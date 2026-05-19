class ParticleEmitter extends Object
    abstract
    native;

struct Particle
{
    var Vector Location;
    var Vector OldLocation;
    var Vector Velocity;
    var Vector StartSize;
    var Vector SpinsPerSecond;
    var Vector StartSpin;
    var Vector RevolutionCenter;
    var Vector RevolutionsPerSecond;
    var Vector RevolutionsMultiplier;
    var Vector Size;
    var Vector StartLocation;
    var Vector ColorMultiplier;
    var Vector VelocityMultiplier;
    var Vector OldMeshLocation;
    var Color Color;
    var float Time;
    var float MaxLifetime;
    var float Mass;
    var float ChaosDelay;
    var int HitCount;
    var int Flags;
    var int Subdivision;
    var int BoneIndex;
};

var Actor AttractingActor;
var int iIndex;
var int iNumCollisionPlanes;
var int iNumColorScale;
var int iNumRevolutionScale;
var int iNumSizeScale;
var int iNumSounds;
var int iNumSubdivisionScale;
var int iNumVelocityScale;
var transient Emitter Owner;
var transient bool Initialized;
var transient bool Inactive;
var transient float InactiveTime;
var transient array<Particle> Particles;
var transient int ParticleIndex;
var transient int ActiveParticles;
var transient float PPSFraction;
var transient BoundingBox BoundingBox;
var transient Vector RealExtentMultiplier;
var transient bool RealDisableFogging;
var transient bool AllParticlesDead;
var transient bool WarmedUp;
var transient int OtherIndex;
var transient float InitialDelay;
var transient Vector GlobalOffset;
var transient float TimeTillReset;
var transient int PS2Data;
var transient int MaxActiveParticles;
var transient int CurrentCollisionSoundIndex;
var transient int CurrentSpawningSoundIndex;
var transient int CurrentMeshSpawningIndex;
var transient float MaxSizeScale;
var transient int KillPending;
var transient int DeferredParticles;
var transient Vector RealMeshNormal;
var transient array<Vector> MeshVertsAndNormals;
var transient int CurrentSpawnOnTrigger;
var transient Texture Texture;

// Export UParticleEmitter::execSpawnParticle(FFrame&, void* const)
native(570) final function SpawnParticle(int Amount);

// Export UParticleEmitter::execTrigger(FFrame&, void* const)
native(571) final function Trigger();

// Export UParticleEmitter::execSetMaxParticles(FFrame&, void* const)
native(572) final function SetMaxParticles(int maxP);
