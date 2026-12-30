# SAFELY (Source-Code)

SAFELY is an offline-first Flutter Android app for personal safety and legal awareness in India.

## Highlights
- Flutter + Dart + local SQLite (`sqflite`) only (no Firebase/cloud database)
- Bilingual UI/content: English + Tamil (persisted with SharedPreferences)
- Safety categories, topic lessons, search, bookmarks, quiz, progress tracking
- Emergency helpline directory with India-verified numbers and safe `tel:` dialer handoff
- Material 3 light/dark themes, bundled Noto Sans + Noto Sans Tamil fonts

## Requirements
- Flutter SDK (3.22+; tested with Flutter 3.50.3 / Dart 3.14.3)
- Android SDK + platform tools
- JDK 17

## Run
```powershell
cd Source-Code
flutter pub get
flutter run
```

## Test / Analyze
```powershell
cd Source-Code
flutter analyze
flutter test
```

## Build Release APK
```powershell
cd Source-Code
flutter build apk --release
```

Build output:
- `Source-Code/build/app/outputs/flutter-apk/app-release.apk`

Copied release APK (project deliverable):
- `C:\safely\apk\safely-1.0.0.apk`

## Install APK (Android)
1. Copy `C:\safely\apk\safely-1.0.0.apk` to your Android phone (USB, Drive, or local share).
2. On the phone, open the APK file.
3. If prompted, allow installation from unknown apps for the file manager/browser you used.
4. Tap **Install**, then **Open**.
5. On first launch, choose language (English/Tamil) and complete onboarding.

## ADB Install (optional)
```powershell
adb install -r C:\safely\apk\safely-1.0.0.apk
```

## Notes
- SAFELY is an educational app, not an emergency service or legal advice.
- For emergencies in India, call **112**.
- Cybercrime reports: https://cybercrime.gov.in (or call 1930 for financial cyber fraud).
