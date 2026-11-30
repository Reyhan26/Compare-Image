@echo off
rem Serves this folder on this computer only and opens the app. Close this window to stop it.
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
  echo Python was not found. Open index.html directly in Chrome or Edge instead.
  pause
  exit /b 1
)
start "" http://localhost:8770/
python -m http.server 8770 --bind 127.0.0.1
