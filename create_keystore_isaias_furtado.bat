@echo off
REM Script para criar keystore com CN=isaias.furtado

echo =================================================
echo    Criando Keystore para CN=isaias.furtado
echo =================================================
echo.

cd /d "%~dp0android\app"

echo Gerando keystore com as seguintes informações:
echo - CN: isaias.furtado
echo - OU: Development
echo - O: Isaias Furtado
echo - Arquivo: isaias-furtado-release.keystore
echo - Alias: isaias-furtado-key
echo.

REM Criar o keystore
keytool -genkeypair -v -storetype PKCS12 ^
    -keystore isaias-furtado-release.keystore ^
    -alias isaias-furtado-key ^
    -keyalg RSA ^
    -keysize 2048 ^
    -validity 10000 ^
    -dname "CN=isaias.furtado, OU=Development, O=Isaias Furtado, L=Cidade, ST=Estado, C=BR"

echo.
echo =================================================
echo Keystore criado com sucesso!
echo =================================================
echo.
echo PRÓXIMOS PASSOS:
echo 1. Edite android/gradle.properties
echo 2. Substitua "your_keystore_password_here" pela senha escolhida
echo 3. Execute: gradlew assembleRelease
echo.
echo Arquivo criado: android/app/isaias-furtado-release.keystore
echo.

pause