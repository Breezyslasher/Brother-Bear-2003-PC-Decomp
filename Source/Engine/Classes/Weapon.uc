class Weapon extends Inventory
    abstract
    native
    nativereplication
    notplaceable;

var() float MaxTargetRange;
var() Class<Ammo> AmmoName;
var() byte ReloadCount;
var() int PickupAmmoCount;
var travel Ammo AmmoType;
var bool bPointing;
var() bool bInstantHit;
var() bool bAltInstantHit;
var(WeaponAI) bool bWarnTarget;
var(WeaponAI) bool bAltWarnTarget;
var bool bWeaponUp;
var bool bChangeWeapon;
var bool bLockedOn;
var(WeaponAI) bool bSplashDamage;
var() bool bCanThrow;
var(WeaponAI) bool bRecommendSplashDamage;
var(WeaponAI) bool bRecommendAltSplashDamage;
var() bool bWeaponStay;
var() bool bOwnsCrosshair;
var bool bHideWeapon;
var(WeaponAI) bool bMeleeWeapon;
var() bool bRapidFire;
var bool bSpecialIcon;
var() float FiringSpeed;
var() Vector FireOffset;
var() Class<Projectile> ProjectileClass;
var() Class<Projectile> AltProjectileClass;
var() name MyDamageType;
var() name AltDamageType;
var float ProjectileSpeed;
var float AltProjectileSpeed;
var float AimError;
var() float ShakeMag;
var() float ShakeTime;
var() float ShakeVert;
var(WeaponAI) float AIRating;
var(WeaponAI) float RefireRate;
var(WeaponAI) float AltRefireRate;
var() Sound FireSound;
var() Sound AltFireSound;
var() Sound CockingSound;
var() Sound SelectSound;
var() Sound Misc1Sound;
var() Sound Misc2Sound;
var() Sound Misc3Sound;
var() localized string MessageNoAmmo;
var() localized string DeathMessage;
var() Color NameColor;
var Rotator AdjustedAim;
var bool bSetFlashTime;
var(MuzzleFlash) bool bDrawMuzzleFlash;
var byte bMuzzleFlash;
var float FlashTime;
var(MuzzleFlash) float MuzzleScale;
var(MuzzleFlash) float FlashY;
var(MuzzleFlash) float FlashO;
var(MuzzleFlash) float FlashC;
var(MuzzleFlash) float FlashLength;
var(MuzzleFlash) int FlashS;
var(MuzzleFlash) Texture MFTexture;
var(MuzzleFlash) Texture MuzzleFlare;
var(MuzzleFlash) float FlareOffset;

replication
{
    // Pos:0x000
    reliable if(bNetOwner && bool(Role) == bool(ROLE_Authority))
        AmmoType, bHideWeapon, 
        bLockedOn;
}

event TravelPostAccept()
{
    super(Actor).TravelPostAccept();
    // End:0x18
    if(Pawn(Owner) == none)
    {
        return;
    }
    // End:0xAC
    if(AmmoName != none)
    {
        AmmoType = Ammo(Pawn(Owner).FindInventoryType(AmmoName));
        // End:0xAC
        if(AmmoType == none)
        {
            AmmoType = __NFUN_278__(AmmoName);
            Pawn(Owner).AddInventory(AmmoType);
            AmmoType.BecomeItem();
            AmmoType.AmmoAmount = PickupAmmoCount;
            AmmoType.GotoState('Idle2');
        }
    }
    // End:0xCE
    if(self == Pawn(Owner).Weapon)
    {
        BringUp();        
    }
    else
    {
        GotoState('Idle2');
    }
    return;
}

function Destroyed()
{
    super.Destroyed();
    // End:0x46
    if((Pawn(Owner) != none) && Pawn(Owner).Weapon == self)
    {
        Pawn(Owner).Weapon = none;
    }
    return;
}

simulated event RenderOverlays(Canvas Canvas)
{
    local Rotator NewRot;
    local bool bPlayerOwner;
    local int Hand;
    local PlayerPawn PlayerOwner;

    // End:0x18
    if(bHideWeapon || Owner == none)
    {
        return;
    }
    PlayerOwner = PlayerPawn(Owner);
    // End:0xA2
    if(PlayerOwner != none)
    {
        // End:0x56
        if(PlayerOwner.DesiredFOV != PlayerOwner.DefaultFOV)
        {
            return;
        }
        bPlayerOwner = true;
        Hand = bool(PlayerOwner.Handedness);
        // End:0xA2
        if((bool(Level.NetMode) == bool(NM_Client)) && Hand == 2)
        {
            bHideWeapon = true;
            return;
        }
    }
    // End:0xE4
    if(!bPlayerOwner || PlayerOwner.Player == none)
    {
        Pawn(Owner).WalkBob = vect(0.0000000, 0.0000000, 0.0000000);
    }
    // End:0x333
    if((((bool(bMuzzleFlash) > 0) && bDrawMuzzleFlash) && Level.bHighDetailMode) && MFTexture != none)
    {
        MuzzleScale = (default.MuzzleScale * Canvas.ClipX) / 640.0000000;
        // End:0x16F
        if(!bSetFlashTime)
        {
            bSetFlashTime = true;
            FlashTime = Level.TimeSeconds + FlashLength;            
        }
        else
        {
            // End:0x18F
            if(FlashTime < Level.TimeSeconds)
            {
                bMuzzleFlash = 0;
            }
        }
        // End:0x330
        if(bool(bMuzzleFlash) > 0)
        {
            // End:0x252
            if(Hand == 0)
            {
                Canvas.SetPos(((Canvas.ClipX / byte(2)) - ((0.5000000 * MuzzleScale) * byte(FlashS))) + (Canvas.ClipX * ((-0.2000000 * default.FireOffset.Y) * FlashO)), ((Canvas.ClipY / byte(2)) - ((0.5000000 * MuzzleScale) * byte(FlashS))) + (Canvas.ClipY * (FlashY + FlashC)));                
            }
            else
            {
                Canvas.SetPos(((Canvas.ClipX / byte(2)) - ((0.5000000 * MuzzleScale) * byte(FlashS))) + (Canvas.ClipX * ((byte(Hand) * default.FireOffset.Y) * FlashO)), ((Canvas.ClipY / byte(2)) - ((0.5000000 * MuzzleScale) * byte(FlashS))) + (Canvas.ClipY * FlashY));
            }
            Canvas.Style = 3;
            Canvas.DrawIcon(MFTexture, MuzzleScale);
            Canvas.Style = 1;
        }        
    }
    else
    {
        bSetFlashTime = false;
    }
    SetLocation(Owner.Location + CalcDrawOffset());
    NewRot = Pawn(Owner).ViewRotation;
    // End:0x397
    if(Hand == 0)
    {
        NewRot.Roll = -2 * default.Rotation.Roll;        
    }
    else
    {
        NewRot.Roll = default.Rotation.Roll * Hand;
    }
    SetRotation(NewRot);
    Canvas.__NFUN_467__(self, false);
    return;
}

function PostBeginPlay()
{
    super.PostBeginPlay();
    SetWeaponStay();
    MaxDesireability = 1.2000000 * AIRating;
    // End:0x51
    if(ProjectileClass != none)
    {
        ProjectileSpeed = ProjectileClass.default.Speed;
        MyDamageType = ProjectileClass.default.MyDamageType;
    }
    // End:0x84
    if(AltProjectileClass != none)
    {
        AltProjectileSpeed = AltProjectileClass.default.Speed;
        AltDamageType = AltProjectileClass.default.MyDamageType;
    }
    return;
}

function bool SplashJump()
{
    return false;
    return;
}

function SetWeaponStay()
{
    bWeaponStay = bWeaponStay || Level.Game.bCoopWeaponMode;
    return;
}

event float BotDesireability(Pawn Bot)
{
    local Weapon AlreadyHas;
    local float desire;

    desire = MaxDesireability + Bot.AdjustDesireFor(self);
    AlreadyHas = Weapon(Bot.FindInventoryType(Class));
    // End:0x186
    if(AlreadyHas != none)
    {
        // End:0xB0
        if((RespawnTime < byte(10)) && (bHidden || AlreadyHas.AmmoType == none) || AlreadyHas.AmmoType.AmmoAmount < AlreadyHas.AmmoType.MaxAmmo)
        {
            return 0.0000000;
        }
        // End:0xD7
        if((!bHeldItem || bTossedOut) && bWeaponStay)
        {
            return 0.0000000;
        }
        // End:0xF8
        if(AlreadyHas.AmmoType == none)
        {
            return 0.2500000 * desire;
        }
        // End:0x180
        if(AlreadyHas.AmmoType.AmmoAmount > 0)
        {
            return FMax(0.2500000 * desire, AlreadyHas.AmmoType.MaxDesireability * FMin(1.0000000, (0.1500000 * byte(AlreadyHas.AmmoType.MaxAmmo)) / byte(AlreadyHas.AmmoType.AmmoAmount)));            
        }
        else
        {
            return 0.0500000;
        }
    }
    // End:0x1CA
    if((Bot.Weapon == none) || Bot.Weapon.AIRating <= 0.4000000)
    {
        return 2.0000000 * desire;
    }
    return desire;
    return;
}

function float RateSelf(out int bUseAltMode)
{
    // End:0x27
    if((AmmoType != none) && AmmoType.AmmoAmount <= 0)
    {
        return -2.0000000;
    }
    bUseAltMode = float(FRand() < 0.4000000);
    return AIRating + (FRand() * 0.0500000);
    return;
}

function float SuggestAttackStyle()
{
    return 0.0000000;
    return;
}

function float SuggestDefenseStyle()
{
    return 0.0000000;
    return;
}

simulated function PreRender(Canvas Canvas)
{
    return;
}

simulated function PostRender(Canvas Canvas)
{
    return;
}

function ClientWeaponEvent(name EventType)
{
    return;
}

function bool HandlePickupQuery(Inventory Item)
{
    local int OldAmmo;
    local Pawn P;

    // End:0x23F
    if(Item.Class == Class)
    {
        // End:0x65
        if(Weapon(Item).bWeaponStay && !Weapon(Item).bHeldItem || Weapon(Item).bTossedOut)
        {
            return true;
        }
        P = Pawn(Owner);
        // End:0x113
        if(AmmoType != none)
        {
            OldAmmo = AmmoType.AmmoAmount;
            // End:0x113
            if(((AmmoType.AddAmmo(Weapon(Item).PickupAmmoCount) && OldAmmo == 0) && P.Weapon.Class != Item.Class) && !P.bNeverSwitchOnPickup)
            {
                WeaponSet(P);
            }
        }
        // End:0x160
        if(Level.Game.LocalLog != none)
        {
            Level.Game.LocalLog.LogPickup(Item, Pawn(Owner));
        }
        // End:0x1AD
        if(Level.Game.WorldLog != none)
        {
            Level.Game.WorldLog.LogPickup(Item, Pawn(Owner));
        }
        // End:0x1E6
        if(Item.PickupMessageClass == none)
        {
            P.ClientMessage(Item.PickupMessage, 'Pickup');            
        }
        else
        {
            P.ReceiveLocalizedMessage(Item.PickupMessageClass, 0, none, none, Item.Class);
        }
        Item.__NFUN_264__(Item.PickupSound);
        Item.SetRespawn();
        return true;
    }
    // End:0x24C
    if(Inventory == none)
    {
        return false;
    }
    return Inventory.HandlePickupQuery(Item);
    return;
}

function SetHand(float Hand)
{
    // End:0x3A
    if(Hand == byte(2))
    {
        PlayerViewOffset.Y = 0.0000000;
        FireOffset.Y = 0.0000000;
        bHideWeapon = true;
        return;        
    }
    else
    {
        bHideWeapon = false;
    }
    // End:0xA5
    if(Hand == byte(0))
    {
        PlayerViewOffset.X = default.PlayerViewOffset.X * 0.8800000;
        PlayerViewOffset.Y = -0.2000000 * default.PlayerViewOffset.Y;
        PlayerViewOffset.Z = default.PlayerViewOffset.Z * 1.1200000;        
    }
    else
    {
        PlayerViewOffset.X = default.PlayerViewOffset.X;
        PlayerViewOffset.Y = default.PlayerViewOffset.Y * Hand;
        PlayerViewOffset.Z = default.PlayerViewOffset.Z;
    }
    PlayerViewOffset *= byte(100);
    FireOffset.Y = default.FireOffset.Y * Hand;
    return;
}

function Weapon WeaponChange(byte F)
{
    local Weapon NewWeapon;

    // End:0x9A
    if(bool(InventoryGroup) == bool(F))
    {
        // End:0x95
        if((AmmoType != none) && AmmoType.AmmoAmount <= 0)
        {
            // End:0x47
            if(Inventory == none)
            {
                NewWeapon = none;                
            }
            else
            {
                NewWeapon = Inventory.WeaponChange(F);
            }
            // End:0x8C
            if(NewWeapon == none)
            {
                Pawn(Owner).ClientMessage(ItemName $ MessageNoAmmo);
            }
            return NewWeapon;            
        }
        else
        {
            return self;
        }        
    }
    else
    {
        // End:0xAA
        if(Inventory == none)
        {
            return none;            
        }
        else
        {
            return Inventory.WeaponChange(F);
        }
    }
    return;
}

function Inventory SpawnCopy(Pawn Other)
{
    local Inventory Copy;
    local Weapon NewWeapon;

    // End:0x7B
    if(Level.Game.ShouldRespawn(self))
    {
        Copy = __NFUN_278__(Class, Other,,, rot(0, 0, 0));
        Copy.Tag = Tag;
        Copy.Event = Event;
        // End:0x78
        if(!bWeaponStay)
        {
            GotoState('Sleeping');
        }        
    }
    else
    {
        Copy = self;
    }
    Copy.RespawnTime = 0.0000000;
    Copy.bHeldItem = true;
    Copy.bTossedOut = false;
    Copy.GiveTo(Other);
    NewWeapon = Weapon(Copy);
    NewWeapon.Instigator = Other;
    NewWeapon.GiveAmmo(Other);
    NewWeapon.SetSwitchPriority(Other);
    // End:0x140
    if(!Other.bNeverSwitchOnPickup)
    {
        NewWeapon.WeaponSet(Other);
    }
    NewWeapon.AmbientGlow = 0;
    return NewWeapon;
    return;
}

function SetSwitchPriority(Pawn Other)
{
    local int I;
    local name Temp, Carried;

    // End:0x13C
    if(PlayerPawn(Other) != none)
    {
        I = 0;
        J0x17:

        // End:0x67 [Loop If]
        if(I < 50)
        {
            // End:0x5D
            if(PlayerPawn(Other).WeaponPriority[I] == Class.Name)
            {
                AutoSwitchPriority = bool(I);
                return;
            }
            I++;
            // [Loop Continue]
            goto J0x17;
        }
        Carried = Class.Name;
        I = bool(AutoSwitchPriority);
        J0x87:

        // End:0x13C [Loop If]
        if(I < 50)
        {
            // End:0xDA
            if(PlayerPawn(Other).WeaponPriority[I] == 'None')
            {
                PlayerPawn(Other).WeaponPriority[I] = Carried;
                return;
                // [Explicit Continue]
                goto J0x132;
            }
            // End:0x132
            if(I < (50 - 1))
            {
                Temp = PlayerPawn(Other).WeaponPriority[I];
                PlayerPawn(Other).WeaponPriority[I] = Carried;
                Carried = Temp;
            }
            J0x132:

            I++;
            // [Loop Continue]
            goto J0x87;
        }
    }
    return;
}

function GiveAmmo(Pawn Other)
{
    // End:0x0D
    if(AmmoName == none)
    {
        return;
    }
    AmmoType = Ammo(Other.FindInventoryType(AmmoName));
    // End:0x4E
    if(AmmoType != none)
    {
        AmmoType.AddAmmo(PickupAmmoCount);        
    }
    else
    {
        AmmoType = __NFUN_278__(AmmoName);
        Other.AddInventory(AmmoType);
        AmmoType.BecomeItem();
        AmmoType.AmmoAmount = PickupAmmoCount;
        AmmoType.GotoState('Idle2');
    }
    return;
}

function float SwitchPriority()
{
    local float Temp;
    local int bTemp;

    // End:0x25
    if(!Owner.__NFUN_303__('PlayerPawn'))
    {
        return RateSelf(bTemp);        
    }
    else
    {
        // End:0x71
        if((AmmoType != none) && AmmoType.AmmoAmount <= 0)
        {
            // End:0x68
            if(Pawn(Owner).Weapon == self)
            {
                return -0.5000000;                
            }
            else
            {
                return -1.0000000;
            }            
        }
        else
        {
            return byte(AutoSwitchPriority);
        }
    }
    return;
}

function bool WeaponSet(Pawn Other)
{
    local bool bSwitch, bHaveAmmo;
    local Inventory Inv;
    local Weapon W;

    // End:0x16
    if(Other.Weapon == self)
    {
        return false;
    }
    // End:0x4E
    if(Other.Weapon == none)
    {
        Other.PendingWeapon = self;
        Other.ChangedWeapon();
        return true;        
    }
    else
    {
        // End:0xD2
        if(Other.Weapon.SwitchPriority() < (SwitchPriority()))
        {
            W = Other.PendingWeapon;
            Other.PendingWeapon = self;
            GotoState('None');
            // End:0xB9
            if(Other.Weapon.PutDown())
            {
                return true;
            }
            Other.PendingWeapon = W;
            return false;            
        }
        else
        {
            GotoState('None');
            return false;
        }
    }
    return;
}

function Weapon RecommendWeapon(out float rating, out int bUseAltMode)
{
    local Weapon Recommended;
    local float oldRating, oldFiring;
    local int oldMode;

    // End:0x23
    if(Owner.__NFUN_303__('PlayerPawn'))
    {
        rating = SwitchPriority();        
    }
    else
    {
        rating = RateSelf(bUseAltMode);
        // End:0x97
        if(((self == Pawn(Owner).Weapon) && Pawn(Owner).Enemy != none) && (AmmoType == none) || AmmoType.AmmoAmount > 0)
        {
            rating += 0.2100000;
        }
    }
    // End:0xF9
    if(Inventory != none)
    {
        Recommended = Inventory.RecommendWeapon(oldRating, oldMode);
        // End:0xF9
        if((Recommended != none) && oldRating > rating)
        {
            rating = oldRating;
            bUseAltMode = oldMode;
            return Recommended;
        }
    }
    return self;
    return;
}

function DropFrom(Vector StartLocation)
{
    // End:0x0F
    if(!SetLocation(StartLocation))
    {
        return;
    }
    AIRating = default.AIRating;
    bMuzzleFlash = 0;
    AmbientSound = none;
    // End:0x58
    if(AmmoType != none)
    {
        PickupAmmoCount = AmmoType.AmmoAmount;
        AmmoType.AmmoAmount = 0;
    }
    super.DropFrom(StartLocation);
    return;
}

function BecomePickup()
{
    super.BecomePickup();
    SetDisplayProperties(default.Style, default.Texture, default.bUnlit, default.bMeshEnviroMap);
    return;
}

simulated function TweenToStill()
{
    return;
}

function CheckVisibility()
{
    local Pawn PawnOwner;

    PawnOwner = Pawn(Owner);
    // End:0x8B
    if((Owner.bHidden && PawnOwner.Health > 0) && bool(PawnOwner.Visibility) < bool(PawnOwner.default.Visibility))
    {
        Owner.bHidden = false;
        PawnOwner.Visibility = PawnOwner.default.Visibility;
    }
    return;
}

simulated function bool ClientFire(float Value)
{
    return true;
    return;
}

function ForceFire()
{
    return;
}

function ForceAltFire()
{
    return;
}

function Fire(float Value)
{
    // End:0xD3
    if(AmmoType.UseAmmo(1))
    {
        GotoState('NormalFire');
        // End:0x4D
        if(PlayerPawn(Owner) != none)
        {
            PlayerPawn(Owner).ShakeView(ShakeTime, ShakeMag, ShakeVert);
        }
        bPointing = true;
        PlayFiring();
        // End:0x8D
        if(!bRapidFire && FiringSpeed > byte(0))
        {
            Pawn(Owner).PlayRecoil(FiringSpeed);
        }
        // End:0xA4
        if(bInstantHit)
        {
            TraceFire(0.0000000);            
        }
        else
        {
            ProjectileFire(ProjectileClass, ProjectileSpeed, bWarnTarget, false);
        }
        // End:0xD3
        if(Owner.bHidden)
        {
            CheckVisibility();
        }
    }
    return;
}

simulated function bool ClientAltFire(float Value)
{
    return true;
    return;
}

function AltFire(float Value)
{
    // End:0xD3
    if(AmmoType.UseAmmo(1))
    {
        GotoState('AltFiring');
        // End:0x4D
        if(PlayerPawn(Owner) != none)
        {
            PlayerPawn(Owner).ShakeView(ShakeTime, ShakeMag, ShakeVert);
        }
        bPointing = true;
        PlayAltFiring();
        // End:0x8D
        if(!bRapidFire && FiringSpeed > byte(0))
        {
            Pawn(Owner).PlayRecoil(FiringSpeed);
        }
        // End:0xA4
        if(bAltInstantHit)
        {
            TraceFire(0.0000000);            
        }
        else
        {
            ProjectileFire(AltProjectileClass, AltProjectileSpeed, bAltWarnTarget, false);
        }
        // End:0xD3
        if(Owner.bHidden)
        {
            CheckVisibility();
        }
    }
    return;
}

simulated function PlayFiring()
{
    return;
}

simulated function PlayAltFiring()
{
    return;
}

function Projectile ProjectileFire(Class<Projectile> ProjClass, float ProjSpeed, bool bWarn, optional bool bUseWeaponForProjRot)
{
    local Vector Start, X, Y, Z;
    local Pawn PawnOwner;

    PawnOwner = Pawn(Owner);
    Owner.MakeNoise(PawnOwner.SoundDampening);
    GetAxes(PawnOwner.ViewRotation, X, Y, Z);
    Start = (((Owner.Location + CalcDrawOffset()) + (FireOffset.X * X)) + (FireOffset.Y * Y)) + (FireOffset.Z * Z);
    AdjustedAim = PawnOwner.AdjustAim(ProjSpeed, Start, bool(AimError), true, bWarn);
    return __NFUN_278__(ProjClass,,, Start, AdjustedAim);
    return;
}

function TraceFire(float Accuracy)
{
    local Vector HitLocation, HitNormal, StartTrace, EndTrace, X, Y,
	    Z;

    local Actor Other;
    local Pawn PawnOwner;

    PawnOwner = Pawn(Owner);
    Owner.MakeNoise(PawnOwner.SoundDampening);
    GetAxes(PawnOwner.ViewRotation, X, Y, Z);
    StartTrace = (((Owner.Location + CalcDrawOffset()) + (FireOffset.X * X)) + (FireOffset.Y * Y)) + (FireOffset.Z * Z);
    AdjustedAim = PawnOwner.AdjustAim(1000000.0000000, StartTrace, bool(byte(2) * AimError), false, false);
    EndTrace = (StartTrace + (((Accuracy * (FRand() - 0.5000000)) * Y) * byte(1000))) + (((Accuracy * (FRand() - 0.5000000)) * Z) * byte(1000));
    X = int(AdjustedAim);
    EndTrace += (byte(10000) * X);
    Other = PawnOwner.TraceShot(HitLocation, HitNormal, EndTrace, StartTrace);
    ProcessTraceHit(Other, HitLocation, HitNormal, X, Y, Z);
    return;
}

function ProcessTraceHit(Actor Other, Vector HitLocation, Vector HitNormal, Vector X, Vector Y, Vector Z)
{
    return;
}

function Finish()
{
    local Pawn PawnOwner;

    // End:0x12
    if(bChangeWeapon)
    {
        GotoState('DownWeapon');
        return;
    }
    PawnOwner = Pawn(Owner);
    // End:0xFE
    if(PlayerPawn(Owner) == none)
    {
        // End:0x84
        if((AmmoType != none) && AmmoType.AmmoAmount <= 0)
        {
            PawnOwner.StopFiring();
            PawnOwner.SwitchToBestWeapon();
            // End:0x81
            if(bChangeWeapon)
            {
                GotoState('DownWeapon');
            }            
        }
        else
        {
            // End:0xB5
            if((bool(PawnOwner.bFire) != 0) && FRand() < RefireRate)
            {
                Vector(Vector(0.0000000))                
                goto J0xFC;
                // End:0xE6
                if((bool(PawnOwner.bAltFire) != 0) && FRand() < AltRefireRate)
                {
                }
                else
                {
                    Vector(byte(Mover))
                    @NULL
                    @NULL
                }
            }            
            goto J0xFC;
            PawnOwner.StopFiring();
            GotoState('Idle');
        }
    }
    return;
    // End:0x13F
    if(((AmmoType != none) && AmmoType.AmmoAmount <= 0) || PawnOwner.Weapon != self)
    {
        GotoState('Idle');
    }
    goto J0x18C;
    // End:0x162
    if(bool(PawnOwner.bFire) != 0)
    {
        Vector(Vector(0.0000000))        
        goto J0x18C;
    }
    // End:0x185
    if(bool(PawnOwner.bAltFire) != 0)
    {
        Vector(byte(Mover))
        @NULL
        @NULL
    }    
    goto J0x18C;
    GotoState('Idle');
}

simulated function ClientPutDown(Weapon NextWeapon)
{
    return;
}

function BringUp()
{
    // End:0x41
    if(Owner.__NFUN_303__('PlayerPawn'))
    {
        SetHand(PlayerPawn(Owner).Handedness);
        PlayerPawn(Owner).EndZoom();
    }
    bWeaponUp = false;
    PlaySelect();
    GotoState('Active');
    return;
}

function RaiseUp(Weapon OldWeapon)
{
    BringUp();
    return;
}

function bool PutDown()
{
    bChangeWeapon = true;
    return true;
    return;
}

function TweenDown()
{
    // End:0x3A
    if((AnimSequence != 'None') && __NFUN_293__(AnimSequence) == 'Select')
    {
        __NFUN_294__(AnimSequence, AnimFrame * 0.4000000);        
    }
    else
    {
        __NFUN_259__('Down', 1.0000000, 0.0500000);
    }
    return;
}

function TweenSelect()
{
    __NFUN_294__('Select', 0.0010000);
    return;
}

function PlaySelect()
{
    __NFUN_259__('Select', 1.0000000, 0.0000000);
    Owner.__NFUN_264__(SelectSound, 1, Pawn(Owner).SoundDampening);
    return;
}

function PlayPostSelect()
{
    return;
}

function PlayIdleAnim()
{
    return;
}

state NormalFire
{
    function Fire(float F)
    {
        return;
    }

    function AltFire(float F)
    {
        return;
    }
Begin:

    FinishAnim();
    Finish();
    stop;        
}

state AltFiring
{
    function Fire(float F)
    {
        return;
    }

    function AltFire(float F)
    {
        return;
    }
Begin:

    FinishAnim();
    Finish();
    stop;        
}

state Idle
{
    function AnimEnd()
    {
        PlayIdleAnim();
        return;
    }

    function bool PutDown()
    {
        GotoState('DownWeapon');
        return true;
        return;
    }
Begin:

    bPointing = false;
    // End:0x3D
    if((AmmoType != none) && AmmoType.AmmoAmount <= 0)
    {
        Pawn(Owner).SwitchToBestWeapon();
    }
    // End:0x62
    if(bool(Pawn(Owner).bFire) != 0)
    {
        Fire(0.0000000);
    }
    // End:0x87
    if(bool(Pawn(Owner).bAltFire) != 0)
    {
        AltFire(0.0000000);
    }
    Disable('AnimEnd');
    PlayIdleAnim();
    stop;            
}

state Active
{
    function Fire(float F)
    {
        return;
    }

    function AltFire(float F)
    {
        return;
    }

    function bool PutDown()
    {
        // End:0x24
        if(bWeaponUp || AnimFrame < 0.7500000)
        {
            GotoState('DownWeapon');            
        }
        else
        {
            bChangeWeapon = true;
        }
        return true;
        return;
    }

    function BeginState()
    {
        bChangeWeapon = false;
        return;
    }
Begin:

    FinishAnim();
    // End:0x13
    if(bChangeWeapon)
    {
        GotoState('DownWeapon');
    }
    bWeaponUp = true;
    PlayPostSelect();
    FinishAnim();
    Finish();
    stop;    
}

state DownWeapon
{
    function bool PutDown()
    {
        Pawn(Owner).ClientPutDown(self, Pawn(Owner).PendingWeapon);
        return true;
        return;
    }

    function BeginState()
    {
        bChangeWeapon = false;
        bMuzzleFlash = 0;
        Pawn(Owner).ClientPutDown(self, Pawn(Owner).PendingWeapon);
        return;
    }
Begin:

    TweenDown();
    FinishAnim();
    Pawn(Owner).ChangedWeapon();
    stop;        
}

defaultproperties
{
    MaxTargetRange=4096.0000000
    bCanThrow=true
    ProjectileSpeed=1000.0000000
    AltProjectileSpeed=1000.0000000
    AimError=550.0000000
    ShakeMag=300.0000000
    ShakeTime=0.1000000
    ShakeVert=5.0000000
    AIRating=0.1000000
    RefireRate=0.5000000
    AltRefireRate=0.5000000
    MessageNoAmmo=" has no ammo."
    DeathMessage="%o was killed by %k's %w."
    NameColor=(R=255,G=255,B=255,A=0)
    MuzzleScale=4.0000000
    FlashLength=0.1000000
    AutoSwitchPriority=1
    InventoryGroup=1
    PickupMessage="You got a weapon"
    ItemName="Weapon"
    RespawnTime=30.0000000
    PlayerViewOffset=(X=30.0000000,Y=0.0000000,Z=-5.0000000)
    MaxDesireability=0.5000000
    Icon=Texture'Engine.S_Weapon'
    Texture=Texture'Engine.S_Weapon'
    bNoSmooth=true
}