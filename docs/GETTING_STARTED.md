# Getting Started

This is the concrete roadmap. It assumes you legally own Brother Bear (PC).

## 0. Mindset

We are **not** disassembling x86. Brother Bear = Unreal Engine 1 (KnowWonder's
Harry Potter engine lineage, build ~226). 90% of the "decomp" is recovering
**UnrealScript**; the engine itself is a documented, community-preserved engine.
Treat OldUnreal's Harry Potter / UE1 work as prior art and a dependency, not
something to reinvent.

## 1. Fingerprint the exact build (do this first)

From your owned install, record (in `docs/ENGINE.md` — create it):

- Version strings in the main `.exe` and `Engine.dll`/`Core.dll`
  (`Properties → Details`, or `strings`).
- UnrealScript package version: open a `.u` with a hex viewer; the package
  file header has the engine/licensee version.
- The full list of `.u` packages in `System/` and which still contain script
  vs. stripped (KnowWonder stripped script from most packages — per OldUnreal,
  only `Core`, `Engine`, `Editor` retained source-recoverable script).

Why: every tool and the target runtime must match this build. Wrong version =
nothing loads.

> **Update:** the owner's retail install ships **no `ucc.exe`**, and the
> package inventory is already known (`docs/ENGINE.md`). Steps 1–2 below are
> superseded — use **UE Explorer (UELib)** per `Tools/README.md` instead of
> `ucc batchexport`. Step 3 onward still applies.

## 2. Set up extraction tooling

Document exact versions in `Tools/README.md`. Candidate tools:

- **`ucc.exe batchexport`** — the official Unreal commandlet. Best fidelity for
  packages that still carry script. Usage pattern:
  `ucc batchexport <Package>.u Class .uc <outdir>`
- **UT Package Tool (UTPT)** — GUI inspector/exporter for `.u`/`.utx`/etc.,
  good for stripped packages and asset inventory.
- **An UnrealScript decompiler** (e.g. unreal-decompiler / `unstrip` tricks
  documented by OldUnreal) for packages where source was stripped but bytecode
  remains.

Keep tools **out of git** (binaries); commit only scripts/notes describing how
to run them.

## 3. Recover UnrealScript → `Source/`

For each package, export to `Source/<PackageName>/...` preserving class names.
Commit **only** the `.uc` text. Suggested first targets (highest value, most
recoverable): `Core`, `Engine`, then game-specific packages
(`BrotherBear`-named gameplay packages — confirm real names from your install).

Track progress in `docs/PROGRESS.md` with a per-package checklist
(stripped? exported? compiles? matches behavior?).

## 4. Rebuild

- Acquire/build an OldUnreal-patched UE1 runtime of the matching build.
- Recompile recovered script with `ucc make` against that runtime.
- Iterate until it compiles cleanly and the game boots with **your own**
  (gitignored) content files.

## 5. Port to more platforms

This is where it pays off vs. `isle`:

- OldUnreal already maintains cross-platform UE1 renderers/builds. Target their
  supported platforms first (modern Windows, Linux, etc.).
- Keep all platform divergence in the runtime, not the recovered script, so the
  game logic stays a single portable codebase.

## 6. Contribution rules

- No copyrighted bytes in commits — ever. CI/`.gitignore` guards this; don't
  override it.
- One package (or class group) per PR with a status update in
  `docs/PROGRESS.md`.
- Cite the build version any change targets.

## Open questions to resolve early

- [ ] Exact UE1 build / licensee version of retail Brother Bear PC.
- [ ] Definitive list of `.u` packages and which retain script bytecode.
- [ ] Which OldUnreal HP engine drop is the closest runtime match.
- [ ] Region/version differences (UK, Polish, etc. archive copies differ).
