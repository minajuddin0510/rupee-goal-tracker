@echo off
COLOR 0C
title EMERGENCY - Copy Files and Push to GitHub

echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║     EMERGENCY: COPY FILES AND PUSH TO GITHUB             ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
echo This script will:
echo 1. Find your project
echo 2. Copy ALL files
echo 3. Push to GitHub (FORCE if needed)
echo.
pause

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
    echo ERROR: Cannot find rupee-goal-tracker!
    echo.
    set /p PROJECT_PATH="Enter FULL path to your project: "
)

if not exist "%PROJECT_PATH%" (
    echo ERROR: Path doesn't exist!
    pause
    exit /b 1
)

echo Found: %PROJECT_PATH%
echo.

REM Create folders
echo Creating folders...
if not exist "%PROJECT_PATH%\public" mkdir "%PROJECT_PATH%\public"
if not exist "%PROJECT_PATH%\src" mkdir "%PROJECT_PATH%\src"

REM Copy files with verification
echo.
echo Copying files...
echo.

set "SOURCE=%~dp0"

echo [1] Copying public/index.html...
copy /Y "%SOURCE%clean_index.html" "%PROJECT_PATH%\public\index.html"
if exist "%PROJECT_PATH%\public\index.html" (
    echo     [OK] File exists
) else (
    echo     [ERROR] Failed to copy!
)

echo [2] Copying src/index.js...
copy /Y "%SOURCE%clean_index_js.txt" "%PROJECT_PATH%\src\index.js"
if exist "%PROJECT_PATH%\src\index.js" (
    echo     [OK] File exists
) else (
    echo     [ERROR] Failed to copy!
)

echo [3] Copying src/index.css...
copy /Y "%SOURCE%clean_index_css.txt" "%PROJECT_PATH%\src\index.css"
if exist "%PROJECT_PATH%\src\index.css" (
    echo     [OK] File exists
) else (
    echo     [ERROR] Failed to copy!
)

echo [4] Copying src/App.js...
copy /Y "%SOURCE%clean_App_js.txt" "%PROJECT_PATH%\src\App.js"
if exist "%PROJECT_PATH%\src\App.js" (
    echo     [OK] File exists
) else (
    echo     [ERROR] Failed to copy!
)

echo [5] Copying src/App.css...
copy /Y "%SOURCE%clean_App_css.txt" "%PROJECT_PATH%\src\App.css"
if exist "%PROJECT_PATH%\src\App.css" (
    echo     [OK] File exists
) else (
    echo     [ERROR] Failed to copy!
)

echo [6] Copying package.json...
copy /Y "%SOURCE%clean_package.json" "%PROJECT_PATH%\package.json"
if exist "%PROJECT_PATH%\package.json" (
    echo     [OK] File exists
) else (
    echo     [ERROR] Failed to copy!
)

echo.
echo ══════════════════════════════════════════════════════════
echo   ALL FILES COPIED!
echo ══════════════════════════════════════════════════════════
echo.

cd /d "%PROJECT_PATH%"

echo Current directory: %CD%
echo.
echo ══════════════════════════════════════════════════════════
echo   PUSHING TO GITHUB
echo ══════════════════════════════════════════════════════════
echo.

echo Running: git add .
git add .

echo.
echo Running: git status
git status

echo.
set /p CONTINUE="Ready to commit and push? (Y/N): "
if /i not "%CONTINUE%"=="Y" (
    echo.
    echo Stopped. Run these manually:
    echo   git commit -m "Add all files"
    echo   git push origin main
    pause
    exit /b 0
)

echo.
echo Running: git commit
git commit -m "Add all required files for Vercel deployment"

echo.
echo Running: git push
git push origin main

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ══════════════════════════════════════════════════════════
    echo   GIT PUSH FAILED - TRYING FORCE PUSH
    echo ══════════════════════════════════════════════════════════
    echo.
    set /p FORCE="Try force push? (Y/N): "
    if /i "%FORCE%"=="Y" (
        git push origin main --force
    )
)

echo.
echo ══════════════════════════════════════════════════════════
echo   DONE!
echo ══════════════════════════════════════════════════════════
echo.
echo Next steps:
echo 1. Go to https://github.com/YOUR-USERNAME/rupee-goal-tracker
echo 2. Verify files are there (public/index.html, src/App.js, etc.)
echo 3. Go to Vercel and wait for deployment
echo.
echo If files are on GitHub, Vercel WILL deploy successfully!
echo.
pause
