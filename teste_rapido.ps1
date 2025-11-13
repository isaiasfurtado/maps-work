# 🚀 Script PowerShell para Maps Work App
# Versão PowerShell do teste automático

# Verificar política de execução
Write-Host "🔍 Verificando política de execução..." -ForegroundColor Cyan
$policy = Get-ExecutionPolicy -Scope CurrentUser
Write-Host "📋 Política atual: $policy" -ForegroundColor Yellow

if ($policy -eq "Restricted") {
    Write-Host "⚠️ Scripts estão desabilitados!" -ForegroundColor Red
    Write-Host "💡 Para habilitar, execute como Admin:" -ForegroundColor Yellow
    Write-Host "   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser" -ForegroundColor Green
    Write-Host ""
    Read-Host "Pressione Enter para continuar mesmo assim..."
}

Write-Host ""
Write-Host "📱 Maps Work App - Teste Automático" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green

# Verificar Node.js
Write-Host "🔍 Verificando Node.js..." -ForegroundColor Cyan
try {
    $nodeVersion = node --version
    Write-Host "✅ Node.js encontrado: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js não encontrado!" -ForegroundColor Red
    Write-Host "📥 Instale Node.js em: https://nodejs.org/" -ForegroundColor Yellow
    Read-Host "Pressione Enter para sair..."
    exit 1
}

# Verificar npm
Write-Host "🔍 Verificando npm..." -ForegroundColor Cyan
try {
    $npmVersion = npm --version
    Write-Host "✅ npm encontrado: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ npm não encontrado!" -ForegroundColor Red
    Read-Host "Pressione Enter para sair..."
    exit 1
}

# Verificar se está na pasta correta
if (!(Test-Path "package.json")) {
    Write-Host "❌ Execute este script na pasta do projeto!" -ForegroundColor Red
    Write-Host "💡 Use: cd maps-work; .\teste_rapido.ps1" -ForegroundColor Yellow
    Read-Host "Pressione Enter para sair..."
    exit 1
}

Write-Host ""
Write-Host "🎯 Iniciando teste automático..." -ForegroundColor Green

# Instalar dependências
Write-Host "📦 Instalando dependências..." -ForegroundColor Cyan
try {
    npm install
    if ($LASTEXITCODE -ne 0) { throw "Falha na instalação" }
    Write-Host "✅ Dependências instaladas com sucesso!" -ForegroundColor Green
} catch {
    Write-Host "❌ Falha na instalação de dependências" -ForegroundColor Red
    Read-Host "Pressione Enter para sair..."
    exit 1
}

# Verificar TypeScript
Write-Host "🔍 Verificando TypeScript..." -ForegroundColor Cyan
try {
    npx tsc --noEmit
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ TypeScript OK" -ForegroundColor Green
    } else {
        Write-Host "⚠️ Avisos TypeScript detectados (app pode funcionar normalmente)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "⚠️ Verificação TypeScript falhou (app pode funcionar normalmente)" -ForegroundColor Yellow
}

# Verificar Expo
Write-Host "🔍 Verificando Expo..." -ForegroundColor Cyan
try {
    $expoVersion = npx expo --version
    Write-Host "✅ Expo CLI: $expoVersion" -ForegroundColor Green
} catch {
    Write-Host "⚠️ Expo CLI não encontrado, mas pode funcionar" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "🎉 Tudo pronto para teste!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Opções de teste:" -ForegroundColor Cyan
Write-Host "1️⃣  Expo Go (celular): npx expo start" -ForegroundColor White
Write-Host "2️⃣  Browser (web):     npx expo start --web" -ForegroundColor White  
Write-Host "3️⃣  Tunnel (externa):  npx expo start --tunnel" -ForegroundColor White
Write-Host ""

$opcao = Read-Host "🚀 Escolha uma opção (1, 2 ou 3)"

switch ($opcao) {
    "1" {
        Write-Host "📱 Iniciando para Expo Go..." -ForegroundColor Green
        Write-Host "📲 Abra o Expo Go no celular e escaneie o QR code" -ForegroundColor Yellow
        npx expo start
    }
    "2" {
        Write-Host "🌐 Iniciando no browser..." -ForegroundColor Green
        npx expo start --web
    }
    "3" {
        Write-Host "🌍 Iniciando com tunnel..." -ForegroundColor Green
        Write-Host "📡 Permite conexão de qualquer rede" -ForegroundColor Yellow
        npx expo start --tunnel
    }
    default {
        Write-Host "❌ Opção inválida" -ForegroundColor Red
        Write-Host "💡 Execute manualmente: npx expo start" -ForegroundColor Yellow
    }
}