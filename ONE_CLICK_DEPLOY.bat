@echo off
COLOR 0B
title ONE-CLICK FIX - Deploy to Vercel

echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║     ONE-CLICK FIX - EVERYTHING AUTOMATED                 ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
echo This will:
echo   1. Find your project
echo   2. Copy ALL working files
echo   3. Install dependencies
echo   4. Build locally to test
echo   5. Push to GitHub
echo   6. Trigger Vercel deployment
echo.
echo Press any key to start...
pause >nul

REM Find project automatically
set "PROJECT_PATH="
for %%D in (
    "C:\Users\minaj\Documents\rupee-goal-tracker"
    "C:\Users\minaj\Desktop\rupee-goal-tracker"
    "C:\Users\minaj\OneDrive\Documents\rupee-goal-tracker"
    "C:\Users\minaj\OneDrive\Desktop\rupee-goal-tracker"
    "C:\Users\minaj\rupee-goal-tracker"
) do (
    if exist %%D (
        set "PROJECT_PATH=%%~D"
        goto :found
    )
)

:found
if "%PROJECT_PATH%"=="" (
    echo.
    echo Cannot find rupee-goal-tracker automatically.
    echo.
    set /p PROJECT_PATH="Enter FULL path to your project: "
    echo.
)

if not exist "%PROJECT_PATH%" (
    echo ERROR: Path not found!
    echo.
    pause
    exit /b 1
)

echo ✓ Found: %PROJECT_PATH%
echo.

REM Create folders
echo ══════════════════════════════════════════════════════════
echo   Step 1: Creating folders
echo ══════════════════════════════════════════════════════════
if not exist "%PROJECT_PATH%\public" mkdir "%PROJECT_PATH%\public"
if not exist "%PROJECT_PATH%\src" mkdir "%PROJECT_PATH%\src"
echo ✓ Folders ready
echo.

REM Copy files
echo ══════════════════════════════════════════════════════════
echo   Step 2: Copying working files
echo ══════════════════════════════════════════════════════════

copy /Y "%~dp0clean_index.html" "%PROJECT_PATH%\public\index.html" >nul 2>&1
if exist "%PROJECT_PATH%\public\index.html" (echo ✓ public/index.html) else (echo ✗ public/index.html FAILED)

copy /Y "%~dp0clean_index_js.txt" "%PROJECT_PATH%\src\index.js" >nul 2>&1
if exist "%PROJECT_PATH%\src\index.js" (echo ✓ src/index.js) else (echo ✗ src/index.js FAILED)

copy /Y "%~dp0clean_index_css.txt" "%PROJECT_PATH%\src\index.css" >nul 2>&1
if exist "%PROJECT_PATH%\src\index.css" (echo ✓ src/index.css) else (echo ✗ src/index.css FAILED)

copy /Y "%~dp0clean_App_js.txt" "%PROJECT_PATH%\src\App.js" >nul 2>&1
if exist "%PROJECT_PATH%\src\App.js" (echo ✓ src/App.js) else (echo ✗ src/App.js FAILED)

copy /Y "%~dp0clean_App_css.txt" "%PROJECT_PATH%\src\App.css" >nul 2>&1
if exist "%PROJECT_PATH%\src\App.css" (echo ✓ src/App.css) else (echo ✗ src/App.css FAILED)

copy /Y "%~dp0clean_package.json" "%PROJECT_PATH%\package.json" >nul 2>&1
if exist "%PROJECT_PATH%\package.json" (echo ✓ package.json) else (echo ✗ package.json FAILED)

echo.

REM Change to project directory
cd /d "%PROJECT_PATH%"

REM Clean install
echo ══════════════════════════════════════════════════════════
echo   Step 3: Installing dependencies
echo ══════════════════════════════════════════════════════════
if exist "node_modules" (
    echo Removing old node_modules...
    rmdir /s /q "node_modules" 2>nul
)
if exist "package-lock.json" (
    del /f /q "package-lock.json" 2>nul
)

echo Installing... (this takes 1-2 minutes)
call npm install --silent

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ✗ npm install FAILED!
    echo.
    pause
    exit /b 1
)

echo ✓ Dependencies installed
echo.

REM Test build
echo ══════════════════════════════════════════════════════════
echo   Step 4: Testing build locally
echo ══════════════════════════════════════════════════════════
echo Building... (this takes 30-60 seconds)

call npm run build

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ✗ BUILD FAILED!
    echo.
    echo The build failed locally, so it will fail on Vercel too.
    echo Check the errors above.
    echo.
    pause
    exit /b 1
)

echo.
echo ✓ BUILD SUCCEEDED!
echo.

REM Git operations
echo ══════════════════════════════════════════════════════════
echo   Step 5: Pushing to GitHub
echo ══════════════════════════════════════════════════════════

git add .

echo.
echo Files to commit:
git status --short

echo.
git commit -m "Deploy: Working build with all files"

echo.
echo Pushing to GitHub...
git push origin main

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo WARNING: Git push had issues
    echo.
    echo Try manually:
    echo   cd %PROJECT_PATH%
    echo   git push origin main
    echo.
    pause
    exit /b 0
)

echo ✓ Pushed to GitHub!
echo.

echo ══════════════════════════════════════════════════════════
echo   DONE! ✓
echo ══════════════════════════════════════════════════════════
echo.
echo ✓ All files copied
echo ✓ Dependencies installed
echo ✓ Build succeeded locally
echo ✓ Pushed to GitHub
echo.
echo Vercel will now auto-deploy your app!
echo.
echo Check: https://vercel.com/dashboard
echo.
echo Your app should deploy successfully now! 🎉
echo.
pause
