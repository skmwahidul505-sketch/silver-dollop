@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Install Node.js 22 LTS from https://nodejs.org/
  pause
  exit /b 1
)
if not exist .env.local (
  copy .env.example .env.local >nul
  echo Created .env.local from .env.example.
  echo Open .env.local and add Supabase settings before using real data.
)
if not exist node_modules (
  echo Installing dependencies for the first time...
  call npm install
  if errorlevel 1 (
    echo npm install failed. Check your internet connection and package registry.
    pause
    exit /b 1
  )
)
call npm run dev
pause
