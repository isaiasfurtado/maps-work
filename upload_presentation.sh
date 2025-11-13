#!/bin/bash

# 🎯 Script para Upload GitHub - Versão Apresentação
# Apenas arquivos essenciais para executar o app

echo "🎯 Preparando upload para GitHub - Versão APRESENTAÇÃO"

# Limpar staging area
git reset HEAD .

# ✅ 1. Arquivos de configuração essenciais
echo "📋 Adicionando arquivos de configuração..."
git add package.json
git add app.json  
git add tsconfig.json

# ✅ 2. README simplificado
echo "📖 Criando README para apresentação..."
cat > README.md << 'EOF'
# 📱 Maps Work - React Native App

## 🚀 Tecnologias
- React Native + Expo SDK 54
- TypeScript
- React Native Maps
- Layout Responsivo com Flexbox

## ⚡ Execução Rápida
```bash
npm install
npx expo start
```

## 📱 Funcionalidade Principal
- **Layout Responsivo**: Divisão automática 50/50 em landscape
- **Mapas Interativos**: Integração com React Native Maps
- **Marcadores Personalizados**: Gerenciamento com Context API

## 🎯 Destaques Técnicos
- Detecção automática de orientação
- Flexbox para layouts adaptativos
- TypeScript para type safety
- Hooks customizados para lógica reutilizável
EOF

git add README.md

# ✅ 3. Código principal da aplicação
echo "💻 Adicionando código principal..."
git add app/_layout.tsx
git add app/modal.tsx
git add "app/(tabs)/"
git add "app/screens/"
git add "app/types/"

# ✅ 4. Componentes essenciais
echo "🧩 Adicionando componentes..."
git add components/listaMarcadores.tsx
git add components/marcadoresContext.tsx
git add components/marcadorItem.tsx
git add components/botaoflutuante.tsx
git add components/LocationPermissionComponent.tsx
git add components/LocationPermissionSimple.tsx
git add components/SafeAreaView.tsx
git add components/SafeAreaWrapper.tsx
git add components/themed-text.tsx
git add components/themed-view.tsx
git add components/styles/styleslocal.js
git add components/styles/stylayoutsize.js

# ✅ 5. Hooks customizados
echo "🎣 Adicionando hooks..."
git add hooks/useLocationPermission.ts
git add hooks/useMarcadorOperations.ts
git add hooks/useSafeAreaInsets.ts
git add hooks/use-theme-color.ts
git add hooks/use-color-scheme.ts

# ✅ 6. Constantes e tema
echo "🎨 Adicionando tema..."
git add constants/theme.ts

# ✅ 7. Assets essenciais apenas
echo "🖼️ Adicionando assets essenciais..."
git add assets/images/icon.png
git add assets/images/favicon.png
git add assets/images/splash-icon.png
git add assets/images/android-icon-foreground.png
git add assets/images/android-icon-background.png
git add assets/images/android-icon-monochrome.png

# Verificar o que será commitado
echo ""
echo "📋 Arquivos que serão enviados para o GitHub:"
git status --porcelain | grep "^A"

echo ""
echo "📊 Estatísticas:"
echo "Total de arquivos: $(git status --porcelain | grep "^A" | wc -l)"

# Commit
echo ""
read -p "🚀 Fazer commit da versão de apresentação? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]
then
    git commit -m "🎯 Versão para apresentação - Layout responsivo React Native

✨ Funcionalidades:
- Layout responsivo com Flexbox (50/50 em landscape)
- React Native Maps com marcadores interativos
- TypeScript para type safety
- Hooks customizados e Context API
- Detecção automática de orientação

🚀 Para executar:
npm install && npx expo start"

    echo ""
    echo "✅ Commit realizado!"
    echo "🔗 Para fazer push: git push origin main"
else
    echo "❌ Commit cancelado"
fi