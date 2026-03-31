@echo off
echo Setting up Savings Tracker...
echo.

REM Create directories
if not exist "public" mkdir public
if not exist "src" mkdir src

REM Move files to correct locations
echo Moving files to correct folders...
move /Y App.js src\App.js 2>nul
move /Y App.css src\App.css 2>nul
move /Y index.js src\index.js 2>nul
move /Y index.css src\index.css 2>nul

REM Create public/index.html
echo Creating public/index.html...
(
echo ^<!DOCTYPE html^>
echo ^<html lang="en"^>
echo   ^<head^>
echo     ^<meta charset="utf-8" /^>
echo     ^<meta name="viewport" content="width=device-width, initial-scale=1" /^>
echo     ^<meta name="theme-color" content="#0f172a" /^>
echo     ^<meta name="description" content="Professional savings tracker to help you reach your financial goals" /^>
echo     ^<title^>Savings Tracker - Reach Your Goals^</title^>
echo   ^</head^>
echo   ^<body^>
echo     ^<noscript^>You need to enable JavaScript to run this app.^</noscript^>
echo     ^<div id="root"^>^</div^>
echo   ^</body^>
echo ^</html^>
) > public\index.html

REM Create .gitignore
echo Creating .gitignore...
(
echo # See https://help.github.com/articles/ignoring-files/ for more about ignoring files.
echo.
echo # dependencies
echo /node_modules
echo /.pnp
echo .pnp.js
echo.
echo # testing
echo /coverage
echo.
echo # production
echo /build
echo.
echo # misc
echo .DS_Store
echo .env.local
echo .env.development.local
echo .env.test.local
echo .env.production.local
echo.
echo npm-debug.log*
echo yarn-debug.log*
echo yarn-error.log*
) > .gitignore

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Install dependencies: npm install
echo 2. Start the app: npm start
echo.
echo The app will open at http://localhost:3000
echo.
pause
