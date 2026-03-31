@echo off
echo ========================================
echo CREATING PROPER PROJECT STRUCTURE
echo ========================================
echo.

cd "C:\Users\minaj\OneDrive\Desktop\minaj Fin"

REM Check if project exists
if exist "rupee-goal-tracker" (
    echo Project folder exists!
) else (
    echo Creating new React project...
    call npx create-react-app rupee-goal-tracker
)

echo.
echo ========================================
echo COPYING FILES TO PROJECT
echo ========================================
echo.

REM Copy all files
copy /Y "clean_index.html" "rupee-goal-tracker\public\index.html"
copy /Y "clean_package.json" "rupee-goal-tracker\package.json"
copy /Y "clean_index_js.txt" "rupee-goal-tracker\src\index.js"
copy /Y "clean_index_css.txt" "rupee-goal-tracker\src\index.css"
copy /Y "clean_App_js.txt" "rupee-goal-tracker\src\App.js"
copy /Y "clean_App_css.txt" "rupee-goal-tracker\src\App.css"

echo.
echo ========================================
echo INSTALLING DEPENDENCIES
echo ========================================
echo.

cd rupee-goal-tracker
call npm install

echo.
echo ========================================
echo TESTING BUILD
echo ========================================
echo.

call npm run build

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo Now let's push to GitHub...
    echo.
    
    REM Initialize git if needed
    if not exist ".git" (
        git init
        git add .
        git commit -m "Initial commit - Savings Tracker App"
    ) else (
        git add .
        git commit -m "Fix deployment - complete working app"
    )
    
    echo.
    echo ========================================
    echo READY TO PUSH!
    echo ========================================
    echo.
    echo Do you want to push to GitHub now? (Y/N)
    set /p PUSH_CHOICE=
    
    if /I "%PUSH_CHOICE%"=="Y" (
        echo.
        echo Enter your GitHub repository URL:
        echo Example: https://github.com/yourusername/rupee-goal-tracker.git
        set /p REPO_URL=
        
        git remote remove origin 2>nul
        git remote add origin %REPO_URL%
        git branch -M main
        git push -u origin main --force
        
        echo.
        echo ========================================
        echo PUSHED TO GITHUB!
        echo ========================================
        echo.
        echo Vercel will auto-deploy in a few minutes!
        echo Check your Vercel dashboard.
    )
) else (
    echo.
    echo ========================================
    echo BUILD FAILED!
    echo ========================================
    echo Check the error messages above.
)

echo.
echo Press any key to exit...
pause >nul
