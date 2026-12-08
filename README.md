# Life OS

Life OS is an offline-first Flutter app that turns reflection into daily action. Phase 1 targets Android and iOS with local-only data, five primary sections, fixed daily quests, a 30-day mission, journaling, and derived stats.

## Status

The first vertical slice establishes the app shell, dark Material 3 design, state-preserving five-tab navigation, settings privacy copy, and pure calendar/scoring foundations. Persistent Drift storage and interactive quest completion are the next slice.

Platform runner projects and `pubspec.lock` are not yet present because Flutter is unavailable in the current development environment. Generate them from this source tree before the first device run; review generated changes and retain Android API 24+ and iOS 13+ minimums.

## Toolchain

- Flutter stable with Dart 3.12 or newer
- Android Studio / Android SDK for Android builds
- macOS with Xcode for iOS builds

## Bootstrap and run

```sh
flutter create --platforms=android,ios --org app.lifeos .
flutter pub get
dart format .
flutter analyze
flutter test
flutter run
```

After generation, set Android `minSdk` to 24 and the iOS deployment target to 13.0 if the generated defaults are lower. Commit the generated `pubspec.lock` for reproducible application builds.

## Architecture

- `lib/app`: application shell, theme, and routing
- `lib/core`: pure date/scoring rules and shared widgets
- `lib/features`: feature-owned screens and future state
- `test`: unit and widget tests

The planned persistence layer uses Drift over SQLite behind repositories. Widgets will never issue SQL directly. Timestamps are stored in UTC; calendar day keys are captured as local `YYYY-MM-DD` values and remain stable when traveling.

## Privacy and storage

Phase 1 has no backend, login, analytics, or cloud sync. Data will be stored locally and is not separately encrypted by Life OS. Uninstalling the app or losing the device may remove it; operating-system backups may apply. Do not put real personal journal content in test fixtures or logs.

## Current limitations

- Screens beyond Today are navigable foundations, not completed workflows.
- Quest rows are read-only until repository-backed persistence lands.
- No platform build has been verified in this environment.
- iOS builds require macOS/Xcode; release builds require platform signing credentials.

