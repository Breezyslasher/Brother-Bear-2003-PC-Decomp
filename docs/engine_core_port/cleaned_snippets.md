# Cleaned, ucc-ready Engine/Core snippets

Paste-ready UnrealScript for the Brother-Bear-only script additions to
Engine and Core classes (see `../PORTING_WORKLIST.md`). All decompiler
artifacts have been converted: `goto J0xNN` → `for`/`while`,
`LogInternal` → `Log`, `__NFUN_NNN__` → real native names, dead
trailing `return;` stripped, floats normalized.

Apply by opening the target file in M212's package source
(e.g. `System\Engine\Classes\ParticleFX.uc`) and adding the function
among the existing ones. **Do not** include any `native(NNN)` lines —
those come from M212's compiled DLL.

## `Core\Classes\Object.uc`

```unrealscript
static final function Vector Vec(float X, float Y, float Z)
{
    local Vector V;
    V.X = X;  V.Y = Y;  V.Z = Z;
    return V;
}

static final function float VSize2D(Vector A)
{
    A.Z = 0.0;
    return VSize(A);
}
```

## `Engine\Classes\ParticleFX.uc`

```unrealscript
function EnableEmission(bool B)
{
    local int I;
    if (bool(DrawType) == bool(8))
    {
        if (!bEmit && B) { Age = 0.0;  ElapsedTime = 0.0; }
        bEmit = B;
    }
    else
    {
        for (I = 0; I < 4; I++)
            if (GeneralInfo[I].MaxParticles > 0)
            {
                if (LocalInfo[I].Disabled && B) LocalInfo[I].Disabled = false;
                LocalInfo[I].Disabled = !B;
            }
    }
}

function SetupTrigger()
{
    local int I;
    AutoDestroy = false;
    for (I = 0; I < 4; I++)
        if (GeneralInfo[I].MaxParticles > 0)
        {
            LocalInfo[I].AutoDestroy = false;
            TriggerInfo[I].TriggerDisabled = false;
            TriggerInfo[I].ResetOnTrigger = true;
            TriggerInfo[I].SpawnOnTriggerRange.Min = byte(GeneralInfo[I].MaxParticles);
            TriggerInfo[I].SpawnOnTriggerRange.Max = byte(GeneralInfo[I].MaxParticles);
            TriggerInfo[I].SpawnOnTriggerPPS = SpawningInfo[I].InitialParticlesPerSecond;
        }
}
```

## `Engine\Classes\Actor.uc`

```unrealscript
function cm(string S)
{
    Level.PlayerHeroActor.ClientMessage(S);
}

function DoCutCueNotify()
{
    if (CutNotifyActor != none && sCutNotifyCue != "")
        CutNotifyActor.CutCue(sCutNotifyCue);
    sCutNotifyCue = "";
}

function string ParseDelimitedString(string Text, string Delimiter, int Count, optional bool bToEndOfLine)
{
    local string Result, S;
    local int Found, I;
    Result = "";  Found = 1;
    for (I = 0; I < Len(Text); I++)
    {
        S = Mid(Text, I, 1);
        if (InStr(Delimiter, S) != -1)
        {
            if (Found == Count)
            {
                if (bToEndOfLine) return Result $ Mid(Text, I);
                else return Result;
            }
            Found++;
            continue;
        }
        if (Found >= Count) Result = Result $ S;
    }
    return Result;
}

function TriggerEvent(name EventName, Actor Other, Pawn EventInstigator)
{
    local Actor A;
    if (EventName == 'None') return;
    foreach AllActors(Class'Engine.Actor', A, EventName)
        A.Trigger(Other, EventInstigator);
}

function Vector ComputeTrajectoryByTime(Vector vPosStart, Vector vPosEnd, float fTimeEnd, optional float AlternateZAccel)
{
    local Vector Velocity;
    local float ZAccel;
    if (AlternateZAccel != 0) ZAccel = AlternateZAccel;
    else ZAccel = Region.Zone.ZoneGravity.Z;
    fTimeEnd = FMax(0.0001, fTimeEnd);
    Velocity = (vPosEnd - vPosStart) / fTimeEnd;
    Velocity.Z = ((vPosEnd.Z - vPosStart.Z) - ((0.5 * ZAccel) * (fTimeEnd * fTimeEnd))) / fTimeEnd;
    return Velocity;
}

function AttachToOwner(optional name OwnerBone)
{
    SetPhysics(11);
    AnimBone = bool(Owner.BoneNumber(OwnerBone) + 1);
}

final function bool IsLowerDetail()
{
    return (!Level.bHighDetailMode || IsSoftwareRendering());
}

function Actor FancySpawn(Class<Actor> Type, optional Actor Owner, optional name SpawnTag, optional Vector SpawnLocation, optional Rotator SpawnRotation, optional bool bZOnly)
{
    local float R;
    local Actor A;
    local Vector V;
    V = SpawnLocation;
    if (V == vect(0.0,0.0,0.0)) V = Location;
    for (R = 0.0; R < 70; R += 2.5)
    {
        if (!bZOnly)
        {
            A = Spawn(Type,Owner,SpawnTag,V+Vec(R,0,0),SpawnRotation);   if (A != none) return A;
            A = Spawn(Type,Owner,SpawnTag,V+Vec(-R,0,0),SpawnRotation);  if (A != none) return A;
            A = Spawn(Type,Owner,SpawnTag,V+Vec(0,R,0),SpawnRotation);   if (A != none) return A;
            A = Spawn(Type,Owner,SpawnTag,V+Vec(0,-R,0),SpawnRotation);  if (A != none) return A;
            A = Spawn(Type,Owner,SpawnTag,V+Vec(0,0,-R),SpawnRotation);  if (A != none) return A;
        }
        A = Spawn(Type,Owner,SpawnTag,V+Vec(0,0,R),SpawnRotation);       if (A != none) return A;
        Log("*******FancySpawn r = " $ string(R));
    }
    return none;
}
```

## `Engine\Classes\Canvas.uc`

```unrealscript
final function SetPos(float X, float Y) { CurX = X;  CurY = Y; }

final function DrawIcon(Texture Tex, float Scale)
{
    if (Tex != none)
        DrawTile(Tex, byte(Tex.USize)*Scale, byte(Tex.VSize)*Scale, 0.0, 0.0, byte(Tex.USize), byte(Tex.VSize));
}

function float GetHudScaleFactor() { return byte(SizeX) / 640.0; }
```

## `Engine\Classes\PlayerPawn.uc` — canonical `ClientMessage`

```unrealscript
event ClientMessage(coerce string S, optional name Type, optional bool bBeep)
{
    if (Player == none) return;
    if (Type == 'None') Type = 'Event';
    if (Player.Console != none) Player.Console.Message(PlayerReplicationInfo, S, Type);
    if (bBeep && bMessageBeep) PlayBeepSound();
    if (myHUD != none) myHUD.Message(PlayerReplicationInfo, S, Type);
}
```

## `Engine\Classes\Pawn.uc`

```unrealscript
function StopMoving()
{
    Acceleration = vect(0.0,0.0,0.0);
    Velocity = vect(0.0,0.0,0.0);
    MoveTimer = -1.0;
}

function bool FindBestPathToward(Actor Desired, optional bool bDontSet)
{
    local Actor Path;
    local bool bSuccess;
    SetCollisionSize(18.0, 39.0);
    if (SpecialGoal != none) Desired = SpecialGoal;
    Path = FindPathToward(Desired);
    bSuccess = Path != none;
    SetCollisionSize(default.CollisionRadius, default.CollisionHeight);
    if (bSuccess && !bDontSet) { MoveTarget = Path;  Destination = Path.Location; }
    return bSuccess;
}
```

## `Engine\Classes\GameInfo.uc`

```unrealscript
function RestartGame() { Level.ServerTravel("?Restart", false); }
```

## Vars (add to the class headers)

```unrealscript
// Actor.uc
var byte AnimBone;
var(Display) byte Fatness;
var(Collision) bool bDontBlockCameraView;
var(Lighting) byte LightRadius;
var(Lighting) byte LightRadiusInner;

// ZoneInfo.uc
var() bool bDistanceFog;
var(ZoneLight) Color DistanceFogColor;
var(ZoneLight) float DistanceFogStart;
var(ZoneLight) float DistanceFogEnd;
var(ZoneLight) float DistanceFogBlendTime;

// Trigger.uc
var() name SpecificMatchingObjectName;
```

ZoneInfo defaults (optional, for BB's fog look):
```
DistanceFogColor=(R=255,G=181,B=181)
DistanceFogStart=40.0
DistanceFogEnd=800.0
DistanceFogBlendTime=4.0
```

## Flagged — needs hand-authoring

### `Actor.StringToAnimName`

The decompiler produced a corrupted body (`/*@Error*/; AnimName` with
missing native arg). Intended behavior from call-site analysis
(`Hero.uc` and `HChar.uc` loop `"fidget_" $ I` / `"idle_" $ I` and
break when result `== 'None'`): **return the name if that animation
exists, else `'None'`**.

```unrealscript
function name StringToAnimName(string AnimName)
{
    if (HasAnim(StringToName(AnimName)))
        return StringToName(AnimName);
    return 'None';
}
```

Verify before pasting: grep M212's `Object.uc`/`Actor.uc` for the
string→name native — it may be `StringToName`, `StrToName`, or
similar. If M212 names it differently, substitute. If M212 has no
such native, a small native or a name lookup table needs adding.

## Apply order

1. Paste blocks into M212's matching files.
2. Resolve `StringToAnimName` (verify the string→name native).
3. Delete the existing `Engine.u` / `Core.u` so ucc rebuilds them
   (you'll need M212's engine source folders set up — these are
   likely already present in any M212 dev install).
4. `ucc make`.
5. Relaunch.

Expect remaining compile errors where M212's class lacks a referenced
property (e.g. `ParticleFX.GeneralInfo`, `Pawn.SpecialGoal`,
`Actor.CutNotifyActor`, `Level.PlayerHeroActor`). Those are the next
(smaller) layer: porting the backing vars.
