![forge-android banner](assets/readme-banner.svg)

# Forge for Android

**Log a workout without creating an account.** Pick a saved routine, record your sets and see the previous weight next time. Forge keeps the journal on your phone, even when the gym has no signal.

[Get the APK](https://github.com/RuiCostafrg/forge-android/releases) · [Build from source](#build) · [Check the results](#validation)

Android 8.0+ (API 26) · Kotlin + Jetpack Compose · English · Kilograms · Sunday-first weeks

<details>
<summary>Meet the Workshop mascot 🐾</summary>

![Illustrated brindle Workshop dog, forge-android mascot](docs/workshop-mascot.gif)

[View the still illustration](docs/workshop-mascot.webp).

[More project mascots at Rui’s Workshop](https://rui-dog-portfolio.joseruiacosta.chatgpt.site).

</details>

## Install

1. Download the signed **development APK** from [GitHub Releases](https://github.com/RuiCostafrg/forge-android/releases). This is a test build, not a Play Store release.
2. Open it on your phone. If Android asks, allow installs from that source only if you trust the download.
3. Start a session and pick a type, such as **Pull**. Forge fills in the exercises and set targets from your saved program. Change the weights and reps, complete the sets and finish the session.
4. Open your journal to check the session date and working sets. Export a JSON backup before uninstalling or switching phones.

> **Local means you own the backup.** No account, Internet permission, analytics or cloud sync. Automatic cloud and device-transfer backups are excluded. Android and iOS archives are not interchangeable.

## Is Forge a fit?

| If you want… | Choose… |
| --- | --- |
| A private Android log with a rest timer, saved templates and charts | Forge for Android. It starts with an empty journal and 24 built-in exercises. |
| Native iPhone logging with history-based 5/3/1 suggestions | [Forge for iOS](https://github.com/RuiCostafrg/forge-ios). It is a separate app, not a sync client. |
| Nutrition tracking, multiple users or a self-hosted fitness API | [wger](https://github.com/wger-project/wger). Forge focuses on the workouts you record on this device. |

## Features

| Task | What Forge remembers |
| --- | --- |
| Plan the week | Edit the seven-day Push/Pull/Legs/Upper/Lower schedule, rest days and workout overrides. |
| Log a session | Previous weights, kg/reps/sets, warm-ups, training maxima, notes for sessions, exercises and individual sets. The rest timer keeps its deadline without background alerts. |
| Change the plan | Choose another session type, reorder exercises, or add your own. Switching type adds missing exercises without duplicating them or erasing logged sets. |
| Resume or review | Return to a draft, finish or reopen a session, edit its date, or delete it. Search the calendar and filter history, drafts and imports that need review. |
| Track progress | Weekly summaries and interactive exercise charts separate completed work from drafts and warm-ups. |

<details>
<summary>Which template gets used, and what if saving fails?</summary>

If a type occurs on multiple days, Forge prefers the day that matches the session date, then the first matching program day. Without a saved template, it uses built-in targets.

A background writer saves a transactional SQLite snapshot and keeps the previous valid revision. If startup data is corrupt, editing stops until recovery or restore. A confirmed JSON restore uses the `forge-android-backup` schema, version 1.

</details>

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

- **Imported notes:** correct the date and sets, then confirm the entry. Partial dates never get a guessed year. Imported charts follow note order. The calendar and dated totals use confirmed finished sessions.
- **Notation:** explicit entries such as `8x44` and `3x5x120` are parsed. Ambiguous values stay as notes. Scheme weights for `5/3/1`, `3/3/3` and `5/5/5` are training maxima, not weights lifted.
- **Volume:** only completed working sets count. For example, 3 sets of 5 at 80 kg contribute 1,200 kg. Warm-ups and incomplete sets contribute nothing; bodyweight adds zero external load.
- **Estimated 1RM:** Epley for 2–12 reps. For a single rep, Forge uses the actual weight.

## Validation

The [0.0.2 validation record](VALIDATION.md) reports **37/37 core tests passing**, a successful debug APK build and lint check, and a signing-certificate match with 0.0.1. Tests cover saved-template population, preservation of recorded sets, duplicate prevention and seed privacy.

These are correctness checks, not a speed comparison. Native instrumentation tests are included, but the record does not establish that the device UI suite ran. Use the connected-device command under [Build](#build) to check your setup.
