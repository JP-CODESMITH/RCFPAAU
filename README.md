# RCFPAAU

> **Repository name:** The GitHub repository is named `RCFPAA1` (the original project identifier), while the app and project are branded **RCFPAAU** — Redeemed Christian Fellowship, Prince Abubakar Audu University. Both names refer to the same project; links use the `RCFPAA1` repository slug.

A digital hymnbook for RCFPAAU (Redeemed Christian Fellowship, Prince Abubakar Audu University) — a Flutter app for reading psalms, hymns and songs of praise offline, built around the full 826-hymn RCCG dataset.

## Features

- **826 hymns bundled offline** from `assets/data/hymns.json` — no internet connection required.
- **Search** by hymn number, title, author, tune or lyrics. Exact hymn-number matches are ranked first, followed by title matches, then other matches.
- **Hymn reader** with numbered verses, chorus, Bible reference, meter, tune, author and a short "About this hymn" history where available.
- **Previous / Next navigation** while reading so you can move through search results or the hymn list without going back.
- **RCF Confession** (English and Pidgin) and a brief **history of the fellowship** on the Explore tab.
- **About screen** with app info, feature list, media team and leadership credits.
- **Light and dark mode** following the system theme.

## Tech stack

- [Flutter](https://flutter.dev) / [Dart](https://dart.dev) (`sdk: ^3.12.2`)
- Material 3 theming
- No backend, accounts or network calls — all hymn content ships in the app bundle

## Getting started

### Prerequisites

- Flutter `3.44.9` (the version used by CI, shipping Dart `3.12.2`)
- Android Studio / Xcode (or a connected device/emulator) for running the app

### Install and run

```bash
flutter pub get
flutter run
```

### Quality checks

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos --fatal-warnings
flutter test
```

These are the same checks that gate every release in CI.

### Build release binaries

```bash
flutter build apk --release
flutter build appbundle --release
```

Outputs:

- `build/app/outputs/flutter-apk/app-release.apk`
- `build/app/outputs/bundle/release/app-release.aab`

## Project structure

```text
lib/
  main.dart                  App entry point, loads hymns, theme and bottom tabs
  data/hymns_data.dart       HymnLibrary: loading, search, categories
  models/hymn.dart           Hymn / Verse models and JSON parsing
  screens/
    home_screen.dart         Hymn list and search
    hymn_detail_screen.dart  Hymn reader with previous/next navigation
    explore_screen.dart      RCF Confession and fellowship history
    about_screen.dart        App info and credits
assets/
  data/hymns.json            Bundled RCCG hymn dataset (826 hymns)
  images/                    Icons, illustrations and credits images
test/widget_test.dart        Widget and HymnLibrary tests
.github/workflows/ci-release.yml  CI and release pipeline
```

## CI and releases

The GitHub Actions workflow (`.github/workflows/ci-release.yml`) runs on every push to `main` and can be triggered manually from the Actions tab.

On each run it:

1. Formats check (`dart format`), analyzes with warnings and infos treated as errors (`flutter analyze --fatal-infos --fatal-warnings`) and runs the test suite.
2. Derives the release tag from the `version` in `pubspec.yaml` (for example `1.0.0+16` → `v1.0.0`). Manual runs can pass a custom tag input.
3. Builds the release APK and AAB.
4. Publishes a GitHub Release with auto-generated notes, SHA-256 checksums in the notes, and the artifacts:
   - `rcfpaau-<tag>-release.apk` — APK for direct install
   - `rcfpaau-<tag>-release.aab` — AAB for Play Store
   - `rcfpaau-<tag>-SHA256SUMS.txt`

If the tag already exists, checks and builds still run, but no new release is created. To publish a new release, bump the version in `pubspec.yaml` and push to `main`, or run the workflow manually with a new tag.

> **Note:** release builds currently use the default Flutter debug signing config (`android/app/build.gradle.kts`). Configure a release keystore before distributing publicly on the Play Store.

## Credits

Developed by Codesmith, Kitov Tech and the RCFPAAU media team.
