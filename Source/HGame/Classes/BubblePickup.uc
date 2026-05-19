class BubblePickup extends HProp
    config;

var bool bDebugOn;
var Class<ParticleFX> fxPopBubbleClass;
var int iOxygenAmount;
var bool bHit;
var Vector OldLocation;
var int locationCheck;
var float BubbleTime;
var bool bBubbleWait;
var float fCollisionWaitTime;
var Sound PopSounds[3];

function PreBeginPlay()
{
    SetCollisionSize(CollisionRadius * 0.7500000, CollisionHeight * 0.5000000);
    SetCollision(true, true, false);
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

function Timer()
{
    bBubbleWait = false;
    return;
}

function DoBob()
{
    local Vector vBobOffset, vNewLoc;

    // End:0x57
    if((vBobSpeed.X > 0.0000000) && vMaxBobDistance.X > 0.0000000)
    {
        vBobOffset.X = vMaxBobDistance.X * Round(vBobSpeed.X * BubbleTime);        
    }
    else
    {
        vBobOffset.X = 0.0000000;
    }
    // End:0xBE
    if((vBobSpeed.Y > 0.0000000) && vMaxBobDistance.Y > 0.0000000)
    {
        vBobOffset.Y = vMaxBobDistance.Y * Round(vBobSpeed.Y * BubbleTime);        
    }
    else
    {
        vBobOffset.Y = 0.0000000;
    }
    // End:0x125
    if((vBobSpeed.Z > 0.0000000) && vMaxBobDistance.Z > 0.0000000)
    {
        vBobOffset.Z = vMaxBobDistance.Z * Round(vBobSpeed.Z * BubbleTime);        
    }
    else
    {
        vBobOffset.Z = 0.0000000;
    }
    vNewLoc = (origLocation + vBobOffset) + Vec(0.0000000, 0.0000000, 30.0000000 * BubbleTime);
    Move(vNewLoc - Location);
    return;
}

function PopBubble()
{
    __NFUN_278__(fxPopBubbleClass);
    Destroy();
    return;
}

auto state StateBegin
{Begin:

    SetTimer(fCollisionWaitTime, false);
    GotoState('stateReady');
    stop;            
}

state stateSetTimer
{Begin:

    stop;            
}

state stateReady
{
    function Tick(float DeltaTime)
    {
        // End:0x6A
        if(bBubbleWait == false)
        {
            OldLocation = Location;
            BubbleTime += DeltaTime;
            super(HProp).Tick(DeltaTime);
            // End:0x55
            if((Location.Z - OldLocation.Z) < 0.5000000)
            {
                locationCheck++;
            }
            // End:0x67
            if(locationCheck > 5)
            {
                PopBubble();
            }            
        }
        else
        {
            super(HProp).Tick(DeltaTime);
        }
        return;
    }

    function Touch(Actor Other)
    {
        local ScoreManagerSalmonRun scoreManager;
        local int KenaiScore, difference;

        // End:0x15A
        if(Other.__NFUN_303__('Kenai'))
        {
            // End:0x15A
            if(Kenai(Other).SalmonRunManager != none)
            {
                LogInternal("Kenai has touched the bubble in Salmon Run. Give him some air");
                Kenai(Other).SalmonRunManager.PickedUpBubble(byte(iOxygenAmount));
                PopBubble();
                Kenai(Other).__NFUN_264__(PopSounds[Rand(3)], 3);
                scoreManager = Kenai(Other).SalmonRunManager;
                KenaiScore = Kenai(Other).GetSalmonAmount();
                // End:0x15A
                if(KenaiScore > scoreManager.otherBearDesiredScore)
                {
                    difference = KenaiScore - scoreManager.otherBearDesiredScore;
                    // End:0x141
                    if(difference < 10)
                    {
                        scoreManager.otherBearDesiredScore += (5 + Rand(3));                        
                    }
                    else
                    {
                        scoreManager.otherBearDesiredScore += (difference / 2);
                    }
                }
            }
        }
        return;
    }

    function Bump(Actor Other)
    {
        Touch(Other);
        return;
    }
Begin:

    stop;            
}

defaultproperties
{
    bDebugOn=true
    fxPopBubbleClass=Class'HPParticle.BubbleBurst'
    iOxygenAmount=5
    bBubbleWait=true
    PopSounds(0)=Sound'HPSounds.Events.SRun_catch_bubble1'
    PopSounds(1)=Sound'HPSounds.Events.SRun_catch_bubble2'
    PopSounds(2)=Sound'HPSounds.Events.SRun_catch_bubble3'
    bPickupOnTouch=true
    bBob=true
    vBobSpeed=(X=2.0000000,Y=2.0000000,Z=0.0000000)
    fBobRandomScale=0.1000000
    vMaxBobDistance=(X=11.0000000,Y=9.0000000,Z=0.0000000)
    bRotate=true
    rRotationRate=(Pitch=200,Yaw=175,Roll=300)
    DrawType=1
    Style=3
    Texture=Texture'HPParticle.hp_fx.Particles.Bubble_02'
    Opacity=0.5000000
    bBlockCamera=false
    Mass=5.0000000
}