#!/bin/bash

# 🚀 Script Automático de Teste - Maps Work App
# Para usuários finais testarem rapidamente

echo "📱 Maps Work App - Teste Automático"
echo "=================================="

# Verificar Node.js
echo "🔍 Verificando Node.js..."
if command -v node &> /dev/null; then
    echo "✅ Node.js encontrado: $(node --version)"
else
    echo "❌ Node.js não encontrado!"
    echo "📥 Instale Node.js em: https://nodejs.org/"
    exit 1
fi

# Verificar npm
echo "🔍 Verificando npm..."
if command -v npm &> /dev/null; then
    echo "✅ npm encontrado: $(npm --version)"
else
    echo "❌ npm não encontrado!"
    exit 1
fi

# Verificar se está na pasta correta
if [ ! -f "package.json" ]; then
    echo "❌ Execute este script na pasta do projeto!"
    echo "💡 Use: cd maps-work && ./teste_rapido.sh"
    exit 1
fi

echo ""
echo "🎯 Iniciando teste automático..."

# Instalar dependências
echo "📦 Instalando dependências..."
npm install

if [ $? -ne 0 ]; then
    echo "❌ Falha na instalação de dependências"
    exit 1
fi

# Verificar TypeScript
echo "🔍 Verificando TypeScript..."
npx tsc --noEmit

if [ $? -ne 0 ]; then
    echo "⚠️ Avisos TypeScript detectados (app pode funcionar normalmente)"
else
    echo "✅ TypeScript OK"
fi

# Verificar Expo
echo "🔍 Verificando Expo..."
npx expo --version

echo ""
echo "🎉 Tudo pronto para teste!"
echo ""
echo "📋 Opções de teste:"
echo "1️⃣  Expo Go (celular): npx expo start"
echo "2️⃣  Browser (web):     npx expo start --web"
echo "3️⃣  Tunnel (externa):  npx expo start --tunnel"
echo ""

read -p "🚀 Escolha uma opção (1, 2 ou 3): " opcao

case $opcao in
    1)
        echo "📱 Iniciando para Expo Go..."
        echo "📲 Abra o Expo Go no celular e escaneie o QR code"
        npx expo start
        ;;
    2)
        echo "🌐 Iniciando no browser..."
        npx expo start --web
        ;;
    3)
        echo "🌍 Iniciando com tunnel..."
        echo "📡 Permite conexão de qualquer rede"
        npx expo start --tunnel
        ;;
    *)
        echo "❌ Opção inválida"
        echo "💡 Execute manualmente: npx expo start"
        ;;
esac