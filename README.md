# FlexPark

FlexPark is a mobile parking booking app built with Flutter (Dart) and native Android tooling. It provides search and booking flows, vehicle details display, and a dark-themed UI.

## Key Features
- Search and reserve parking spots
- Booking flow with booking info screen
- Vehicle details shown in booking screen
- Dark theme with customizable colors and icons

## Tech Stack
- Flutter / Dart
- Kotlin / Java (Android native modules)
- Gradle (Android build)
- pub (Dart package manager)

## Getting Started

### Prerequisites
- Flutter SDK (stable)
- Dart SDK (bundled with Flutter)
- Android Studio / IntelliJ + Android SDK
- Java (JDK 11+)
- macOS (development environment)

### Run locally
1. Install dependencies:
    - `flutter pub get`
2. Run on a connected device or emulator:
    - `flutter run`
3. Build release APK:
    - `flutter build apk`

You can also open the project in IntelliJ IDEA and use the built-in run/debug tools.

## Important Files
- App entry & theming: `lib/main.dart`
- Flutter config: `pubspec.yaml`
- Android manifest: `android/app/src/main/AndroidManifest.xml`
- iOS metadata: `ios/Runner/Info.plist`

## Change App Name
- Edit the visible app title in Flutter: update the `title` in `lib/main.dart`.
- For Android/iOS store names, update:
    - `android/app/src/main/AndroidManifest.xml` (application `android:label`)
    - `ios/Runner/Info.plist` (CFBundleName)
- Use packages like `flutter_launcher_name` and `flutter_launcher_icons` to update launcher name and icons.

## Theming & Visibility Tips
- App-wide theme lives in `lib/main.dart` (color scheme, text and icon colors).
- To make icons/text more visible on booking screens, adjust icon colors and text styles in the relevant widgets or via the theme.

## Contributing
- Create a branch per feature/fix.
- Open a pull request with description and screenshots.
- Follow existing code style and tests.

## License
MIT License
