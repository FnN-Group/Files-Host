@echo off
setlocal enabledelayedexpansion
title OGFN Backend Setup - Files-Host

echo ==========================================
echo    OGFN PROJECT: FILES-HOST SETUP
echo ==========================================
echo.

:: 1. Admin Check
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] ERROR: Please run this as Administrator.
    pause & exit /b 1
)

:: 2. Essential Tools (Git & Bun)
echo [+] Checking for Git...
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [i] Git not found. Installing...
    winget install --id Git.Git -e --source winget --accept-package-agreements --accept-source-agreements
)

echo [+] Checking for Bun...
where bun >nul 2>&1
if %errorlevel% neq 0 (
    echo [i] Bun not found. Installing...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ((New-Object System.Net.WebClient).DownloadString('https://bun.sh'))"
    set "PATH=%PATH%;%USERPROFILE%\.bun\bin"
)

:: 3. Clone the Repo
echo.
echo [+] Cloning Files-Host repository...
if not exist "Files-Host" (
    git clone https://github.com
) else (
    echo [v] Folder already exists. Skipping clone.
)

:: 4. Install Dependencies
echo.
echo [+] Installing project dependencies with Bun...
cd Files-Host
call bun install

:: 5. Setup Useful Coding Resources
echo.
echo [+] Creating 'resources.txt' with useful OGFN links...
(
echo Useful OGFN & Coding Resources:
echo -------------------------------
echo Repo: https://github.com
echo Bun Docs: https://bun.sh
echo Node.js Docs: https://nodejs.org
echo Discord.js (if used): https://discord.js.org
) > resources.txt

echo.
echo ==========================================
echo    ALL DONE! YOUR PROJECT IS READY.
echo ==========================================
echo.
echo 1. Open the 'Files-Host' folder.
echo 2. Edit your '.env' file if needed.
echo 3. Run 'bun start' to launch the backend.
echo.
pause
