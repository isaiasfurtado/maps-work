@echo off
REM 🎯 Script para Upload GitHub - Versão Apresentação
REM Apenas arquivos essenciais para executar o app

echo 🎯 Preparando upload para GitHub - Versão APRESENTAÇÃO

REM Limpar staging area
git reset HEAD .

REM ✅ 1. Arquivos de configuração essenciais
echo 📋 Adicionando arquivos de configuração...
git add package.json
git add app.json  
git add tsconfig.json

REM ✅ 2. README simplificado
echo 📖 Criando README para apresentação...
echo # 📱 Maps Work - React Native App > README.md
echo. >> README.md
echo ## 🚀 Tecnologias >> README.md
echo - React Native + Expo SDK 54 >> README.md
echo - TypeScript >> README.md
echo - React Native Maps >> README.md
echo - Layout Responsivo com Flexbox >> README.md
echo. >> README.md
echo ## ⚡ Execução Rápida >> README.md
echo ```bash >> README.md
echo npm install >> README.md
echo npx expo start >> README.md
echo ``` >> README.md
echo. >> README.md
echo ## 📱 Funcionalidade Principal >> README.md
echo - **Layout Responsivo**: Divisão automática 50/50 em landscape >> README.md
echo - **Mapas Interativos**: Integração com React Native Maps >> README.md
echo - **Marcadores Personalizados**: Gerenciamento com Context API >> README.md
echo. >> README.md
echo ## 🎯 Destaques Técnicos >> README.md
echo - Detecção automática de orientação >> README.md
echo - Flexbox para layouts adaptativos >> README.md
echo - TypeScript para type safety >> README.md
echo - Hooks customizados para lógica reutilizável >> README.md

git add README.md

REM ✅ 3. Código principal da aplicação
echo 💻 Adicionando código principal...
git add app\_layout.tsx
git add app\modal.tsx
git add app\(tabs)\
git add app\screens\
git add app\types\

REM ✅ 4. Componentes essenciais
echo 🧩 Adicionando componentes...
git add components\listaMarcadores.tsx
git add components\marcadoresContext.tsx
git add components\marcadorItem.tsx
git add components\botaoflutuante.tsx
git add components\LocationPermissionComponent.tsx
git add components\LocationPermissionSimple.tsx
git add components\SafeAreaView.tsx
git add components\SafeAreaWrapper.tsx
git add components\themed-text.tsx
git add components\themed-view.tsx
git add components\styles\styleslocal.js
git add components\styles\stylayoutsize.js

REM ✅ 5. Hooks customizados
echo 🎣 Adicionando hooks...
git add hooks\useLocationPermission.ts
git add hooks\useMarcadorOperations.ts
git add hooks\useSafeAreaInsets.ts
git add hooks\use-theme-color.ts
git add hooks\use-color-scheme.ts

REM ✅ 6. Constantes e tema
echo 🎨 Adicionando tema...
git add constants\theme.ts

REM ✅ 7. Assets essenciais apenas
echo 🖼️ Adicionando assets essenciais...
git add assets\images\icon.png
git add assets\images\favicon.png
git add assets\images\splash-icon.png
git add assets\images\android-icon-foreground.png
git add assets\images\android-icon-background.png
git add assets\images\android-icon-monochrome.png

REM Verificar o que será commitado
echo.
echo 📋 Arquivos que serão enviados para o GitHub:
git status --porcelain | findstr "^A"

echo.
echo 📊 Estatísticas do upload:
for /f %%i in ('git status --porcelain ^| findstr "^A" ^| find /c /v ""') do set count=%%i
echo Total de arquivos: %count%

REM Commit
echo.
set /p answer="🚀 Fazer commit da versão de apresentação? (y/N): "
if /i "%answer%"=="y" (
    git commit -m "🎯 Versão para apresentação - Layout responsivo React Native

✨ Funcionalidades:
- Layout responsivo com Flexbox (50/50 em landscape)
- React Native Maps com marcadores interativos
- TypeScript para type safety
- Hooks customizados e Context API
- Detecção automática de orientação

🚀 Para executar:
npm install && npx expo start"

    echo.
    echo ✅ Commit realizado!
    echo 🔗 Para fazer push: git push origin main
) else (
    echo ❌ Commit cancelado
)

pause