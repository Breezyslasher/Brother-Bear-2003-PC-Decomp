class TotemWolf extends Totem
    config;

var BearsDialogManager CurrentBearsDialogManager;
var() Sound EmptySound;
var Actor TargetKenai;
var Actor TargetKoda;
var() float fTimeToHitTarget;
var() Vector PadDir;
var() float PadSpeed;
var() name KenaiTargetTag;
var() name KodaTargetTag;
var BearHero BounceBearA;
var BearHero BounceBearB;
var bool bTouched;
var int FramesPassed;

function PreBeginPlay()
{
    // End:0x19
    foreach AllActors(Class'Engine.Actor', TargetKenai, KenaiTargetTag)
    {
        // End:0x19
        break;        
    }    
    // End:0x33
    foreach AllActors(Class'Engine.Actor', TargetKoda, KodaTargetTag)
    {
        // End:0x33
        break;        
    }    
    super(BearsPickups).PreBeginPlay();
    return;
}

function PostBeginPlay()
{
    super(BearsPickups).PostBeginPlay();
    Disable('Tick');
    return;
}

event Touch(Actor Other)
{
    local BearsDialogManager B;

    // End:0xDE
    if((!bTouched && Other != none) && Other.__NFUN_303__('Kenai'))
    {
        // End:0x86
        if(BearHero(Other).GetWolfTotemAmount() >= 100)
        {
            bTouched = true;
            BounceBearA = BearHero(Other);
            BounceBearB = BearHero(BounceBearA.TrailingChar[0]);
            Enable('Tick');            
        }
        else
        {
            // End:0x99
            if(EmptySound != none)
            {
                __NFUN_264__(EmptySound);
            }
            // End:0xC4
            if(CurrentBearsDialogManager == none)
            {
                // End:0xC3
                foreach AllActors(Class'HGame.BearsDialogManager', B)
                {
                    CurrentBearsDialogManager = B;
                    // End:0xC3
                    break;                    
                }                
            }
            // End:0xDE
            if(CurrentBearsDialogManager != none)
            {
                CurrentBearsDialogManager.SayPhraseWolfEmpty();
            }
        }
    }
    return;
}

function Tick(float DeltaTime)
{
    // End:0x90
    if(bTouched)
    {
        // End:0x89
        if(FramesPassed > 0)
        {
            bTouched = false;
            __NFUN_264__(soundPickup);
            BounceBearA.SetWolfTotemAmount(0);
            BounceBearA.HandleWolfBounce();
            BounceBearB.GotoState('FallingState');
            OnBounce(BounceBearA);
            OnBounce(BounceBearB);
            BounceBearB.HandleWolfBounce();
            FramesPassed = 0;
            Disable('Tick');            
        }
        else
        {
            FramesPassed++;
        }
    }
    return;
}

function OnBounce(Actor Other)
{
    local Actor Target;

    playerHero.ClientMessage(" ONBounce called " $ string(Other));
    // End:0x4C
    if(Other.__NFUN_303__('Koda'))
    {
        Target = TargetKoda;        
    }
    else
    {
        Target = TargetKenai;
    }
    // End:0xA9
    if(Target != none)
    {
        Other.SetPhysics(2);
        Other.Velocity = ComputeTrajectoryByTime(Other.Location, Target.Location, fTimeToHitTarget);        
    }
    else
    {
        Other.Velocity = PadDir * PadSpeed;
    }
    return;
}

defaultproperties
{
    EmptySound=Sound'HPSounds.Events.use_totem_fail'
    fTimeToHitTarget=2.0000000
    PadDir=(X=0.0000000,Y=0.0000000,Z=1.0000000)
    PadSpeed=500.0000000
    bRebirthingTotem=true
    TotemEffectClass=Class'HGame.TotemWolfEffect'
    ambientParticleClass=Class'HPParticle.Totem_Emit_eagle'
    ambientParticleOffset(0)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    ambientParticleOffset(1)=(X=0.0000000,Y=0.0000000,Z=-40.0000000)
    soundPickup=Sound'HPSounds.Items.pickup_totem_wolf'
    bPickupOnTouch=false
    vMaxBobDistance=(X=0.0000000,Y=0.0000000,Z=12.0000000)
    Tag="TotemWolf"
    Mesh=SkeletalMesh'HProps.skTotemWolfMesh'
    DrawScale=3.0000000
    AmbientGlow=200
    CollisionRadius=15.0000000
    CollisionHeight=30.0000000
}