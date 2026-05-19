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

## Notes

- Brother Bear is KnowWonder's third Harry Potter–lineage UE1 game; the engine
  is heavily modified UE1 with HP-era changes baked into the `Engine` package.
- Per OldUnreal, retail KnowWonder packages have script stripped except
  `Core`, `Engine`, `Editor`, which are source-recoverable via `batchexport`.
- Record anything surprising here as it's discovered.
