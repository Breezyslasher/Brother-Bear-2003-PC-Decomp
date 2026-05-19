class DestroyableObject extends HProp
    config;

struct sPathConnections
{
    var() name NavPointTag;
    var() float NewExtraCost;
};

var ParticleFX fxCut;
var Class<ParticleFX> fxCutClass;
var ParticleFX fxExplode;
var() Class<ParticleFX> fxExplodeClass0;
var() Class<ParticleFX> fxExplodeClass1;
var() Class<ParticleFX> fxExplodeClass2;
var() Class<ParticleFX> fxExplodeClass3;
var Vector vStartPoint;
var Vector vEndPoint;
var Vector vCutLength;
var BoundingBox bbArea;
var float fCutTime;
var() float fSingleCutTimer;
var() float fTimer;
var() Sound ImpactSound;
var() Sound CutSound;
var() sPathConnections PathConnections[8];

function PreBeginPlay()
{
    super.PreBeginPlay();
    SetCollision(true, true, true);
    bbArea = __NFUN_286__(true);
    ComputeNewStartAndEndPoints();
    return;
}

event Destroyed()
{
    HandlePathConnections();
    // End:0x20
    if(fxCut != none)
    {
        fxCut.Shutdown();
    }
    super(HPawn).Destroyed();
    return;
}

function ComputeNewStartAndEndPoints()
{
    local float fWidth, fHeight, fDepth;

    fWidth = bbArea.Max.X - bbArea.Min.X;
    fDepth = bbArea.Max.Y - bbArea.Min.Y;
    fHeight = bbArea.Max.Z - bbArea.Min.Z;
    switch(Rand(6))
    {
        // End:0xDD
        case 0:
            vStartPoint = bbArea.Min + Vec(0.0000000, FRand() * fDepth, FRand() * fHeight);
            vEndPoint = bbArea.Max - Vec(0.0000000, FRand() * fDepth, FRand() * fHeight);
            // End:0x2DD
            break;
        // End:0x142
        case 1:
            vStartPoint = bbArea.Min + Vec(FRand() * fWidth, 0.0000000, FRand() * fHeight);
            vEndPoint = bbArea.Max - Vec(FRand() * fWidth, 0.0000000, FRand() * fHeight);
            // End:0x2DD
            break;
        // End:0x1A8
        case 2:
            vStartPoint = bbArea.Min + Vec(FRand() * fWidth, FRand() * fDepth, 0.0000000);
            vEndPoint = bbArea.Max - Vec(FRand() * fWidth, FRand() * fDepth, 0.0000000);
            // End:0x2DD
            break;
        // End:0x20E
        case 3:
            vStartPoint = bbArea.Max - Vec(0.0000000, FRand() * fDepth, FRand() * fHeight);
            vEndPoint = bbArea.Min + Vec(0.0000000, FRand() * fDepth, FRand() * fHeight);
            // End:0x2DD
            break;
        // End:0x274
        case 4:
            vStartPoint = bbArea.Max - Vec(FRand() * fWidth, 0.0000000, FRand() * fHeight);
            vEndPoint = bbArea.Min + Vec(FRand() * fWidth, 0.0000000, FRand() * fHeight);
            // End:0x2DD
            break;
        // End:0x2DA
        case 5:
            vStartPoint = bbArea.Max - Vec(FRand() * fWidth, FRand() * fDepth, 0.0000000);
            vEndPoint = bbArea.Min + Vec(FRand() * fWidth, FRand() * fDepth, 0.0000000);
            // End:0x2DD
            break;
        // End:0xFFFF
        default:
            break;
    }
    vCutLength = vEndPoint - vStartPoint;
    return;
}

function UpdateFX(float fTimeDelta)
{
    local float fTravel;

    // End:0x87
    if(fxCut != none)
    {
        fCutTime += fTimeDelta;
        fTravel = fCutTime / fSingleCutTimer;
        // End:0x68
        if(fTravel >= 1.0000000)
        {
            fxCut.SetLocation(vEndPoint);
            ComputeNewStartAndEndPoints();
            fCutTime = 0.0000000;
            fSingleCutTimer *= 0.9000000;
            return;
        }
        fxCut.SetLocation(vStartPoint + (vCutLength * fTravel));
    }
    return;
}

function OnExplode()
{
    // End:0x5C
    if(fxExplodeClass0 != none)
    {
        fxExplode = __NFUN_278__(fxExplodeClass0, self,, Location);
        LogInternal(((" OnExplode fxExplodeClass0 " $ string(fxExplodeClass0)) $ " spawned ") $ string(fxExplode));
    }
    // End:0xB8
    if(fxExplodeClass1 != none)
    {
        fxExplode = __NFUN_278__(fxExplodeClass1, self,, Location);
        LogInternal(((" OnExplode fxExplodeClass1 " $ string(fxExplodeClass1)) $ " spawned ") $ string(fxExplode));
    }
    // End:0x114
    if(fxExplodeClass2 != none)
    {
        fxExplode = __NFUN_278__(fxExplodeClass2, self,, Location);
        LogInternal(((" OnExplode fxExplodeClass2 " $ string(fxExplodeClass2)) $ " spawned ") $ string(fxExplode));
    }
    // End:0x170
    if(fxExplodeClass3 != none)
    {
        fxExplode = __NFUN_278__(fxExplodeClass3, self,, Location);
        LogInternal(((" OnExplode fxExplodeClass3 " $ string(fxExplodeClass3)) $ " spawned ") $ string(fxExplode));
    }
    // End:0x185
    if(CutSound != none)
    {
        __NFUN_264__(CutSound, 0);
    }
    return;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
    GotoState('stateHit');
    return;
}

function HandlePathConnections()
{
    local int I;
    local NavigationPoint CurrentNode;

    I = 0;
    J0x07:

    // End:0xC6 [Loop If]
    if(I <= 7)
    {
        // End:0xB9
        if(PathConnections[I].NavPointTag != 'None')
        {
            // End:0xB5
            foreach AllActors(Class'Engine.NavigationPoint', CurrentNode, PathConnections[I].NavPointTag)
            {
                LogInternal((((string(self) $ " Setting Node: ") $ string(CurrentNode)) $ " ExtraCost to ") $ string(PathConnections[I].NewExtraCost));
                CurrentNode.ExtraCost = bool(PathConnections[I].NewExtraCost);
                // End:0xB5
                break;                
            }            
            // [Explicit Continue]
            goto J0xBC;
        }
        // [Explicit Break]
        goto J0xC6;
        J0xBC:

        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0xC6:

    return;
}

auto state stateIdle
{
    function bool HandleHit()
    {
        GotoState('stateHit');
        return true;
        return;
    }
    stop;
}

state stateHit
{
    function BeginState()
    {
        fxCut = __NFUN_278__(fxCutClass);
        fxCut.SetLocation(Location);
        fxCut.SetOwner(self);
        ComputeNewStartAndEndPoints();
        fxCut.SetLocation(vStartPoint);
        // End:0x68
        if(ImpactSound != none)
        {
            __NFUN_264__(ImpactSound, 3, 1.0000000, false, 2000.0000000, 1.0000000);
        }
        return;
    }

    function Tick(float fTimeDelta)
    {
        fTimer -= fTimeDelta;
        UpdateFX(fTimeDelta);
        // End:0x56
        if(fTimer < 0.0000000)
        {
            OnExplode();
            TriggerEvent(Event, none, none);
            // End:0x53
            if(fxCut != none)
            {
                fxCut.Shutdown();
            }
            Destroy();
        }
        return;
    }
    stop;
}

state stateHitNoFX
{
    function Tick(float fTimeDelta)
    {
        fTimer -= fTimeDelta;
        // End:0x2B
        if(fTimer < 0.0000000)
        {
            TriggerEvent(Event, none, none);
            Destroy();
        }
        return;
    }
    stop;
}

defaultproperties
{
    fSingleCutTimer=0.3000000
    fTimer=3.0000000
    bCollideWorld=true
}