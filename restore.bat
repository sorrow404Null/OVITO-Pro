@echo off
rem ---------------------------------------------------------------------------
rem Undo the proxy: put the original zlib back as z.dll.
rem   restore.bat "D:\path\to\OVITO Pro"
rem ---------------------------------------------------------------------------
setlocal
set "DEST=%~1"
if not "%DEST%"=="" goto have
if exist "%~dp0..\OVITO Pro\z_orig.dll" set "DEST=%~dp0..\OVITO Pro" & goto have
if exist "%~dp0..\..\OVITO Pro\z_orig.dll" set "DEST=%~dp0..\..\OVITO Pro" & goto have
echo [!] no z_orig.dll found nearby.
echo     usage: restore.bat "D:\path\to\OVITO Pro"
exit /b 1

:have
for %%I in ("%DEST%") do set "DEST=%%~fI"
if not exist "%DEST%\z_orig.dll" (
  echo [!] %DEST%\z_orig.dll not found - nothing to restore
  exit /b 1
)
del /q "%DEST%\z.dll" 2>nul
move /y "%DEST%\z_orig.dll" "%DEST%\z.dll" >nul || exit /b 1
echo [+] restored original z.dll in %DEST%
endlocal
