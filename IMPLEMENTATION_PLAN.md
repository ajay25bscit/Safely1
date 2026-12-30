# SAFELY — Implementation Plan

## Goal

**SAFELY** is an offline-first Flutter + Dart + SQLite mobile application for India that teaches everyday safety rights, precautions, and lawful next steps in **English and Tamil**.
Users can browse 10 safety categories, read bilingual topic guides with rights/examples/actions/precautions and official references, search in English and Tamil, bookmark topics, take scored quizzes with explanations, track learning progress locally, view India emergency helplines (user-initiated dialer only), and switch language/theme/notification preferences — all without an account, Firebase, or cloud database.

Tagline: **“Know Your Rights. Stay Safe.”**

## Package, Structure & Persistence

- **Project folder**: `Source-Code/` (project name `safely`, Dart package `safely`)
- **Package ID (`applicationId` / `namespace`)**: `com.safely.app`
- **Version**: `1.0.0+1` (`versionName 1.0.0`, `versionCode 1`)
- **Packages**: `sqflite`, `path`, `shared_preferences`, `provider`, `intl`, `flutter_localizations` (SDK), `url_launcher` (phone dialer & official links), `sqflite_common_ffi` (host SQLite unit/widget tests), `flutter_local_notifications` (functional local safety-tip reminder preference).
- **Database**: `safely.db` (SQLite via `sqflite`, schema version 2 with `onUpgrade` migration, `PRAGMA foreign_keys = ON`), plus `SharedPreferences` for language, theme mode, notification preference, and onboarding completion.
- **Tables** (7 required tables + constraints + indexes):
  1. `categories` (`id` PK, `slug` UNIQUE, bilingual titles, icon key, color hex, sort order)
  2. `topics` (`id` PK, `slug` UNIQUE, `category_id` FK, bilingual title/summary/explanation/rights/example/actions/precautions/keywords, JSON official references, `is_featured`, `last_reviewed`, `sort_order`)
  3. `bookmarks` (`id` PK, `topic_id` UNIQUE FK, `created_at`) — prevents duplicate bookmarks
  4. `quiz_questions` (`id` PK, `slug` UNIQUE, `category_id` FK, bilingual question, 4 explicit options EN/TA, `correct_index CHECK (0..3)`, bilingual explanation, difficulty)
  5. `quiz_results` (`id` PK, `score CHECK >= 0`, `total_questions CHECK > 0`, `percentage`, `category_id`, `language_code`, `created_at`)
  6. `learning_progress` (`id` PK, `topic_id` UNIQUE FK, `completed CHECK IN (0,1)`, `completed_at`, `last_opened_at`, `time_spent_seconds`)
  7. `safety_tips` (`id` PK, `tip_en` UNIQUE, `tip_ta`, `category_id` FK, `sort_order`)
- **Seed data (idempotent via UNIQUE keys + `ConflictAlgorithm.ignore`)**: 10 categories, **40 bilingual topics** (4 per category), **50 bilingual quiz questions** (5 per category, 4 options each), **30 bilingual safety tips**.
- **Localization**: `flutter gen-l10n` ARB files (`app_en.arb`, `app_ta.arb`) under `lib/localization/`, `AppLocalizations` delegates, bundled Noto Sans + Noto Sans Tamil fonts for reliable offline Tamil shaping.

## Screens and Bottom Navigation

Bottom navigation (`MainShellScreen`, `IndexedStack` to preserve screen state):
1. **Home** — Search bar, Emergency banner, 10 category shortcuts, daily safety tip (cycleable), featured topic, quiz card, learning progress summary, quick language switch.
2. **Learn** — Safety categories screen (personal, women's, children's, senior citizens', workplace, cyber, public, consumer, road, emergency safety), topic counts, category topic lists.
3. **Quiz** — Category/count selection, best score & past attempts from SQLite, interactive 4-option MCQ flow with immediate feedback, explanations and progress bar.
4. **Saved** — SQLite bookmarks list (add/list/open/remove, swipe + button removal, no duplicates), empty state.
5. **Profile** — Stats summary, shortcuts to progress, settings, language/theme controls, emergency help, About, Privacy Policy, Disclaimer, version.

Additional pushed routes:
- **SplashScreen**: animated shield-and-check logo, SAFELY, “Know Your Rights. Stay Safe.” -> Onboarding (first run) or Main shell.
- **OnboardingScreen**: 3 pages (Safety rights, Staying safe, Lawful next steps) with Skip, Next, Get Started and page indicator.
- **TopicDetailScreen**: simple explanation, rights, real-life example, recommended actions, precautions, official references (clickable URLs), last review date, bookmark toggle, Mark as Complete toggle, category helpline shortcut.
- **SearchScreen**: SQLite `LIKE` search across EN/TA titles, category names, summaries, and keywords + category filter chips; loading, initial, empty, and error (with Retry) states.
- **QuizResultScreen**: correct count, percentage ring, per-question answer review with explanations (All / Incorrect filter), Retake, New Quiz.
- **EmergencyScreen**: clear “SAFELY is not an emergency service” statement, verified India helplines with purpose & safety guidance (EN/TA), category filter chips, user-initiated `tel:` dialer buttons (no automatic calling, no `CALL_PHONE` permission), official portal links.
- **ProgressScreen**: topics completed, quizzes attempted, best score, average score, overall & per-category progress bars, recent quiz attempts from SQLite.
- **SettingsScreen**: language, light/dark/system theme, notification preference (persisted + local notification scheduling with permission handling + test notification), Privacy Policy, Disclaimer, About, app info, version, clear local data (with confirmation).
- **AboutScreen**, **PrivacyPolicyScreen**, **DisclaimerScreen**: local data storage explanation, no cloud collection, educational purpose, does not replace legal advice or emergency services.

## Folder-by-Folder `lib/` Structure

```
lib/
  main.dart
  app.dart
  database/
    app_database.dart
    safety_repository.dart
    seed_data.dart
    seed_data_categories.dart
    seed_data_topics_1.dart
    seed_data_topics_2.dart
    seed_data_quiz_1.dart
    seed_data_quiz_2.dart
    seed_data_tips.dart
  models/
    category_model.dart
    topic_model.dart
    quiz_question_model.dart
    quiz_result_model.dart
    safety_tip_model.dart
    progress_models.dart
  providers/
    theme_provider.dart
    language_provider.dart
    settings_provider.dart
    topic_provider.dart
    bookmark_provider.dart
    quiz_provider.dart
    progress_provider.dart
  screens/
    splash_screen.dart
    onboarding_screen.dart
    main_shell_screen.dart
    home_screen.dart
    learn_screen.dart
    category_topics_screen.dart
    topic_detail_screen.dart
    search_screen.dart
    saved_screen.dart
    quiz_screen.dart
    quiz_result_screen.dart
    emergency_screen.dart
    progress_screen.dart
    profile_screen.dart
    settings_screen.dart
    about_screen.dart
    privacy_policy_screen.dart
    disclaimer_screen.dart
  services/
    notification_service.dart
    dialer_service.dart
  themes/
    app_colors.dart
    app_theme.dart
  utils/
    app_constants.dart
    icon_mapper.dart
    l10n_helpers.dart
    emergency_helplines.dart
  widgets/
    safely_logo.dart
    app_card.dart
    section_header.dart
    info_section_card.dart
    topic_card.dart
    empty_state.dart
    error_state.dart
  localization/
    arb/app_en.arb
    arb/app_ta.arb
    app_localizations.dart (generated)
    app_localizations_en.dart (generated)
    app_localizations_ta.dart (generated)
  routes/
    app_routes.dart
```

`assets/fonts/` (Noto Sans & Noto Sans Tamil) and launcher icons under `android/app/src/main/res/`.

## Milestones and Verification

| Milestone | What it delivers | Verification |
|---|---|---|
| M1 | Toolchain (Flutter 3.50.3, JDK 17, Android SDK platform + build-tools, cmdline-tools, platform-tools), `flutter doctor`, scaffold `Source-Code`, packages, fonts, VS Code Dart/Flutter extensions | `flutter --version`, `flutter doctor -v`, `flutter pub get` |
| M2 | Branding (colors, M3 light/dark themes, shield-and-check logo painter, core widgets), `safely.db` schema + migration + indexes + idempotent seed (10 cat / 40 topics / 50 quiz / 30 tips), models & repository | `flutter analyze`, `test/database_test.dart` (`flutter test`) |
| M3 | Localization ARB (EN/TA), providers (theme, language, settings, topics/search, bookmarks, quiz, progress), `main.dart` + `app.dart` + named routing | `flutter gen-l10n`, `flutter analyze`, provider tests |
| M4 | Splash, Onboarding, MainShell bottom nav (state preserved), Home, Learn/Categories, Category topics, Topic detail, Search (empty/error states), Bookmarks | Widget tests + `flutter run -d chrome` / web build + screenshots |
| M5 | Interactive Quiz + Results/Retake/SQLite save, Emergency help + user-initiated dialer, Progress dashboard, Profile, Settings + notifications, About/Privacy/Disclaimer | Full `flutter test` suite, `flutter analyze` |
| M6 | Full integration polish, Android manifest/permissions/icon/label/package/version verification, release APK (+ AAB if Gradle supports), copy to `apk/safely-1.0.0.apk` | `flutter analyze` (0 errors), `flutter test` (all pass), `flutter build apk --release`, APK install instructions |

## Risks / Mitigations

- **Java 26 incompatibility with AGP**: use portable Temurin JDK 17 (`JAVA_HOME` set for Gradle/Flutter commands).
- **Missing Android SDK**: install cmdline-tools, `platforms;android-36`, `build-tools`, `platform-tools` into `C:\Android\Sdk` and accept licenses non-interactively.
- **Offline Tamil glyph shaping**: bundle Noto Sans Tamil TTFs and set `fontFamilyFallback`.
- **`sqflite` not supported on Windows host unit tests**: use `sqflite_common_ffi` with real temp-file SQLite databases in tests (real CRUD + persistence checks).
- **No git repo / remote at `C:\safely`**: do not initialize or push to unknown remotes without explicit user confirmation; no commits or pushes performed without user-approved messages per `AGENTS.md` and `PROMPT.md`.
