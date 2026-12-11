@echo off
chcp 65001 >nul
title School Library - localhost:8080
cd /d "%~dp0"

where python >nul 2>nul
if %errorlevel%==0 (
    set PY=python
    goto run
)
where py >nul 2>nul
if %errorlevel%==0 (
    set PY=py
    goto run
)

echo.
echo Python is NOT installed on this device.
echo.
echo 1. Install Python from https://www.python.org/downloads/
echo 2. IMPORTANT: on the first install screen tick "Add python.exe to PATH"
echo 3. Then double-click start.bat again.
echo.
pause
exit /b 1

:run
set "CHROME64=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
set "CHROME32=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
set "FIREFOX64=%ProgramFiles%\Mozilla Firefox\firefox.exe"
set "FIREFOX32=%ProgramFiles(x86)%\Mozilla Firefox\firefox.exe"

echo Starting School Library on http://localhost:8080 ...
echo Do NOT close this black window while using the program.
start /b "" %PY% server.py
ping -n 4 127.0.0.1 >nul
tasklist 2>nul | findstr /i /c:"python.exe" >nul
if errorlevel 1 goto stopped
if exist "%CHROME64%" start "" "%CHROME64%" http://localhost:8080
if exist "%CHROME64%" goto wait
if exist "%CHROME32%" start "" "%CHROME32%" http://localhost:8080
if exist "%CHROME32%" goto wait
if exist "%FIREFOX64%" start "" "%FIREFOX64%" http://localhost:8080
if exist "%FIREFOX64%" goto wait
if exist "%FIREFOX32%" start "" "%FIREFOX32%" http://localhost:8080
if exist "%FIREFOX32%" goto wait
start "" http://localhost:8080
:wait
echo.
echo The library is running in your browser.
echo To stop it, close this black window.
:loop
ping -n 6 127.0.0.1 >nul
tasklist 2>nul | findstr /i /c:"python.exe" >nul
if errorlevel 1 goto stopped
goto loop
:stopped
echo.
echo The program has stopped. To run it again, double-click start.bat.
pause
