@echo off
echo ========================================
echo   FIXING VERCEL BUILD ERROR
echo   Missing: public/index.html
echo ========================================
echo.

REM Step 1: Prompt for project path
set /p PROJECT_PATH="Enter the FULL path to your rupee-goal-tracker folder: "

echo.
echo Checking path: %PROJECT_PATH%
echo.

if not exist "%PROJECT_PATH%" (
    echo ERROR: Path does not exist!
    echo Please check the path and try again.
    pause
    exit /b
)

echo Path found! Proceeding with setup...
echo.

REM Step 2: Create folders
echo Creating public and src folders...
if not exist "%PROJECT_PATH%\public" mkdir "%PROJECT_PATH%\public"
if not exist "%PROJECT_PATH%\src" mkdir "%PROJECT_PATH%\src"

REM Step 3: Copy files
echo.
echo Copying files...
echo.

echo [1/8] Copying public/index.html...
copy /Y "public_index.html" "%PROJECT_PATH%\public\index.html"

echo [2/8] Copying src/index.js...
copy /Y "src_index.js" "%PROJECT_PATH%\src\index.js"

echo [3/8] Copying src/index.css...
copy /Y "src_index.css" "%PROJECT_PATH%\src\index.css"

echo [4/8] Copying src/App.js...
copy /Y "src_App.js" "%PROJECT_PATH%\src\App.js"

echo [5/8] Copying src/App.css...
copy /Y "src_App.css" "%PROJECT_PATH%\src\App.css"

echo [6/8] Copying package.json...
copy /Y "new_package.json" "%PROJECT_PATH%\package.json"

echo [7/8] Copying .gitignore...
copy /Y "new_gitignore.txt" "%PROJECT_PATH%\.gitignore"

echo [8/8] Copying README.md...
copy /Y "new_README.md" "%PROJECT_PATH%\README.md"

echo.
echo ========================================
echo   FILES COPIED SUCCESSFULLY!
echo ========================================
echo.
echo NEXT STEPS:
echo.
echo 1. Open terminal in: %PROJECT_PATH%
echo 2. Run: npm install
echo 3. Run: npm run build
echo 4. If successful, run: git add .
echo 5. Run: git commit -m "Fix: Add missing files"
echo 6. Run: git push origin main
echo.
echo Vercel will auto-deploy!
echo.
echo ========================================
pause
