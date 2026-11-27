@echo off
cd /d "%~dp0"
call npm install
if errorlevel 1 (pause & exit /b 1)
call npm run dev -- --host 127.0.0.1 --port 5173 --strictPort --open
pause
