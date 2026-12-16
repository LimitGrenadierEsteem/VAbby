@echo off
setlocal
cd /d "%~dp0"
echo VODKA NVIDIA driver profile setup
"%~dp0vodka.exe" nvprofile
set "rc=%errorlevel%"
if "%rc%"=="0" exit /b 0
if "%rc%"=="3" exit /b 3
if not "%rc%"=="2" exit /b %rc%
echo Windows will request permission for the driver-profile helper only.
set "VODKA_SETUP_EXE=%~dp0vodka.exe"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $p=Start-Process -FilePath $env:VODKA_SETUP_EXE -ArgumentList 'nvprofile' -Verb RunAs -Wait -PassThru; exit $p.ExitCode"
if errorlevel 1 exit /b 1
"%~dp0vodka.exe" nvprofile
exit /b %errorlevel%
