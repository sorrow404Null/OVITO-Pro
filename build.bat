@echo off
rem ---------------------------------------------------------------------------
rem Build z.dll (OVITO Pro 3.17.0 license-gate proxy DLL), x64, MSVC + MASM.
rem Output: z.dll next to this script.
rem ---------------------------------------------------------------------------
setlocal
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
set "VCVARS="

if exist "%VSWHERE%" (
  for /f "usebackq delims=" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find VC\Auxiliary\Build\vcvars64.bat 2^>nul`) do set "VCVARS=%%i"
)
if not defined VCVARS if exist "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
if not defined VCVARS if exist "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

if not defined VCVARS (
  echo [!] vcvars64.bat not found.
  echo     Install "Visual Studio Build Tools" with the C++ x64 workload.
  exit /b 1
)

echo [*] vcvars: %VCVARS%
call "%VCVARS%" >nul || exit /b 1
cd /d "%~dp0"
if not exist build mkdir build

lib /nologo /def:src\gen\z_orig.def /machine:x64 /out:build\z_orig.lib || exit /b 1
ml64 /nologo /c src\gen\z_stubs.asm /Fo:build\z_stubs.obj || exit /b 1
cl /nologo /LD /O2 /GS- /Fo:build\ src\z_hijack.c build\z_stubs.obj build\z_orig.lib src\gen\z_exports.def /Fe:z.dll || exit /b 1

if not exist z.dll ( echo [!] build failed & exit /b 1 )
echo.
echo [+] built: %~dp0z.dll
endlocal
