# AI Usage & Prompts Log

Every prompt sent during the development of **Notice 101** is logged below in order, along with how the AI output was verified.

---

## Prompt 1
> This is the assesment brief, follow it properly and maintain the SOLID principal of software engineering, also follow the architecture that mentioned in pdf, develop the same design according to the pdf. Follow the whole pdf. and before starting give me a summary what you are gonna do.
> *(Attached: `Notice 101` 4-page PDF brief)*

- **Action taken**: Reviewed all 4 pages of the PDF (Goal, Design direction, Screens, Loading/Empty/Error states, Must-have & Bonus requirements, Stack & rules, Mock API table, and Starter JSON) and produced a full architecture and implementation plan before writing code (with environment verified as `Flutter 3.50.3` / `Dart 3.14.3`).

## Prompt 2
> first answer one question before you start how you gonna handle mock api?

- **Action taken**: Explained the `Dio` + custom `HttpClientAdapter` (`MockNoticeAdapter`) design, 5-second simulated delay, in-memory state + `SharedPreferences` persistence across restarts, and deterministic debug switches (`failNextLoad`, `failNextSave`, `simulateEmptyList`).

## Prompt 3
> git remote add origin https://github.com/TanvirAlHasib/10M_school_assessment.git
> this the github location for this project use meaningful comments with conventional way

- **Action taken**: Initialized the Git repository on `main`, configured the `origin` remote, scaffolded the Flutter project, and implemented the full feature using Conventional Commits.

## Prompt 4
> start again

- **Action taken**: Diagnosed why the earlier sandboxed `flutter create` stalled on SDK artifact caching, scaffolded cleanly with `flutter create --no-pub`, configured dependencies, implemented all layers, generated Freezed/JSON/Riverpod code, and verified everything with `dart format`, `flutter analyze`, and 12 unit + widget tests.

## Prompt 5
> you have not added flutter localization package because of that app is crashing when I am trying to change language. Add it and make a proper commit

- **Action taken**: Added `flutter_localizations` (`sdk: flutter`) directly in `pubspec.yaml` and wired `...GlobalMaterialLocalizations.delegates` (from `material_ui`) alongside `...context.localizationDelegates` in `MaterialApp.router` so switching to Bangla (`bn`) resolves `MaterialLocalizations` cleanly without throwing `No MaterialLocalizations found`. Added a widget test covering live `en` <-> `bn` switching.

---

## Verification & Ownership Summary
- **Static analysis**: `flutter analyze` → `No issues found!`.
- **Formatting**: `dart format lib test` → `Formatted 41 files (0 changed)`.
- **Tests**: `flutter test` → 13/13 tests passed (`mock_notice_adapter_test.dart` and `notices_screen_test.dart`).
- **Key manual catches during AI review**:
  - Disabled Riverpod 3.x automatic retry (`@Riverpod(retry: _noRetry)`) on `NoticesController` so one-shot load failures properly surface the Error state and wait for manual Retry instead of silently auto-recovering.
  - Enforced strict layer boundaries via `domain/providers/notice_repository_provider.dart` overridden in `main.dart`, ensuring `presentation/` never imports `data/`.
  - Avoided a redundant 5-second fetch inside `NoticeRepositoryImpl.markAllAsRead()` by tracking fetched notice IDs for batch local persistence.
