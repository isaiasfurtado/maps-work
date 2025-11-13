@echo off
echo ========================================
echo    🔧 SWITCHING TO DEVELOPMENT MODE
echo ========================================
echo.

echo 📂 Copying development environment...
if exist .env.dev (
    copy .env.dev .env > nul
    echo ✅ Environment switched to DEVELOPMENT
) else (
    echo ❌ Error: .env.dev not found!
    echo Run this script from project root directory
    pause
    exit /b 1
)

echo.
echo 🔑 Current environment settings:
type .env | findstr "EXPO_PUBLIC_ENVIRONMENT"
echo.

echo 🚀 Ready for development!
echo.
echo 📋 Next steps:
echo    1. Run: npx expo start
echo    2. Check API key in logs
echo    3. Test map functionality
echo.
echo Press any key to continue...
pause > nul