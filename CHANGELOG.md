# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [8bce8e6] - 2026-12-30 11:34:51 IST

- **Progression**: `0722979` --> `ad534fc` --> `8bce8e6`
- **Old Commit Hash**: `0722979` (changelog commit: `ad534fc`)
- **New Commit Hash**: `8bce8e6`
- **Timestamp (IST)**: `2026-12-30 11:34:51 IST`
- **Commit Message**: `chore: finalize project metadata and ignore rules`

### Progression Summary
Added executable ignore rules to keep compiled binaries out of GitHub.
Committed analyzer configuration, dependency lockfile, and Flutter metadata files.
Added keylogger helper scripts and source without committing compiled .exe binaries or local.properties.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [0722979] - 2026-12-30 11:34:46 IST

- **Progression**: `f5ee8d3` --> `48a177d` --> `0722979`
- **Old Commit Hash**: `f5ee8d3` (changelog commit: `48a177d`)
- **New Commit Hash**: `0722979`
- **Timestamp (IST)**: `2026-12-30 11:34:46 IST`
- **Commit Message**: `docs: add project README and implementation plan`

### Progression Summary
Added Source-Code README with run, test, release build, and installation instructions.
Added implementation plan and prompt tracking documents at the repository root.
Included web scaffold files and commit-workflow documentation.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [f5ee8d3] - 2026-12-30 11:34:42 IST

- **Progression**: `98968ea` --> `a2866df` --> `f5ee8d3`
- **Old Commit Hash**: `98968ea` (changelog commit: `a2866df`)
- **New Commit Hash**: `f5ee8d3`
- **Timestamp (IST)**: `2026-12-30 11:34:42 IST`
- **Commit Message**: `test: add database tests and verification fixes`

### Progression Summary
Added SQLite FFI database tests covering seed counts, idempotency, and migration v1 to v2.
Added tests for bilingual search, bookmark deduplication, and quiz/progress persistence.
Added widget smoke test and real-widget screenshot capture harness.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [98968ea] - 2026-12-30 11:34:37 IST

- **Progression**: `da2525e` --> `48c49f0` --> `98968ea`
- **Old Commit Hash**: `da2525e` (changelog commit: `48c49f0`)
- **New Commit Hash**: `98968ea`
- **Timestamp (IST)**: `2026-12-30 11:34:37 IST`
- **Commit Message**: `feat: add profile, settings, and info screens`

### Progression Summary
Added Profile screen showing progress stats and persisted language and theme controls.
Added notification preference and test notification controls in Profile.
Added About, Privacy Policy, and Educational Disclaimer screens.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [da2525e] - 2026-12-30 11:34:32 IST

- **Progression**: `e9bd148` --> `8064f0b` --> `da2525e`
- **Old Commit Hash**: `e9bd148` (changelog commit: `8064f0b`)
- **New Commit Hash**: `da2525e`
- **Timestamp (IST)**: `2026-12-30 11:34:32 IST`
- **Commit Message**: `feat: add quiz and emergency helpline screens`

### Progression Summary
Added Quiz hub, session, scoring, explanation review, and recent attempt history screens.
Added Emergency directory screen with verified helplines, cybercrime portal link, and guidance.
Calls open only after explicit user confirmation and never auto-dial.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [e9bd148] - 2026-12-30 11:34:27 IST

- **Progression**: `74f3b50` --> `26e339a` --> `e9bd148`
- **Old Commit Hash**: `74f3b50` (changelog commit: `26e339a`)
- **New Commit Hash**: `e9bd148`
- **Timestamp (IST)**: `2026-12-30 11:34:27 IST`
- **Commit Message**: `feat: add topic detail, search, and saved screens`

### Progression Summary
Added TopicDetail screen with sections, bookmarks, completion toggle, and official reference links.
Added debounced bilingual Search screen with empty, loading, and error states.
Added Saved bookmarks screen with remove and undo support.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [74f3b50] - 2026-12-30 11:34:23 IST

- **Progression**: `d4728fb` --> `25d1166` --> `74f3b50`
- **Old Commit Hash**: `d4728fb` (changelog commit: `25d1166`)
- **New Commit Hash**: `74f3b50`
- **Timestamp (IST)**: `2026-12-30 11:34:23 IST`
- **Commit Message**: `feat: add onboarding, home, and learning screens`

### Progression Summary
Added animated splash screen and 3-page bilingual onboarding flow.
Added Home dashboard with daily tip, category grid, emergency banner, and progress summary.
Added Learn screen with category chips and filtered bilingual topic lists.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [d4728fb] - 2026-12-30 11:34:18 IST

- **Progression**: `e8cb2d1` --> `838989c` --> `d4728fb`
- **Old Commit Hash**: `e8cb2d1` (changelog commit: `838989c`)
- **New Commit Hash**: `d4728fb`
- **Timestamp (IST)**: `2026-12-30 11:34:18 IST`
- **Commit Message**: `feat: add app state providers and navigation shell`

### Progression Summary
Added SettingsProvider and ContentProvider using Provider for reactive app state.
Wired MultiProvider bootstrap in main.dart and SafelyApp locale/theme configuration.
Added MainShell with bottom navigation using IndexedStack to preserve tab state.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [e8cb2d1] - 2026-12-30 11:34:14 IST

- **Progression**: `4f0bc4d` --> `cb667e2` --> `e8cb2d1`
- **Old Commit Hash**: `4f0bc4d` (changelog commit: `cb667e2`)
- **New Commit Hash**: `e8cb2d1`
- **Timestamp (IST)**: `2026-12-30 11:34:14 IST`
- **Commit Message**: `feat: add repository, settings, dialer, and notification services`

### Progression Summary
Added SafetyRepository for categories, search, bookmarks, quizzes, tips, and progress queries.
Added SharedPreferences settings service and safe tel: dialer / URL launcher service.
Added verified helpline data and Android-guarded local notification scheduling service.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [4f0bc4d] - 2026-12-30 11:34:09 IST

- **Progression**: `bfad01f` --> `695c58e` --> `4f0bc4d`
- **Old Commit Hash**: `bfad01f` (changelog commit: `695c58e`)
- **New Commit Hash**: `4f0bc4d`
- **Timestamp (IST)**: `2026-12-30 11:34:09 IST`
- **Commit Message**: `feat: add seeded quiz and daily tip content`

### Progression Summary
Added 50 bilingual quiz questions with four options, correct answers, and explanations.
Added 30 bilingual daily safety tips mapped to their safety categories.
Added SeedData orchestration with idempotent inserts and seed checks.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [bfad01f] - 2026-12-30 11:34:04 IST

- **Progression**: `52e727e` --> `18c5f7a` --> `bfad01f`
- **Old Commit Hash**: `52e727e` (changelog commit: `18c5f7a`)
- **New Commit Hash**: `bfad01f`
- **Timestamp (IST)**: `2026-12-30 11:34:04 IST`
- **Commit Message**: `feat: add seeded safety categories and bilingual topic content`

### Progression Summary
Added the 10 bilingual safety categories and official reference constants.
Added 40 bilingual safety topics across all categories with rights, steps, and precautions.
Added shared seed helpers to serialize topic rows consistently into SQLite.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [52e727e] - 2026-12-30 11:33:59 IST

- **Progression**: `6068be2` --> `e8660bc` --> `52e727e`
- **Old Commit Hash**: `6068be2` (changelog commit: `e8660bc`)
- **New Commit Hash**: `52e727e`
- **Timestamp (IST)**: `2026-12-30 11:33:59 IST`
- **Commit Message**: `feat: add core data models and SQLite database schema`

### Progression Summary
Added Dart models for categories, topics, quiz items, results, tips, progress, and helplines.
Implemented AppDatabase with SQLite schema v2, indexes, foreign keys, and constraints.
Added v1 to v2 migration logic and shared database table/name constants.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [6068be2] - 2026-12-30 11:33:50 IST

- **Progression**: `fdf6131` --> `a024d09` --> `6068be2`
- **Old Commit Hash**: `fdf6131` (changelog commit: `a024d09`)
- **New Commit Hash**: `6068be2`
- **Timestamp (IST)**: `2026-12-30 11:33:50 IST`
- **Commit Message**: `feat: add app theme, branding assets, and localization setup`

### Progression Summary
Added Material 3 light and dark theme definitions, brand colors, and category styling helpers.
Added shield logo painter, reusable state views, and Noto Sans / Noto Sans Tamil font assets.
Added English and Tamil ARB files and generated AppLocalizations classes for offline localization.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [fdf6131] - 2026-12-30 11:33:45 IST

- **Progression**: `6d32878` --> `8182733` --> `fdf6131`
- **Old Commit Hash**: `6d32878` (changelog commit: `8182733`)
- **New Commit Hash**: `fdf6131`
- **Timestamp (IST)**: `2026-12-30 11:33:45 IST`
- **Commit Message**: `chore: add flutter project scaffold and android config`

### Progression Summary
Added the Flutter Android Gradle configuration, manifest, resources, and build scripts.
Configured package identity, SDK levels, notification permissions, and launcher resources.
Added pubspec.yaml dependencies and l10n.yaml for bilingual localization generation.

### Keylogger Report
Checked latest keylog 2026-12-29__21-27-52.log (VS Code and Settings session entries only).
That session log does not contain the code edits in this commit, so no match is claimed.
This entry documents the actual staged project changes committed and pushed.

---

## [6d32878] - 2026-12-30 11:25:08 IST

- **Progression**: `None (Initial Commit)` --> `6d32878`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `6d32878`
- **Timestamp (IST)**: `2026-12-30 11:25:08 IST`
- **Commit Message**: `chore: initialize SAFELY repository structure`

### Progression Summary
Initialized the SAFELY repository with the base project root files.
Added the top-level README, OpenCode config, and ignore rules for build artifacts.
Included APK ignore rules so generated app binaries are not pushed to GitHub.

### Keylogger Report
Latest keylog (2026-12-29__21-27-52.log) shows local editor setup activity and no source-code changes.
It does not match this commit's repository bootstrap files, so this changelog records the actual staged repo initialization.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
