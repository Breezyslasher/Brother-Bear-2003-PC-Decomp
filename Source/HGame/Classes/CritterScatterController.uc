class CritterScatterController extends Keypoint;

var() float fMinSpawnDist;
var() float fMaxSpawnDist;
var() int iNumberOfCritters;
var() float fMaxScatterDistance;
var() float fMinScatterDistance;
var() float iMaxScatterRotation;
var() float iMaxZScatterAngle;
var() float iMinZScatterAngle;
var() float fMaxSpawnHeightMod;
var() float fMinSpawnHeightMod;
var() Rotator fFacing;
var() float fStartleDistance;
var() Class<AmbientCreatures> ClassToSpawn;
var() float fIdleWanderRadius;
var bool bHaveScrambled;
var AmbientCreatures CrittersInFlock[20];
var int iMaxNumberOfCritters;

event PreBeginPlay()
{
    local int I;
    local AmbientCreatures Critter;
    local Vector SpawnLoc;
    local float X, Y;
    local int Counter;

    super(Actor).PreBeginPlay();
    // End:0x20
    if(iNumberOfCritters > iMaxNumberOfCritters)
    {
        iNumberOfCritters = iMaxNumberOfCritters;
    }
    Counter = 0;
    I = 0;
    J0x2E:

    // End:0x30D [Loop If]
    if(I < iNumberOfCritters)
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
        CrittersInFlock[I] = __NFUN_278__(ClassToSpawn,,, SpawnLoc, fFacing);
        // End:0x269
        if(CrittersInFlock[I] == none)
        {
            LogInternal(string(self) $ ": Couldn't make a Critter spawn.");
            LogInternal((((("SpawnLoc.x=" $ string(SpawnLoc.X)) $ " SpawnLoc.y=") $ string(SpawnLoc.Y)) $ " SpawnLoc.z=") $ string(SpawnLoc.Z));
            cm("Error:  Couldn't make a Critter spawn.");
            I--;
            Counter++;
            // End:0x266
            if(Counter > 100)
            {
                I = iNumberOfCritters;
            }            
        }
        else
        {
            LogInternal(string(self) $ "Critter Spawned.");
            LogInternal((((("SpawnLoc.x=" $ string(SpawnLoc.X)) $ " SpawnLoc.y=") $ string(SpawnLoc.Y)) $ " SpawnLoc.z=") $ string(SpawnLoc.Z));
        }
        CrittersInFlock[I].GotoState('IdleWanderNearLoc');
        CrittersInFlock[I].ScatterController = self;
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
        ScatterCritters(Hero.Location);
    }
    return;
}

function ScatterCritters(Vector HeroLocation)
{
    local Vector tempVect;
    local int I;
    local float Distance, ScatterDist;
    local Rotator TempRot;

    bHaveScrambled = true;
    I = 0;
    J0x0F:

    // End:0x1BC [Loop If]
    if(I < iNumberOfCritters)
    {
        // End:0x1B2
        if(CrittersInFlock[I] != none)
        {
            tempVect = CrittersInFlock[I].Location - HeroLocation;
            Distance = VSize(tempVect);
            ScatterDist = byte(Rand(bool(fMaxScatterDistance - fMinScatterDistance))) + fMinScatterDistance;
            tempVect.X *= (ScatterDist / Distance);
            tempVect.Y *= (ScatterDist / Distance);
            tempVect.Z = 0.0000000;
            CrittersInFlock[I].SetRotation(Rotator(tempVect));
            TempRot.Yaw = bool(iMaxScatterRotation / byte(2)) - Rand(bool(iMaxScatterRotation));
            TempRot.Pitch = bool(-byte(Rand(bool(iMaxZScatterAngle - iMinZScatterAngle))) + iMinZScatterAngle);
            tempVect = tempVect >> TempRot;
            LogInternal((((("TempVect = " $ string(tempVect.X)) $ ", ") $ string(tempVect.Y)) $ ", ") $ string(tempVect.Z));
            CrittersInFlock[I].Destination = CrittersInFlock[I].Location + tempVect;
            CrittersInFlock[I].GotoState('SCATTER');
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
    iNumberOfCritters=10
    fMaxScatterDistance=500.0000000
    fMinScatterDistance=300.0000000
    iMaxScatterRotation=10000.0000000
    fStartleDistance=400.0000000
    fIdleWanderRadius=100.0000000
    iMaxNumberOfCritters=20
    bStatic=false
}