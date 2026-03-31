@echo off
COLOR 0E
title Fix NPM Start Issue

echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║          FIX NPM START - AUTOMATED REPAIR                ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.

REM Find project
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
    echo Cannot find project automatically.
    set /p PROJECT_PATH="Enter full path to rupee-goal-tracker: "
)

if not exist "%PROJECT_PATH%" (
    echo ERROR: Path not found!
    pause
    exit /b 1
)

echo Found: %PROJECT_PATH%
echo.

cd /d "%PROJECT_PATH%"

echo ══════════════════════════════════════════════════════════
echo   DIAGNOSTIC CHECK
echo ══════════════════════════════════════════════════════════
echo.

echo [CHECK 1] package.json exists?
if exist "package.json" (
    echo [OK] package.json found
    set "PKG_OK=1"
) else (
    echo [ERROR] package.json MISSING!
    set "PKG_OK="
)

echo [CHECK 2] src/App.js exists?
if exist "src\App.js" (
    echo [OK] src/App.js found
    set "APP_OK=1"
) else (
    echo [ERROR] src/App.js MISSING!
    set "APP_OK="
)

echo [CHECK 3] public/index.html exists?
if exist "public\index.html" (
    echo [OK] public/index.html found
    set "HTML_OK=1"
) else (
    echo [ERROR] public/index.html MISSING!
    set "HTML_OK="
)

echo [CHECK 4] node_modules exists?
if exist "node_modules" (
    echo [OK] node_modules found
    set "MODULES_OK=1"
) else (
    echo [WARNING] node_modules not found (will install)
    set "MODULES_OK="
)

echo.

REM Fix missing files
if not defined PKG_OK (
    echo ══════════════════════════════════════════════════════════
    echo   FIXING: Copying package.json
    echo ══════════════════════════════════════════════════════════
    copy /Y "%~dp0clean_package.json" "package.json"
    echo [OK] package.json copied
    echo.
)

if not defined HTML_OK (
    echo ══════════════════════════════════════════════════════════
    echo   FIXING: Copying public/index.html
    echo ══════════════════════════════════════════════════════════
    if not exist "public" mkdir "public"
    copy /Y "%~dp0clean_index.html" "public\index.html"
    echo [OK] public/index.html copied
    echo.
)

if not defined APP_OK (
    echo ══════════════════════════════════════════════════════════
    echo   FIXING: Copying src files
    echo ══════════════════════════════════════════════════════════
    if not exist "src" mkdir "src"
    copy /Y "%~dp0clean_App_js.txt" "src\App.js"
    copy /Y "%~dp0clean_App_css.txt" "src\App.css"
    copy /Y "%~dp0clean_index_js.txt" "src\index.js"
    copy /Y "%~dp0clean_index_css.txt" "src\index.css"
    echo [OK] All src files copied
    echo.
)

echo ══════════════════════════════════════════════════════════
echo   CLEANING OLD INSTALLATION
echo ══════════════════════════════════════════════════════════

if exist "node_modules" (
    echo Removing old node_modules...
    rmdir /s /q "node_modules"
)
if exist "package-lock.json" (
    echo Removing package-lock.json...
    del /f /q "package-lock.json"
)

echo [OK] Cleaned
echo.

echo ══════════════════════════════════════════════════════════
echo   INSTALLING DEPENDENCIES
echo ══════════════════════════════════════════════════════════
echo This may take a few minutes...
echo.

call npm install

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] npm install failed!
    echo.
    echo Try manually:
    echo   cd %PROJECT_PATH%
    echo   npm install
    echo.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] Dependencies installed!
echo.

echo ══════════════════════════════════════════════════════════
echo   TESTING NPM START
echo ══════════════════════════════════════════════════════════
echo.
echo Starting development server...
echo This will open in your browser at http://localhost:3000
echo.
echo Press Ctrl+C to stop the server when done testing.
echo.
pause

start cmd /k npm start

echo.
echo ══════════════════════════════════════════════════════════
echo   DONE!
echo ══════════════════════════════════════════════════════════
echo.
echo If the app opened in your browser, npm start is working!
echo.
echo Next: Push to GitHub for Vercel deployment
echo   git add .
echo   git commit -m "Fix npm start"
echo   git push origin main
echo.
pause
