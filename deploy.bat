@echo off
rem ---------------------------------------------------------------------------
rem Install the proxy z.dll into an OVITO Pro directory.
rem   deploy.bat "D:\path\to\OVITO Pro"
rem Without an argument the script looks for ..\OVITO Pro and a few parents.
rem The shipped z.dll is renamed to z_orig.dll (kept as the real zlib).
rem ---------------------------------------------------------------------------
setlocal
set "DEST=%~1"
if not "%DEST%"=="" goto have
if exist "%~dp0..\OVITO Pro\ovito.exe" set "DEST=%~dp0..\OVITO Pro" & goto have
if exist "%~dp0..\..\OVITO Pro\ovito.exe" set "DEST=%~dp0..\..\OVITO Pro" & goto have
if exist "%~dp0..\..\..\OVITO Pro\ovito.exe" set "DEST=%~dp0..\..\..\OVITO Pro" & goto have
echo [!] OVITO directory not found.
echo     usage: deploy.bat "D:\path\to\OVITO Pro"
exit /b 1

:have
for %%I in ("%DEST%") do set "DEST=%%~fI"
echo [*] target : %DEST%
if not exist "%DEST%\ovito.exe" (
  echo [!] ovito.exe not found in that directory
  exit /b 1
)

if exist "%DEST%\z_orig.dll" (
  echo [*] z_orig.dll already exists - keeping it as the original zlib
) else (
  if not exist "%DEST%\z.dll" (
    echo [!] no z.dll in target - is this really an OVITO Pro install?
    exit /b 1
  )
  move /y "%DEST%\z.dll" "%DEST%\z_orig.dll" >nul || exit /b 1
  echo [+] original z.dll renamed to z_orig.dll
)

copy /y "%~dp0z.dll" "%DEST%\z.dll" >nul || exit /b 1
echo [+] deployed %DEST%\z.dll
echo [*] start OVITO normally; patch log: %TEMP%\ovito_unlock_z.log
endlocal
