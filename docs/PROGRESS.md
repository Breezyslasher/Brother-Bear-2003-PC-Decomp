# Recovery Progress

Per-package status. Populate the table from `inventory_out\INVENTORY.txt`
after running `Tools/inventory.bat`. One PR per package/class-group.

Legend: ☐ todo · ◐ in progress · ☑ done

| Package | Script state | Inventoried | Exported | Compiles | Behavior verified |
|---------|--------------|:-----------:|:--------:|:--------:|:-----------------:|
| Core    | SCRIPT (expected) | ☐ | ☐ | ☐ | ☐ |
| Engine  | SCRIPT (expected) | ☐ | ☐ | ☐ | ☐ |
| Editor  | SCRIPT (expected) | ☐ | ☐ | ☐ | ☐ |
| _(game packages — add rows from inventory)_ | ? | ☐ | ☐ | ☐ | ☐ |

## Milestones

- [ ] M0 — Engine fingerprint recorded (`docs/ENGINE.md`)
- [ ] M1 — Full package inventory complete (this file populated)
- [ ] M2 — Core + Engine + Editor script recovered into `Source/`
- [ ] M3 — Stripped game packages decompiled (bytecode → text)
- [ ] M4 — Full script set compiles via `ucc make` on matching runtime
- [ ] M5 — Game boots on OldUnreal UE1 with owner-supplied content
- [ ] M6 — First additional platform target
