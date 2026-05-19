class UnderwaterWeed extends BearsBushes
    config;

var() bool bWaitForTrigger;
var Class<ParticleFX> fxAmbientBubblesClass;

auto state StartWaving
{Begin:

    __NFUN_260__('WeedSway', __NFUN_1033__(0.8000000, 1.2000000));
    // End:0x2B
    if(bWaitForTrigger == true)
    {
        GotoState('stateWaitForTrigger');        
    }
    else
    {
        GotoState('stateBlowBubbles');
    }
    stop;    
}

state stateWaitForTrigger
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x1B
        if(Other.__NFUN_303__('Kenai'))
        {
            GotoState('stateBlowBubbles');
        }
        return;
    }
Begin:

    killAttachedParticleFX(0.0000000);
    stop;                
}

state stateBlowBubbles
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x1B
        if(Other.__NFUN_303__('Kenai'))
        {
            GotoState('stateWaitForTrigger');
        }
        return;
    }
Begin:

    attachedParticleClass[0] = fxAmbientBubblesClass;
    attachedParticleOffset[0] = Vec(0.0000000, 0.0000000, 0.0000000);
    CreateAttachedParticleFX();
    stop;            
}

defaultproperties
{
    bWaitForTrigger=true
    fxAmbientBubblesClass=Class'HPParticle.BubblePlantAmbient'
    bHighDetail=false
    Mesh=SkeletalMesh'HProps.skUnderwaterWeedMesh'
    AmbientGlow=100
    bCollideActors=false
    bBlockActors=false
    bBlockPlayers=false
    bAlignBottomAlways=true
    bBlockCamera=false
}