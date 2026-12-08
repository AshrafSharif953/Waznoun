@echo off
setlocal enabledelayedexpansion
title Waznoun - build the Store update package
cd /d "%~dp0"

set VERSION=0.71.0
set IDENTITY=AshrafSharif.Waznoun
set PUBLISHER=CN=712F5782-6FC1-43F7-BC7E-DD0B6A913EFC

echo ============================================================
echo  Waznoun - build the Microsoft Store update package
echo  version %VERSION%   (the Store build is 0.70.2x, this is higher)
echo ============================================================
echo.
echo This takes 10-20 minutes and needs no internet after the
echo first step, no certificate, and no admin rights.
echo.
echo It does four things:
echo   1. installs the Python packages the app needs
echo   2. builds Waznoun.exe with PyInstaller
echo   3. checks the built app can start
echo   4. packs the .msix the Store accepts
echo.
echo Nothing is uploaded anywhere. At the end you get one file
echo to upload to Partner Center yourself.
echo.
pause
echo.

REM ---------- 1. find Python ----------
echo [1/6] Looking for Python 3.11...
set PY=
py -3.11 --version >nul 2>&1
if not errorlevel 1 set PY=py -3.11
if not defined PY (
  python --version >nul 2>&1
  if not errorlevel 1 set PY=python
)
if not defined PY (
  echo.
  echo *** STOPPED: Python is not installed on this machine. ***
  echo.
  echo Install Python 3.11 from https://www.python.org/downloads/release/python-3119/
  echo During setup tick "Add python.exe to PATH", then run this file again.
  echo.
  pause
  exit /b 1
)
%PY% --version
echo.

REM ---------- 2. install packages ----------
echo [2/6] Installing the packages the app needs (a few minutes)...
%PY% -m pip install --upgrade pip
if errorlevel 1 goto fail_pip
%PY% -m pip install -r requirements.txt
if errorlevel 1 goto fail_pip
%PY% -m pip install pyinstaller
if errorlevel 1 goto fail_pip
echo.

REM ---------- 3. build the exe ----------
echo [3/6] Building Waznoun.exe (this is the slow part, 5-15 minutes)...
if exist build rmdir /s /q build
if exist "dist\Waznoun" rmdir /s /q "dist\Waznoun"
%PY% -m PyInstaller waznoun.spec --noconfirm --clean
if errorlevel 1 goto fail_build
if not exist "dist\Waznoun\Waznoun.exe" goto fail_noexe
echo.

REM ---------- 4. check the build ----------
echo [4/6] Checking the built app...
%PY% scripts\check_bundle.py dist\Waznoun\Waznoun.exe
if errorlevel 1 goto fail_check
echo.

REM ---------- 5. find makeappx ----------
echo [5/6] Looking for makeappx.exe (part of the Windows SDK)...
set MAKEAPPX=
for /f "delims=" %%F in ('where makeappx.exe 2^>nul') do if not defined MAKEAPPX set MAKEAPPX=%%F
if not defined MAKEAPPX (
  for /d %%D in ("C:\Program Files (x86)\Windows Kits\10\bin\10.*") do (
    if exist "%%D\x64\makeappx.exe" set MAKEAPPX=%%D\x64\makeappx.exe
  )
)
if not defined MAKEAPPX (
  echo.
  echo *** STOPPED: makeappx.exe was not found. ***
  echo.
  echo makeappx comes with the Windows SDK. Install it from
  echo   https://developer.microsoft.com/windows/downloads/windows-sdk/
  echo and only the "Windows SDK for Desktop C++ x86 and x64 apps" part is needed.
  echo Then run this file again. Everything above is already built,
  echo so it will be quick.
  echo.
  pause
  exit /b 1
)
echo found: %MAKEAPPX%
for %%P in ("%MAKEAPPX%") do set "PATH=%%~dpP;%PATH%"
echo.

REM ---------- 6. pack the msix ----------
echo [6/6] Packing the package...
powershell -NoProfile -ExecutionPolicy Bypass -File "installer\msix\build-msix.ps1" -Version %VERSION% -Payload "dist\Waznoun" -IdentityName %IDENTITY% -Publisher "%PUBLISHER%"
if errorlevel 1 goto fail_msix
if not exist "dist\Waznoun-%VERSION%-x64.msix" goto fail_nomsix
echo.
echo ============================================================
echo  DONE. The file to upload to Partner Center is:
echo.
echo    %CD%\dist\Waznoun-%VERSION%-x64.msix
echo.
echo  Partner Center: Waznoun -^> Start update -^> Packages
echo  Upload that file, wait until it says Processed, then
echo  review the other steps and press Submit.
echo ============================================================
echo.
echo Opening the folder so you can see the file...
explorer /select,"%CD%\dist\Waznoun-%VERSION%-x64.msix"
pause
exit /b 0

:fail_pip
echo.
echo *** STOPPED: installing the Python packages failed. ***
echo Check the internet connection and run the file again.
pause
exit /b 1

:fail_build
echo.
echo *** STOPPED: building Waznoun.exe failed. ***
echo The reason is in the messages above. Send a copy of this window.
pause
exit /b 1

:fail_noexe
echo.
echo *** STOPPED: PyInstaller finished but dist\Waznoun\Waznoun.exe is missing. ***
echo Send a copy of this window.
pause
exit /b 1

:fail_check
echo.
echo *** STOPPED: the built app did not pass its own check. ***
echo The reason is in the messages above. Do not upload anything.
pause
exit /b 1

:fail_msix
echo.
echo *** STOPPED: packing the .msix failed. ***
echo The reason is in the messages above. Send a copy of this window.
pause
exit /b 1

:fail_nomsix
echo.
echo *** STOPPED: the .msix was not written to dist. ***
echo Send a copy of this window.
pause
exit /b 1
