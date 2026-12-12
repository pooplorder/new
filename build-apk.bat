@echo off
setlocal
echo 1/4 Bagimliliklar yukleniyor...
call npm install --legacy-peer-deps
if errorlevel 1 exit /b 1

echo 2/4 Web derlemesi aliniyor (dist/)...
call npm run build
if errorlevel 1 exit /b 1

if not exist "android" (
  echo 3/4 Capacitor Android projesi olusturuluyor...
  call npx cap add android
  if errorlevel 1 exit /b 1
)

echo 4/4 Web varliklari senkronize ediliyor ve APK derleniyor...
call npx cap sync android
if errorlevel 1 exit /b 1

cd android
call gradlew.bat assembleDebug
if errorlevel 1 exit /b 1

echo.
echo APK hazir! Dosya konumu:
echo   android\app\build\outputs\apk\debug\app-debug.apk
pause
