class SecretAreaMarker extends HiddenHPawn
    config;

var() bool bUseCollision;
var bool bFound;
var Sound FoundSound;

function OnFound()
{
    // End:0x5D
    if(!bFound)
    {
        cm("Secret Area Found!  Oh most glorious delight and joy!!!");
        // End:0x5D
        if(FoundSound != none)
        {
            __NFUN_264__(FoundSound);
        }
    }
    bFound = true;
    return;
}

function PreBeginPlay()
{
    // End:0x11
    if(!bUseCollision)
    {
        SetCollision(false, false, false);
    }
    return;
}

function Touch(Actor Other)
{
    // End:0x25
    if(bUseCollision && Other.__NFUN_303__('PlayerPawn'))
    {
        OnFound();
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    OnFound();
    return;
}

defaultproperties
{
    bUseCollision=true
    bPersistent=true
    Texture=Texture'HGame.SecretTexture'
    bCollideActors=true
}