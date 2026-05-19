class SalmonFlockController extends Keypoint;

var() float fMinSpawnDist;
var() float fMaxSpawnDist;
var() int iNumberOfSalmon;
var() float fMaxScatterDistance;
var() float fMinScatterDistance;
var() float iMaxScatterRotation;
var() float fMaxSpawnHeightMod;
var() float fMinSpawnHeightMod;
var() Rotator fFacing;
var() float fStartleDistance;
var bool bHaveScrambled;
var Salmon SalmonInFlock[20];
var int iMaxNumberOfSalmon;

event PreBeginPlay()
{
    local int I;
    local SalmonRed Salmon;
    local Vector SpawnLoc;
    local float X, Y;
    local int Counter;

    Counter = 0;
    super(Actor).PreBeginPlay();
    // End:0x27
    if(iNumberOfSalmon > iMaxNumberOfSalmon)
    {
        iNumberOfSalmon = iMaxNumberOfSalmon;
    }
    I = 0;
    J0x2E:

    // End:0x1BC [Loop If]
    if(I < iNumberOfSalmon)
    {
        X = byte(Rand(bool(fMaxSpawnDist - fMinSpawnDist)));
        Y = byte(Rand(bool(fMaxSpawnDist - fMinSpawnDist)));
        J0x69:

        // End:0xFE [Loop If]
        if(((X * X) + (Y * Y)) > (fMaxSpawnDist * fMaxSpawnDist))
        {
            X = byte(Rand(bool(fMaxSpawnDist - fMinSpawnDist)));
            Y = byte(Rand(bool(fMaxSpawnDist - fMinSpawnDist)));
            LogInternal((((string(self) $ "  Distance from Spawner: x=") $ string(X)) $ ", y=") $ string(Y));
            // [Loop Continue]
            goto J0x69;
        }
        SpawnLoc.X = Location.X + X;
        SpawnLoc.Y = Location.Y + Y;
        SpawnLoc.Z = (Location.Z + fMinSpawnHeightMod) + byte(Rand(bool(fMaxSpawnHeightMod - fMinSpawnHeightMod)));
        SalmonInFlock[I] = __NFUN_278__(Class'HGame.SalmonRed',,, SpawnLoc, fFacing);
        // End:0x1B2
        if(SalmonInFlock[I] == none)
        {
            Counter++;
            // End:0x1AF
            if(Counter < 100)
            {
                I--;
            }
            // [Explicit Continue]
        }
        I++;
        // [Loop Continue]
        goto J0x2E;
    }
    return;
}

event PostBeginPlay()
{
    super(Actor).PostBeginPlay();
    Enable('Tick');
    return;
}

function Tick(float DeltaTime)
{
    local Hero Hero;
    local float Distance;

    super(Actor).Tick(DeltaTime);
    // End:0x16
    if(bHaveScrambled)
    {
        return;
    }
    Hero = Hero(Level.PlayerHeroActor);
    Distance = VSize(Hero.Location - Location);
    // End:0x6F
    if(Distance < fStartleDistance)
    {
        ScatterSalmon(Hero.Location);
    }
    return;
}

function ScatterSalmon(Vector HeroLocation)
{
    local Vector tempVect;
    local int I;
    local float Distance, ScatterDist;
    local Rotator TempRot;

    bHaveScrambled = true;
    I = 0;
    J0x0F:

    // End:0x169 [Loop If]
    if(I < iNumberOfSalmon)
    {
        // End:0x15F
        if(SalmonInFlock[I] != none)
        {
            tempVect = SalmonInFlock[I].Location - HeroLocation;
            Distance = VSize(tempVect);
            ScatterDist = byte(Rand(bool(fMaxScatterDistance - fMinScatterDistance))) + fMinScatterDistance;
            tempVect.X *= (ScatterDist / Distance);
            tempVect.Y *= (ScatterDist / Distance);
            tempVect.Z = 0.0000000;
            SalmonInFlock[I].SetRotation(Rotator(tempVect));
            TempRot.Yaw = bool(iMaxScatterRotation / byte(2)) - Rand(bool(iMaxScatterRotation));
            tempVect = tempVect >> TempRot;
            SalmonInFlock[I].Destination = SalmonInFlock[I].Location + tempVect;
            SalmonInFlock[I].SetPhysics(4);
            SalmonInFlock[I].GotoState('SCATTER');
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    return;
}

defaultproperties
{
    fMinSpawnDist=1.0000000
    fMaxSpawnDist=100.0000000
    iNumberOfSalmon=10
    fMaxScatterDistance=500.0000000
    fMinScatterDistance=300.0000000
    iMaxScatterRotation=10000.0000000
    fStartleDistance=400.0000000
    iMaxNumberOfSalmon=20
    bStatic=false
}