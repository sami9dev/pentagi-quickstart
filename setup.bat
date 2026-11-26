@echo off
setlocal enabledelayedexpansion

echo ========================================================
echo       PentAGI One-Command Setup ^& Launcher (Windows)
echo ========================================================
echo.

:: 1. Check Docker
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Docker is not installed or not in PATH!
    echo Please install Docker Desktop and start it first.
    pause
    exit /b 1
)

:: 2. Check if Docker daemon is running
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Docker daemon is not running!
    echo Please start Docker Desktop and wait until 'Engine running' appears.
    pause
    exit /b 1
)

echo [OK] Docker engine is running.

:: 3. Prepare .env if not exists
if not exist .env (
    if exist .env.example (
        echo [INFO] Creating .env from .env.example...
        copy .env.example .env >nul
    ) else (
        echo [ERROR] Neither .env nor .env.example found!
        pause
        exit /b 1
    )
)

:: 4. Prompt for Gemini API Key if empty
findstr /B /C:"GEMINI_API_KEY=" .env >nul 2>&1
if %errorlevel% equ 0 (
    for /f "tokens=2 delims==" %%A in ('findstr /B /C:"GEMINI_API_KEY=" .env') do set CURRENT_KEY=%%A
    if "!CURRENT_KEY!"=="" (
        echo.
        echo [PROMPT] GEMINI_API_KEY is currently empty in .env.
        set /p USER_KEY="Enter your Gemini API key (or press Enter to skip): "
        if not "!USER_KEY!"=="" (
            powershell -Command "(Get-Content .env) -replace '^GEMINI_API_KEY=.*', 'GEMINI_API_KEY=!USER_KEY!' | Set-Content .env -Encoding UTF8"
            echo [OK] GEMINI_API_KEY updated!
        )
    )
)

:: 5. Ensure DOCKER_HOST is unix:///var/run/docker.sock for Linux container
powershell -Command "(Get-Content .env) -replace 'DOCKER_HOST=npipe:////./pipe/dockerDesktopLinuxEngine', 'DOCKER_HOST=unix:///var/run/docker.sock' | Set-Content .env -Encoding UTF8"

:: 6. Launch PentAGI Stack
echo.
echo [INFO] Starting PentAGI containers with docker compose...
docker compose up -d

echo.
echo ========================================================
echo [SUCCESS] PentAGI is now running!
echo.
echo Open in browser: https://localhost:8443
echo Default Login:   admin@pentagi.com
echo Default Pass:    admin
echo ========================================================
echo.
pause
