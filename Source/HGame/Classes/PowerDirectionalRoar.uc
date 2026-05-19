class PowerDirectionalRoar extends BearsEffects
    config;

var bool bShrinking;

function Tick(float DeltaTime)
{
    ScaleGlow -= DeltaTime;
    // End:0x32
    if(Koda(Owner) != none)
    {
        DrawScale += (DeltaTime * 8.0000000);        
    }
    else
    {
        DrawScale += (DeltaTime * 120.0000000);
    }
    // End:0x57
    if(ScaleGlow <= 0.0000000)
    {
        Destroy();
    }
    return;
}

function Timer()
{
    local PowerDirectionalRoar MySoundWave;

    MySoundWave = __NFUN_278__(Class'HGame.PowerDirectionalRoar', Owner,, Owner.Location + vect(0.0000000, 0.0000000, 2.0000000), Rotation);
    MySoundWave.MultiSkins[0] = Texture'HProps.Skins.skPowerDirectionalRoarRedTex1';
    return;
}

defaultproperties
{
    bStasis=false
    Style=3
    Mesh=SkeletalMesh'HProps.skPowerDirectionalRoarMesh'
    DrawScale=0.0000000
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bAlignBottomAlways=true
    bBlockCamera=false
}