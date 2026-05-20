# Recovery Progress

Per-package status. Populate the table from `inventory_out\INVENTORY.txt`
after running `Tools/inventory.bat`. One PR per package/class-group.

Legend: ☐ todo · ◐ in progress · ☑ done

Decompilation confirmed via UE Explorer (clean full source, not stubs).

| Package | Script state | Inventoried | Exported | Compiles | Behavior verified |
|---------|--------------|:-----------:|:--------:|:--------:|:-----------------:|
| Core        | recoverable | ☑ | ☐ | ☐ | ☐ |
| Engine      | recoverable | ☑ | ☐ | ☐ | ☐ |
| Editor      | recoverable | ☑ | ☐ | ☐ | ☐ |
| Fire        | recoverable (stock UE1) | ☑ | ☐ | ☐ | ☐ |
| UnrealShare | recoverable (stock UE1) | ☑ | ☐ | ☐ | ☐ |
| UWindow     | recoverable (stock UE1) | ☑ | ☐ | ☐ | ☐ |
| HGame       | recoverable (game logic) ✔ verified | ☑ | ☐ | ☐ | ☐ |
| HPModels    | recoverable | ☑ | ☐ | ☐ | ☐ |
| HPParticle  | recoverable | ☑ | ☐ | ☐ | ☐ |
| HProps      | recoverable | ☑ | ☐ | ☐ | ☐ |
| HPSounds    | recoverable | ☑ | ☐ | ☐ | ☐ |

## Milestones

- [x] M0 — Engine fingerprint recorded (`docs/ENGINE.md`)
- [x] M1 — Full package inventory complete (this file populated)
- [x] M1.5 — Decompilation proven: UE Explorer recovers HGame to clean,
      complete UnrealScript (verified on `HGame.Acorn`)
- [x] M2 — All packages exported to `.uc` in `Source/` (1043 classes)
- [x] M3 — Runtime selected: **Metallicafan212's HP2 v3.3 engine**
      (KnowWonder UE1, package version 80) — see `docs/RUNBOOK.md`
- [x] M4 — Game launches on M212 engine: menu renders, Level Select
      loads gameplay, audio + music + cutscenes + save game all work
      **using BB's original 2003 compiled `.u` game packages** dropped
      onto M212's engine (recompile from source not required for runtime;
      see `docs/UCC_BUILD.md` for the recompile path and its current
      blockers — decompiler artifacts make `ucc make` of HGame hang on
      `Hero.uc`)
- [ ] M5 — Outstanding crash paths (see `docs/RUNBOOK.md`):
  - Main menu → New Game / Load Game GPFs in M212's `VerifyPackages`
    native code (Level Select bypasses it)
  - Kenai falls + lands → GPF in `BearHero.PlayerWalking.Landed`
    native chain; bisect plan in `RUNBOOK.md` but requires source
    recompile (gated on `UCC_BUILD.md`)
  - Facial animation: M212 native AnimChannel expects HP2 bone names
    (`mouth_root`/`brow_root`/`eye_root`) absent from BB meshes —
    cosmetic, causes log spam but no crash
- [ ] M6 — Clean the decompiled `Source/` so `ucc make` succeeds
      (multi-day project; see `docs/UCC_BUILD.md`)
- [ ] M7 — First additional platform target (Wine/Linux works today
      with the same Windows engine binary; native Linux via OldUnreal
      HP2 source = future project)

## Project-defining findings

- **Brother Bear is, in effect, a KnowWonder Harry Potter Chamber of
  Secrets mod with new content.** BB's compiled game packages run
  unmodified on M212's HP2 engine.
- **Game packages contain zero custom natives** (HGame, HPModels,
  HPParticle, HProps, HPSounds, UWindow, UnrealShare = 0 `native`
  function declarations across 1043 classes). All BB-specific natives
  live in `Engine`/`Core` — which we don't port from BB, we use M212's.
- **The native ABI boundary is the line you cannot cross**: BB's
  compiled `Core.u`/`Engine.u` cannot be loaded by M212's `Core.dll`/
  `Engine.dll` (GetPropertiesSize crash). Keep M212's engine `.u` +
  swap only the game `.u`.
- **Brother Bear made script-level additions to Engine/Core** (the 72
  functions catalogued in `docs/PORTING_WORKLIST.md`). When running
  BB's compiled `HGame.u` on M212, those additions exist in BB's `.u`
  and M212's engine accepts the calls. When *recompiling* HGame
  against M212's Engine source, those additions must be merged into
  M212's Engine source first (cleaned snippets in
  `docs/engine_core_port/`).
