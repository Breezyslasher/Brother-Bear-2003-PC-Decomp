class HiddenHPawn extends HPawn
    config;

var bool bShowHiddenPawns;

function PreBeginPlay()
{
    super.PreBeginPlay();
    SetCollision();
    bCollideWorld = false;
    // End:0x34
    if(bShowHiddenPawns)
    {
        bHidden = false;
        DrawType = 1;
        Style = 1;
    }
    return;
}

defaultproperties
{
    bHidden=true
    DrawType=1
    Texture=Texture'HGame.HiddenPawn'
    Mesh=none
    CollisionRadius=2.0000000
    CollisionHeight=2.0000000
    bCollideActors=false
    bCollideWorld=false
    bBlockActors=false
    bBlockPlayers=false
}