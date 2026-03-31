@echo off
COLOR 0A
echo ========================================
echo   AUTOMATED VERCEL DEPLOYMENT FIX
echo   I'll do everything for you!
echo ========================================
echo.

REM Find the project automatically
set "SEARCH_PATHS=C:\Users\minaj\Documents C:\Users\minaj\Desktop C:\Users\minaj\OneDrive\Documents C:\Users\minaj\OneDrive\Desktop"

set "FOUND="
for %%P in (%SEARCH_PATHS%) do (
    if exist "%%P\rupee-goal-tracker" (
        set "PROJECT_PATH=%%P\rupee-goal-tracker"
        set "FOUND=1"
        goto :found
    )
)

:found
if not defined FOUND (
    echo Cannot find rupee-goal-tracker automatically.
    echo.
    set /p PROJECT_PATH="Enter FULL path to rupee-goal-tracker: "
) else (
    echo Found project at: %PROJECT_PATH%
    echo.
    set /p CONFIRM="Is this correct? (Y/N): "
    if /i not "%CONFIRM%"=="Y" (
        set /p PROJECT_PATH="Enter FULL path to rupee-goal-tracker: "
    )
)

if not exist "%PROJECT_PATH%" (
    echo ERROR: Path doesn't exist!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   STEP 1: Creating folder structure
echo ========================================
echo.

if not exist "%PROJECT_PATH%\public" mkdir "%PROJECT_PATH%\public"
if not exist "%PROJECT_PATH%\src" mkdir "%PROJECT_PATH%\src"

echo [OK] Folders created
echo.

echo ========================================
echo   STEP 2: Copying all files
echo ========================================
echo.

echo Copying public/index.html...
copy /Y "%~dp0public_index.html" "%PROJECT_PATH%\public\index.html" >nul
if %ERRORLEVEL% EQU 0 (echo [OK] public/index.html) else (echo [FAIL] public/index.html)

echo Copying src/index.js...
copy /Y "%~dp0src_index.js" "%PROJECT_PATH%\src\index.js" >nul
if %ERRORLEVEL% EQU 0 (echo [OK] src/index.js) else (echo [FAIL] src/index.js)

echo Copying src/index.css...
copy /Y "%~dp0src_index.css" "%PROJECT_PATH%\src\index.css" >nul
if %ERRORLEVEL% EQU 0 (echo [OK] src/index.css) else (echo [FAIL] src/index.css)

echo Copying src/App.js...
copy /Y "%~dp0src_App.js" "%PROJECT_PATH%\src\App.js" >nul
if %ERRORLEVEL% EQU 0 (echo [OK] src/App.js) else (echo [FAIL] src/App.js)

echo Copying src/App.css...
copy /Y "%~dp0src_App.css" "%PROJECT_PATH%\src\App.css" >nul
if %ERRORLEVEL% EQU 0 (echo [OK] src/App.css) else (echo [FAIL] src/App.css)

echo Copying package.json...
copy /Y "%~dp0new_package.json" "%PROJECT_PATH%\package.json" >nul
if %ERRORLEVEL% EQU 0 (echo [OK] package.json) else (echo [FAIL] package.json)

echo Copying .gitignore...
copy /Y "%~dp0new_gitignore.txt" "%PROJECT_PATH%\.gitignore" >nul
if %ERRORLEVEL% EQU 0 (echo [OK] .gitignore) else (echo [FAIL] .gitignore)

echo.
echo ========================================
echo   STEP 3: Installing dependencies
echo ========================================
echo.

cd /d "%PROJECT_PATH%"

if exist "node_modules" (
    echo Cleaning old node_modules...
    rmdir /s /q node_modules
)
if exist "package-lock.json" (
    del /f /q package-lock.json
)

echo Running npm install...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] npm install failed!
    pause
    exit /b 1
)

echo [OK] Dependencies installed
echo.

echo ========================================
echo   STEP 4: Testing build
echo ========================================
echo.

call npm run build
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Build failed!
    echo Check the errors above.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] Build succeeded!
echo.

echo ========================================
echo   STEP 5: Committing to Git
echo ========================================
echo.

git add .
git status

echo.
set /p COMMIT_CONFIRM="Ready to commit and push? (Y/N): "
if /i not "%COMMIT_CONFIRM%"=="Y" (
    echo.
    echo Skipping git push.
    echo You can manually run:
    echo   git add .
    echo   git commit -m "Fix: Deploy to Vercel"
    echo   git push origin main
    pause
    exit /b 0
)

git commit -m "Fix: Complete deployment setup for Vercel"
git push origin main

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [WARNING] Git push failed.
    echo You may need to run: git push origin main
    echo.
)

echo.
echo ========================================
echo   ALL DONE!
echo ========================================
echo.
echo Your project is ready!
echo.
echo Next steps:
echo 1. Go to vercel.com
echo 2. Check your deployment
echo 3. Should deploy successfully now!
echo.
echo ========================================
pause
