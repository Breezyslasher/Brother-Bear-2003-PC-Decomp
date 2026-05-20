# Engine/Core Port Worklist

Static analysis of Brother Bear's `Source/Engine` and `Source/Core` against
the game packages (`HGame`, `HProps`, `HPModels`, `HPParticle`, `HPSounds`,
`UWindow`). This is the finite, prioritized list of Brother-Bear-only
**script** functions and vars in the Engine/Core packages that the game
depends on — needed if you recompile BB script against a different
engine that lacks these additions.

> **Why this matters:** if running on M212's HP2 engine with BB's
> original compiled `HGame.u` (the working setup in `RUNBOOK.md`), this
> list is informational. If you want to recompile HGame from source
> against M212's Engine/Core, these are the script-level additions
> that must be merged into M212's Engine/Core source first.

## Inventory

| Package | Total decls | native (in M212's DLL) | **script (port candidates)** |
|---|---|---|---|
| Engine (166 classes) | 1515 | 169 | **1346** |
| Core (7 classes) | 75 | 65 | **10** |

**Core script functions (all 10):** `Object.Vec`, `Object.VSize2D`,
`Object.PlaneF`, `Object.PlaneV`, `Object.PlaneC`, `Object.BeginState`,
`Object.EndState`, plus 3 commandlet stubs. Only `Vec` and `VSize2D`
matter to the game.

## Priority worklist — 72 Engine/Core functions called by game packages

Sorted by call-site count from `HGame`/`HProps`/`HPModels`/`HPParticle`/
`HPSounds`/`UWindow`. Game packages do not redefine these, so calls
must resolve into the Engine/Core class.

| Calls | Engine/Core symbol | Example call site |
|---|---|---|
| 237 | `Pawn/PlayerPawn.ClientMessage` | HGame/Classes/BaseCam.uc:439 |
| 114 | `Canvas.SetPos` | HGame/Classes/HPConsole.uc:783 |
| 108 | `Object.Vec` | HGame/Classes/SavePointUnsaved.uc:29 |
| 84 | `Object.VSize2D` | (movement/camera math, widely used) |
| 84 | `Actor.ParseDelimitedString` | HGame/Classes/BaseCam.uc:1113 |
| 69 | `Pawn.StopMoving` | HGame/Classes/Rabbit.uc:224 |
| 68 | `Actor.cm` (debug helper) | HGame/Classes/BaseCam.uc:1837 |
| 40 | `Actor.TriggerEvent` | HGame/Classes/Hero.uc:2384 |
| 34 | `Canvas.DrawIcon` | HGame/Classes/StatusItemSalmonPoints.uc:57 |
| 18 | `ParticleFX.EnableEmission` | HGame/Classes/Geyser.uc:33 |
| 16 | `Actor.DoCutCueNotify` | HGame/Classes/BaseCam.uc:1157 |
| 14 | `Canvas.GetHudScaleFactor` | HGame/Classes/StatusItemTotemYellow.uc:33 |
| 13 | `Actor.FancySpawn` | HGame/Classes/Hero.uc:669 |
| 13 | `Actor.ComputeTrajectoryByTime` | HGame/Classes/Hero.uc:2062 |
| 13 | `Actor.AttachToOwner` | HGame/Classes/Hero.uc:1972 |
| 10 | `Pawn.FindBestPathToward` | HGame/Classes/BearHero.uc:3655 |
| 10 | `Actor.StringToAnimName` | HGame/Classes/Hero.uc:441 |
| 10 | `Actor.IsLowerDetail` | HGame/Classes/Hero.uc:5350 |
| 8 | `PlayerPawn.SloMo` | HGame |
| 7 | `Pawn.StopHeadLook` / `Pawn.ShakeView` / `Pawn.MakeHeadWatchActor` | HGame |
| 6 | `TimedCue.SetupTimer` / `PlayerPawn.ClientFlash` | HGame |
| 5 | `Actor.RotationDir` | HGame |
| 4 | `Pawn.AddVelocity` / `Canvas.SetOrigin` / `Canvas.SetClip` / `Actor.SetLocation2` | HGame |
| 3 | `PlayerPawn.SetDontBlockCameraView` / `PlayerPawn.GetGameStateMasterListToken` / `GameInfo.RestartGame` (Hero.uc:6142, 7248 — death/respawn) / `Actor.HandleFacialExpression` / `Actor.DeliverLocalizedDialog` | HGame |
| 2 | `PlayerPawn.ViewShake` / `Pawn.SetMesh` / `Pawn.PlayTurnAnim` / `Pawn.DoRunTo` / `PatrolPoint.GetTanLenIn` / **`ParticleFX.SetupTrigger`** (Geyser.uc:32 — confirmed crash) / `GameInfo.SetPause` / `Console.PrintActionMessage` / `Actor.NewScreenToWorld` | HGame |
| 1 | (~25 single-callers; see below) | various |

Single-call symbols (still must exist for correctness):
`Weapon.WeaponSet`/`GiveAmmo`/`CheckVisibility`; `PlayerPawn.ViewClass`/
`SShot`/`PlaySwimming`/`ClientInstantFlash`/`ClientFadeIn`/`AutoJump`;
`Pawn.WarnTarget`/`TweenToSwimming`/`TakeFallingDamage`/`PlayWalking`/
`PlayLanded`/`NeedToTurn`/`MakeHeadLookInDirectionOfRotator`/
`CreateHeadLookAnimChannel`/`AddInventory`; `PatrolPoint.GetTanLenOut`;
`Menu.MenuTick`; `LevelInfo.ServerTravel`; `Console.TimeDemoRender`/
`TimeDemoCalc`; `Canvas.DrawShadowText`; `AssertMover.InterpolateEnd`;
`Actor.UntriggerEvent`/`OnLumosOn`/`OnLumosOff`/`ComputeTrajectoryByAngle`.

## BB-only script vars on Engine classes

These must exist on the class for game code/maps to read/write them:

| Class | Var | Decl | Game references |
|---|---|---|---|
| `Actor` | `byte Fatness` | `var(Display) byte Fatness;` | 8 |
| `Actor` | `byte LightRadius` | `var(Lighting)` | 2 |
| `Actor` | `byte LightRadiusInner` | `var(Lighting)` | 1 |
| `Actor` | `byte AnimBone` | (Actor.uc:534) | 1 |
| `Actor` | `bool bDontBlockCameraView` | | 3 |
| `ZoneInfo` | `bool bDistanceFog` + `DistanceFogColor/Start/End/BlendTime` | (ZoneInfo.uc:28, 41-44) | map content |
| `Trigger` | `name SpecificMatchingObjectName` | (Trigger.uc:36) | 1 |

BB also materially expanded var sets on heavily-subclassed classes:
Actor (244 vars), Pawn (238), PlayerPawn (169), ParticleFX (65),
Console (60), ZoneInfo (60), Emitter (41). Diff the whole class
header against the target engine when porting.

## Inheritance bridges — game → Engine/Core entry points

112 game-package classes directly `extends` an Engine/Core class.
These Engine/Core parents must exist with the correct script API.

| Engine/Core parent | Children | Example game subclasses |
|---|---|---|
| `Engine.Trigger` | 27 | BearSwatTrigger, BossEncounterTrigger, DistanceFogTrigger, CaveTrigger, CompanionTrigger, IceRunFinishLineTrigger |
| `Engine.Actor` | 21 | CutScene, CutScript, Director, EffectsManager, FOVController, FadeViewController, Cursor3D |
| `Engine.ParticleFX` | 10 | **Game_FX** (→ VoFSteamJet2 etc.), CauldronFX, Menu_FX, ScreenParticleFX, Dustclouds |
| `Engine.Keypoint` | 10 | CutCamTarget, CutCameraPos, SalmonController, DynamicAmbientSound |
| `Engine.Emitter` | 9 | CreatureFX, EnvironmentFX, KerwinExplosion1-3, PixieTrail, Smoke_Dust |
| `Engine.Triggers` | 7 | TriggerChangeBearCamera, TriggerGlow, TriggerRoar, SpawnThingy |
| `Engine.Info` | 6 | BearsDialogManager, KodaInterestManager, TotemEffects, Version |
| `Engine.Projectile` | 5 | DenahiSpear, BearSoundWave, WolfTotemEffect, baseSpell |
| `Engine.Object` | 3 | HPMesh, SharedAnimsDigest, UWindowBase |
| `Engine.Decal` | 2 | HPDecal, EditorDecal |
| Engine.Weapon / Sprite / RespawnPoint / PlayerStart / PlayerPawn / Pawn / NavigationPoint / HUD / ControllerMovement / Console / AnimChannel / ActorShadow | 1 each | (e.g. game PlayerPawn/Pawn/HUD subclasses, custom Console) |

Confirmed crash chain (now diagnosed):
- `HPParticle.VoFSteamJet2 extends HGame.Game_FX`
- `HGame.Game_FX extends Engine.ParticleFX`
- `Engine.ParticleFX.SetupTrigger` (script, not native) is called from
  `HGame/Classes/Geyser.uc:32` and `EffectsManager.uc:133`
- If running on an engine without BB's `SetupTrigger` script function:
  `Failed to find function SetupTrigger in VoFSteamJet2`

## Top 20 highest-risk — do these first if porting Engine source

1. `Pawn.ClientMessage / PlayerPawn.ClientMessage` (237 calls)
2. `Canvas.SetPos` (114)
3. `Object.Vec` (108)
4. `Object.VSize2D` (84)
5. `Actor.ParseDelimitedString` (84)
6. `Pawn.StopMoving` (69)
7. `Actor.cm` (68)
8. `Actor.TriggerEvent` (40)
9. `Canvas.DrawIcon` (34)
10. `ParticleFX.EnableEmission` (18)
11. `Actor.DoCutCueNotify` (16)
12. `Canvas.GetHudScaleFactor` (14)
13. `Actor.FancySpawn` (13)
14. `Actor.ComputeTrajectoryByTime` (13)
15. `Actor.AttachToOwner` (13)
16. `Pawn.FindBestPathToward` (10)
17. `Actor.StringToAnimName` (10)
18. `Actor.IsLowerDetail` (10)
19. `ParticleFX.SetupTrigger` (2 — confirmed crash impact)
20. `GameInfo.RestartGame` (3 — death/respawn, game-breaking if missing)

Paste-ready cleaned source for these is in `engine_core_port/cleaned_snippets.md`.
