@echo off
REM Work Quadrant Task Board - One-click deployment
REM 1) Create desktop shortcut  2) Open the board
REM No Python, no Node, no internet required. Uses built-in PowerShell only.
setlocal

cd /d "%~dp0"

echo Creating desktop shortcut...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup-shortcut.ps1"

echo Opening task board...
start "" "%~dp0index.html"
echo.
echo Done. Use the desktop shortcut next time.
echo Data is stored locally in your browser only.
timeout /t 4 >nul
