@echo off
REM 🚀 Installation Script for JWT Auth System

echo.
echo ============================================
echo    JWT Authentication System Setup
echo ============================================
echo.

REM Check Node.js version
echo 📍 Checking Node.js installation...
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js not found. Please install Node.js 18+ from https://nodejs.org
    exit /b 1
)

for /f "tokens=*" %%i in ('node -v') do set NODE_VERSION=%%i
echo ✅ Found %NODE_VERSION%

REM Check npm version
echo.
echo 📍 Checking npm installation...
where npm >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ npm not found. Please install npm
    exit /b 1
)

for /f "tokens=*" %%i in ('npm -v') do set NPM_VERSION=%%i
echo ✅ Found npm %NPM_VERSION%

REM Install backend dependencies
echo.
echo 📍 Installing backend dependencies...
cd server
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to install server dependencies
    cd ..
    exit /b 1
)
cd ..
echo ✅ Backend dependencies installed

REM Install frontend dependencies
echo.
echo 📍 Installing frontend dependencies...
cd client
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to install client dependencies
    cd ..
    exit /b 1
)
cd ..
echo ✅ Frontend dependencies installed

echo.
echo ============================================
echo        ✅ Setup Complete!
echo ============================================
echo.
echo Next steps:
echo 1. Run 'npm run dev' to start both servers
echo    OR
echo 2. Run 'npm run server:dev' in Terminal 1
echo 3. Run 'npm run client:dev' in Terminal 2
echo.
echo Demo credentials:
echo   Email: user@example.com
echo   Password: password123
echo.
echo Happy coding! 🎉
echo.
pause
