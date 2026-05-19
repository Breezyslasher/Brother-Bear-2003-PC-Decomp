class Geyser extends HProp
    config;

var bool bDebugOn;
var() float interval[6];
var int numIntervals;
var int intervalCounter;
var() bool bWaitForTrigger;
var() Class<ParticleFX> fxGeyserClass;
var ParticleFX geyserFX;
var() Rotator fxRotation;
var() float DamageAmount;
var() Sound geyserSound;
var bool bHit;
var bool bCollisionOn;
var() float particleLife;
var float particleLifeCounter;
var bool bTouched;

function PreBeginPlay()
{
    super.PreBeginPlay();
    // End:0x48
    if(__NFUN_329__())
    {
        geyserFX = __NFUN_278__(fxGeyserClass, self,, Location + Vec(0.0000000, 0.0000000, -50.0000000), Rotation + fxRotation);        
    }
    else
    {
        geyserFX = __NFUN_278__(fxGeyserClass, self,, Location + Vec(0.0000000, 0.0000000, -CollisionHeight / byte(2) - BaseEyeHeight), Rotation + fxRotation);
    }
    geyserFX.SetupTrigger();
    geyserFX.EnableEmission(false);
    return;
}

function PostGamePlayActivate()
{
    super.PostGamePlayActivate();
    GotoState('stateReady');
    return;
}

function PostGamePlayDeactivate()
{
    super.PostGamePlayDeactivate();
    GotoState('stateWaitForTrigger');
    return;
}

function PlayGeyserSound()
{
    local Sound gSound;
    local int RandNum;

    RandNum = Rand(3);
    // End:0x44
    if(RandNum == 0)
    {
        __NFUN_264__(geyserSound, 0, __NFUN_1033__(0.4000000, 0.6000000),, 10000.0000000, __NFUN_1033__(0.8000000, 1.4000000),, false);        
    }
    else
    {
        // End:0x89
        if(RandNum == 1)
        {
            gSound = Sound'HPSounds.Events.VOF_Steam_hiss2';
            __NFUN_264__(gSound, 0, __NFUN_1033__(0.4000000, 0.6000000),, 10000.0000000, __NFUN_1033__(0.8000000, 1.4000000),, false);            
        }
        else
        {
            // End:0xCC
            if(RandNum == 2)
            {
                gSound = Sound'HPSounds.Events.VOF_Steam_hiss3';
                __NFUN_264__(gSound, 0, __NFUN_1033__(0.4000000, 0.6000000),, 10000.0000000, __NFUN_1033__(0.8000000, 1.4000000),, false);
            }
        }
    }
    return;
}

state stateReady
{
    function Tick(float DeltaTime)
    {
        // End:0x40
        if(bCollisionOn == true)
        {
            particleLifeCounter += DeltaTime;
            // End:0x40
            if(particleLifeCounter >= particleLife)
            {
                particleLifeCounter = 0.0000000;
                bCollisionOn = false;
                startTimer();
            }
        }
        return;
    }

    function Touch(Actor Other)
    {
        // End:0xA6
        if(Other.__NFUN_303__('Kenai'))
        {
            bTouched = true;
            // End:0xA6
            if(bCollisionOn)
            {
                // End:0x5E
                if(bDebugOn)
                {
                    playerHero.ClientMessage(string(self.Name) $ ": You've been HIT!");
                }
                playerHero.TakeDamage(bool(DamageAmount), self, Location, Vec(0.0000000, 0.0000000, 0.0000000), 'Geyser');
                bHit = true;
                super(HProp).Touch(Other);
            }
        }
        return;
    }

    function UnTouch(Actor Other)
    {
        // End:0x1C
        if(Other.__NFUN_303__('Kenai'))
        {
            bTouched = false;
        }
        super(Actor).UnTouch(Other);
        return;
    }

    function Trigger(Actor Other, Pawn EventInstigator)
    {
        particleLifeCounter = 0.0000000;
        SetTimer(0.0000000, false);
        GotoState('stateWaitForTrigger');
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
        geyserFX.EnableEmission(true);
        geyserFX.__NFUN_573__();
        bCollisionOn = true;
        // End:0x62
        if(bTouched)
        {
            playerHero.TakeDamage(bool(DamageAmount), self, Location, Vec(0.0000000, 0.0000000, 0.0000000), 'Geyser');
        }
        bHit = false;
        PlayGeyserSound();
        return;
    }
Begin:

    startTimer();
    stop;    
}

state stateWaitForTrigger
{
    function Trigger(Actor Other, Pawn EventInstigator)
    {
        GotoState('stateReady');
        return;
    }
Begin:

    stop;            
}

state stateBadState
{Begin:

    stop;            
}

defaultproperties
{
    bDebugOn=true
    numIntervals=6
    fxGeyserClass=Class'HPParticle.VoFSteamJet2'
    fxRotation=(Pitch=16384,Yaw=0,Roll=0)
    DamageAmount=25.0000000
    geyserSound=Sound'HPSounds.Events.VOF_steam_hiss'
    particleLife=1.0000000
    bHidden=true
    CollisionRadius=24.0000000
    CollisionHeight=90.0000000
    bBlockPlayers=false
    bBlockCamera=false
}