@echo off
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js 18 or newer is required. Install it from https://nodejs.org/
  pause
  exit /b 1
)
if not exist .env copy .env.example .env
call npm install
if errorlevel 1 (
  echo Dependency installation failed. Check your internet connection and Node.js version.
  pause
  exit /b 1
)
echo Setup complete. Edit .env and set a strong JWT_SECRET, then run npm start.
pause
