class ZoneInfo extends Info
    native
    nativereplication
    notplaceable;

var() name ZoneTag;
var() Vector ZoneGravity;
var() Vector ZoneVelocity;
var() float ZoneGroundFriction;
var() float ZoneFluidFriction;
var() float ZoneTerminalVelocity;
var() name ZonePlayerEvent;
var int ZonePlayerCount;
var int NumCarcasses;
var() int DamagePerSec;
var() name DamageType;
var() localized string DamageString;
var(LocationStrings) localized string ZoneName;
var LocationID LocationID;
var() int MaxCarcasses;
var() Sound EntrySound;
var() Sound ExitSound;
var() Class<Actor> EntryActor;
var() Class<Actor> ExitActor;
var SkyZoneInfo SkyZone;
var() bool bWaterZone;
var() const bool bFogZone;
var() bool bDistanceFog;
var() const bool bKillZone;
var() bool bNeutralZone;
var() bool bGravityZone;
var() bool bPainZone;
var() bool bDestructive;
var() bool bNoInventory;
var() bool bMoveProjectiles;
var() bool bBounceVelocity;
var() bool bAutoJumpForced;
var(ZoneLight) byte AmbientBrightness;
var(ZoneLight) byte AmbientHue;
var(ZoneLight) byte AmbientSaturation;
var(ZoneLight) Color DistanceFogColor;
var(ZoneLight) float DistanceFogStart;
var(ZoneLight) float DistanceFogEnd;
var(ZoneLight) float DistanceFogBlendTime;
var(ZoneLight) const Texture EnvironmentMap;
var(ZoneLight) float TexUPanSpeed;
var(ZoneLight) float TexVPanSpeed;
var(ZoneLight) Plane ViewFog;
var(ZoneSound) I3DL2Listener ZoneEffect;
var(ZoneSound) Class<I3DL2Listener> ZoneEffectClass;
var(Reverb) bool bReverbZone;
var(Reverb) bool bRaytraceReverb;
var(Reverb) float SpeedOfSound;
var(Reverb) byte MasterGain;
var(Reverb) int CutoffHz;
var(Reverb) byte Delay[6];
var(Reverb) byte Gain[6];
var(LensFlare) Texture LensFlare[12];
var(LensFlare) float LensFlareOffset[12];
var(LensFlare) float LensFlareScale[12];
var() byte MinLightCount;
var() byte MaxLightCount;
var() int MinLightingPolyCount;
var() int MaxLightingPolyCount;
var() name RespawnTag;

replication
{
    // Pos:0x000
    reliable if(bool(Role) == bool(ROLE_Authority))
        AmbientBrightness, AmbientHue, 
        AmbientSaturation, TexUPanSpeed, 
        TexVPanSpeed, ZoneGravity, 
        ZoneVelocity, bReverbZone;
}

// Export UZoneInfo::execZoneActors(FFrame&, void* const)
native(308) final iterator function ZoneActors(Class<Actor> BaseClass, out Actor Actor);

simulated function LinkToSkybox()
{
    local SkyZoneInfo TempSkyZone;

    // End:0x21
    foreach AllActors(Class'Engine.SkyZoneInfo', TempSkyZone, 'None')
    {
        SkyZone = TempSkyZone;        
    }    
    // End:0x66
    foreach AllActors(Class'Engine.SkyZoneInfo', TempSkyZone, 'None')
    {
        // End:0x65
        if(TempSkyZone.bHighDetail == Level.bHighDetailMode)
        {
            SkyZone = TempSkyZone;
        }        
    }    
    return;
}

simulated function PreBeginPlay()
{
    super(Actor).PreBeginPlay();
    // End:0x2B
    if(ZoneEffect == none)
    {
        // End:0x2B
        if(ZoneEffectClass != none)
        {
            ZoneEffect = new ZoneEffectClass;
        }
    }
    LinkToSkybox();
    ZoneGravity = default.ZoneGravity;
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x13
    if(DamagePerSec != 0)
    {
        bPainZone = true;
    }
    return;
}

event ActorEntered(Actor Other)
{
    local Actor A;
    local Vector AddVelocity;

    // End:0x4B
    if((bNoInventory && Other.__NFUN_303__('Inventory')) && Other.Owner == none)
    {
        Other.LifeSpan = 1.5000000;
        return;
    }
    // End:0xC3
    if((Pawn(Other) != none) && Pawn(Other).bIsPlayer)
    {
        // End:0xC3
        if((++ZonePlayerCount == 1) && ZonePlayerEvent != 'None')
        {
            // End:0xC2
            foreach AllActors(Class'Engine.Actor', A, ZonePlayerEvent)
            {
                A.Trigger(self, Pawn(Other));                
            }            
        }
    }
    // End:0x164
    if(bMoveProjectiles && ZoneVelocity != vect(0.0000000, 0.0000000, 0.0000000))
    {
        // End:0x114
        if(bool(Other.Physics) == bool(6))
        {
            Other.Velocity += ZoneVelocity;            
        }
        else
        {
            // End:0x164
            if(Other.__NFUN_303__('Effects') && bool(Other.Physics) == bool(0))
            {
                Other.SetPhysics(6);
                Other.Velocity += ZoneVelocity;
            }
        }
    }
    // End:0x1C6
    if(Other.__NFUN_303__('Hero') && bKillZone)
    {
        Pawn(Other).TakeDamage(10000, Pawn(Other), Other.Location, vect(0.0000000, 0.0000000, 0.0000000), 'KillZoneDamage');
    }
    return;
}

event ActorLeaving(Actor Other)
{
    local Actor A;

    // End:0x78
    if((Pawn(Other) != none) && Pawn(Other).bIsPlayer)
    {
        // End:0x78
        if((--ZonePlayerCount == 0) && ZonePlayerEvent != 'None')
        {
            // End:0x77
            foreach AllActors(Class'Engine.Actor', A, ZonePlayerEvent)
            {
                A.UnTrigger(self, Pawn(Other));                
            }            
        }
    }
    return;
}

defaultproperties
{
    ZoneGravity=(X=0.0000000,Y=0.0000000,Z=-512.0000000)
    ZoneGroundFriction=12.0000000
    ZoneFluidFriction=1.2000000
    ZoneTerminalVelocity=2500.0000000
    MaxCarcasses=3
    bMoveProjectiles=true
    AmbientSaturation=255
    DistanceFogColor=(R=255,G=181,B=181,A=0)
    DistanceFogStart=40.0000000
    DistanceFogEnd=800.0000000
    DistanceFogBlendTime=4.0000000
    TexUPanSpeed=1.0000000
    TexVPanSpeed=1.0000000
    SpeedOfSound=8000.0000000
    MasterGain=100
    CutoffHz=6000
    Delay(0)=20
    Delay(1)=34
    Gain(0)=150
    Gain(1)=70
    MinLightCount=6
    MaxLightCount=6
    MinLightingPolyCount=1000
    MaxLightingPolyCount=5000
    bStatic=true
    bNoDelete=true
    bAlwaysRelevant=true
    Texture=Texture'Engine.S_ZoneInfo'
    NetUpdateFrequency=2.0000000
}