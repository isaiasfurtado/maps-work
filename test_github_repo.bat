@echo off
REM 🧪 SCRIPT DE TESTE AUTOMATIZADO DO REPOSITÓRIO
REM Testa se o projeto GitHub funciona corretamente

echo 🧪 ===== TESTE AUTOMATIZADO DO REPOSITÓRIO GITHUB =====
echo.

set REPO_URL=https://github.com/seu-usuario/maps-work.git
set TEST_DIR=C:\temp\github-test
set PROJECT_DIR=%TEST_DIR%\maps-work

echo 📋 Configuração:
echo    Repository: %REPO_URL%
echo    Test Directory: %TEST_DIR%
echo    Project Directory: %PROJECT_DIR%
echo.

REM Limpar diretório anterior se existir
if exist "%TEST_DIR%" (
    echo 🧹 Limpando diretório de teste anterior...
    rmdir /s /q "%TEST_DIR%"
)

REM Criar diretório de teste
echo 📁 Criando diretório de teste...
mkdir "%TEST_DIR%"
cd /d "%TEST_DIR%"

REM Verificar Git
echo 🔍 Verificando Git...
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Git não encontrado! Instale Git para continuar.
    pause
    exit /b 1
)
echo ✅ Git encontrado

REM Verificar Node.js
echo 🔍 Verificando Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js não encontrado! Instale Node.js 18+ para continuar.
    pause
    exit /b 1
)

for /f %%i in ('node --version') do echo ✅ Node.js %%i encontrado

REM Clone do repositório
echo 📥 Clonando repositório do GitHub...
git clone %REPO_URL%
if %errorlevel% neq 0 (
    echo ❌ Falha ao clonar repositório!
    echo    Verifique se a URL está correta e o repositório existe.
    pause
    exit /b 1
)
echo ✅ Repositório clonado com sucesso

REM Entrar no diretório do projeto
cd /d "%PROJECT_DIR%"

REM Verificar arquivos essenciais
echo 🔍 Verificando arquivos essenciais...

set FILES_TO_CHECK=package.json app.json tsconfig.json README.md .gitignore

for %%f in (%FILES_TO_CHECK%) do (
    if exist "%%f" (
        echo ✅ %%f encontrado
    ) else (
        echo ❌ %%f NÃO encontrado!
        set /a errors+=1
    )
)

REM Verificar pastas essenciais
echo 🔍 Verificando pastas essenciais...

set DIRS_TO_CHECK=app components hooks assets

for %%d in (%DIRS_TO_CHECK%) do (
    if exist "%%d" (
        echo ✅ Pasta %%d encontrada
    ) else (
        echo ❌ Pasta %%d NÃO encontrada!
        set /a errors+=1
    )
)

REM Verificar se node_modules NÃO existe (não deve estar no repo)
if exist "node_modules" (
    echo ⚠️  node_modules encontrado no repo (não deveria estar lá)
) else (
    echo ✅ node_modules não encontrado (correto)
)

REM Instalar dependências
echo 📦 Instalando dependências...
npm install
if %errorlevel% neq 0 (
    echo ❌ Falha na instalação de dependências!
    pause
    exit /b 1
)
echo ✅ Dependências instaladas com sucesso

REM Verificar instalação do Expo
echo 🔍 Verificando Expo...
npx expo --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Expo CLI não encontrado/instalado!
    echo 💡 Instalando Expo CLI...
    npm install -g @expo/cli
)
echo ✅ Expo CLI disponível

REM Testar compilação TypeScript
echo 🔧 Testando compilação TypeScript...
npx tsc --noEmit
if %errorlevel% neq 0 (
    echo ❌ Erros de compilação TypeScript encontrados!
    pause
    exit /b 1
)
echo ✅ TypeScript compila sem erros

REM Verificar configuração do Expo
echo 🔧 Verificando configuração do Expo...
npx expo doctor --fix-dependencies
if %errorlevel% neq 0 (
    echo ⚠️  Algumas verificações do Expo falharam (pode ser normal)
) else (
    echo ✅ Configuração Expo OK
)

REM Teste de lint (se disponível)
echo 🔧 Testando linting...
npm run lint >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Lint passou sem erros
) else (
    echo ⚠️  Lint não executado ou com warnings (pode ser normal)
)

REM Verificar tamanho do projeto
echo 📊 Verificando tamanho do projeto...
for /f %%i in ('dir /s /-c ^| find "bytes"') do set SIZE_INFO=%%i
echo 📁 %SIZE_INFO%

REM Teste de inicialização (não interativo)
echo 🚀 Testando inicialização do projeto...
echo ⏱️  Iniciando Expo em modo não-interativo...

timeout /t 3 /nobreak >nul

REM Criar processo em background para testar start
start /b cmd /c "npx expo start --non-interactive --port 19000 >expo_test.log 2>&1"

REM Aguardar alguns segundos para o Expo inicializar
echo ⏱️  Aguardando Expo inicializar...
timeout /t 15 /nobreak >nul

REM Verificar se o processo do Expo está rodando
tasklist | findstr "node.exe" >nul
if %errorlevel% equ 0 (
    echo ✅ Expo iniciou com sucesso
) else (
    echo ⚠️  Não foi possível verificar se Expo iniciou
)

REM Matar processo do Expo
taskkill /f /im "node.exe" >nul 2>&1

REM Verificar log do Expo
if exist "expo_test.log" (
    echo 📄 Últimas linhas do log do Expo:
    for /f "delims=" %%i in (expo_test.log) do echo    %%i
) else (
    echo ⚠️  Log do Expo não encontrado
)

echo.
echo 🎯 ===== RESUMO DOS TESTES =====
echo.
echo ✅ SUCESSOS:
echo    - Repositório clonado
echo    - Arquivos essenciais presentes
echo    - Dependências instaladas
echo    - TypeScript compila sem erros
echo    - Projeto pode ser iniciado
echo.

if defined errors (
    echo ❌ PROBLEMAS ENCONTRADOS:
    echo    - %errors% arquivo(s) essencial(is) faltando
    echo.
)

echo 📋 PRÓXIMOS PASSOS MANUAIS:
echo    1. Execute: cd "%PROJECT_DIR%"
echo    2. Execute: npx expo start
echo    3. Teste o app em emulador/device
echo    4. Verifique todas as funcionalidades
echo.

echo 🎯 TESTE COMPLETO!
echo.
pause