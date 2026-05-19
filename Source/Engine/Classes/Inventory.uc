class Inventory extends Actor
    abstract
    native
    nativereplication
    notplaceable;

var() travel byte AutoSwitchPriority;
var() byte InventoryGroup;
var() bool bActivatable;
var() bool bDisplayableInv;
var travel bool bActive;
var bool bSleepTouch;
var bool bHeldItem;
var bool bTossedOut;
var(Display) bool bAmbientGlow;
var() bool bInstantRespawn;
var() bool bRotatingPickup;
var() localized string PickupMessage;
var() localized string ItemName;
var() localized string ItemArticle;
var() float RespawnTime;
var name PlayerLastTouched;
var() Vector PlayerViewOffset;
var() Mesh PlayerViewMesh;
var() float PlayerViewScale;
var() float BobDamping;
var() Mesh PickupViewMesh;
var() float PickupViewScale;
var() Mesh ThirdPersonMesh;
var() float ThirdPersonScale;
var() Texture StatusIcon;
var() name ProtectionType1;
var() name ProtectionType2;
var() travel int Charge;
var() int ArmorAbsorption;
var() bool bIsAnArmor;
var() int AbsorptionPriority;
var() Inventory NextArmor;
var() float MaxDesireability;
var InventorySpot MyMarker;
var bool bSteadyFlash3rd;
var bool bFirstFrame;
var(MuzzleFlash) bool bMuzzleFlashParticles;
var(MuzzleFlash) bool bToggleSteadyFlash;
var bool bSteadyToggle;
var byte FlashCount;
var byte OldFlashCount;
var(MuzzleFlash) Actor.ERenderStyle MuzzleFlashStyle;
var(MuzzleFlash) Mesh MuzzleFlashMesh;
var(MuzzleFlash) float MuzzleFlashScale;
var(MuzzleFlash) Texture MuzzleFlashTexture;
var() Sound PickupSound;
var() Sound ActivateSound;
var() Sound DeActivateSound;
var() Sound RespawnSound;
var() Texture Icon;
var() localized string M_Activated;
var() localized string M_Selected;
var() localized string M_Deactivated;
var() Class<LocalMessage> PickupMessageClass;
var() Class<LocalMessage> ItemMessageClass;

replication
{
    // Pos:0x000
    reliable if((bool(Role) == bool(ROLE_Authority)) && bNetOwner)
        Charge, PlayerViewMesh, 
        PlayerViewOffset, PlayerViewScale, 
        bActivatable, bActive, 
        bIsAnArmor;

    // Pos:0x016
    reliable if(bool(Role) == bool(ROLE_Authority))
        FlashCount, ThirdPersonMesh, 
        ThirdPersonScale, bSteadyFlash3rd;
}

function PostBeginPlay()
{
    // End:0x1E
    if(ItemName == "")
    {
        ItemName = GetItemName(string(Class));
    }
    super.PostBeginPlay();
    return;
}

simulated event RenderOverlays(Canvas Canvas)
{
    // End:0x0D
    if(Owner == none)
    {
        return;
    }
    // End:0x59
    if((bool(Level.NetMode) == bool(NM_Client)) && !Owner.__NFUN_303__('PlayerPawn') || PlayerPawn(Owner).Player == none)
    {
        return;
    }
    SetLocation(Owner.Location + CalcDrawOffset());
    SetRotation(Pawn(Owner).ViewRotation);
    Canvas.__NFUN_467__(self, false);
    return;
}

function string GetHumanName()
{
    return ItemArticle @ ItemName;
    return;
}

simulated function DrawStatusIconAt(Canvas Canvas, int X, int Y, optional float Scale)
{
    // End:0x1A
    if(Scale == 0.0000000)
    {
        Scale = 1.0000000;
    }
    Canvas.SetPos(byte(X), byte(Y));
    Canvas.DrawIcon(StatusIcon, Scale);
    return;
}

event float BotDesireability(Pawn Bot)
{
    local Inventory AlreadyHas;
    local float desire;
    local bool bChecked;

    desire = MaxDesireability;
    // End:0x65
    if(RespawnTime < byte(10))
    {
        bChecked = true;
        AlreadyHas = Bot.FindInventoryType(Class);
        // End:0x65
        if((AlreadyHas != none) && AlreadyHas.Charge >= Charge)
        {
            return -1.0000000;
        }
    }
    // End:0x100
    if(bIsAnArmor)
    {
        // End:0x93
        if(!bChecked)
        {
            AlreadyHas = Bot.FindInventoryType(Class);
        }
        // End:0xCF
        if(AlreadyHas != none)
        {
            desire *= (byte(1) - (byte(AlreadyHas.Charge * AlreadyHas.ArmorAbsorption) * 0.0000300));
        }
        desire *= (byte(Charge) * 0.0050000);
        desire *= (byte(ArmorAbsorption) * 0.0100000);
        return desire;        
    }
    else
    {
        return desire;
    }
    return;
}

function Weapon RecommendWeapon(out float rating, out int bUseAltMode)
{
    // End:0x28
    if(Inventory != none)
    {
        return Inventory.RecommendWeapon(rating, bUseAltMode);        
    }
    else
    {
        rating = -1.0000000;
        return none;
    }
    return;
}

event TravelPreAccept()
{
    super.TravelPreAccept();
    GiveTo(Pawn(Owner));
    // End:0x25
    if(bActive)
    {
        Activate();
    }
    return;
}

function Destroyed()
{
    // End:0x1B
    if(MyMarker != none)
    {
        MyMarker.markedItem = none;
    }
    // End:0x40
    if(Pawn(Owner) != none)
    {
        Pawn(Owner).DeleteInventory(self);
    }
    return;
}

final simulated function Vector CalcDrawOffset()
{
    local Vector DrawOffset, WeaponBob;
    local Pawn PawnOwner;

    PawnOwner = Pawn(Owner);
    DrawOffset = ((0.9000000 / PawnOwner.FovAngle) * PlayerViewOffset) >> PawnOwner.ViewRotation;
    // End:0xB3
    if((bool(Level.NetMode) == bool(NM_DedicatedServer)) || (bool(Level.NetMode) == bool(NM_ListenServer)) && bool(Owner.RemoteRole) == bool(ROLE_AutonomousProxy))
    {
        DrawOffset += (PawnOwner.BaseEyeHeight * vect(0.0000000, 0.0000000, 1.0000000));        
    }
    else
    {
        DrawOffset += (PawnOwner.EyeHeight * vect(0.0000000, 0.0000000, 1.0000000));
        WeaponBob = BobDamping * PawnOwner.WalkBob;
        WeaponBob.Z = (0.4500000 + (0.5500000 * BobDamping)) * PawnOwner.WalkBob.Z;
        DrawOffset += WeaponBob;
    }
    return DrawOffset;
    return;
}

function BecomePickup()
{
    // End:0x16
    if(bool(Physics) != bool(2))
    {
        RemoteRole = ROLE_SimulatedProxy;
    }
    Mesh = PickupViewMesh;
    DrawScale = PickupViewScale;
    bOnlyOwnerSee = false;
    bHidden = false;
    bCarriedItem = false;
    NetPriority = 1.4000000;
    SetCollision(true, false, false);
    return;
}

function BecomeItem()
{
    RemoteRole = ROLE_SimulatedProxy;
    Mesh = PlayerViewMesh;
    DrawScale = PlayerViewScale;
    bOnlyOwnerSee = true;
    bHidden = true;
    bCarriedItem = true;
    NetPriority = 1.4000000;
    SetCollision(false, false, false);
    SetPhysics(0);
    SetTimer(0.0000000, false);
    AmbientGlow = 0;
    return;
}

function GiveTo(Pawn Other)
{
    Instigator = Other;
    BecomeItem();
    Other.AddInventory(self);
    GotoState('Idle2');
    return;
}

function Inventory SpawnCopy(Pawn Other)
{
    local Inventory Copy;

    // End:0x70
    if(Level.Game.ShouldRespawn(self))
    {
        Copy = __NFUN_278__(Class, Other,,, rot(0, 0, 0));
        Copy.Tag = Tag;
        Copy.Event = Event;
        GotoState('Sleeping');        
    }
    else
    {
        Copy = self;
    }
    Copy.RespawnTime = 0.0000000;
    Copy.bHeldItem = true;
    Copy.GiveTo(Other);
    return Copy;
    return;
}

function SetRespawn()
{
    // End:0x26
    if(Level.Game.ShouldRespawn(self))
    {
        GotoState('Sleeping');        
    }
    else
    {
        Destroy();
    }
    return;
}

function Activate()
{
    // End:0xCE
    if(bActivatable)
    {
        // End:0x52
        if(Level.Game.LocalLog != none)
        {
            Level.Game.LocalLog.LogItemActivate(self, Pawn(Owner));
        }
        // End:0x9B
        if(Level.Game.WorldLog != none)
        {
            Level.Game.WorldLog.LogItemActivate(self, Pawn(Owner));
        }
        // End:0xC7
        if(M_Activated != "")
        {
            Pawn(Owner).ClientMessage(ItemName $ M_Activated);
        }
        GotoState('Activated');
    }
    return;
}

function bool HandlePickupQuery(Inventory Item)
{
    // End:0x1A
    if(Item.Class == Class)
    {
        return true;
    }
    // End:0x27
    if(Inventory == none)
    {
        return false;
    }
    return Inventory.HandlePickupQuery(Item);
    return;
}

function Inventory SelectNext()
{
    // End:0x37
    if(bActivatable)
    {
        // End:0x35
        if(M_Selected != "")
        {
            Pawn(Owner).ClientMessage(ItemName $ M_Selected);
        }
        return self;
    }
    // End:0x55
    if(Inventory != none)
    {
        return Inventory.SelectNext();        
    }
    else
    {
        return none;
    }
    return;
}

function DropFrom(Vector StartLocation)
{
    // End:0x0F
    if(!SetLocation(StartLocation))
    {
        return;
    }
    RespawnTime = 0.0000000;
    SetPhysics(2);
    RemoteRole = ROLE_DumbProxy;
    BecomePickup();
    NetPriority = 2.5000000;
    NetUpdateFrequency = 20.0000000;
    bCollideWorld = true;
    // End:0x70
    if(Pawn(Owner) != none)
    {
        Pawn(Owner).DeleteInventory(self);
    }
    Inventory = none;
    GotoState('Pickup', 'dropped');
    return;
}

function DropInventory()
{
    return;
}

function float InventoryCapsFloat(name Property, Pawn Other, Actor Test)
{
    return;
}

function string InventoryCapsString(name Property, Pawn Other, Actor Test)
{
    return;
}

function Fire(float Value)
{
    return;
}

function AltFire(float Value)
{
    return;
}

function Use(Pawn User)
{
    return;
}

function Weapon WeaponChange(byte F)
{
    // End:0x10
    if(Inventory == none)
    {
        return none;        
    }
    else
    {
        return Inventory.WeaponChange(F);
    }
    return;
}

function int ReduceDamage(int Damage, name DamageType, Vector HitLocation)
{
    local Inventory FirstArmor;
    local int ReducedAmount, ArmorDamage;

    // End:0x0D
    if(Damage < 0)
    {
        return 0;
    }
    ReducedAmount = Damage;
    FirstArmor = PrioritizeArmor(Damage, DamageType, HitLocation);
    J0x33:

    // End:0x86 [Loop If]
    if((FirstArmor != none) && ReducedAmount > 0)
    {
        ReducedAmount = FirstArmor.ArmorAbsorbDamage(ReducedAmount, DamageType, HitLocation);
        FirstArmor = FirstArmor.NextArmor;
        // [Loop Continue]
        goto J0x33;
    }
    return ReducedAmount;
    return;
}

function Inventory PrioritizeArmor(int Damage, name DamageType, Vector HitLocation)
{
    local Inventory FirstArmor, InsertAfter;

    // End:0x32
    if(Inventory != none)
    {
        FirstArmor = Inventory.PrioritizeArmor(Damage, DamageType, HitLocation);        
    }
    else
    {
        FirstArmor = none;
    }
    // End:0x110
    if(bIsAnArmor)
    {
        // End:0x56
        if(FirstArmor == none)
        {
            NextArmor = none;
            return self;
        }
        // End:0x87
        if(FirstArmor.ArmorPriority(DamageType) < (ArmorPriority(DamageType)))
        {
            NextArmor = FirstArmor;
            return self;
        }
        InsertAfter = FirstArmor;
        J0x92:

        // End:0xEC [Loop If]
        if((InsertAfter.NextArmor != none) && InsertAfter.NextArmor.ArmorPriority(DamageType) > (ArmorPriority(DamageType)))
        {
            InsertAfter = InsertAfter.NextArmor;
            // [Loop Continue]
            goto J0x92;
        }
        NextArmor = InsertAfter.NextArmor;
        InsertAfter.NextArmor = self;
    }
    return FirstArmor;
    return;
}

function int ArmorAbsorbDamage(int Damage, name DamageType, Vector HitLocation)
{
    local int ArmorDamage;

    // End:0x1A
    if(DamageType != 'Drowned')
    {
        ArmorImpactEffect(HitLocation);
    }
    // End:0x4D
    if((DamageType != 'None') && (ProtectionType1 == DamageType) || ProtectionType2 == DamageType)
    {
        return 0;
    }
    // End:0x62
    if(DamageType == 'Drowned')
    {
        return Damage;
    }
    ArmorDamage = (Damage * ArmorAbsorption) / 100;
    // End:0x98
    if(ArmorDamage >= Charge)
    {
        ArmorDamage = Charge;
        Destroy();        
    }
    else
    {
        Charge -= ArmorDamage;
    }
    return Damage - ArmorDamage;
    return;
}

function int ArmorPriority(name DamageType)
{
    // End:0x11
    if(DamageType == 'Drowned')
    {
        return 0;
    }
    // End:0x48
    if((DamageType != 'None') && (ProtectionType1 == DamageType) || ProtectionType2 == DamageType)
    {
        return 1000000;
    }
    return AbsorptionPriority;
    return;
}

function ArmorImpactEffect(Vector HitLocation)
{
    return;
}

function OwnerJumped()
{
    // End:0x1A
    if(Inventory != none)
    {
        Inventory.OwnerJumped();
    }
    return;
}

function ChangedWeapon()
{
    // End:0x1A
    if(Inventory != none)
    {
        Inventory.ChangedWeapon();
    }
    return;
}

function SetOwnerDisplay()
{
    // End:0x1A
    if(Inventory != none)
    {
        Inventory.SetOwnerDisplay();
    }
    return;
}

function ActivateTranslator(bool bHint)
{
    // End:0x20
    if(Inventory != none)
    {
        Inventory.ActivateTranslator(bHint);
    }
    return;
}

auto state Pickup
{
    singular function ZoneChange(ZoneInfo NewZone)
    {
        local float splashSize;
        local Actor splash;

        // End:0xD4
        if(NewZone.bWaterZone && !Region.Zone.bWaterZone)
        {
            splashSize = (0.0000250 * Mass) * (byte(250) - (0.5000000 * Velocity.Z));
            // End:0x83
            if(NewZone.EntrySound != none)
            {
                __NFUN_264__(NewZone.EntrySound, 3, splashSize);
            }
            // End:0xD4
            if(NewZone.EntryActor != none)
            {
                splash = __NFUN_278__(NewZone.EntryActor);
                // End:0xD4
                if(splash != none)
                {
                    splash.DrawScale = 2.0000000 * splashSize;
                }
            }
        }
        return;
    }

    function bool ValidTouch(Actor Other)
    {
        local Actor A;

        // End:0xB8
        if(((Other.bIsPawn && Pawn(Other).bIsPlayer) && Pawn(Other).Health > 0) && Level.Game.PickupQuery(Pawn(Other), self))
        {
            // End:0xB6
            if(Event != 'None')
            {
                // End:0xB5
                foreach AllActors(Class'Engine.Actor', A, Event)
                {
                    A.Trigger(Other, Other.Instigator);                    
                }                
            }
            return true;
        }
        return false;
        return;
    }

    function Touch(Actor Other)
    {
        // End:0x188
        if(ValidTouch(Other))
        {
            // End:0x57
            if(Level.Game.LocalLog != none)
            {
                Level.Game.LocalLog.LogPickup(self, Pawn(Other));
            }
            // End:0xA0
            if(Level.Game.WorldLog != none)
            {
                Level.Game.WorldLog.LogPickup(self, Pawn(Other));
            }
            SpawnCopy(Pawn(Other));
            // End:0xDC
            if(PickupMessageClass == none)
            {
                Pawn(Other).ClientMessage(PickupMessage, 'Pickup');                
            }
            else
            {
                Pawn(Other).ReceiveLocalizedMessage(PickupMessageClass, 0, none, none, self.Class);
            }
            __NFUN_264__(PickupSound);
            // End:0x153
            if(bool(Level.Game.Difficulty) > 1)
            {
                Other.MakeNoise(0.1000000 * byte(Level.Game.Difficulty));
            }
            // End:0x185
            if(Pawn(Other).MoveTarget == self)
            {
                Pawn(Other).MoveTimer = -1.0000000;
            }            
        }
        else
        {
            // End:0x1C7
            if((bTossedOut && Other.Class == Class) && Inventory(Other).bTossedOut)
            {
                Destroy();
            }
        }
        return;
    }

    function Landed(Vector HitNormal)
    {
        local Rotator NewRot;

        NewRot = Rotation;
        NewRot.Pitch = 0;
        NetUpdateFrequency = default.NetUpdateFrequency;
        SetRotation(NewRot);
        SetTimer(2.0000000, false);
        return;
    }

    function CheckTouching()
    {
        local int I;

        bSleepTouch = false;
        I = 0;
        J0x0F:

        // End:0x63 [Loop If]
        if(I < 4)
        {
            // End:0x59
            if((Touching[I] != none) && Touching[I].__NFUN_303__('Pawn'))
            {
                Touch(Touching[I]);
            }
            I++;
            // [Loop Continue]
            goto J0x0F;
        }
        return;
    }

    function Timer()
    {
        // End:0x4A
        if(bool(RemoteRole) != bool(ROLE_SimulatedProxy))
        {
            NetPriority = 1.4000000;
            RemoteRole = ROLE_SimulatedProxy;
            // End:0x48
            if(bHeldItem)
            {
                // End:0x3F
                if(bTossedOut)
                {
                    SetTimer(15.0000000, false);                    
                }
                else
                {
                    SetTimer(40.0000000, false);
                }
            }
            return;
        }
        // End:0x78
        if(bHeldItem)
        {
            // End:0x6F
            if((FRand() < 0.1000000) || !PlayerCanSeeMe())
            {
                Destroy();                
            }
            else
            {
                SetTimer(3.0000000, true);
            }
        }
        return;
    }

    function BeginState()
    {
        BecomePickup();
        bCollideWorld = true;
        // End:0x23
        if(bHeldItem)
        {
            SetTimer(30.0000000, false);            
        }
        else
        {
            // End:0x48
            if(Level.bStartup)
            {
                bAlwaysRelevant = true;
                NetUpdateFrequency = 8.0000000;
            }
        }
        return;
    }

    function EndState()
    {
        bCollideWorld = false;
        bSleepTouch = false;
        return;
    }
Begin:

    BecomePickup();
    // End:0x24
    if(bRotatingPickup && bool(Physics) != bool(2))
    {
        SetPhysics(5);
    }
dropped:


    // End:0x36
    if(bAmbientGlow)
    {
        AmbientGlow = bool(255);
    }
    // End:0x45
    if(bSleepTouch)
    {
        CheckTouching();
    }
    stop;        
}

state Activated
{
    function BeginState()
    {
        bActive = true;
        // End:0x49
        if(Pawn(Owner).bIsPlayer && ProtectionType1 != 'None')
        {
            Pawn(Owner).ReducedDamageType = ProtectionType1;
        }
        return;
    }

    function EndState()
    {
        bActive = false;
        // End:0x5B
        if(((Pawn(Owner) != none) && Pawn(Owner).bIsPlayer) && ProtectionType1 != 'None')
        {
            Pawn(Owner).ReducedDamageType = 'None';
        }
        return;
    }

    function Activate()
    {
        // End:0x3E
        if((Pawn(Owner) != none) && M_Deactivated != "")
        {
            Pawn(Owner).ClientMessage(ItemName $ M_Deactivated);
        }
        GotoState('DeActivated');
        return;
    }
    stop;
}

state Sleeping
{
    function BeginState()
    {
        BecomePickup();
        bHidden = true;
        return;
    }

    function EndState()
    {
        local int I;

        bSleepTouch = false;
        I = 0;
        J0x0F:

        // End:0x5A [Loop If]
        if(I < 4)
        {
            // End:0x50
            if((Touching[I] != none) && Touching[I].__NFUN_303__('Pawn'))
            {
                bSleepTouch = true;
            }
            I++;
            // [Loop Continue]
            goto J0x0F;
        }
        return;
    }
Begin:

    Sleep(RespawnTime);
    __NFUN_264__(RespawnSound);
    Sleep(Level.Game.PlaySpawnEffect(self));
    GotoState('Pickup');
    stop;                
}

state Idle2
{    stop;
}

defaultproperties
{
    bAmbientGlow=true
    bRotatingPickup=true
    PickupMessage="Snagged an item."
    ItemArticle="a"
    PlayerViewScale=1.0000000
    BobDamping=0.9600000
    PickupViewScale=1.0000000
    ThirdPersonScale=1.0000000
    MaxDesireability=0.0050000
    bFirstFrame=true
    bToggleSteadyFlash=true
    M_Activated=" activated."
    M_Selected=" selected."
    M_Deactivated=" deactivated."
    RemoteRole=2
    DrawType=2
    Texture=Texture'Engine.S_Inventory'
    AmbientGlow=255
    bIsItemGoal=true
    bTravel=true
    CollisionRadius=30.0000000
    CollisionHeight=30.0000000
    bCollideActors=true
    bFixedRotationDir=true
    RotationRate=(Pitch=0,Yaw=5000,Roll=0)
    DesiredRotation=(Pitch=0,Yaw=30000,Roll=0)
    NetPriority=1.4000000
    NetUpdateFrequency=10.0000000
}