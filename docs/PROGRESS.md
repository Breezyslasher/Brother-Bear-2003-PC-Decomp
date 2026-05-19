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
- [ ] M3 — Pick matching OldUnreal UE1 runtime (`docs/PORTING.md` step 1)
- [ ] M4 — Game packages compile on that runtime
- [ ] M5 — Boots to menu/level with owner content
- [ ] M6 — First additional platform target
- [ ] M5 — Game boots on OldUnreal UE1 with owner-supplied content
- [ ] M6 — First additional platform target
