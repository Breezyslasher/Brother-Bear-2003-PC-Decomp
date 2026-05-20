# Runbook — Brother Bear on M212's HP2 Engine

Captured live during a session that took the project from "engine cannot
load BB packages" to "playable Brother Bear" on a modern Windows PC.

## TL;DR

Brother Bear (2003 PC) **runs** on **Metallicafan212's HP2 v3.3 engine**
(KnowWonder UE1 family, package version 80) with the original 2003
game `.u` files dropped into M212's `System\`. Menu renders, levels
load via Level Select, audio/music/cutscenes work, save game works.
Two known crash paths and one cosmetic gap remain.

## Confirmed runtime configuration

| Component | Source | Notes |
|---|---|---|
| `Core.dll`, `Engine.dll`, `Editor.dll` | **M212 (Nov 2025)** | Native ABI base — DO NOT replace |
| `Core.u`, `Engine.u`, `Editor.u`, `UWindow`, `Fire`, `UnrealShare`, `M212Share` | **M212 (Nov 2025)** | Engine script packages |
| `HGame.u`, `HPModels.u`, `HPParticle.u`, `HProps.u`, `HPSounds.u` | **Brother Bear original (Oct 2003)** | Game-content packages dropped in |
| Renderer | `ICBINDx11Drv` (DX11) | M212's modern DX11 renderer |
| Audio | `ALAudio` (OpenAL + HRTF) | Working |
| Maps / textures / sounds / music | Brother Bear retail | Unmodified |

The decompile / recompile path (Plan B) turns out to be unnecessary for
runtime — the KnowWonder HP2 native ABI is close enough that BB's
original compiled game packages load and run on M212's engine.

Decompiled source is still valuable for:
- Debugging crash sites by reading what the script does
- Modifying behavior (requires `ucc make`, see `UCC_BUILD.md`)
- Documenting the codebase

## File layout that works

```
Brother Bear\                       ← install root
├── System\                         ← runtime
│   ├── Game.exe                    (M212)
│   ├── UnrealEd.exe                (M212)
│   ├── ucc.exe                     (M212)
│   ├── Core.dll, Engine.dll, ...   (M212, Nov 2025)
│   ├── Core.u, Engine.u, ...       (M212, Nov 2025)
│   ├── HGame.u                     (BB original, Oct 2003) ← key
│   ├── HPModels.u, HPParticle.u,
│   │   HProps.u, HPSounds.u        (BB original, Oct 2003)
│   ├── ICBINDx11Drv.dll, ...
│   ├── Default.ini                 ← engine config
│   └── (other DLLs / .int files)
├── Maps\                           ← Brother Bear .unr files
├── Textures\, Sounds\, Music\,
│   Animations\, Fonts\             ← Brother Bear content
└── M212Share\Classes\              ← M212's own package source
```

For recompiling BB packages from source (optional, see `UCC_BUILD.md`),
add sibling source folders at root:
```
Brother Bear\HGame\Classes\*.uc     ← optional, only if recompiling
```

## How to launch (working paths)

### 1. Options → Level Select → pick a level → **WORKS**
Cutscene plays, audio + music transition correctly, gameplay starts,
save game writes successfully. The primary playable path.

### 2. UnrealEd
`UnrealEd.exe` opens BB maps. Map Check warns about missing PlayerStart
on AUTOPLAY.unr (BB uses SavePoints, not PlayerStart) — ignore and
save anyway.

## Known broken paths

### A. Main menu → New Game / Load Game — file not found cascade
```
Log: NEW GAME 1!
Log: PrivetDr.unr  -log -verbose -DEVLOG -SAVESLOT=1
Log: Browse: PrivetDr.unr?Name=Player?Class=HGame.harry?team=255
Log: LoadMap: PrivetDr.unr...
Log: Failed to load 'PrivetDr.unr': Can't find file 'PrivetDr.unr'
Warning: Failed to load 'Level None.MyLevel': Failed to find object 'Level None.MyLevel'
Critical: VerifyPackages
```
**Root cause:** M212's menu code (originally HP2) hardcodes
`PrivetDr.unr` (Privet Drive — Harry Potter's house) as the New Game
map. Brother Bear has no such file. The engine returns a null Level,
then `VerifyPackages` null-derefs in native code → GPF.

**Workaround:** copy a BB map to `Maps\PrivetDr.unr`:
```cmd
copy "Maps\AspenForest.unr" "Maps\PrivetDr.unr"
```
This lets New Game find a real map. The URL still passes
`Class=HGame.harry` (which BB lacks); the engine remaps gracefully to
`HGame.Hero` based on observed behavior in other paths.

Earlier hypotheses (GUID mismatch from recompile, `bVerifyPackages`
config flag) were **wrong** — the real cause was missing file. Found
via `Game.exe -log -verbose -DEVLOG` exposing the exact URL/error
sequence above. Lesson: always check the full text log before guessing.

### A2. `Engine.ParticleFX.SetupTrigger` not found — game-side gameplay crash
```
Critical: Failed to find function SetupTrigger in WaterSplashSmall
Critical: Object SalmonRed ..., State State HGame.Salmon.Hopping
```
Brother Bear's `Engine.ParticleFX` defines a script function
`SetupTrigger()` that M212's HP2 `Engine.ParticleFX` doesn't have.
Triggered whenever a salmon enters its `Hopping` state and spawns a
`WaterSplashSmall` particle (i.e. **any level with active salmon**).
This is item #19 on `docs/PORTING_WORKLIST.md`; the paste-ready fix
lives in `docs/engine_core_port/cleaned_snippets.md`.

**The fix exists but cannot be applied** because M212 doesn't ship
`Engine\Classes\` source (`.uc`) — only `Engine.u`. The patch must
either be done by the M212 author and shipped, or by anyone with
access to M212's Engine source.

Workarounds:
- Avoid salmon-water levels: `AspenForest`, `SalmonForest`,
  `Salmon_run`, `SAL_Combat1/2`
- Safe levels (no salmon mechanic): `AUTOPLAY` (Final Battle),
  `CavePainting1/2/3`, `AvalancheRun`, `SecretTotemCave`,
  `ValleyOfFire`, `VOF_Combat1/2`, `IceRun`
- Ask M212 Discord to add `SetupTrigger()` to their Engine, or share
  the Engine source so the patch can be applied locally

### B. Kenai (BearHero) falls and lands — GPF
```
History: ProcessEvent <- (Kenai AUTOPLAY.Kenai1,
         Function HGame.BearHero.PlayerWalking.Landed)
  <- processLanded <- physFalling <- performPhysics <- Tick
```
M212 native physics → script `Landed` event → null deref in M212
native code. Body:
```unrealscript
event Landed(Vector HitNormal)
{
    Enable('OnLedge');             // candidate
    AnimFalling = 'None';
    PlayFootStep();                // candidate (calls native sound)
    if ((Acceleration.X != 0) || Acceleration.Y != 0)
        HeroLandAnimRate = 3.5;
    super.Landed(HitNormal);       // candidate (chains to native PlayAnim)
    HeroLandAnimRate = default.HeroLandAnimRate;
}
```
Bisect plan: comment one of `Enable('OnLedge')`, `PlayFootStep()`,
`super.Landed(HitNormal)` at a time, recompile HGame, retest.
**Requires source recompile** (see `UCC_BUILD.md`).

### C. Facial animation — bone-name mismatch (cosmetic)
```
Failed to create AnimChannel for actor Rutt1, mesh skRuttMesh,
  bone mouth_root (missing bone).
Couldn't create EyeBlinkAnimChannel for character 'Koda0'
  'eye_root' doesn't exist.
```
M212's native `AnimChannel` C++ hardcodes HP2-rig bone names
(`mouth_root`, `brow_root`, `eye_root`). BB character meshes use
different bone names. AnimChannels fail to create → null channel
references read every Tick → log spam (`Tried to read a null'd
instance property`).

Severity: cosmetic. Bears don't blink / lip-sync, log spam, possible
cutscene state-machine glitches (`CutError: Failed to Release Crow2`
type messages). **Game still playable.**

Fixes (deferred):
- Add null guards in BB's HChar.Tick (`if (Channel != None) ...`)
- Re-rig BB meshes with HP2-style bone names
- Modify M212 native AnimChannel to accept configurable bone names

## Defaultproperties caveats

- BB's player character classes (`Kenai`, `Hero`, `BearHero`) don't set
  `Mesh=...` in their class defaults; mesh assignment happens via the
  `.unr` actor instance and/or runtime code. If a future port loses
  this, players spawn meshless ("No mesh in Object 'Kenai1'").
- HGame referenced HP2 leftover classes (`harry`, `CauldronMixing`,
  `SpiderLarge`, spell classes, etc.) that BB stripped. Loader warns
  and remaps (`harry.managerStatus → Hero.managerStatus`). Harmless.

## Reproducer steps (clean slate)

1. Install M212 HP2 engine v3.3 (from M212 Discord / Google Doc — not
   redistributable). Get the engine + DX11 renderer.
2. Drop Brother Bear's retail `Maps\`, `Textures\`, `Sounds\`, `Music\`,
   `Animations\`, `Fonts\` directly into the M212 install root.
3. Copy Brother Bear's `System\HGame.u`, `HPModels.u`, `HPParticle.u`,
   `HProps.u`, `HPSounds.u` into M212's `System\` (replacing M212's HP2
   versions of those same package names).
4. **Do NOT** replace M212's `Core.u`, `Engine.u`, `Editor.u`,
   `UWindow`, `Fire`, `UnrealShare`, `M212Share` (will cause
   `GetPropertiesSize() >= sizeof(UObject)` ABI crash).
5. Launch `Game.exe`. Main menu should render. Use **Options → Level
   Select** to play.

## What this proves about the engine

- KnowWonder HP2 (`Harry Potter & the Chamber of Secrets`) and Brother
  Bear share enough engine ABI that BB's compiled game `.u` files run
  unmodified on M212's HP2 engine.
- The `Engine`/`Core` native ABIs are *not* swappable (BB's compiled
  Core/Engine crash on M212's DLLs and vice versa) but the
  *game-package* level is portable.
- Brother Bear is, in effect, a KnowWonder HP2 mod with new content.
