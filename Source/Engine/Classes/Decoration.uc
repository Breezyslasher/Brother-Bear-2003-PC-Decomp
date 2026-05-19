class Decoration extends Actor
    abstract
    native
    notplaceable;

var() Class<Actor> EffectWhenDestroyed;
var() bool bPushable;
var() bool bOnlyTriggerable;
var bool bSplash;
var bool bBobbing;
var bool bWasCarried;
var() Sound PushSound;
var const int numLandings;
var() Class<Inventory> contents;
var() Class<Inventory> content2;
var() Class<Inventory> content3;
var() Sound EndPushSound;
var bool bPushSoundPlaying;
var bool bSlick;

simulated function FollowHolder(Actor Other)
{
    return;
}

function Drop(Vector newVel)
{
    return;
}

function Landed(Vector HitNormall)
{
    // End:0x96
    if(bWasCarried && !SetLocation(Location))
    {
        // End:0x67
        if((Instigator != none) && VSize(Instigator.Location - Location) < (CollisionRadius + Instigator.CollisionRadius))
        {
            SetLocation(Instigator.Location);
        }
        TakeDamage(1000, Instigator, Location, vect(0.0000000, 0.0000000, 1.0000000) * byte(900), 'exploded');
    }
    bWasCarried = false;
    bBobbing = false;
    return;
}

singular function ZoneChange(ZoneInfo NewZone)
{
    local float splashSize;
    local Actor splash;

    // End:0x181
    if(NewZone.bWaterZone)
    {
        // End:0x93
        if(((((bSplash && !Region.Zone.bWaterZone) && Mass <= Buoyancy) && (Abs(Velocity.Z) < byte(100)) || Mass == byte(0)) && FRand() < 0.0500000) && !PlayerCanSeeMe())
        {
            bSplash = false;
            SetPhysics(0);            
        }
        else
        {
            // End:0x176
            if(!Region.Zone.bWaterZone && Velocity.Z < byte(-200))
            {
                splashSize = FClamp((0.0001000 * Mass) * (byte(250) - (0.5000000 * FMax(-600.0000000, Velocity.Z))), 1.0000000, 3.0000000);
                // End:0x12C
                if(NewZone.EntrySound != none)
                {
                    __NFUN_264__(NewZone.EntrySound, 3, splashSize);
                }
                // End:0x176
                if(NewZone.EntryActor != none)
                {
                    splash = __NFUN_278__(NewZone.EntryActor);
                    // End:0x176
                    if(splash != none)
                    {
                        splash.DrawScale = splashSize;
                    }
                }
            }
        }
        bSplash = true;        
    }
    else
    {
        // End:0x204
        if(Region.Zone.bWaterZone && Buoyancy > Mass)
        {
            bBobbing = true;
            // End:0x1DC
            if(Buoyancy > (1.1000000 * Mass))
            {
                Buoyancy = 0.9500000 * Buoyancy;                
            }
            else
            {
                // End:0x204
                if(Buoyancy > (1.0300000 * Mass))
                {
                    Buoyancy = 0.9900000 * Buoyancy;
                }
            }
        }
    }
    // End:0x255
    if(NewZone.bPainZone && NewZone.DamagePerSec > 0)
    {
        TakeDamage(100, none, Location, vect(0.0000000, 0.0000000, 0.0000000), NewZone.DamageType);
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    Instigator = EventInstigator;
    TakeDamage(1000, Instigator, Location, vect(0.0000000, 0.0000000, 1.0000000) * byte(900), 'exploded');
    return;
}

singular function BaseChange()
{
    local float decorMass, decorMass2;

    decorMass = FMax(1.0000000, Mass);
    bBobbing = false;
    // End:0x65
    if(Velocity.Z < byte(-500))
    {
        TakeDamage(bool(byte(1) - (Velocity.Z / byte(30))), Instigator, Location, vect(0.0000000, 0.0000000, 0.0000000), 'Crushed');
    }
    // End:0xA0
    if(((Base == none) && bPushable || __NFUN_303__('Carcass')) && bool(Physics) == bool(0))
    {
        SetPhysics(2);        
    }
    else
    {
        // End:0x110
        if((Pawn(Base) != none) && Pawn(Base).carriedDecoration != self)
        {
            Velocity.Z = 100.0000000;
            // End:0xF9
            if(FRand() < 0.5000000)
            {
                Velocity.X += byte(70);                
            }
            else
            {
                Velocity.Y += byte(70);
            }
            SetPhysics(2);            
        }
        else
        {
            // End:0x19C
            if((Decoration(Base) != none) && Velocity.Z < byte(-500))
            {
                decorMass2 = FMax(Decoration(Base).Mass, 1.0000000);
                Velocity.Z = 100.0000000;
                // End:0x185
                if(FRand() < 0.5000000)
                {
                    Velocity.X += byte(70);                    
                }
                else
                {
                    Velocity.Y += byte(70);
                }
                SetPhysics(2);                
            }
            else
            {
                Instigator = none;
            }
        }
    }
    return;
}

function Destroyed()
{
    local Actor dropped, A;
    local Class<Actor> tempClass;

    // End:0x3F
    if((Pawn(Base) != none) && Pawn(Base).carriedDecoration == self)
    {
        Pawn(Base).DropDecoration();
    }
    // End:0x11B
    if((contents != none) && !Level.bStartup)
    {
        tempClass = contents;
        // End:0x8F
        if((content2 != none) && FRand() < 0.3000000)
        {
            tempClass = content2;
        }
        // End:0xB3
        if((content3 != none) && FRand() < 0.3000000)
        {
            tempClass = content3;
        }
        dropped = __NFUN_278__(tempClass);
        dropped.RemoteRole = ROLE_DumbProxy;
        dropped.SetPhysics(2);
        dropped.bCollideWorld = true;
        // End:0x11B
        if(Inventory(dropped) != none)
        {
            Inventory(dropped).GotoState('Pickup', 'dropped');
        }
    }
    // End:0x152
    if(Event != 'None')
    {
        // End:0x151
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.Trigger(self, none);            
        }        
    }
    // End:0x16A
    if(bPushSoundPlaying)
    {
        __NFUN_264__(EndPushSound, 1, 0.0000000);
    }
    super.Destroyed();
    return;
}

simulated function skinnedFrag(Class<Fragment> FragType, Texture FragSkin, Vector Momentum, float DSize, int NumFrags)
{
    local int I;
    local Actor A, Toucher;
    local Fragment S;

    // End:0x0B
    if(bOnlyTriggerable)
    {
        return;
    }
    // End:0x4F
    if(Event != 'None')
    {
        // End:0x4E
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.Trigger(Toucher, Pawn(Toucher));            
        }        
    }
    // End:0x6B
    if(Region.Zone.bDestructive)
    {
        Destroy();
        return;
    }
    I = 0;
    J0x72:

    // End:0xFD [Loop If]
    if(I < NumFrags)
    {
        S = __NFUN_278__(FragType, Owner);
        S.CalcVelocity(Momentum / byte(100), 0.0000000);
        S.Skin = FragSkin;
        S.DrawScale = (DSize * 0.5000000) + ((0.7000000 * DSize) * FRand());
        I++;
        // [Loop Continue]
        goto J0x72;
    }
    Destroy();
    return;
}

simulated function Frag(Class<Fragment> FragType, Vector Momentum, float DSize, int NumFrags)
{
    local int I;
    local Actor A, Toucher;
    local Fragment S;

    // End:0x0B
    if(bOnlyTriggerable)
    {
        return;
    }
    // End:0x4F
    if(Event != 'None')
    {
        // End:0x4E
        foreach AllActors(Class'Engine.Actor', A, Event)
        {
            A.Trigger(Toucher, Pawn(Toucher));            
        }        
    }
    // End:0x6B
    if(Region.Zone.bDestructive)
    {
        Destroy();
        return;
    }
    I = 0;
    J0x72:

    // End:0xE4 [Loop If]
    if(I < NumFrags)
    {
        S = __NFUN_278__(FragType, Owner);
        S.CalcVelocity(Momentum, 0.0000000);
        S.DrawScale = (DSize * 0.5000000) + ((0.7000000 * DSize) * FRand());
        I++;
        // [Loop Continue]
        goto J0x72;
    }
    Destroy();
    return;
}

function Timer()
{
    __NFUN_264__(EndPushSound, 1, 0.0000000);
    bPushSoundPlaying = false;
    return;
}

function Bump(Actor Other)
{
    local float Speed, oldZ;

    // End:0x102
    if((bPushable && Pawn(Other) != none) && Other.Mass > byte(40))
    {
        bBobbing = false;
        oldZ = Velocity.Z;
        Speed = VSize(Other.Velocity);
        Velocity = (Other.Velocity * FMin(120.0000000, 20.0000000 + Speed)) / Speed;
        // End:0xD4
        if(bool(Physics) == bool(0))
        {
            Velocity.Z = 25.0000000;
            // End:0xC9
            if(!bPushSoundPlaying)
            {
                __NFUN_264__(PushSound, 1, 0.2500000);
            }
            bPushSoundPlaying = true;            
        }
        else
        {
            Velocity.Z = oldZ;
        }
        SetPhysics(2);
        SetTimer(0.3000000, false);
        Instigator = Pawn(Other);
    }
    return;
}

defaultproperties
{
    bStatic=true
    Texture=none
    Mass=0.0000000
}