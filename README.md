## Xeno Flutter Frontend

Human-friendly guide to develop, run, and deploy this Flutter app. If you get stuck, scroll to the Troubleshooting section.

### What is this?
- **Flutter app** targeting mobile, desktop, and web
- Source lives under `lib/` (main entry: `lib/main.dart`)
- Web build output ends up in `build/web/`

### Requirements
- **Flutter**: 3.27 (use `flutter --version` to verify)
- **Dart**: bundled with Flutter
- Optional (for iOS/Android builds): Xcode, Android Studio, Java 17
- Optional (for web deploy): Firebase CLI

### Quick start
```bash
git clone <repo-url>
cd xeno-flutter-frontend
flutter pub get
flutter run
```

If you want to run the web version locally:
```bash
flutter run -d chrome
```

### Project layout highlights
- `lib/` main application code
  - `lib/core/` app-wide utilities (networking, errors, DI, routing, theme)
  - `lib/features/` feature modules (`auth`, `dashboard`, `orders`, etc.)
- `fe/` a nested Flutter template (not the main app). Use root `lib/` app.
- `web/` static web assets used by Flutter web

### Development
- Run on a device/emulator: `flutter run`
- Run tests: `flutter test`
- Analyze/lint: `flutter analyze`

Hot reload works out of the box. Make changes under `lib/` and save.

### Environment & configuration
This project uses an `ApiService` and feature modules. If your backend requires environment variables or base URLs, set them where your networking layer expects them (see `lib/core/network/api_service.dart`).

Common patterns:
- Base URL via a const or injected value
- Auth tokens stored via secure storage in `lib/core/storage/`

### Build
- Mobile (debug): `flutter build apk` / `flutter build ios`
- Web (release):
```bash
flutter build web --release
# output in build/web
```

### Deploy to Firebase Hosting (Web)
We include Firebase Hosting config to deploy `build/web/` as a static site.

Prereqs:
- Have a Firebase project created
- Install Firebase CLI: `curl -sL https://firebase.tools | bash` or `npm i -g firebase-tools`
- Login: `firebase login --no-localhost`

One-time setup (already configured in repo):
- `firebase.json` points hosting to `build/web`
- `.firebaserc` stores your project alias

Steps:
1) Build the web app
```bash
flutter build web --release
```
2) Select/Set the Firebase project (only first time or when changing projects)
```bash
firebase use <your-project-id>
# or
firebase use --add
```
3) Deploy
```bash
firebase deploy --only hosting
```

If you prefer using GitHub Actions or other CI, wire these same commands into your pipeline.

### Troubleshooting
- Flutter not found: ensure Flutter is on your PATH and run `flutter doctor`
- Missing iOS/Android toolchains: follow `flutter doctor` suggestions
- Web build is blank/white screen: check console for runtime errors, ensure correct API base URL
- Firebase deploy fails with permissions: verify `firebase login` and project access

### Contributing
- Keep code readable and typed
- Prefer clear names over abbreviations
- Avoid broad try/catch without handling

### License
Proprietary or TBD. Update this section to your needs.
