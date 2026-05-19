class Despawner extends HPawn
    config;

var() name EventName;

function Touch(Actor Other)
{
    super(Actor).Touch(Other);
    // End:0x26
    if(!HPawn(Other).bDespawnable)
    {
        return;
    }
    // End:0x3C
    if(Hero(Other) == playerHero)
    {
        return;
    }
    // End:0xB6
    if((EventName != 'None') && !HPawn(Other).bDespawned)
    {
        HPawn(Other).TriggerEvent(EventName, none, none);
        playerHero.ClientMessage("Send event.................." $ string(EventName));
    }
    HPawn(Other).SetDespawnFlag();
    // End:0xD7
    if(Other == none)
    {
        return;
    }
    // End:0x123
    if(playerHero.Cam.FollowCamActor == Other)
    {
        FollowActor(playerHero.Cam.FollowCamActor).DestroyFollowActor(Other);
    }
    return;
}

defaultproperties
{
    bHidden=true
    DrawType=1
    Texture=Texture'Engine.S_Keypoint'
    CollisionRadius=30.0000000
    CollisionWidth=30.0000000
    CollisionHeight=30.0000000
    CollideType=2
    bBlockActors=false
    bBlockPlayers=false
}