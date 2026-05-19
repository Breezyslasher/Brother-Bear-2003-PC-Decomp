# Recovery Progress

Per-package status. Populate the table from `inventory_out\INVENTORY.txt`
after running `Tools/inventory.bat`. One PR per package/class-group.

Legend: ☐ todo · ◐ in progress · ☑ done

Script state TBD for all — first inventory run had no `ucc.exe`; re-run with
UTPT to determine retained vs stripped.

| Package | Script state | Inventoried | Exported | Compiles | Behavior verified |
|---------|--------------|:-----------:|:--------:|:--------:|:-----------------:|
| Core        | TBD | ☑ | ☐ | ☐ | ☐ |
| Engine      | TBD | ☑ | ☐ | ☐ | ☐ |
| Editor      | TBD | ☑ | ☐ | ☐ | ☐ |
| Fire        | TBD (stock UE1) | ☑ | ☐ | ☐ | ☐ |
| UnrealShare | TBD (stock UE1) | ☑ | ☐ | ☐ | ☐ |
| UWindow     | TBD (stock UE1) | ☑ | ☐ | ☐ | ☐ |
| HGame       | TBD (game logic) | ☑ | ☐ | ☐ | ☐ |
| HPModels    | TBD | ☑ | ☐ | ☐ | ☐ |
| HPParticle  | TBD | ☑ | ☐ | ☐ | ☐ |
| HProps      | TBD | ☑ | ☐ | ☐ | ☐ |
| HPSounds    | TBD | ☑ | ☐ | ☐ | ☐ |

## Milestones

- [ ] M0 — Engine fingerprint recorded (`docs/ENGINE.md`)
- [ ] M1 — Full package inventory complete (this file populated)
- [ ] M2 — Core + Engine + Editor script recovered into `Source/`
- [ ] M3 — Stripped game packages decompiled (bytecode → text)
- [ ] M4 — Full script set compiles via `ucc make` on matching runtime
- [ ] M5 — Game boots on OldUnreal UE1 with owner-supplied content
- [ ] M6 — First additional platform target
