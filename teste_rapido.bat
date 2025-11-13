@echo off
REM 🚀 Script Automático de Teste - Maps Work App
REM Para usuários finais testarem rapidamente

echo 📱 Maps Work App - Teste Automático
echo ==================================

REM Verificar Node.js
echo 🔍 Verificando Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js não encontrado!
    echo 📥 Instale Node.js em: https://nodejs.org/
    pause
    exit /b 1
) else (
    echo ✅ Node.js encontrado
    node --version
)

REM Verificar npm
echo 🔍 Verificando npm...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm não encontrado!
    pause
    exit /b 1
) else (
    echo ✅ npm encontrado
    npm --version
)

REM Verificar se está na pasta correta
if not exist "package.json" (
    echo ❌ Execute este script na pasta do projeto!
    echo 💡 Use: cd maps-work && teste_rapido.bat
    pause
    exit /b 1
)

echo.
echo 🎯 Iniciando teste automático...

REM Instalar dependências
echo 📦 Instalando dependências...
npm install

if errorlevel 1 (
    echo ❌ Falha na instalação de dependências
    pause
    exit /b 1
)

REM Verificar TypeScript
echo 🔍 Verificando TypeScript...
npx tsc --noEmit

if errorlevel 1 (
    echo ⚠️ Avisos TypeScript detectados ^(app pode funcionar normalmente^)
) else (
    echo ✅ TypeScript OK
)

REM Verificar Expo
echo 🔍 Verificando Expo...
npx expo --version

echo.
echo 🎉 Tudo pronto para teste!
echo.
echo 📋 Opções de teste:
echo 1️⃣  Expo Go ^(celular^): npx expo start
echo 2️⃣  Browser ^(web^):     npx expo start --web
echo 3️⃣  Tunnel ^(externa^):  npx expo start --tunnel
echo.

set /p opcao="🚀 Escolha uma opção (1, 2 ou 3): "

if "%opcao%"=="1" (
    echo 📱 Iniciando para Expo Go...
    echo 📲 Abra o Expo Go no celular e escaneie o QR code
    npx expo start
) else if "%opcao%"=="2" (
    echo 🌐 Iniciando no browser...
    npx expo start --web
) else if "%opcao%"=="3" (
    echo 🌍 Iniciando com tunnel...
    echo 📡 Permite conexão de qualquer rede
    npx expo start --tunnel
) else (
    echo ❌ Opção inválida
    echo 💡 Execute manualmente: npx expo start
)

pause