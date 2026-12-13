# Notice 101

A calm, scannable single-screen school notice board built with Flutter, Riverpod codegen, Dio mock adapter, Freezed, GoRouter, and `easy_localization` (English & বাংলা).

---

## How to Run

### Prerequisites
- Flutter SDK `3.50.3` / Dart `3.14.3` (or latest stable Flutter with Dart 3)
- An Android/iOS emulator, connected phone, or desktop/web target

### Steps
```bash
# 1. Install packages
flutter pub get

# 2. Generate Freezed, JSON, and Riverpod code (already committed, re-run after edits)
dart run build_runner build --delete-conflicting-outputs

# 3. Verify static analysis, formatting, and tests
dart format lib test
flutter analyze
flutter test

# 4. Run the app
flutter run
```

---

## Architecture & SOLID Principles

The project follows a feature-first clean architecture (`features/<name>/{data,domain,presentation}`) with strict unidirectional dependencies:

```text
lib/
├── core/
│   ├── debug/          # Deterministic one-shot mock failure & empty switches
│   ├── localization/   # Typed LocaleKeys for easy_localization (en / bn)
│   ├── router/         # GoRouter single-screen configuration ('/')
│   ├── storage/        # SharedPreferences provider
│   └── theme/          # Light & dark ThemeData + AppThemeTokens extension
└── features/
    └── notices/
        ├── domain/     # Pure Notice entity, NoticeFilter, NoticeFailure, abstract contracts
        ├── data/       # NoticeDto, MockNoticeAdapter (Dio), LocalReadStateStorage, NoticeRepositoryImpl
        └── presentation/
            ├── providers/  # NoticesController (@Riverpod) + NoticesViewState
            ├── screens/    # NoticesScreen (never imports data/)
            └── widgets/    # Header, filter chips, expandable card, skeleton, empty, error, controls sheet
```

### How SOLID Is Applied
- **Single Responsibility (SRP)**: `MockNoticeAdapter` simulates HTTP endpoints, `LocalReadStateStorage` persists read flags, `NoticeRepositoryImpl` coordinates both, `NoticesController` manages optimistic UI state, and each UI state (`NoticeSkeletonList`, `NoticeEmptyView`, `NoticeErrorView`, `NoticeCard`) lives in its own focused widget.
- **Open/Closed (OCP)**: `NoticeFilter.matches(Notice)` and `AppThemeTokens` allow adding new filters, categories, or theme variants without modifying list rendering or repository logic.
- **Liskov Substitution (LSP)**: `NoticeRepositoryImpl` and `LocalReadStateStorage` honor their abstract domain contracts and are cleanly swapped with fakes in widget/unit tests.
- **Interface Segregation (ISP)**: Small focused interfaces (`NoticeRepository`, `ReadStateStorage`, `MockBehaviorReader`) prevent consumers from depending on unused methods.
- **Dependency Inversion (DIP)**: `domain/` defines `noticeRepositoryProvider`; `main.dart` overrides it with `noticeRepositoryImplProvider` at startup so `presentation/` never imports `data/`.

---

## Key Decisions
1. **Dio Custom `HttpClientAdapter` (`MockNoticeAdapter`)**:
   - Executes real `Dio` requests (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, `POST /notices/read-all`) with a **5-second delay** so the loading skeleton is clearly visible.
   - Keeps read flags in memory during the session and seeds/persists changes in `SharedPreferences` (`LocalReadStateStorage`) so read state survives app restarts.
2. **Riverpod 3 Auto-Retry Disabled for Load Failures**:
   - `NoticesController` uses `@Riverpod(retry: _noRetry)` so a one-shot simulated load error stays on the friendly `"Couldn't load notices"` screen until the user taps **Retry**.
3. **Optimistic Updates, Double-Tap Guard & Kind Rollback**:
   - Tapping an unread notice expands it in place and immediately marks it read (counting down the unread badge at once). `savingIds` and `isMarkingAllRead` prevent duplicate in-flight requests on rapid double taps.
   - If saving fails, the item/list rolls back to unread and shows a floating snackbar (`"Couldn't mark as read"` with a **RETRY** action).
4. **In-App Controls Sheet (`tune` icon in header)**:
   - Lets reviewers switch **English / বাংলা**, toggle **System / Light / Dark** appearance, arm **Fail next load once**, **Fail next save once**, **Simulate empty response**, or **Reset mock & local read state** without modifying source code.
5. **Bonus Features Implemented**:
   - Category filter chips (`Exams`, `Classes`, `General`) alongside `All` and `Unread`.
   - Swipe left/right on any notice card to toggle read/unread with an **Undo** snackbar.
   - Interactive attachment chip (`Open attachment`) on notices with an `attachment_url`.

---

## What Was Cut / Scoped Out
- **Real backend & push notifications**: Intentionally omitted per brief ("Mock data only. No real API keys.").
- **Pagination / search bar**: Kept scoped to the 12-notice dataset so the single-screen layout stays faithful to the wireframe.

## What I Would Do With More Time
- Add golden screenshot tests across light/dark modes and `en`/`bn` locales.
- Add relative date formatting (`2 h ago`, `Yesterday`) computed against `server_time` from `GET /notices`.
- Add deep-link support (`/notices?filter=unread`) via `go_router` query parameters.

---

## Screenshots & Screen Recording
- Capture screenshots of **Notices (Light & Dark, EN & BN)**, **Notice opened (in place)**, **Save failed (rollback)**, **Loading**, **Empty / Unread caught up**, and **Error**, plus a 30-second phone recording under `docs/media/` before final submission.

---

## AI Usage Log
All prompts used during development are recorded sequentially in [docs/AI_PROMPTS_LOG.md](docs/AI_PROMPTS_LOG.md).
