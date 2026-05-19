# Tools

Scripts and notes for local use. **No game binaries or tool executables live
here** — only text describing how to run them.

## inventory.bat — run this first

Produces a complete map of the game's `.u` packages and flags each as
**SCRIPT** (UnrealScript recoverable) or **STRIPPED** (needs a bytecode
decompiler), plus an engine version fingerprint.

### Prerequisites

- A legally owned Brother Bear (PC) install.
- `ucc.exe` matching that build. It ships in the game's `System\` folder for
  most KnowWonder UE1 titles; if absent, an OldUnreal UE1 build of the matching
  version provides one. Record the exact version you used in `docs/ENGINE.md`.

### Steps

1. Copy `Tools\inventory.bat` into your game's `System\` folder.
2. Open `cmd` in that folder and run `inventory.bat`.
3. It writes a local-only `inventory_out\` scratch folder.
4. Paste `inventory_out\INVENTORY.txt` back into the project (or to Claude) so
   we can plan extraction order and fill in `docs/PROGRESS.md`.

`inventory_out\` is git-ignored — never commit it; it contains copyrighted
exported script used only for triage.

## Next: extraction (after inventory)

For **SCRIPT** packages:
```
ucc.exe batchexport <Package>.u Class .uc <repo>\Source\<Package>
```
Commit only the resulting `.uc` text.

For **STRIPPED** packages, a bytecode decompiler (e.g. UTPT, or the
unstrip/decompile tricks documented by OldUnreal for the Harry Potter engine)
is required — also run locally, output committed as text.
