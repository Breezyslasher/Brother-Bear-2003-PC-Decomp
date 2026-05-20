# Recompiling Brother Bear from Source

How to attempt rebuilding Brother Bear's game packages from the
decompiled `Source/` against M212's engine. **Optional** — the
working runtime (see `RUNBOOK.md`) uses BB's original 2003 compiled
`.u` files and doesn't need recompile. Recompiling is needed only if
you want to *modify* BB's script (e.g. to bisect the `Landed` GPF).

## State of the source as of this commit

**The decompiled `Source/<pkg>/Classes/*.uc` is NOT in a
compile-clean state.** It contains decompiler output artifacts:

- `goto J0xNN;` and `J0xNN:` labels — `ucc` rejects `goto` inside
  functions (only allowed in states)
- `__NFUN_NNN__(...)` placeholders for unresolved native functions
- Corrupted bodies in some classes (e.g. `Actor.StringToAnimName` has
  `/*@Error*/; AnimName` with no terminator and a `BadToken (0x5A)`)
- `LogInternal(` instead of `Log(`
- Float literals with excessive precision (cosmetic)
- Decompiler artifact comments (`// End:0xNN`, `// [Loop ...]`,
  `// [Explicit Break]`)

Cleaning all of this across 1043 classes is a multi-day cleanup
project on its own.

## Layout for recompile

`ucc make` looks for source at `<install root>\<PackageName>\Classes\*.uc`
— at root level, sibling to `System\`, **not** inside `System\`.

```
Brother Bear\
├── System\              (ucc.exe lives here; .u outputs here)
├── M212Share\Classes\   (M212's package; do not touch)
├── HGame\Classes\       ← create this for HGame source
│   └── *.uc             (from GitHub Source/HGame/Classes/)
├── HProps\Classes\      ← only if rebuilding HProps too
├── HPModels\Classes\    ← etc.
├── HPParticle\Classes\
└── HPSounds\Classes\
```

`Default.ini`'s `[Editor.EditorEngine] EditPackages=` list already
contains all BB package names in dependency order — no edit needed.

## Procedure

1. **Back up the original `.u`** (you will want to revert):
   ```cmd
   cd "Brother Bear\System"
   ren HGame.u HGame.u.bak2003
   ```

2. **Stage the source folder**: copy `Source/HGame/Classes/*.uc` from
   GitHub into `Brother Bear\HGame\Classes\` (all 465 `.uc` files).

3. **Run ucc** from the System folder, live output (no redirect):
   ```cmd
   cd "Brother Bear\System"
   ucc make
   ```
   Output prints to the cmd window. Don't close it.

4. **Or capture to a file** (note: file is empty until ucc exits):
   ```cmd
   ucc make > make_output.txt 2>&1
   ```
   ucc also writes `Brother Bear\System\UCC.log` independently —
   inspect that during/after the run.

## Known behaviors

### ucc skips packages with no source folder
Output: `No files for folder: ..\<pkg>\Classes\*.*` — this is
**correct and expected** for any package whose source folder you
didn't create. Those packages use their existing `.u` files. You
typically only want to create the `HGame\Classes\` folder.

### ucc skips a package if its `.u` is up to date
If `HGame.u` already exists and is newer than your source folder,
ucc skips it. Delete or rename `HGame.u` first.

### ucc hangs on `Hero.uc`
Confirmed: when parsing `HGame/Classes/Hero.uc`, ucc gets stuck at
"Parsing Hero" with no further output and CPU eventually drops to
0%. Suspected cause: a malformed decompiler artifact that puts ucc's
parser in a loop or causes a silent crash. `Hero.uc` is the largest
and most artifact-dense file in the project.

Workaround for diagnosis:
```cmd
cd "Brother Bear\HGame\Classes"
mkdir _quarantine
move Hero.uc _quarantine\
```
Then re-run `ucc make` to see if the rest of HGame is compile-clean.
(Note: HGame will be missing the `Hero` class and won't run, but this
tells you whether Hero is *the* problem or *a* problem.)

### Non-fatal warnings ucc tolerates
- `Variable declaration 'X' in global space overrides FloatProperty
  'X' in global space (defined in Actor)` — BB redeclared something
  Actor already has. Harmless.
- `Function parameter 'X' in local space overrides StrProperty 'X' in
  global space` — local var shadows a class var. Style issue only.
- `Texture <pkg>.Skins.<TexName>: Serial size mismatch` while loading
  the existing 2003 `.u` files as dependencies — corruption/version
  drift in the original textures. ucc tolerates; in-game those
  specific textures may render wrong.

## Realistic recommendation

Don't try to recompile all of HGame from the current decompiled
source. The artifact cleanup required is substantial. Instead:

### To debug a specific BB class (e.g. BearHero for the Landed bisect):

Use **UE Explorer** (UELib) to re-extract just that one class from
the original 2003 `HGame.u`. UE Explorer's decompile output is often
cleaner than what's in `Source/`. Then drop your modified version
into `HGame\Classes\BearHero.uc` and try to compile.

This still requires `ucc make` to compile all 465 HGame classes (you
can't recompile a single class into an existing `.u`), so it only
works if the rest of the source is compile-clean — which it
currently isn't.

### Long-term: clean the decompiled source

A worthwhile follow-on project: systematically clean `Source/` of
decompiler artifacts. Rough estimate:

- ~dozens of `__NFUN_NNN__` calls needing native-name lookup
- Many `goto J0xNN` / `J0xNN:` patterns needing `for`/`while`
  conversion
- Several corrupted function bodies needing hand-reauthoring
  (one example: `Actor.StringToAnimName`)
- `LogInternal` → `Log` global rename
- Class shadowing warnings to resolve

A scripted pass over the goto patterns is feasible (most are simple
counting loops). The corrupted bodies and `__NFUN_NNN__` resolution
need per-site review.

Once the source is compile-clean, the recompile flow above produces a
working `HGame.u` that ABI-matches M212's engine, and you can modify
BB script freely.

## Quick reference: native number → name

Partial mapping observed (M212/HP2 native indices):

| `__NFUN_NNN__` | Likely native |
|---|---|
| `__NFUN_259__` | `PlayAnim` |
| `__NFUN_260__` | `LoopAnim` |
| `__NFUN_263__` | `HasAnim` |
| `__NFUN_268__` | `BoneNumber` |
| `__NFUN_278__` | `Spawn` |
| `__NFUN_329__` | `IsSoftwareRendering` |
| `__NFUN_431__` | `NumParticles` (Brother Bear ParticleFX) |
| `__NFUN_466__` | `DrawTile` (Canvas) |
| `__NFUN_1033__` | `RandRange` |

These are inferred from context; verify against M212's native
declarations before relying on them in cleanups.
