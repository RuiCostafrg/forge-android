# Forge for Android

<details>
<summary>Meet the Workshop mascot 🐾</summary>

![Illustrated brindle Workshop dog, forge-android mascot](docs/workshop-mascot.gif)

[More project mascots at Rui’s Workshop](https://rui-dog-portfolio.joseruiacosta.chatgpt.site).

</details>

A native Kotlin / Jetpack Compose gym tracker that stores everything on the device.
English interface, kilograms, Sunday-first calendars. Android 8.0+ (API 26).

## Features

- Overview with workout suggestions, overrides, draft resume, weekly summaries, and interactive exercise charts.
- Session journal with a Sunday-first calendar, search, and history/review/draft filters.
- Logging of kg/reps/sets, warm-up flags, session/exercise/set notes, training maxima, previous weights, and a persistent rest timer.
- Session dates and types, custom exercise library, reordering, finish/reopen, and deletion.
- Editable seven-day Push/Pull/Legs/Upper/Lower program, including rest days.
- Selecting a session type adds the saved program's exercises and set/rep targets, including when training on a different day. Existing exercises and logged sets are kept, without duplicates.
- JSON export and confirmed restore, previous valid revision recovery, and conservative training-note parsing.

No accounts, Internet permission, analytics, cloud sync, or API keys.
Data is saved by a background writer to a transactional SQLite snapshot with the previous valid revision retained.
Corrupt startup data blocks edits until recovery or restore, rather than silently resetting.
Automatic cloud/device-transfer backup is excluded. Export JSON before uninstalling.

## Install

Download the APK from the [GitHub releases](https://github.com/RuiCostafrg/forge-android/releases) and open it on your Android phone.
If prompted, allow your browser or file manager to install unknown apps. These are signed development builds for testing.
Export a JSON backup before uninstalling the app.

## Build

Open the project in Android Studio with JDK 17 and Android SDK 35.
Android Studio can create `local.properties` with your SDK path.

```sh
./gradlew app:testDebugUnitTest app:assembleDebug app:lintDebug
```

The debug APK is generated at `app/build/outputs/apk/debug/app-debug.apk`.
The build needs Internet access to download dependencies; the installed app works offline.
For native smoke tests on an emulator or connected device:

```sh
./gradlew app:connectedDebugAndroidTest
```

## Starter data and personal history

This public source starts with an empty history and a default weekly program. It contains no personal training records.
`TrainingHistory.md` contains only synthetic examples used by importer tests.
To deliberately bundle your own notes locally, replace that file and regenerate the seed:

```sh
./gradlew app:generateSeed
./gradlew app:testDebugUnitTest app:assembleDebug
```

Personal notes and generated history should stay outside a public repository.
The seed loads only on first launch; normal app updates preserve existing local data.

## Review and metrics

All imported note blocks require review. Partial dates never receive a guessed year.
Check original notes, correct the date and sets, then confirm the entry for calendar/totals.
Explicit notation such as `8x44` and `3x5x120` is parsed; ambiguous values remain notes.
Scheme weights from `5/3/1`, `3/3/3`, and `5/5/5` are training maxima, separate from lifted weights.
Imported charts explicitly follow note order; dated charts and calendar totals use confirmed finished sessions.
Working volume excludes warm-ups and incomplete sets. Bodyweight uses zero external load.
Estimated 1RM uses Epley for 1–12 reps, with a single rep using its actual weight.

Backups use `forge-android-backup` schema 1. iOS Swift archives use a different format.
The rest timer persists its deadline but does not issue background notifications.

## Validation

Version 0.0.2 adds automatic session population from your saved program. If a type occurs on multiple days, the session's day takes priority, followed by the first matching program day. Types without a saved template use built-in targets.
Native instrumentation tests are included; device UI execution has not been completed in the cloud.
