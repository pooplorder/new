UYANIK — SADECE APK OLUSTURMA PAKETI (CAPACITOR v6 + GOREVLI DIST)
==================================================================

Bu ZIP dosyasi yalnizca uygulamayi Android (.apk) dosyasina cevirmek icin hazirlanmistir.
Goreceli (./) dosya yollari ve uzak API baglantisi APK WebView ile uyumlu hale getirilmistir.

YONTEM 1: Bilgisayarinizda Tek Komutla APK Uretme (Node 20 + Java 17 + Android SDK)
1. ZIP dosyasini bir klasore cikartin.
2. Klasor icinde su betigi calistirin:
   - Windows: build-apk.bat dosyasina cift tiklayin.
   - macOS / Linux: chmod +x build-apk.sh && ./build-apk.sh
3. Islem bitince su dosyayi telefonunuza kopyalayip kurabilirsiniz:
   android/app/build/outputs/apk/debug/app-debug.apk

YONTEM 2: Android Studio Kurmadan Bulutta APK Uretme (GitHub Actions)
1. Bu ZIP icerigini yeni bir GitHub deposuna yukleyin (.github/workflows/build-apk.yml hazirdir).
2. GitHub > Actions sekmesinden "Build Uyanik APK" isini calistirin ve cikan APK dosyasini indirin.

YONTEM 3: Canli URL ile Hizli APK (PWABuilder)
- PWABuilder (pwabuilder.com) uzerine uygulamanin canli HTTPS adresini girip dogrudan Android APK alabilirsiniz.
- Tum yerel ozellikler (gunluk, kalip isaretleyici, nefes/erteleme, obsesyon takibi, olcekler, PDF/CSV)
  APK icinde tamamen internetsiz calisir.
