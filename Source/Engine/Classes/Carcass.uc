class Carcass extends Decoration
    native
    notplaceable;

var bool bPlayerCarcass;
var() byte flies;
var() byte rats;
var() bool bReducedHeight;
var bool bDecorative;
var bool bSlidingCarcass;
var int CumulativeDamage;
var PlayerReplicationInfo PlayerOwner;
var Pawn Bugs;

function CreateReplacement()
{
    // End:0x17
    if(Bugs != none)
    {
        Bugs.Destroy();
    }
    return;
}

function Destroyed()
{
    local Actor A;

    // End:0x17
    if(Bugs != none)
    {
        Bugs.Destroy();
    }
    super.Destroyed();
    return;
}

function Initfor(Actor Other)
{
    return;
}

function ChunkUp(int Damage)
{
    Destroy();
    return;
}

static simulated function bool AllowChunk(int N, name A)
{
    return true;
    return;
}

function TakeDamage(int Damage, Pawn InstigatedBy, Vector HitLocation, Vector Momentum, name DamageType)
{
    // End:0x18
    if(!bDecorative)
    {
        bBobbing = false;
        SetPhysics(2);
    }
    // End:0x4B
    if((bool(Physics) == bool(0)) && Momentum.Z < byte(0))
    {
        Momentum.Z *= byte(-1);
    }
    Velocity += ((byte(3) * Momentum) / (Mass + byte(200)));
    // End:0x83
    if(DamageType == 'shot')
    {
        Damage *= 0.4000000;
    }
    CumulativeDamage += Damage;
    // End:0x100
    if(((((Damage > 30) || !__NFUN_282__()) && byte(CumulativeDamage) > (0.8000000 * Mass)) || byte(Damage) > (0.4000000 * Mass)) || (Velocity.Z > byte(150)) && !__NFUN_282__())
    {
        ChunkUp(Damage);
    }
    // End:0x11C
    if(bDecorative)
    {
        Velocity = vect(0.0000000, 0.0000000, 0.0000000);
    }
    return;
}

auto state Dying
{Begin:

    Sleep(0.2000000);
    GotoState('Dead');
    stop;                
}

state Dead
{
    function Timer()
    {
        local bool bSeen;
        local Pawn aPawn;
        local float Dist;

        // End:0x45
        if(Region.Zone.NumCarcasses <= Region.Zone.MaxCarcasses)
        {
            // End:0x39
            if(!PlayerCanSeeMe())
            {
                Destroy();                
            }
            else
            {
                SetTimer(2.0000000, false);
            }            
        }
        else
        {
            Destroy();
        }
        return;
    }

    function AddFliesAndRats()
    {
        return;
    }

    function CheckZoneCarcasses()
    {
        return;
    }

    function BeginState()
    {
        // End:0x17
        if(bDecorative)
        {
            LifeSpan = 0.0000000;            
        }
        else
        {
            SetTimer(18.0000000, false);
        }
        return;
    }
Begin:

    FinishAnim();
    Sleep(5.0000000);
    CheckZoneCarcasses();
    Sleep(7.0000000);
    // End:0x6D
    if(((!bDecorative && !bHidden) && !Region.Zone.bWaterZone) && !Region.Zone.bPainZone)
    {
        AddFliesAndRats();
    }
    stop;        
}

defaultproperties
{
    bDecorative=true
    bStatic=false
    Physics=2
    LifeSpan=180.0000000
    AnimSequence="Dead"
    AnimFrame=0.9000000
    DrawType=2
    Texture=Texture'Engine.S_Corpse'
    CollisionRadius=18.0000000
    CollisionHeight=4.0000000
    bCollideActors=true
    bCollideWorld=true
    bProjTarget=true
    Mass=180.0000000
    Buoyancy=105.0000000
}