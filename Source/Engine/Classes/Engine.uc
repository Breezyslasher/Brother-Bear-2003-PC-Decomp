class Engine extends Subsystem
    transient
    native
    config
    noexport;

var config Class<RenderDevice> GameRenderDevice;
var(Drivers) config Class<AudioSubsystem> AudioDevice;
var(Drivers) config Class<Console> Console;
var(Drivers) config Class<NetDriver> NetworkDevice;
var(Drivers) config Class<Language> Language;
var Primitive Cylinder;
var Primitive OCylinder;
var Primitive OvalCylinder;
var Primitive OOvalCylinder;
var Primitive Box;
var const Client Client;
var const RenderBase Render;
var const AudioSubsystem Audio;
var int TickCycles;
var int GameCycles;
var int ClientCycles;
var(Settings) config int CacheSizeMegs;
var(Settings) config bool UseSound;
var(Settings) float CurrentTickRate;

defaultproperties
{
    CacheSizeMegs=2
    UseSound=true
}