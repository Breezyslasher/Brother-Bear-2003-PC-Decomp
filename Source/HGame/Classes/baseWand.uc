class baseWand extends HWeapon;

const MAX_NUM_CASTED_SPELLS = 8;

var bool bAutoSelectSpell;
var Class<baseSpell> CurrentSpell;
var float fAutoHitDistance;
var baseSpell CastedSpellList[8];
var baseSpell LastCastedSpell;
var int NumCastedSpells;
var ParticleFX fxChargeParticles;
var Class<ParticleFX> fxChargeParticleFXClass;
var LumosLight TheLumosLight;
var bool bInstantFire;
var bool bSpellCharges;
var float fSpellCharge;
var float fSpellChargeTime;
var float fSpellChargeTimeSpan;
var float fSpellChargeStartScale;
var float fSpellChargeEndScale;
var bool bUsingSword;
var float fSwordFXTime;
var float fSwordFXTimeSpan;
var float fSwordLength;
var float fSwordFXStartScale;
var float fSwordFXEndScale;
var ParticleFX fxSwordParticles;
var bool bGlowingWand;
var bool bUseDebugMode;
var Hero playerHero;
var Class<baseSpell> FlipendoSpellClass;
var Class<baseSpell> LumosSpellClass;
var Class<baseSpell> AlohomoraSpellClass;
var Class<baseSpell> SkurgeSpellClass;
var Class<baseSpell> RictusempraSpellClass;
var Class<baseSpell> DiffindoSpellClass;
var Class<baseSpell> SpongifySpellClass;
var Class<baseSpell> AviforesSpellClass;
var Class<baseSpell> LapiforsSpellClass;
var Class<baseSpell> SwordSpellClass;

function SetDebugMode(bool bOn)
{
    bUseDebugMode = bOn;
    return;
}

simulated function PostBeginPlay()
{
    super(Weapon).PostBeginPlay();
    playerHero = Hero(Level.PlayerHeroActor);
    TheLumosLight = __NFUN_278__(Class'HGame.LumosLight', self,, Location);
    // End:0x7D
    if(TheLumosLight == none)
    {
        playerHero.ClientMessage("ERROR!!! LumosLight could not be spawned!!!!!");
    }
    return;
}

function PreBeginPlay()
{
    fxSwordParticles = __NFUN_278__(Class'HPParticle.SwordBlade2FX');
    fxSwordParticles.EnableEmission(false);
    return;
}

event Destroyed()
{
    // End:0x17
    if(fxChargeParticles != none)
    {
        fxChargeParticles.Destroy();
    }
    // End:0x2E
    if(fxSwordParticles != none)
    {
        fxSwordParticles.Destroy();
    }
    // End:0x45
    if(TheLumosLight != none)
    {
        TheLumosLight.Destroy();
    }
    super(Weapon).Destroyed();
    return;
}

function float ChargingLevel()
{
    // End:0x34
    if(bUsingSword)
    {
        // End:0x2B
        if(fxSwordParticles.bEmit)
        {
            return fSwordFXTime / fSwordFXTimeSpan;            
        }
        else
        {
            return 0.0000000;
        }        
    }
    else
    {
        return fSpellCharge;
    }
    return;
}

function StartGlowingWand(Class<baseSpell> GlowSpellClass)
{
    // End:0x17
    if(fxChargeParticles != none)
    {
        fxChargeParticles.Destroy();
    }
    fxChargeParticles = __NFUN_278__(GetChargeParticleClass(GlowSpellClass));
    fxChargeParticles.bEmit = true;
    bGlowingWand = true;
    return;
}

function StopGlowingWand()
{
    bGlowingWand = false;
    // End:0x1F
    if(fxChargeParticles != none)
    {
        fxChargeParticles.Destroy();
    }
    return;
}

function StartChargingSpell(bool bChargeSpell, optional bool in_bHeroUsingSword, optional Class<baseSpell> ChargeSpellClass)
{
    bSpellCharges = bChargeSpell;
    // End:0x29
    if(in_bHeroUsingSword)
    {
        fxSwordParticles.EnableEmission(true);        
    }
    else
    {
        // End:0x40
        if(fxChargeParticles != none)
        {
            fxChargeParticles.Destroy();
        }
        // End:0x62
        if(ChargeSpellClass != none)
        {
            fxChargeParticles = __NFUN_278__(GetChargeParticleClass(ChargeSpellClass));            
        }
        else
        {
            fxChargeParticles = __NFUN_278__(default.fxChargeParticleFXClass);
            fxChargeParticles.SizeWidth.Base = 8.0000000;
            fxChargeParticles.SizeLength.Base = 8.0000000;
        }
        fxChargeParticles.EnableEmission(true);
    }
    fSpellChargeTime = 0.0000000;
    fSpellCharge = 0.0000000;
    fSwordFXTime = 0.0000000;
    return;
}

function StopChargingSpell()
{
    bSpellCharges = false;
    fSpellChargeTime = 0.0000000;
    fSpellCharge = 0.0000000;
    // End:0x3A
    if(bGlowingWand)
    {
        ScaleParticles(fxChargeParticles, 1.0000000);        
    }
    else
    {
        // End:0x54
        if(fxChargeParticles != none)
        {
            fxChargeParticles.Shutdown();
        }
    }
    fxSwordParticles.EnableEmission(false);
    return;
}

function Class<ParticleFX> GetChargeParticleClass(Class<baseSpell> spellClass)
{
    return spellClass.default.fxFlyParticleEffectClass;
    return;
}

static function Class<baseSpell> GetClassFromSpellName(string SpellName)
{
    switch(SpellName)
    {
        // End:0x1A
        case "Flipendo":
            return default.FlipendoSpellClass;
        // End:0x2A
        case "Lumos":
            return default.LumosSpellClass;
        // End:0x3E
        case "Alohomora":
            return default.AlohomoraSpellClass;
        // End:0x4F
        case "Skurge":
            return default.SkurgeSpellClass;
        // End:0x65
        case "Rictusempra":
            return default.RictusempraSpellClass;
        // End:0x78
        case "Diffindo":
            return default.DiffindoSpellClass;
        // End:0x8B
        case "Spongify":
            return default.SpongifySpellClass;
        // End:0x9E
        case "Avifores":
            return default.AviforesSpellClass;
        // End:0xB1
        case "Lapifors":
            return default.LapiforsSpellClass;
        // End:0xFFFF
        default:
            return none;
            break;
    }
    return;
}

static function Class<baseSpell> GetClassFromSpellType(Actor.ESpellType ESpellType)
{
    switch(ESpellType)
    {
        // End:0x12
        case 13:
            return default.FlipendoSpellClass;
        // End:0x1D
        case 4:
            return default.LumosSpellClass;
        // End:0x28
        case 1:
            return default.AlohomoraSpellClass;
        // End:0x33
        case 21:
            return default.SkurgeSpellClass;
        // End:0x3E
        case 23:
            return default.RictusempraSpellClass;
        // End:0x49
        case 20:
            return default.DiffindoSpellClass;
        // End:0x54
        case 22:
            return default.SpongifySpellClass;
        // End:0x5F
        case 15:
            return default.AviforesSpellClass;
        // End:0x6A
        case 16:
            return default.LapiforsSpellClass;
        // End:0xFFFF
        default:
            return none;
            break;
    }
    return;
}

function SetCurrentSpell(Class<baseSpell> spellClass, optional bool bForceSelection)
{
    // End:0x9E
    if(Owner.__NFUN_303__('Hero'))
    {
        // End:0x52
        if(Hero(Owner).IsInSpellBook(spellClass.default.SpellType) || bForceSelection)
        {
            CurrentSpell = spellClass;            
        }
        else
        {
            // End:0x9B
            if(bUseDebugMode)
            {
                playerHero.ClientMessage("HERO CAN NOT USE THIS SPELL YET!!!! -> " $ string(spellClass));
            }
        }        
    }
    else
    {
        CurrentSpell = spellClass;
    }
    return;
}

function ChooseSpell(Actor.ESpellType ESpellType, optional bool bForceSelection)
{
    SetCurrentSpell(GetClassFromSpellType(ESpellType), bForceSelection);
    return;
}

function float GetChargeParticleFXScale(float fCharge)
{
    // End:0x1F
    if(fCharge > 1.0000000)
    {
        return fSpellChargeEndScale + fCharge;        
    }
    else
    {
        return fSpellChargeStartScale + ((fSpellChargeEndScale - fSpellChargeStartScale) * fCharge);
    }
    return;
}

function SetInstantFire(bool in_bInstantFire)
{
    bInstantFire = in_bInstantFire;
    return;
}

function ToggleUseSword()
{
    bUsingSword = !bUsingSword;
    fxChargeParticles.EnableEmission(false);
    fxSwordParticles.EnableEmission(false);
    Mesh = default.Mesh;
    ThirdPersonMesh = Mesh;
    return;
}

function Vector GetWandEndPoint()
{
    return Pawn(Owner).WeaponLoc - (Vec(0.0000000, 0.0000000, 20.0000000) >> Pawn(Owner).WeaponRot);
    return;
}

function ScaleParticles(ParticleFX FX, float Scale)
{
    FX.ParticlesPerSec.Base = FX.default.ParticlesPerSec.Base * Scale;
    FX.SourceHeight.Base = FX.default.SourceHeight.Base * Scale;
    FX.SourceWidth.Base = FX.default.SourceWidth.Base * Scale;
    FX.SourceDepth.Base = FX.default.SourceDepth.Base * Scale;
    FX.SizeWidth.Base = FX.default.SizeWidth.Base * Scale;
    FX.SizeLength.Base = FX.default.SizeLength.Base * Scale;
    FX.AngularSpreadWidth.Base = FX.default.AngularSpreadWidth.Base * Scale;
    FX.AngularSpreadHeight.Base = FX.default.AngularSpreadHeight.Base * Scale;
    FX.SpinRate.Base = FX.default.SpinRate.Base * Scale;
    return;
}

event Tick(float fTimeDelta)
{
    local Vector WandEndPoint;
    local float Scale;

    super(Actor).Tick(fTimeDelta);
    // End:0x1C4
    if((Pawn(Owner) != none) && Pawn(Owner).Weapon == self)
    {
        // End:0x107
        if(bUsingSword)
        {
            // End:0x5D
            if(fxSwordParticles.bEmit)
            {
                fSwordFXTime += fTimeDelta;
            }
            fSwordFXTime = FMin(fSwordFXTime, fSwordFXTimeSpan);
            Scale = fSwordFXTime / fSwordFXTimeSpan;
            WandEndPoint = Pawn(Owner).WeaponLoc - (Vec(0.0000000, 0.0000000, fSwordLength * Scale) >> Pawn(Owner).WeaponRot);
            fxSwordParticles.SetLocation(WandEndPoint);
            ScaleParticles(fxSwordParticles, fSwordFXStartScale + ((fSwordFXEndScale - fSwordFXStartScale) * Scale));            
        }
        else
        {
            // End:0x1C4
            if(((fxChargeParticles != none) && fxChargeParticles.bEmit) || TheLumosLight.bLumosOn)
            {
                // End:0x19C
                if(bSpellCharges && fSpellCharge < 1.0000000)
                {
                    fSpellChargeTime = FMin(fSpellChargeTime + fTimeDelta, fSpellChargeTimeSpan);
                    fSpellCharge = FMin(1.0000000, fSpellChargeTime / fSpellChargeTimeSpan);
                    ScaleParticles(fxChargeParticles, GetChargeParticleFXScale(fSpellCharge));
                }
                WandEndPoint = GetWandEndPoint();
                // End:0x1C4
                if(fxChargeParticles != none)
                {
                    fxChargeParticles.SetLocation(WandEndPoint);
                }
            }
        }
    }
    // End:0x1EA
    if(TheLumosLight.bLumosOn)
    {
        TheLumosLight.UpdateLocation(WandEndPoint);
    }
    return;
}

function ShowCastedSpellList(optional int iNumSpells)
{
    local int I;

    // End:0x21
    if((iNumSpells == 0) || iNumSpells > 8)
    {
        iNumSpells = 8;
    }
    playerHero.ClientMessage("***Number of Casted Spells: " $ string(NumCastedSpells));
    I = 0;
    J0x5D:

    // End:0xAC [Loop If]
    if(I < iNumSpells)
    {
        playerHero.ClientMessage(((" spell[" $ string(I)) $ "] = ") $ string(CastedSpellList[I]));
        ++I;
        // [Loop Continue]
        goto J0x5D;
    }
    return;
}

function AddToCastedSpellList(baseSpell spell)
{
    // End:0x0D
    if(spell == none)
    {
        return;
    }
    CastedSpellList[NumCastedSpells] = spell;
    LastCastedSpell = spell;
    NumCastedSpells++;
    // End:0x9E
    if(NumCastedSpells > (8 - 1))
    {
        NumCastedSpells = 8 - 1;
        playerHero.ClientMessage(("!!!MAX NUMBER OF CASTED SPELLS REACHED for " $ string(self.Owner)) $ " !!!!!!");
    }
    return;
}

function SubtractFromCastedSpellList(baseSpell spell)
{
    local int I, Index;
    local bool bFound;

    I = 0;
    J0x07:

    // End:0x5F [Loop If]
    if(I < NumCastedSpells)
    {
        // End:0x55
        if(CastedSpellList[I] == spell)
        {
            bFound = true;
            Index = I;
            CastedSpellList[I] = none;
            NumCastedSpells--;
            // [Explicit Break]
            goto J0x5F;
        }
        ++I;
        // [Loop Continue]
        goto J0x07;
    }
    J0x5F:

    // End:0xA9
    if(bFound)
    {
        I = Index;
        J0x73:

        // End:0xA6 [Loop If]
        if(I < (8 - 1))
        {
            CastedSpellList[I] = CastedSpellList[I + 1];
            ++I;
            // [Loop Continue]
            goto J0x73;
        }        
    }
    else
    {
        playerHero.ClientMessage(("baseWand: Could not find spell: " $ string(spell)) $ " to subtract from list!!!");
    }
    return;
}

function FlashChargeParticles(Class<ParticleFX> classFX)
{
    // End:0x25
    if(fxChargeParticles != none)
    {
        fxChargeParticles.Destroy();
        fxChargeParticles = __NFUN_278__(classFX);
    }
    return;
}

function CastSpell(optional Actor aTarget, optional Vector aTargetOffset, optional Class<baseSpell> spellClass)
{
    local bool bUseWeaponForProjRot;

    // End:0x1A
    if(aTarget == self)
    {
        bUseWeaponForProjRot = true;
        aTarget = none;
    }
    // End:0x33
    if(spellClass != none)
    {
        CurrentSpell = spellClass;        
    }
    else
    {
        // End:0x5D
        if(bAutoSelectSpell && aTarget != none)
        {
            ChooseSpell(aTarget.eVulnerableToSpell);
        }
    }
    // End:0x9D
    if(bUseDebugMode)
    {
        playerHero.ClientMessage((("Casting spell " $ string(CurrentSpell)) $ " at ") $ string(aTarget));
    }
    // End:0xAA
    if(CurrentSpell == none)
    {
        return;
    }
    // End:0x170
    if(!bUsingSword || bUsingSword && SwordChargedUpEnough())
    {
        AddToCastedSpellList(baseSpell(ProjectileFire2(CurrentSpell, AltProjectileSpeed, false, bUseWeaponForProjRot, aTarget)));
        LastCastedSpell.bUseDebugMode = bUseDebugMode;
        LastCastedSpell.InitSpell(Owner, aTarget, aTargetOffset, fSpellCharge, self);
        // End:0x15C
        if(spellSwordFire(LastCastedSpell) != none)
        {
            spellSwordFire(LastCastedSpell).DamagePercent(fSwordFXTime / fSwordFXTimeSpan);
        }
        LastCastedSpell.PlayIncantationSound(Owner);
    }
    StopChargingSpell();
    // End:0x241
    if(aTarget.__NFUN_303__('HPawn') && VSize(Location - aTarget.Location) < fAutoHitDistance)
    {
        LastCastedSpell.ProcessTouch(aTarget, aTarget.Location);
        playerHero.cm((((("Spell AutoHit Target " $ string(aTarget)) $ " because TargetDist ") $ string(VSize(Location - aTarget.Location))) $ " < ") $ string(fAutoHitDistance));        
    }
    else
    {
        // End:0x2AD
        if(aTarget.__NFUN_303__('Hero'))
        {
            // End:0x282
            if(bool(playerHero.Difficulty) == 1)
            {
                LastCastedSpell.Speed *= 1.8000000;                
            }
            else
            {
                // End:0x2AD
                if(bool(playerHero.Difficulty) == 2)
                {
                    LastCastedSpell.Speed *= 2.5000000;
                }
            }
        }
    }
    return;
}

function bool SwordChargedUpEnough()
{
    return fSwordFXTime >= (fSwordFXTimeSpan / byte(2));
    return;
}

function AltFire(float Value)
{
    // End:0x4A
    if(playerHero != none)
    {
        playerHero.ClientInstantFlash(-0.4000000, vect(0.0000000, 0.0000000, 800.0000000));
        playerHero.ShakeView(ShakeTime, ShakeMag, ShakeVert);
    }
    ProjectileFire2(AltProjectileClass, AltProjectileSpeed, bAltWarnTarget, false, none);
    __NFUN_259__('All', 0.8000000, 0.0500000);
    // End:0x8C
    if(Owner.bHidden)
    {
        CheckVisibility();
    }
    return;
}

function Projectile ProjectileFire2(Class<Projectile> ProjClass, float ProjSpeed, bool bWarn, optional bool bUseWeaponForProjRot, optional Actor aTarget)
{
    local Vector vStart, vEnd;
    local float fDistance;
    local Rotator R;
    local Projectile proj;

    Owner.MakeNoise(Pawn(Owner).SoundDampening);
    // End:0x133
    if(bUsingSword)
    {
        vStart = Pawn(Owner).WeaponLoc - (Vec(0.0000000, 0.0000000, (fSwordLength * fSwordFXTime) / fSwordFXTimeSpan) >> Pawn(Owner).WeaponRot);
        vEnd = Hero(Owner).SpellCursor.Location;
        // End:0xC3
        if(bUseWeaponForProjRot)
        {
            R = Pawn(Owner).WeaponRot;            
        }
        else
        {
            // End:0xFF
            if(vEnd == vect(0.0000000, 0.0000000, 0.0000000))
            {
                R = Hero(Owner).Cam.Rotation;                
            }
            else
            {
                R = Rotator(vEnd - vStart);
            }
        }
        proj = __NFUN_278__(ProjClass, Owner,, vStart, R);        
    }
    else
    {
        vStart = Pawn(Owner).WeaponLoc + (Vec(0.0000000, 0.0000000, 20.0000000) >> Pawn(Owner).WeaponRot);
        // End:0x19E
        if(bUseWeaponForProjRot)
        {
            R = Pawn(Owner).WeaponRot;            
        }
        else
        {
            // End:0x1D7
            if(Owner.__NFUN_303__('Hero'))
            {
                R = Hero(Owner).Cam.Rotation;                
            }
            else
            {
                R = Pawn(Owner).Rotation;
            }
        }
        proj = __NFUN_278__(ProjClass, Owner,, vStart, R);
        // End:0x23C
        if(aTarget.__NFUN_303__('BossRailMove'))
        {
            baseSpell(proj).SeekSpeed *= 0.2500000;
        }
        // End:0x2F1
        if(proj == none)
        {
            // End:0x2A1
            if(Pawn(Owner).__NFUN_303__('PlayerPawn'))
            {
                vStart = PlayerPawn(Owner).Location + Vec(0.0000000, 0.0000000, PlayerPawn(Owner).EyeHeight);                
            }
            else
            {
                // End:0x2D3
                if(Pawn(Owner).__NFUN_303__('Pawn'))
                {
                    vStart = Pawn(Owner).Location;
                }
            }
            proj = __NFUN_278__(ProjClass, Owner,, vStart, R);
        }
    }
    return proj;
    return;
}

function bool IsLumosOn()
{
    return playerHero.bLumosOn;
    return;
}

function LumosTurnOn()
{
    TheLumosLight.TurnOn();
    return;
}

function BecomeItem()
{
    super(Inventory).BecomeItem();
    bHidden = false;
    return;
}

function Texture GetSpellIcon()
{
    // End:0x1D
    if(CurrentSpell != none)
    {
        return CurrentSpell.default.SpellIcon;        
    }
    else
    {
        return none;
    }
    return;
}

function Inventory SpawnCopy(Pawn Other)
{
    local Inventory Copy, I;

    Copy = super(Weapon).SpawnCopy(Other);
    return Copy;
    return;
}

function float RateSelf(out int bUseAltMode)
{
    return 99.0000000;
    return;
}

function BecomePickup()
{
    super(Weapon).BecomePickup();
    return;
}

function Finish()
{
    // End:0x2E
    if((bool(Pawn(Owner).bFire) != 0) && FRand() < 0.6000000)
    {
        Timer();
    }
    super(Weapon).Finish();
    return;
}

function PlayFiring()
{
    __NFUN_259__('All', 0.5000000, 0.0500000);
    return;
}

function PlayIdleAnim()
{
    return;
}

defaultproperties
{
    bAutoSelectSpell=true
    fAutoHitDistance=128.0000000
    fxChargeParticleFXClass=Class'HPParticle.Skurge_fly'
    fSpellChargeTimeSpan=1.0000000
    fSpellChargeStartScale=1.0000000
    fSpellChargeEndScale=3.0000000
    fSwordFXTimeSpan=2.0000000
    fSwordLength=55.0000000
    fSwordFXStartScale=0.1000000
    fSwordFXEndScale=6.0000000
    SwordSpellClass=Class'HGame.spellSwordFire'
    PickupAmmoCount=200
    bSplashDamage=true
    FireOffset=(X=0.0000000,Y=-6.0000000,Z=-7.0000000)
    AltProjectileClass=Class'HGame.baseSpell'
    AimError=0.0000000
    AltRefireRate=0.7000000
    DeathMessage="%k inflicted mortal damage upon %o with the %w."
    AutoSwitchPriority=4
    InventoryGroup=4
    PickupMessage="You got the ASMD"
    ItemName="Wand"
    PlayerViewOffset=(X=3.5000000,Y=-1.8000000,Z=-2.0000000)
    bNoSmooth=false
    CollisionRadius=28.0000000
    CollisionHeight=8.0000000
    Mass=50.0000000
}