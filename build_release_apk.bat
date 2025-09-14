@echo off
echo ========================================
echo GERANDO APK DE RELEASE
echo ========================================

echo.
echo 1. Limpando projeto...
flutter clean

echo.
echo 2. Obtendo dependências...
flutter pub get

echo.
echo 3. Regenerando adapters...
flutter packages pub run build_runner build --delete-conflicting-outputs

echo.
echo 4. Gerando APK de release...
flutter build apk --release

echo.
echo ========================================
echo APK DE RELEASE GERADO COM SUCESSO!
echo Localização: build\app\outputs\flutter-apk\app-release.apk
echo ========================================
echo.
echo INSTRUÇÕES:
echo 1. O APK está pronto para distribuição
echo 2. Instale no celular para testar
echo 3. Funciona offline (com dados locais)
echo 4. Sincroniza com Firebase quando online
echo ========================================
pause
