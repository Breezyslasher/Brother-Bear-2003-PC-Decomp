class I3DL2Listener extends Object
    abstract
    native;

var() float EnvironmentSize;
var() float EnvironmentDiffusion;
var() int Room;
var() int RoomHF;
var() float DecayTime;
var() float DecayHFRatio;
var() int Reflections;
var() float ReflectionsDelay;
var() int Reverb;
var() float ReverbDelay;
var() float RoomRolloffFactor;
var() float AirAbsorptionHF;
var() bool bDecayTimeScale;
var() bool bReflectionsScale;
var() bool bReflectionsDelayScale;
var() bool bReverbScale;
var() bool bReverbDelayScale;
var() bool bDecayHFLimit;
var transient int Environment;
var transient int Updated;

defaultproperties
{
    EnvironmentSize=7.5000000
    EnvironmentDiffusion=1.0000000
    Room=-1000
    RoomHF=-100
    DecayTime=1.4900000
    DecayHFRatio=0.8300000
    Reflections=-2602
    ReflectionsDelay=0.0070000
    Reverb=200
    ReverbDelay=0.0110000
    AirAbsorptionHF=-5.0000000
    bDecayTimeScale=true
    bReflectionsScale=true
    bReflectionsDelayScale=true
    bReverbScale=true
    bReverbDelayScale=true
    bDecayHFLimit=true
}