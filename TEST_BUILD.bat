@echo off
echo ========================================
echo   VERCEL DEPLOYMENT DIAGNOSTIC
echo ========================================
echo.

REM Get project path
set /p PROJECT_PATH="Enter FULL path to rupee-goal-tracker: "

if not exist "%PROJECT_PATH%" (
    echo ERROR: Path does not exist!
    pause
    exit /b
)

echo.
echo Checking project structure...
echo.

REM Check if required files exist
echo [CHECK 1] Looking for public/index.html...
if exist "%PROJECT_PATH%\public\index.html" (
    echo [OK] public/index.html exists
) else (
    echo [ERROR] public/index.html MISSING!
    set MISSING=1
)

echo [CHECK 2] Looking for src/index.js...
if exist "%PROJECT_PATH%\src\index.js" (
    echo [OK] src/index.js exists
) else (
    echo [ERROR] src/index.js MISSING!
    set MISSING=1
)

echo [CHECK 3] Looking for src/App.js...
if exist "%PROJECT_PATH%\src\App.js" (
    echo [OK] src/App.js exists
) else (
    echo [ERROR] src/App.js MISSING!
    set MISSING=1
)

echo [CHECK 4] Looking for src/App.css...
if exist "%PROJECT_PATH%\src\App.css" (
    echo [OK] src/App.css exists
) else (
    echo [ERROR] src/App.css MISSING!
    set MISSING=1
)

echo [CHECK 5] Looking for package.json...
if exist "%PROJECT_PATH%\package.json" (
    echo [OK] package.json exists
) else (
    echo [ERROR] package.json MISSING!
    set MISSING=1
)

echo.
echo ========================================

if defined MISSING (
    echo.
    echo [RESULT] MISSING FILES DETECTED!
    echo.
    echo Please run FIX_VERCEL_ERROR.bat again
    echo and make sure all files are copied.
    echo.
    pause
    exit /b
)

echo [RESULT] All required files found!
echo.
echo ========================================
echo   RUNNING BUILD TEST
echo ========================================
echo.

cd /d "%PROJECT_PATH%"

echo Current directory: %CD%
echo.

echo Installing dependencies...
call npm install

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] npm install failed!
    echo.
    pause
    exit /b
)

echo.
echo ========================================
echo   ATTEMPTING BUILD
echo ========================================
echo.

call npm run build

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ========================================
    echo [ERROR] BUILD FAILED!
    echo ========================================
    echo.
    echo The build failed locally, which means
    echo it will also fail on Vercel.
    echo.
    echo Check the error messages above.
    echo.
    pause
    exit /b
)

echo.
echo ========================================
echo [SUCCESS] BUILD SUCCEEDED!
echo ========================================
echo.
echo Your build folder has been created.
echo.
echo NEXT STEPS:
echo 1. Push to GitHub:
echo    git add .
echo    git commit -m "Fix: Working build"
echo    git push origin main
echo.
echo 2. Vercel will auto-deploy
echo.
echo ========================================
pause
