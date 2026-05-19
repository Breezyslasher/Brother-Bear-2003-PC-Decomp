@echo off
REM ============================================================
REM Brother Bear PC - package inventory helper
REM Run this from your owned game's System\ folder.
REM It NEVER modifies game files and writes nothing into git.
REM Output: inventory_out\ (a scratch folder you keep LOCAL).
REM
REM Usage:
REM   1. Copy this file into <game>\System\
REM   2. Open a cmd prompt there
REM   3. inventory.bat
REM   4. Read inventory_out\INVENTORY.txt and paste it back to Claude
REM ============================================================
setlocal enabledelayedexpansion

set OUT=inventory_out
if exist "%OUT%" rmdir /s /q "%OUT%"
mkdir "%OUT%"

set REPORT=%OUT%\INVENTORY.txt
echo Brother Bear package inventory > "%REPORT%"
echo Generated %date% %time% >> "%REPORT%"
echo. >> "%REPORT%"

REM --- engine fingerprint ---
echo == ENGINE FINGERPRINT == >> "%REPORT%"
for %%F in (*.exe Engine.dll Core.dll) do (
  if exist "%%F" (
    echo %%F >> "%REPORT%"
    powershell -NoProfile -Command "(Get-Item '%%F').VersionInfo | Format-List FileVersion,ProductVersion" >> "%REPORT%" 2>nul
  )
)
echo. >> "%REPORT%"

REM --- per-package script test ---
echo == PACKAGES (.u) == >> "%REPORT%"
echo Legend: SCRIPT = .uc files exported (source recoverable) >> "%REPORT%"
echo         STRIPPED = no .uc exported (needs bytecode decompiler) >> "%REPORT%"
echo. >> "%REPORT%"

for %%P in (*.u) do (
  set NAME=%%~nP
  set DEST=%OUT%\!NAME!
  mkdir "!DEST!" 2>nul
  ucc.exe batchexport "%%P" Class .uc "!DEST!" > "%OUT%\!NAME!.log" 2>&1
  set CNT=0
  for /r "!DEST!" %%C in (*.uc) do set /a CNT+=1
  if !CNT! GTR 0 (
    echo SCRIPT   %%P  ^(!CNT! classes^) >> "%REPORT%"
  ) else (
    echo STRIPPED %%P  ^(see %OUT%\!NAME!.log^) >> "%REPORT%"
    rmdir /s /q "!DEST!" 2>nul
  )
)

echo. >> "%REPORT%"
echo == OTHER CONTENT (counts only, no extraction) == >> "%REPORT%"
for %%E in (unr utx uax umx usx usm) do (
  set C=0
  for %%F in (..\*.%%E) do set /a C+=1
  for %%F in (*.%%E) do set /a C+=1
  echo %%E : !C! files >> "%REPORT%"
)

echo. >> "%REPORT%"
echo Done. Send INVENTORY.txt back. Keep inventory_out\ LOCAL - do not commit. >> "%REPORT%"
type "%REPORT%"
endlocal
