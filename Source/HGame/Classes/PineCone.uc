class PineCone extends BearsPickups
    config;

defaultproperties
{
    soundPickup=Sound'HPSounds.Events.Pkup_Pinecone'
    EventToSendOnPickup="JellyBeanPickupEvent"
    classStatusGroup=Class'HGame.StatusGroupPineCone'
    classStatusItem=Class'HGame.StatusItemPineCone'
    bBob=true
    vBobSpeed=(X=2.0000000,Y=0.5000000,Z=3.0000000)
    vMaxBobDistance=(X=2.0000000,Y=2.0000000,Z=16.0000000)
    bRotate=true
    rRotationRate=(Pitch=0,Yaw=40000,Roll=0)
    Tag="PineCone"
    Texture=Texture'HPParticle.hp_fx.General.Acorn_SKIN'
    Mesh=SkeletalMesh'HProps.skPineConeMesh'
    DrawScale=0.4000000
    AmbientGlow=225
    bUnlit=true
    bMeshEnviroMap=true
    CollisionRadius=30.0000000
    CollisionHeight=50.0000000
    bBlockActors=false
    bBlockPlayers=false
    bProjTarget=false
    bBlockCamera=false
}