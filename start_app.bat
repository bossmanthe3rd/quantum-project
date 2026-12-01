@echo off
rem ------------------------------------------------------------------
rem  Starts the Medical Image Secure Encryption application.
rem  Double-click this file. The menu window opens after a few seconds.
rem  Keep the black window open while you use the application:
rem  closing it closes the application.
rem ------------------------------------------------------------------
setlocal

rem Work inside the folder this file is in, wherever that folder is.
cd /d "%~dp0"

rem Where GNU Octave (the program that runs the .m files) is installed.
set "OCTAVE=%LOCALAPPDATA%\Programs\GNU Octave\Octave-11.3.0\mingw64\bin\octave-gui.exe"

rem If that exact version is not there, use any other installed version.
if not exist "%OCTAVE%" (
    for /d %%D in ("%LOCALAPPDATA%\Programs\GNU Octave\Octave-*") do (
        if exist "%%D\mingw64\bin\octave-gui.exe" set "OCTAVE=%%D\mingw64\bin\octave-gui.exe"
    )
)

if not exist "%OCTAVE%" (
    echo GNU Octave was not found on this computer.
    echo Install it with:  winget install GNU.Octave
    pause
    exit /b 1
)

echo Starting the application, please wait a few seconds ...
echo Keep this window open. Closing it closes the application.
"%OCTAVE%" --no-gui --persist --eval "ui"
