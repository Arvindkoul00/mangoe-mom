@echo off
setlocal
cd /d "%~dp0"
title Mangoe MOM setup

set "SETUP="
for %%f in ("Mangoe MOM_*_x64-setup.exe") do set "SETUP=%%~f"
if not defined SETUP (
  echo Could not find the Mangoe MOM installer next to this file.
  pause
  exit /b 1
)

echo Installing Mangoe MOM...
start "" /wait "%SETUP%" /S
if errorlevel 1 (
  echo The installer did not finish. Run "%SETUP%" by double-clicking it instead.
  pause
  exit /b 1
)

echo Copying the offline speech model (this can take a minute)...
set "MODELS=%APPDATA%\com.mangoe.mom\models"
if not exist "%MODELS%" mkdir "%MODELS%"
for %%m in ("models\*.gguf" "models\*.bin") do copy /Y "%%~m" "%MODELS%\" >nul

echo.
echo Mangoe MOM is installed. Open it from the desktop shortcut or Start menu.
echo No internet is needed: the speech model is already in place.
pause
