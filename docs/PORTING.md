# Porting Plan

The UnrealScript is fully recovered (`Source/`, 11 packages, 1043 classes).
This document covers turning that into a buildable, portable game.

## What is and isn't in `Source/`

`Source/` is **UnrealScript only** — gameplay/UI logic. It is *not* the whole
game:

- **Native engine code** (rendering, physics, file I/O, networking) lives in
  the UE1 C++ binary, **not** in these scripts. We do not have and do not need
  KnowWonder's engine C++.
- **Content** (maps, meshes, textures, sounds, movies) is owner-side only and
  never enters this repo.

Therefore "porting" here = **run the recovered script on a portable,
open Unreal Engine 1 runtime**, not a from-scratch engine reimplementation.
This is the key reason this project is far cheaper than `isle`.

## The runtime: OldUnreal UE1

The native side is solved by the community, not by us:

- The retail engine is the KnowWonder Harry Potter UE1 lineage (package
  version 80, licensee 0 — see `docs/ENGINE.md`).
- [OldUnreal](https://www.oldunreal.com/) maintains a modernized,
  cross-platform UE1 (Win/Linux/macOS, modern renderers) and has worked
  directly on the sibling Harry Potter engine, including full HP CoS engine
  source.
- Target: get `Source/` compiling and running on an OldUnreal UE1 build whose
  package/object layout matches version 80, then inherit OldUnreal's platform
  support.

## Build order (`ucc make` / EditPackages)

UnrealScript compiles bottom-up by dependency. Expected order:

```
Core → Engine → Editor → Fire → UWindow → UnrealShare
     → HPModels → HPSounds → HPParticle → HProps → HGame
```

`Core`/`Engine`/`Editor`/`UnrealShare`/`Fire`/`UWindow` are stock/near-stock
UE1 — prefer the runtime's own versions and compile mainly the game packages
(`HPModels`, `HPParticle`, `HPSounds`, `HProps`, `HGame`) against them. The
recovered stock sources are kept for reference and diffing only.

A classic Unreal build config (`System\Default.ini` / a `Make.ini`) lists
these under `[Editor.EditorEngine] EditPackages=`. Generate that against the
chosen OldUnreal build; do not hand-fabricate versions.

## Roadmap

1. **Pick the runtime** — identify the OldUnreal UE1 build closest to package
   v80 (likely an HP CoS–era drop). Record in `docs/ENGINE.md`.
2. **Compile game packages** against it (`HPModels` → `HGame`). Triage
   decompiler-vs-engine mismatches; fix script, never weaken the engine.
3. **Boot** with owner-supplied content; reach main menu, then a level.
4. **Iterate** behavior parity against retail.
5. **Platforms** — build the OldUnreal runtime for Linux/macOS/etc.; keep all
   platform divergence in the runtime so `Source/` stays one portable tree.

## Notes for contributors

- Fix issues in script; treat the engine as fixed/shared.
- Stock packages: diff against canonical Unreal 1 sources rather than editing
  blindly — divergences are KnowWonder customizations worth documenting.
- One package or subsystem per PR; update `docs/PROGRESS.md`.
- Never commit `.u`, content, or engine binaries (`.gitignore` enforces this).
