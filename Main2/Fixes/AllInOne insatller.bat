@echo off
setlocal enabledelayedexpansion
title OGFN Backend Fixer

echo [+] Starting OGFN environment setup...

:: 1. Force Admin Check
openfiles >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] ERROR: You must right-click and "Run as Administrator".
    pause & exit
)

:: 2. Install Node.js (Force Winget)
echo [+] Installing Node.js LTS...
winget install --id OpenJS.NodeJS.LTS -e --source winget --accept-package-agreements --accept-source-agreements >nul 2>&1
if %errorlevel% neq 0 echo [!] Node already exists or Winget failed. Continuing...

:: 3. Install Bun (Force PowerShell Policy Bypass)
echo [+] Installing Bun (Bypassing Policies)...
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ((New-Object System.Net.WebClient).DownloadString('https://bun.sh'))"

:: 4. Force Update PATH for this window
echo [+] Refreshing PATH...
set "PATH=%PATH%;%AppData%\npm;%USERPROFILE%\.bun\bin"

:: 5. Verification
echo.
echo ==========================================
echo    INSTALLATION FINISHED
echo ==========================================
node -v && echo [v] Node is ready.
npm -v && echo [v] NPM is ready.
echo [!] RESTART YOUR PC or VS CODE TO USE 'BUN'.
echo ==========================================
pause
