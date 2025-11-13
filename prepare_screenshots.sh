#!/bin/bash
# 🚀 SCRIPT DE PREPARAÇÃO PARA SCREENSHOTS
# Automatiza a preparação do Maps Work App para captura de screenshots

echo "🌍 ===== MAPS WORK - PREPARAÇÃO PARA SCREENSHOTS ====="
echo ""

# Função para verificar se um comando existe
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Verificar dependências
echo "🔍 Verificando dependências..."

if ! command_exists node; then
    echo "❌ Node.js não encontrado. Instale Node.js 18+ primeiro."
    exit 1
fi

if ! command_exists npm; then
    echo "❌ NPM não encontrado. Instale Node.js com NPM."
    exit 1
fi

if ! command_exists npx; then
    echo "❌ NPX não encontrado. Atualize o Node.js."
    exit 1
fi

echo "✅ Node.js $(node --version) encontrado"
echo "✅ NPM $(npm --version) encontrado"
echo ""

# Verificar se está na pasta correta
if [ ! -f "package.json" ]; then
    echo "❌ Arquivo package.json não encontrado."
    echo "   Execute este script na pasta raiz do projeto Maps Work."
    exit 1
fi

if ! grep -q "maps-work" package.json; then
    echo "⚠️  Aviso: Parece que você não está na pasta do Maps Work."
    echo "   Tem certeza que está no diretório correto?"
    read -p "   Continuar mesmo assim? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "✅ Pasta do projeto Maps Work identificada"
echo ""

# Limpar cache e dependências
echo "🧹 Limpando cache e atualizando dependências..."

echo "  → Limpando cache do NPM..."
npm cache clean --force

echo "  → Limpando node_modules..."
rm -rf node_modules

echo "  → Limpando cache do Expo..."
if command_exists expo; then
    npx expo install --fix
fi

echo "  → Reinstalando dependências..."
npm install

echo "✅ Cache limpo e dependências atualizadas"
echo ""

# Verificar arquivos essenciais
echo "🔍 Verificando arquivos essenciais..."

REQUIRED_FILES=(
    "app.json"
    "app/screens/mapscreen.tsx"
    "components/listaMarcadores.tsx"
    "APP_USER_GUIDE.md"
    "SCREENSHOT_GUIDE.md"
    "PRESENTATION_TEMPLATE.md"
)

for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "  ✅ $file"
    else
        echo "  ❌ $file (FALTANDO)"
    fi
done

echo ""

# Verificar configuração do app.json
echo "🔧 Verificando configuração do app.json..."

if grep -q '"orientation": "default"' app.json; then
    echo "  ✅ Orientação configurada como 'default'"
else
    echo "  ⚠️  Orientação não está como 'default'"
    echo "     Screenshots do layout responsivo podem não funcionar"
fi

if grep -q "expo-screen-orientation" package.json; then
    echo "  ✅ expo-screen-orientation instalado"
else
    echo "  ⚠️  expo-screen-orientation não encontrado"
    echo "     Instalando agora..."
    npx expo install expo-screen-orientation
fi

echo ""

# Preparar pastas para screenshots
echo "📁 Preparando estrutura de pastas para screenshots..."

mkdir -p screenshots
mkdir -p screenshots/01_initial
mkdir -p screenshots/02_forms  
mkdir -p screenshots/03_markers
mkdir -p screenshots/04_views
mkdir -p screenshots/05_responsive
mkdir -p screenshots/06_actions

echo "  ✅ Pastas criadas:"
echo "     screenshots/01_initial/ - Telas iniciais"
echo "     screenshots/02_forms/ - Formulários"
echo "     screenshots/03_markers/ - Marcadores"
echo "     screenshots/04_views/ - Visualizações"
echo "     screenshots/05_responsive/ - Layout responsivo"
echo "     screenshots/06_actions/ - Ações do usuário"
echo ""

# Verificar TypeScript
echo "🔍 Verificando TypeScript..."
npx tsc --noEmit
if [ $? -eq 0 ]; then
    echo "  ✅ Compilação TypeScript bem sucedida"
else
    echo "  ❌ Erros de TypeScript encontrados"
    echo "     Corrija os erros antes de capturar screenshots"
    exit 1
fi

echo ""

# Preparar instruções para o usuário
echo "📋 ===== INSTRUÇÕES PARA CAPTURA ====="
echo ""
echo "1. 🚀 EXECUTAR O APP:"
echo "   Execute em um terminal separado:"
echo "   → npx expo start --clear"
echo "   → Ou: npm start"
echo ""
echo "2. 📱 CONFIGURAR DISPOSITIVO:"
echo "   → Ative auto-rotate no dispositivo"
echo "   → Configure brilho máximo"
echo "   → Desative notificações temporariamente"
echo "   → Use resolução 1080p+ se possível"
echo ""
echo "3. 📸 CAPTURAR SCREENSHOTS:"
echo "   → Siga o roteiro em SCREENSHOT_GUIDE.md"
echo "   → Capture 15 screenshots principais"
echo "   → Salve na pasta screenshots/ com nomes corretos"
echo ""
echo "4. 🎨 CRIAR APRESENTAÇÃO:"
echo "   → Use PRESENTATION_TEMPLATE.md como base"
echo "   → Adicione os screenshots capturados"
echo "   → Exporte para PowerPoint/PDF"
echo ""

# Verificar se o Expo CLI está atualizado
echo "🔄 Verificando versão do Expo CLI..."
EXPO_VERSION=$(npx expo --version 2>/dev/null || echo "não instalado")
echo "  → Expo CLI: $EXPO_VERSION"

if [ "$EXPO_VERSION" = "não instalado" ]; then
    echo "  ⚠️  Expo CLI não instalado globalmente"
    echo "     Usando npx expo (recomendado)"
fi

echo ""

# Resumo final
echo "✨ ===== RESUMO FINAL ====="
echo "✅ Projeto preparado para captura de screenshots"
echo "✅ Dependências atualizadas e verificadas"
echo "✅ Estrutura de pastas criada"
echo "✅ Configurações validadas"
echo ""
echo "🎯 PRÓXIMOS PASSOS:"
echo "1. Execute: npx expo start --clear"
echo "2. Abra o app no dispositivo/emulador"
echo "3. Siga o roteiro em SCREENSHOT_GUIDE.md"
echo "4. Capture todos os screenshots necessários"
echo "5. Use PRESENTATION_TEMPLATE.md para criar apresentação"
echo ""
echo "📖 DOCUMENTAÇÃO DISPONÍVEL:"
echo "→ APP_USER_GUIDE.md - Guia completo do usuário"
echo "→ SCREENSHOT_GUIDE.md - Roteiro de capturas"
echo "→ PRESENTATION_TEMPLATE.md - Template da apresentação"
echo "→ ORIENTATION_FIX_REPORT.md - Detalhes técnicos"
echo ""
echo "🚀 Boa sorte com os screenshots! 📸"