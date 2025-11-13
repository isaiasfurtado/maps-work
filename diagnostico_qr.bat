# 🚨 Soluções para Problemas com QR Code - Expo

## ❌ **Problemas Comuns ao Escanear QR Code**

### **Erro 1: "Cannot connect to Metro"**
```
Could not connect to development server
Unable to resolve host
```

#### ✅ **Soluções:**

**1️⃣ Verificar Rede Wi-Fi**
```bash
# Celular e computador devem estar na MESMA rede Wi-Fi
# Verificar se não está em rede corporativa com bloqueios
```

**2️⃣ Usar Tunnel Mode**
```bash
npx expo start --tunnel
# Funciona em qualquer rede, mas mais lento
```

**3️⃣ Usar Localhost (mesmo computador)**
```bash
npx expo start --localhost
# Para teste no mesmo computador via emulador
```

---

### **Erro 2: "Network request failed"**
```
NetworkError when attempting to fetch resource
Failed to load app from: exp://
```

#### ✅ **Soluções:**

**1️⃣ Limpar Cache Expo**
```bash
npx expo start --clear
```

**2️⃣ Restartar com LAN**
```bash
npx expo start --lan
```

**3️⃣ Verificar Firewall**
- Desabilitar temporariamente Windows Firewall
- Ou adicionar exceção para Node.js/Expo

---

### **Erro 3: "Unable to load app"**
```
There was a problem loading the project
Something went wrong
```

#### ✅ **Soluções:**

**1️⃣ Verificar app.json**
```bash
# Verificar se app.json está válido
npx expo config
```

**2️⃣ Reinstalar node_modules**
```bash
rm -rf node_modules
npm install
```

**3️⃣ Verificar dependências**
```bash
npx expo install --fix
```

---

### **Erro 4: "Expo Go is not compatible"**
```
This app is not compatible with Expo Go
The experience you requested uses a feature that is not available in Expo Go
```

#### ✅ **Soluções:**

**1️⃣ Verificar Expo SDK**
```json
// app.json - verificar versão
{
  "expo": {
    "sdkVersion": "54.0.0"
  }
}
```

**2️⃣ Atualizar Expo Go**
- Android: Google Play Store
- iOS: App Store

**3️⃣ Usar Development Build**
```bash
npx expo run:android
# ou
npx expo run:ios
```

---

## 🔧 **Script de Diagnóstico Completo**

<function_calls>
<invoke name="create_file">
<parameter name="content">@echo off
echo 🔍 Diagnóstico Completo - Problemas QR Code
echo ============================================

REM Verificar conexão básica
echo.
echo 📡 Testando conectividade...
ping -n 1 8.8.8.8 >nul 2>&1
if errorlevel 1 (
    echo ❌ Sem conexão com internet
) else (
    echo ✅ Internet OK
)

REM Verificar Expo
echo.
echo 📦 Verificando Expo...
npx expo --version
if errorlevel 1 (
    echo ❌ Expo CLI com problemas
    echo 💡 Tente: npm install -g @expo/cli
) else (
    echo ✅ Expo CLI OK
)

REM Verificar dependências
echo.
echo 🔍 Verificando dependências...
npx expo-doctor
if errorlevel 1 (
    echo ⚠️ Problemas encontrados no projeto
) else (
    echo ✅ Projeto OK
)

REM Verificar package.json
echo.
echo 📋 Verificando configuração...
if exist "package.json" (
    echo ✅ package.json encontrado
) else (
    echo ❌ package.json não encontrado
    echo 💡 Execute na pasta do projeto
)

if exist "app.json" (
    echo ✅ app.json encontrado
) else (
    echo ❌ app.json não encontrado
    echo 💡 Arquivo de configuração ausente
)

REM Verificar porta
echo.
echo 🔌 Verificando porta 8081...
netstat -an | find "8081" >nul 2>&1
if errorlevel 1 (
    echo ⚠️ Porta 8081 livre
) else (
    echo ✅ Expo rodando na porta 8081
)

echo.
echo 🚀 Soluções Recomendadas:
echo 1️⃣  Mesmo Wi-Fi: npx expo start --lan
echo 2️⃣  Qualquer rede: npx expo start --tunnel  
echo 3️⃣  Limpar cache: npx expo start --clear
echo 4️⃣  Web browser: npx expo start --web

pause