# URCLAIM LAUNCHER

Flutter Android launcher project.

## Included
- Flutter app source in `lib/main.dart`
- Android Kotlin MethodChannel for checking and opening installed games
- Android package visibility queries for Geometry Dash and Geometry Dash Lite
- GitHub Actions workflow to build a release APK

## Build
This project needs Flutter installed.

```bash
flutter create . --platforms=android
flutter pub get
flutter analyze --no-fatal-infos
flutter build apk --release
```

The APK is created at:

`build/app/outputs/flutter-apk/app-release.apk`

## Android package names
The launcher checks:
- Geometry Dash: `com.robtopx.geometryjump`
- Geometry Dash Lite: `com.robtopx.geometryjumplite`

If your installed game uses a different package ID, update it in `lib/main.dart` and add that package to the `<queries>` section in `android/app/src/main/AndroidManifest.xml`.

## Important limitations
This is a Flutter launcher project, not a Geode replacement. The Mod Store, AI Creator, My Mods, Community, and Account screens are interface foundations; real mod downloading, AI generation, account services, and `.geode` loading require additional backends and native integration.
