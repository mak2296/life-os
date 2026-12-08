# AGENTS.md — Life OS | Phase 1 MVP

## 1. Product mission
Build an offline-first personal operating system for Android and iOS that turns self-reflection into daily action. The product is inspired by identity-based change, vision/anti-vision, focused missions and feedback loops. Use original copy; do not reproduce third-party articles or imply endorsement.

## 2. Agent operating rules
- Read this file before changing code. Inspect existing files and preserve working functionality.
- Implement small vertical slices; keep the app runnable after each slice.
- Do not add features outside MVP without explicit approval. Prefer simple, maintainable solutions.
- Never fabricate build/test results. Report commands run, results, and platform limitations.
- Do not commit secrets, signing credentials, personal journal data, or generated build output.
- Do not overwrite user changes or perform destructive migrations. Ask before destructive operations.
- Use stable compatible dependencies, commit the application lockfile, and document toolchain requirements. Verify package APIs against the installed versions.

## 3. Technical decisions
- Flutter + Dart (stable channel), one codebase for Android and iOS.
- Material 3, adaptive platform interactions, dark-first theme; support accessible text scaling and contrast.
- Riverpod for state/dependency injection; go_router for navigation; Drift/SQLite for structured local persistence. Use compatible packages and minimize dependency count.
- Target Android API 24+ and iOS 13+ where supported by the selected Flutter/plugins; raise minimums only when required and document changes. Use current Flutter-supported compile/target SDK settings.
- No backend, account, network dependency, analytics SDK or cloud sync in phase 1. Local data is not separately encrypted by default; do not claim otherwise.
- Store timestamps in UTC, and store calendar-day keys as local YYYY-MM-DD at the time of entry. Keep historical day keys stable across travel. Inject clock/date helpers for tests.

## 4. MVP scope
### Onboarding
- Short optional guided setup: anti-vision, ideal ordinary day, identity statement, first 30-day mission.
- Permit skipping and editing later; never block dashboard access.
- Persist onboarding completion.

### Today dashboard
- Show local date, current identity, active mission, daily XP (0–100), current streak and six default quests.
- Toggle quest completion; save immediately, support undo, and recalculate XP from persisted completion records.
- Default quests:

| Quest | XP |
|---|---:|
| 60 minutes focused work | 30 |
| 30 minutes physical activity | 20 |
| Learn and apply something useful | 20 |
| Complete one uncomfortable task | 15 |
| Nightly reflection | 10 |
| Avoid unnecessary scrolling | 5 |

- Target: 70 XP/day. A missed day does not erase lifetime XP. No negative XP.
- Default quests can be checked manually. Saving a reflection also marks its quest complete idempotently. Focus timer is deferred; users may manually mark focused work.
- Keep fixed default quests in phase 1; custom quests/weights are phase 2 to avoid historical scoring ambiguity.

### Vision
- Editable anti-vision, ideal ordinary day, identity statement and optional notes about hidden motivations.
- Prompts should encourage agency without shame or mental-health diagnoses.
- Save changes explicitly with clear confirmation and unsaved-change protection.

### Mission
- One active 30-day mission at a time: title, why, measurable outcome, start date, optional milestone checklist.
- Calendar day 1 is the start date; day 30 is start date + 29 calendar days. Use calendar arithmetic, not elapsed 24-hour intervals.
- Display elapsed days separately from milestone completion; don't equate time passed with goal achieved.
- Allow editing, completing, abandoning and archiving with confirmation. Keep history; don't auto-mark expired missions successful. Expired active missions prompt review before starting another.

### Journal & nightly reflection
- Daily reflection: what worked, what didn't, what I learned, tomorrow's most important task.
- Optional free-form journal entries for self-awareness and hidden motivations.
- One editable nightly reflection per local day; multiple free-form entries allowed. Show history ordered newest first.
- At least one non-whitespace reflection answer required to save. No automatic scoring for an empty draft.

### Stats
- Last 7 and 30 calendar days: daily XP, average XP, target-day count and quest completion counts.
- Include zero-XP days after onboarding in averages, exclude dates before onboarding and future dates; label incomplete current day.
- Current streak = consecutive days with >=70 XP; an unfinished current day does not break yesterday's streak until the day ends. Track longest streak independently by deriving from history.
- Lifetime XP = sum of daily XP, not an incrementing counter. Levels: 0, 300, 700, 1500, 3000, 6000, 10000 XP (Awakening, Awareness, Discipline, Momentum, Transformation, Mastery, Architect).
- Show useful empty states; never use fabricated metrics.

## 5. Navigation and design
Five bottom tabs: Today, Vision, Mission, Journal, Stats. Settings accessible from Today. Preserve tab state where practical. Use a premium restrained dark design: background #101211, surface #1C211D, accent #B8F58A, primary text #F5F7F5, secondary #A6B0A6. Use system fonts, generous spacing, 44pt/48dp minimum touch targets, semantic labels, visible focus and non-color-only status indicators. Respect safe areas and keyboard insets. Avoid unnecessary animations, shame-based language and manipulative engagement.

## 6. Architecture
Suggested structure (adapt to existing project):
```
lib/
  main.dart
  app/                 # app shell, routing, theme
  core/                # clock, day keys, shared widgets, validation
  data/                # database, migrations, repositories
  features/
    onboarding/
    today/
    vision/
    mission/
    journal/
    stats/
    settings/
test/                  # unit, repository, widget tests
integration_test/      # core user journeys
```
Keep scoring/date rules in pure Dart. UI consumes repository-backed state; never execute SQL directly in widgets. Use transactions when multiple records must change together. Handle loading, errors, empty states and retries. Avoid speculative abstraction.

## 7. Local data model
Use stable IDs and schema versioning. Suggested entities:
- `Profile`: singleton, onboardingCompleted, onboardingDayKey, createdAt, updatedAt.
- `Vision`: singleton, antiVision, idealDay, identity, motivationNotes, updatedAt.
- `Quest`: stable seeded ID, title, xp, sortOrder. Seed idempotently.
- `QuestCompletion`: dayKey, questId, completedAt; unique (dayKey, questId), foreign key to Quest. Unchecking removes the record.
- `Mission`: id, title, why, measurableOutcome, startDayKey, status (active/completed/abandoned), createdAt, updatedAt, closedAt nullable.
- `Milestone`: id, missionId, title, completed, sortOrder.
- `Reflection`: dayKey unique, worked, didntWork, learned, tomorrowTask, updatedAt.
- `JournalEntry`: id, dayKey, body, createdAt, updatedAt.
Enforce one active mission at the database/repository boundary. Reflection save and reflection-quest completion must occur in one transaction. Historical edits are limited to reflection/journal content; editing an old reflection can mark that day's reflection quest. Do not duplicate XP on resave. Recompute current stats on mutation, app resume, and local-day rollover while foregrounded. No destructive schema fallback.

## 8. Settings and privacy
- Explain local-only storage and that uninstalling or device loss may remove data; OS backups may apply depending on platform configuration.
- Provide explicit delete-all-data action with confirmation; reset database and onboarding state safely and reseed defaults.
- Never log journal text, identity statements, or mission contents. No unnecessary permissions.
- No export/import, biometric lock or encryption claims in phase 1. Do not send personal data to external services.

## 9. Implementation order
1. Scaffold Flutter app and platform projects; theme, routing, CI/analyzer configuration.
2. Database, migrations, repositories, seeded quests, injected clock and scoring tests.
3. Today dashboard and completion persistence; local-day rollover.
4. Onboarding and editable vision.
5. Mission lifecycle and milestones.
6. Journal, nightly reflection and atomic XP linkage.
7. Stats, settings, privacy copy and delete-all flow.
8. Accessibility, error states, integration tests and platform build verification.

## 10. Verification and acceptance
Run from project root (when tooling is available):
```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs # only if code generation is configured
dart format .
flutter analyze
flutter test
flutter test integration_test # with supported emulator/device
flutter build apk --debug
flutter build ios --simulator --no-codesign # macOS/Xcode only
```
Do not use the code-generation overwrite flag on user-authored files; inspect conflicts first. Record exact commands and actual results. iOS device signing and App Store release require Apple tooling/credentials; Android release signing is also separate.

Acceptance criteria:
- Fresh install can skip onboarding or complete it, and reopens to Today.
- All six quests sum to 100 XP; repeated taps/resaves cannot duplicate XP; undo persists after relaunch.
- New local day starts with unchecked quests; prior records and XP survive. Test midnight, DST, month/year boundaries and time-zone changes.
- Streak works with missed days and unfinished today; lifetime XP and level thresholds are correct.
- Vision edits survive restart; mission has exactly one active instance and correct 30-day date math; archive survives restart.
- Journal and reflection survive restart; saving an existing reflection does not award duplicate XP.
- Stats match persisted data and handle empty/new-install histories.
- App functions in airplane mode; no unsolicited network traffic or permissions.
- Delete-all clears user records, reseeds quests and returns to onboarding.
- Main screens fit small phones and large text; screen-reader labels and contrast are checked.
- Unit, repository and widget tests cover core behavior; integration journey covers onboarding -> quest -> mission -> reflection -> stats -> relaunch.
- Android and iOS builds verified where toolchains exist; unverified platforms explicitly identified.

## 11. Non-goals / Phase 2+
Focus timer and session history, scheduled psychological checkpoints and push notifications, custom quests, advanced charts/heatmaps, cloud sync, login, export/import, biometric lock, widgets, Apple Health/Health Connect, watch apps, AI coach, subscriptions and social features. Do not scaffold unused integrations or request their permissions.

## 12. Definition of done
A usable offline MVP with persistent real data, all five tabs, working onboarding/settings, tests and a README explaining Flutter setup, Android/iOS run steps, architecture, storage limitations and known issues. No placeholder buttons on core screens. Deliver source code, not a claim of a published app. Document deviations from this specification and remaining verification gaps.
