class BubbleDispenser extends HProp
    config;

var bool bDebugOn;
var() float interval[6];
var() int OxygenAmount[6];
var() float fSize[6];
var int numIntervals;
var int intervalCounter;
var() bool bWaitForTrigger;
var Class<BubblePickup> fxBubbleClass;
var BubblePickup Bubble;
var bool bHit;
var Class<ParticleFX> fxAmbientBubblesClass;
var() float fCollisionWaitTime;
var bool bStartedBubble;
var float particleLife;
var float particleLifeCounter;

function PreBeginPlay()
{
    SetCollision(false, false, false);
    bCollideWorld = true;
    super.PreBeginPlay();
    return;
}

function PlayBubbleSound()
{
    local Sound gSound;
    local int RandNum;

    RandNum = Rand(3);
    // End:0x23
    if(RandNum == 0)
    {
        gSound = Sound'HPSounds.Events.VOF_steam_hiss';        
    }
    else
    {
        // End:0x3C
        if(RandNum == 1)
        {
            gSound = Sound'HPSounds.Events.VOF_Steam_hiss2';            
        }
        else
        {
            // End:0x53
            if(RandNum == 2)
            {
                gSound = Sound'HPSounds.Events.VOF_Steam_hiss3';
            }
        }
    }
    __NFUN_264__(gSound, 0, __NFUN_1033__(0.4000000, 0.6000000),, 10000.0000000, __NFUN_1033__(0.8000000, 1.4000000),, false);
    return;
}

auto state StateBegin
{
    function BeginState()
    {
        // End:0x16
        if(bWaitForTrigger != true)
        {
            GotoState('stateReady');            
        }
        else
        {
            GotoState('stateWaitForTrigger');
        }
        return;
    }
Begin:

    stop;            
}

state stateReady
{
    function Tick(float DeltaTime)
    {
        // End:0x43
        if(bStartedBubble == true)
        {
            particleLifeCounter += DeltaTime;
            // End:0x43
            if(particleLifeCounter >= particleLife)
            {
                particleLifeCounter = 0.0000000;
                bStartedBubble = false;
                startTimer();                
            }
        }
        return;
    }

    function startTimer()
    {
        // End:0x41
        if(interval[intervalCounter] != byte(0))
        {
            SetTimer(interval[intervalCounter], false);
            intervalCounter++;
            // End:0x3E
            if(intervalCounter >= numIntervals)
            {
                intervalCounter = 0;
            }            
        }
        else
        {
            // End:0x8C
            if(intervalCounter == 0)
            {
                LogInternal(string(self.Name) $ " : At least one interval must be set!");
                GotoState('stateBadState');                
            }
            else
            {
                intervalCounter = 0;
                SetTimer(interval[intervalCounter], false);
                intervalCounter++;
            }
        }
        return;
    }

    function Timer()
    {
        Bubble = __NFUN_278__(fxBubbleClass, self,, Location, Rotation);
        Bubble.iOxygenAmount = OxygenAmount[intervalCounter - 1];
        Bubble.DrawScale = fSize[intervalCounter - 1];
        Bubble.fCollisionWaitTime = fCollisionWaitTime;
        bStartedBubble = true;
        PlayBubbleSound();
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x2F
        if(Other.__NFUN_303__('Kenai'))
        {
            particleLifeCounter = 0.0000000;
            SetTimer(0.0000000, false);
            GotoState('stateWaitForTrigger');
        }
        return;
    }
Begin:

    startTimer();
    attachedParticleClass[0] = fxAmbientBubblesClass;
    attachedParticleOffset[0] = Vec(0.0000000, 0.0000000, 0.0000000);
    CreateAttachedParticleFX();
    stop;    
}

state stateWaitForTrigger
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        // End:0x1B
        if(Other.__NFUN_303__('Kenai'))
        {
            GotoState('stateReady');
        }
        return;
    }
Begin:

    killAttachedParticleFX(0.0000000);
    stop;                
}

state stateBadState
{Begin:

    stop;            
}

defaultproperties
{
    OxygenAmount(0)=5
    OxygenAmount(1)=5
    OxygenAmount(2)=5
    OxygenAmount(3)=5
    OxygenAmount(4)=5
    OxygenAmount(5)=5
    fSize(0)=1.0000000
    fSize(1)=1.0000000
    fSize(2)=1.0000000
    fSize(3)=1.0000000
    fSize(4)=1.0000000
    fSize(5)=1.0000000
    numIntervals=6
    fxBubbleClass=Class'HGame.BubblePickup'
    fxAmbientBubblesClass=Class'HPParticle.BubbleDispenserAmbient'
    fCollisionWaitTime=0.3000000
    particleLife=1.0000000
    bHidden=true
    DrawType=1
    bBlockCamera=false
}