@echo off
echo ========================================
echo    🔒 SWITCHING TO PRODUCTION MODE
echo ========================================
echo.

echo 📂 Copying production environment...
if exist .env.prod (
    copy .env.prod .env > nul
    echo ✅ Environment switched to PRODUCTION
) else (
    echo ❌ Error: .env.prod not found!
    echo Run this script from project root directory
    pause
    exit /b 1
)

echo.
echo 🔑 Current environment settings:
type .env | findstr "EXPO_PUBLIC_ENVIRONMENT"
echo.

echo 🚀 Ready for production build!
echo.
echo ⚠️  IMPORTANT REMINDERS:
echo    1. Verify production API key is set
echo    2. Check Google Cloud quotas
echo    3. Ensure SHA certificate matches
echo.
echo 📋 Next steps:
echo    1. Run: npx eas build --platform android --profile production
echo    2. Or: npx expo start --no-dev (for testing)
echo.
echo Press any key to continue...
pause > nul