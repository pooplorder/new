#!/usr/bin/env bash
set -euo pipefail

echo "1/4 Bağımlılıklar yükleniyor..."
npm install --legacy-peer-deps

echo "2/4 Web derlemesi alınıyor (dist/)..."
npm run build

if [ ! -d "android" ]; then
  echo "3/4 Capacitor Android projesi oluşturuluyor..."
  npx cap add android
fi

echo "4/4 Web varlıkları senkronize ediliyor ve APK derleniyor..."
npx cap sync android
cd android && chmod +x gradlew && ./gradlew assembleDebug

echo ""
echo "APK hazir! Kurulabilir APK dosyaniz:"
echo "  android/app/build/outputs/apk/debug/app-debug.apk"
