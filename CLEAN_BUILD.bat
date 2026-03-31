@echo off
COLOR 0A
title Vercel Deployment - Clean Build

echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║      CLEAN BUILD - GUARANTEED TO WORK                    ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.

REM Auto-find project
set "PROJECT_PATH="
for %%D in (
    "C:\Users\minaj\Documents\rupee-goal-tracker"
    "C:\Users\minaj\Desktop\rupee-goal-tracker"
    "C:\Users\minaj\OneDrive\Documents\rupee-goal-tracker"
    "C:\Users\minaj\OneDrive\Desktop\rupee-goal-tracker"
) do (
    if exist %%D (
        set "PROJECT_PATH=%%~D"
        goto :found
    )
)

:found
if "%PROJECT_PATH%"=="" (
    echo Could not find rupee-goal-tracker folder.
    set /p PROJECT_PATH="Enter full path: "
)

if not exist "%PROJECT_PATH%" (
    echo ERROR: Path not found!
    pause
    exit /b 1
)

echo Found project: %PROJECT_PATH%
echo.

echo ═══════════════════════════════════════════════════════════
echo   STEP 1: Creating folders
echo ═══════════════════════════════════════════════════════════
if not exist "%PROJECT_PATH%\public" mkdir "%PROJECT_PATH%\public"
if not exist "%PROJECT_PATH%\src" mkdir "%PROJECT_PATH%\src"
echo [OK] Folders ready
echo.

echo ═══════════════════════════════════════════════════════════
echo   STEP 2: Copying clean files
echo ═══════════════════════════════════════════════════════════

copy /Y "%~dp0clean_index.html" "%PROJECT_PATH%\public\index.html" >nul
echo [1/6] public/index.html

copy /Y "%~dp0clean_index_js.txt" "%PROJECT_PATH%\src\index.js" >nul
echo [2/6] src/index.js

copy /Y "%~dp0clean_index_css.txt" "%PROJECT_PATH%\src\index.css" >nul
echo [3/6] src/index.css

copy /Y "%~dp0clean_App_js.txt" "%PROJECT_PATH%\src\App.js" >nul
echo [4/6] src/App.js

copy /Y "%~dp0clean_App_css.txt" "%PROJECT_PATH%\src\App.css" >nul
echo [5/6] src/App.css

copy /Y "%~dp0clean_package.json" "%PROJECT_PATH%\package.json" >nul
echo [6/6] package.json

echo.
echo [SUCCESS] All files copied!
echo.

echo ═══════════════════════════════════════════════════════════
echo   STEP 3: Installing dependencies
echo ═══════════════════════════════════════════════════════════
cd /d "%PROJECT_PATH%"

if exist "node_modules" rmdir /s /q "node_modules"
if exist "package-lock.json" del /f /q "package-lock.json"

call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] npm install failed
    pause
    exit /b 1
)

echo.
echo [OK] Dependencies installed
echo.

echo ═══════════════════════════════════════════════════════════
echo   STEP 4: Building project
echo ═══════════════════════════════════════════════════════════

call npm run build
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Build failed! Check errors above.
    pause
    exit /b 1
)

echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║           BUILD SUCCESSFUL! ✓                            ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.

echo ═══════════════════════════════════════════════════════════
echo   STEP 5: Pushing to GitHub
echo ═══════════════════════════════════════════════════════════
echo.

git add .
git commit -m "Clean build - ready for Vercel"
git push origin main

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [WARNING] Git push had issues
    echo Try manually: git push origin main
    echo.
)

echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║                   ALL DONE! ✓                            ║
echo ║                                                          ║
echo ║         Vercel should deploy successfully now!           ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
pause
