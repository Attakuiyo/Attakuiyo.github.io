@echo off
REM Preview the homepage on this computer: opens http://localhost:8000
cd /d "%~dp0"
start "" http://localhost:8000
python -m http.server 8000
