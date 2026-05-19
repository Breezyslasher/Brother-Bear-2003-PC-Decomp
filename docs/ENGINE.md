# Engine Fingerprint

Fill this in from your owned install (see `Tools/inventory.bat`). Every tool
and the target runtime must match these values.

| Field | Value | Source |
|-------|-------|--------|
| Game build / region | _TBD_ | disc/installer (UK, Polish, etc. differ) |
| Main executable name | _TBD_ | `System\` |
| Exe FileVersion | _TBD_ | `inventory.bat` |
| Engine.dll / Core.dll version | _TBD_ | `inventory.bat` |
| UnrealScript package version | _TBD_ | `.u` header (hex) |
| UE1 build family | ~226 (expected — KnowWonder HP lineage) | OldUnreal / research |
| `ucc.exe` version used | _TBD_ | tool you ran |
| Closest OldUnreal runtime | _TBD_ | HP CoS engine drop, TBD |

## Confirmed package inventory (from owner's retail install)

11 `.u` packages in `System\`. No loose `.unr/.utx/...` in `System\`
(content lives under the game tree, owner-side only).

| Package | Origin | Notes |
|---|---|---|
| `Core.u` | UE1 + KnowWonder | engine core |
| `Engine.u` | UE1 + KnowWonder | HP-era changes baked in |
| `Editor.u` | UE1 | editor classes |
| `Fire.u` | **stock Unreal 1** | procedural fire/texture — proves literal UE1 |
| `UnrealShare.u` | **stock Unreal 1** | shared Unreal gameplay base |
| `UWindow.u` | **stock Unreal 1** | windowing/UI framework |
| `HGame.u` | KnowWonder "HP" | **primary game logic (Brother Bear gameplay)** |
| `HPModels.u` | KnowWonder "HP" | model/mesh classes |
| `HPParticle.u` | KnowWonder "HP" | particle systems |
| `HProps.u` | KnowWonder "HP" | world props |
| `HPSounds.u` | KnowWonder "HP" | sound actors |

Confirms: Brother Bear *is* the KnowWonder Harry Potter UE1 engine. Game-
specific behavior is concentrated in `HGame` + the `HP*` packages; the rest is
recoverable/known engine.

## Tooling status

- Retail install ships **no `ucc.exe`** — the `STRIPPED` flags from the first
  inventory run are invalid (compiler missing, `batchexport` never executed).
  Script-retention per package is still **unknown**.
- Path forward: use **UTPT** (standalone, reads `.u` directly, decompiles
  bytecode even when source was stripped) — see `Tools/README.md`.
- OldUnreal has already extracted `Core/Engine/Editor` script for this engine
  family; cross-check rather than re-deriving where possible.

## Notes

- exe/dll version strings came back blank via PowerShell `VersionInfo`; these
  2003 UE1 binaries likely carry no version resource. Get the build instead
  from a `.u` package header (licensee/engine version) via UTPT.
- Record anything surprising here as it's discovered.
