@echo off
REM 🚀 SCRIPT DE PREPARAÇÃO PARA SCREENSHOTS (Windows)
REM Automatiza a preparação do Maps Work App para captura de screenshots

echo 🌍 ===== MAPS WORK - PREPARAÇÃO PARA SCREENSHOTS =====
echo.

REM Verificar dependências
echo 🔍 Verificando dependências...

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.js não encontrado. Instale Node.js 18+ primeiro.
    pause
    exit /b 1
)

where npm >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ NPM não encontrado. Instale Node.js com NPM.
    pause
    exit /b 1
)

for /f %%i in ('node --version') do echo ✅ Node.js %%i encontrado
for /f %%i in ('npm --version') do echo ✅ NPM %%i encontrado
echo.

REM Verificar se está na pasta correta
if not exist "package.json" (
    echo ❌ Arquivo package.json não encontrado.
    echo    Execute este script na pasta raiz do projeto Maps Work.
    pause
    exit /b 1
)

findstr /C:"maps-work" package.json >nul
if %errorlevel% neq 0 (
    echo ⚠️  Aviso: Parece que você não está na pasta do Maps Work.
    echo    Tem certeza que está no diretório correto?
    set /p continue="   Continuar mesmo assim? (y/N): "
    if /i not "!continue!"=="y" exit /b 1
)

echo ✅ Pasta do projeto Maps Work identificada
echo.

REM Limpar cache e dependências
echo 🧹 Limpando cache e atualizando dependências...

echo   → Limpando cache do NPM...
npm cache clean --force

echo   → Limpando node_modules...
if exist node_modules rmdir /s /q node_modules

echo   → Reinstalando dependências...
npm install

echo ✅ Cache limpo e dependências atualizadas
echo.

REM Verificar arquivos essenciais
echo 🔍 Verificando arquivos essenciais...

set files=app.json "app\screens\mapscreen.tsx" "components\listaMarcadores.tsx" APP_USER_GUIDE.md SCREENSHOT_GUIDE.md PRESENTATION_TEMPLATE.md

for %%f in (%files%) do (
    if exist "%%~f" (
        echo   ✅ %%~f
    ) else (
        echo   ❌ %%~f ^(FALTANDO^)
    )
)

echo.

REM Verificar configuração do app.json
echo 🔧 Verificando configuração do app.json...

findstr /C:"orientation.*default" app.json >nul
if %errorlevel% equ 0 (
    echo   ✅ Orientação configurada como 'default'
) else (
    echo   ⚠️  Orientação não está como 'default'
    echo      Screenshots do layout responsivo podem não funcionar
)

findstr /C:"expo-screen-orientation" package.json >nul
if %errorlevel% equ 0 (
    echo   ✅ expo-screen-orientation instalado
) else (
    echo   ⚠️  expo-screen-orientation não encontrado
    echo      Instalando agora...
    npx expo install expo-screen-orientation
)

echo.

REM Preparar pastas para screenshots
echo 📁 Preparando estrutura de pastas para screenshots...

if not exist screenshots mkdir screenshots
if not exist screenshots\01_initial mkdir screenshots\01_initial
if not exist screenshots\02_forms mkdir screenshots\02_forms
if not exist screenshots\03_markers mkdir screenshots\03_markers
if not exist screenshots\04_views mkdir screenshots\04_views
if not exist screenshots\05_responsive mkdir screenshots\05_responsive
if not exist screenshots\06_actions mkdir screenshots\06_actions

echo   ✅ Pastas criadas:
echo      screenshots\01_initial\ - Telas iniciais
echo      screenshots\02_forms\ - Formulários
echo      screenshots\03_markers\ - Marcadores
echo      screenshots\04_views\ - Visualizações
echo      screenshots\05_responsive\ - Layout responsivo
echo      screenshots\06_actions\ - Ações do usuário
echo.

REM Verificar TypeScript
echo 🔍 Verificando TypeScript...
npx tsc --noEmit
if %errorlevel% equ 0 (
    echo   ✅ Compilação TypeScript bem sucedida
) else (
    echo   ❌ Erros de TypeScript encontrados
    echo      Corrija os erros antes de capturar screenshots
    pause
    exit /b 1
)

echo.

REM Preparar instruções para o usuário
echo 📋 ===== INSTRUÇÕES PARA CAPTURA =====
echo.
echo 1. 🚀 EXECUTAR O APP:
echo    Execute em um terminal separado:
echo    → npx expo start --clear
echo    → Ou: npm start
echo.
echo 2. 📱 CONFIGURAR DISPOSITIVO:
echo    → Ative auto-rotate no dispositivo
echo    → Configure brilho máximo
echo    → Desative notificações temporariamente
echo    → Use resolução 1080p+ se possível
echo.
echo 3. 📸 CAPTURAR SCREENSHOTS:
echo    → Siga o roteiro em SCREENSHOT_GUIDE.md
echo    → Capture 15 screenshots principais
echo    → Salve na pasta screenshots\ com nomes corretos
echo.
echo 4. 🎨 CRIAR APRESENTAÇÃO:
echo    → Use PRESENTATION_TEMPLATE.md como base
echo    → Adicione os screenshots capturados
echo    → Exporte para PowerPoint/PDF
echo.

REM Verificar se o Expo CLI está atualizado
echo 🔄 Verificando versão do Expo CLI...
for /f "tokens=*" %%i in ('npx expo --version 2^>nul') do set EXPO_VERSION=%%i
if "%EXPO_VERSION%"=="" (
    echo   → Expo CLI: não instalado
    echo   ⚠️  Expo CLI não instalado globalmente
    echo      Usando npx expo ^(recomendado^)
) else (
    echo   → Expo CLI: %EXPO_VERSION%
)

echo.

REM Resumo final
echo ✨ ===== RESUMO FINAL =====
echo ✅ Projeto preparado para captura de screenshots
echo ✅ Dependências atualizadas e verificadas
echo ✅ Estrutura de pastas criada
echo ✅ Configurações validadas
echo.
echo 🎯 PRÓXIMOS PASSOS:
echo 1. Execute: npx expo start --clear
echo 2. Abra o app no dispositivo/emulador
echo 3. Siga o roteiro em SCREENSHOT_GUIDE.md
echo 4. Capture todos os screenshots necessários
echo 5. Use PRESENTATION_TEMPLATE.md para criar apresentação
echo.
echo 📖 DOCUMENTAÇÃO DISPONÍVEL:
echo → APP_USER_GUIDE.md - Guia completo do usuário
echo → SCREENSHOT_GUIDE.md - Roteiro de capturas
echo → PRESENTATION_TEMPLATE.md - Template da apresentação
echo → ORIENTATION_FIX_REPORT.md - Detalhes técnicos
echo.
echo 🚀 Boa sorte com os screenshots! 📸

pause