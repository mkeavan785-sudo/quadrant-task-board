@echo off
REM Work Quadrant Task Board - One-click launcher
REM Opens local index.html in default browser. No install, no internet, no Python/Node needed.
REM Task data is stored locally in the browser (IndexedDB), private to each machine.

cd /d "%~dp0"
start "" "index.html"
echo.
echo Task board launched. Check your browser window.
echo Data stays in this browser only - nothing is uploaded.
timeout /t 3 >nul
