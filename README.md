# Brother Bear (2003) PC — Decompilation & Port Project

A community effort to recover the source of **Disney's Brother Bear** (PC, 2003)
and make it buildable/portable to modern and additional platforms — in the
spirit of [isledecomp/isle](https://github.com/isledecomp/isle).

> **Status:** UnrealScript fully recovered — all 11 packages, 1043 classes in
> [`Source/`](Source/) (HGame holds the Brother Bear game logic). Next:
> compile on a matching OldUnreal UE1 runtime — see
> [`docs/PORTING.md`](docs/PORTING.md). For background and contributing, see
> [`docs/GETTING_STARTED.md`](docs/GETTING_STARTED.md).

## Important: this is *not* an x86 binary-match decomp

`isle` reverse-engineers a bespoke C++ engine from x86 machine code. **Brother
Bear does not need that.** The game runs on **Unreal Engine 1** — it is
KnowWonder's reused Harry Potter UE1 codebase (build family ~226). That means:

| Layer | What it is | How we recover/port it |
|-------|-----------|------------------------|
| Game logic | **UnrealScript** in `.u` packages | Decompile with `ucc batchexport` / UTPT — produces readable `.uc` source |
| Native engine | Stock **Unreal Engine 1** | Already preserved/portable via the [OldUnreal](https://www.oldunreal.com/) community; engine source for the sibling HP CoS engine exists |
| Content | Maps, meshes, textures, audio, movies | **Copyrighted — never committed here.** Supplied by users who own the game |

So the bulk of "decompilation" is **UnrealScript extraction**, and the bulk of
"porting" is **leveraging a cross-platform UE1 runtime**. This is tractable for
a small team.

## Legal / scope

- This repository contains **only** recovered UnrealScript source, build
  tooling, and documentation.
- It contains **no** game executables, packages, assets, or other copyrighted
  Disney/KnowWonder material. `.gitignore` enforces this.
- You must legally own a copy of Brother Bear (PC) to extract scripts/assets
  and to build or run anything.

## Repository layout

```
Source/   Recovered UnrealScript, organized per package (Core/, Engine/, ...)
Tools/    Extraction/build scripts and notes (no game binaries)
Assets/   Placeholder — game content is gitignored, supplied locally by owners
docs/     Methodology, engine notes, porting research
```

## Where to start

Read [`docs/GETTING_STARTED.md`](docs/GETTING_STARTED.md). The short version:

1. Identify the exact UE1 build the retail game ships (`UnrealScript` version,
   `*.exe`/`Engine.dll` version strings).
2. Use `ucc batchexport` to dump UnrealScript from the `.u` packages you own.
3. Commit **only** the recovered `.uc` sources here.
4. Recompile against an OldUnreal-patched UE1 runtime; iterate to a clean build.
5. Use OldUnreal's cross-platform UE1 work to target additional platforms.

## References

- Game on PCGamingWiki: <https://www.pcgamingwiki.com/wiki/Brother_Bear>
- The Cutting Room Floor: <https://tcrf.net/Disney's_Brother_Bear_(Windows)>
- OldUnreal — Brother Bear thread: <https://www.oldunreal.com/phpBB3/viewtopic.php?t=2227>
- OldUnreal — Harry Potter (sibling engine) source/threads:
  <https://www.oldunreal.com/phpBB3/viewforum.php?f=19>
- Model project: <https://github.com/isledecomp/isle>
