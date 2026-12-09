# tenminscl_notify

A single-screen, bilingual Flutter notice board application (`v1.0.0+1`) built with **Riverpod**, **GoRouter**, **Dio**, **Freezed**, and **Easy Localization**. Students can scan notices, spot unread items at a glance, expand notices in place to read their full content, mark items read/unread optimistically with rollback on failure, and switch seamlessly between English and Bangla in light or dark mode.

---

## Features Implemented

### Core (Must Have)
- **Mock API via Repository**: `MockNoticeAdapter` (Dio `HttpClientAdapter`) serves 12 fictional English/Bangla notices from `assets/mock/notices.json` with a **5-second delay** on `GET /notices` so skeleton loading is clearly visible.
- **Filter Chips & Unread Badge**: Single-line horizontally scrollable filter bar (`All`, `Unread`, `Exams`, `Classes`, `General`) with a live unread count badge beside `Unread`.
- **In-Place Expansion**: Tapping a notice expands/collapses its full localized body inside the card (no separate detail screen).
- **Optimistic Read & Mark All Read with Rollback**:
  - Single-notice **Mark as read** (inside expanded content), horizontal swipe, and **Mark all read** update UI state immediately and protect against duplicate/overlapping taps.
  - Failed saves roll back only the affected notice(s) and display a floating `SnackBar` with a `RETRY` action (no raw technical errors).
- **Persistent Read State**: Read/unread overrides survive app restarts via `SharedPreferences`.
- **All Required States**: Loading skeletons, Empty (`No notices yet`), Unread Empty (`You're all caught up`), Category Empty (`Nothing here yet`), Error (`Couldn't load notices` + `Retry`), and Pull-to-refresh.
- **Bilingual & Themeable**: English (`en`) and Bangla (`bn`) with a sliding `EN` / `BN` header toggle, zero hard-coded user strings, and Material 3 light & dark themes grounded in `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`.

### Bonus (Implemented)
- **Category Filter Chips**: `Exams`, `Classes`, and `General` in the horizontally scrollable filter bar.
- **Swipe to Toggle with Undo**: Swipe any notice horizontally to mark read/unread with an `UNDO` snackbar.
- **Attachment Chip**: Notices with a `link` render an attachment `ActionChip` inside the expanded body that copies the link to clipboard.

---

## Tech Stack

- **Flutter / Dart**: Flutter `3.47.9` / Dart `^3.13.7`
- **State Management**: `flutter_riverpod` (`^3.5.0`) + `riverpod_annotation` (`^4.0.8`) + `riverpod_generator` (`^4.0.10`)
- **Routing**: `go_router` (`^18.2.0`)
- **Networking**: `dio` (`^5.11.1`)
- **Models & Serialization**: `freezed` (`^4.0.3`), `freezed_annotation` (`^3.1.0`), `json_annotation` (`^4.12.0`), `json_serializable` (`^6.15.2`)
- **Localization**: `easy_localization` (`^3.0.8`)
- **Persistence**: `shared_preferences` (`^2.5.6`)

---

## Architecture & Folder Structure

Feature-first Clean Architecture (`presentation → domain ← data`). The `domain` layer is pure Dart with no imports from `data`, `presentation`, `dio`, or `shared_preferences`, and screens never import the `data` layer.

```text
lib/
├── main.dart                                # Bootstrap (EasyLocalization + ProviderScope)
├── app.dart                                 # MaterialApp.router, light/dark themes, AppScreenUtil init
├── core/
│   ├── localization/
│   │   ├── app_locales.dart                 # Supported locales (en, bn) & asset path
│   │   └── localized_digits.dart            # Bangla/English numeral formatting
│   ├── network/
│   │   ├── connectivity.dart                # DnsConnectivityChecker & ConnectivityInterceptor
│   │   └── dio_client.dart                  # Base Dio provider
│   ├── router/app_router.dart               # GoRouter configuration
│   ├── theme/                               # AppColors, AppSpacing, AppTypography, AppTheme
│   └── utils/screen_util.dart               # AppScreenUtil & ResponsiveExtension (.w, .h, .r, .sp)
└── features/
    └── notices/
        ├── data/
        │   ├── datasources/
        │   │   ├── mock_notice_adapter.dart       # Dio HttpClientAdapter for assets/mock/notices.json
        │   │   ├── notice_local_storage.dart      # SharedPreferences {noticeId: bool} overrides
        │   │   └── notice_remote_data_source.dart # DioNoticeRemoteDataSource
        │   ├── models/                            # Freezed + json_serializable DTOs
        │   └── repositories/
        │       ├── notice_repository_impl.dart
        │       └── notice_repository_provider.dart
        ├── domain/
        │   ├── entities/notice.dart               # Freezed Notice entity
        │   ├── failures/notice_failure.dart       # Freezed sealed NoticeFailure
        │   └── repositories/notice_repository.dart
        └── presentation/
            ├── providers/                         # NoticesNotifier, NoticesUiNotifier, derived providers
            ├── screens/notices_screen.dart
            ├── state/notices_ui_state.dart        # NoticeFilter, NoticeMutationFailure, NoticesUiState
            ├── utils/notice_time_formatter.dart   # Localized relative/formatted timestamps
            └── widgets/                           # NoticeCard, NoticeFilterBar, LocaleToggleButton, states
```

---

## How to Run

### Prerequisites
- Flutter SDK (`>=3.47.x`, Dart `^3.13.7`)
- Android Emulator, iOS Simulator, or physical device

### Steps
1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. (Optional) Regenerate Freezed / JSON / Riverpod code after model or provider edits:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Run the app:
   ```bash
   flutter run
   ```
4. Verify formatting, static analysis, and all 35 unit/widget tests:
   ```bash
   dart format --output=none --set-exit-if-changed .
   flutter analyze
   flutter test
   ```

---

## How to Verify Each State & Mock API

### Mock API Endpoints
| Endpoint | Response | Notes |
|---|---|---|
| `GET /notices` | `200` `{ server_time, notices: [...] }` | Returns all 12 notices (5s delay) |
| `GET /notices?filter=unread` | `200` `{ server_time, notices: [...] }` | Returns unread notices only |
| `POST /notices/{id}/read` | `200` `{ id, is_read: true }` | Marks one notice read (500ms delay) |
| `POST /notices/{id}/unread` | `200` `{ id, is_read: false }` | Marks one notice unread (500ms delay) |
| `POST /notices/read-all` | `200` `{ updated: <count> }` | Marks all unread notices read |

### Verifying States on Device / Emulator
1. **Loading State**: Launch the app — skeleton cards stay visible for 5 seconds while `GET /notices` completes.
2. **Empty State**: Open the `kDebugMode` bug menu (`🐛` in the top-right) → tap **Empty next load** → pull to refresh to view `No notices yet`. Marking all notices read and selecting `Unread` shows `You're all caught up`.
3. **Error State (Offline / Load Failure)**:
   - Turn off Wi-Fi/mobile data and launch/refresh (handled by `ConnectivityInterceptor`), **or** tap **Fail next load** in the debug menu and pull to refresh.
   - Reconnect and tap **Retry** to recover.
4. **Save Failed Rollback**: Tap **Fail next save** in the debug menu → tap **Mark as read** (or **Mark all read**). The item rolls back to unread and shows a floating snackbar with `RETRY`; tapping `RETRY` succeeds.
5. **Persistence Across Restart**: Mark a notice read, kill and reopen the app — the read state is restored from `SharedPreferences`.

---

## Key Decisions

- **Dio `HttpClientAdapter` + `ConnectivityInterceptor`**: Exercises the real `Dio` request/response/error pipeline with local JSON while enabling real offline testing when the device disconnects from the internet.
- **Intentional Mark-as-Read After Viewing**: Tapping a collapsed notice expands its body in place without immediately marking it read (preventing unread notices from disappearing mid-read). Users mark a notice read via the **Mark as read** button inside the expanded card, horizontal swipe, or **Mark all read**.
- **Scoped Optimistic Rollback & Concurrency Safety**: `NoticesNotifier` tracks in-flight notice IDs and mutation epochs (`_loadEpoch`, `_markAllSuccessEpoch`) so rolling back a failed single-read or mark-all operation never overwrites concurrent sibling mutations.
- **Minimal Local Storage Footprint**: `SharedPreferencesNoticeLocalStorage` persists only `{noticeId: bool}` read-state overrides (written only after successful remote saves), avoiding duplication of full notice payloads.
- **Immediate Error Surfacing**: `NoticesNotifier` disables Riverpod 3's default retry backoff (`@Riverpod(retry: _noRetry)`) so load failures immediately render the Error state with an explicit **Retry** button.

---

## What Was Cut

- **Live backend & authentication**: Mock JSON data only, no real API keys or network server (per assessment brief).
- **External URL launcher**: Omitted `url_launcher` to keep dependencies minimal; tapping an attachment chip copies the URL to clipboard and shows a confirmation snackbar.
- **Push notifications**: Out of scope for a single-screen mock notice board.

---

## What I Would Do With More Time

- **Offline Notice Cache & Sync Queue**: Cache full notice payloads locally (Drift/SQLite or Hive) so previously fetched notices remain readable offline, and queue read/unread mutations to sync automatically once reconnected.
- **In-App Attachment Preview**: Open notice links with `url_launcher` or an in-app viewer and display file type/size metadata.
- **Search & Pagination**: Add debounced search across English/Bangla titles and bodies plus cursor-based pagination for larger notice feeds.
- **Push Notifications & Deep Linking**: Integrate FCM with `go_router` deep links (e.g., `/notices?id=n_001`) so tapping a push notification opens and highlights the target notice in place.
---

## AI Usage Log

All development prompts are recorded chronologically in [docs/ai_usage_log.md](docs/ai_usage_log.md):
1. **Prompt 1** — Architecture audit & foundation setup (`Riverpod`, `GoRouter`, `Dio`, `Freezed`, `EasyLocalization`, light/dark theme)
2. **Prompt 2** — Notices `data` & `domain` layers (Freezed models, mock Dio adapter, repository, `SharedPreferences` persistence, unit tests)
3. **Prompt 3** — Riverpod state management (filtering, optimistic mutations, scoped rollback, concurrency guards, provider tests)
4. **Prompt 4** — Notice Board UI (reusable cards, skeleton/empty/error states, snackbar retry, bilingual & dark mode widget tests)
5. **Prompt 5** — Visual & functional compliance audit against `Assessment Brief.pdf` and all 6 reference screens

---

## Screenshots & Screen Recording

### Screenshots
| Notices Board | Loading State | Error State |
| :---: | :---: | :---: |
| ![Notices Board](docs/screenshots/notices.jpg) | ![Loading State](docs/screenshots/loading.jpg) | ![Error State](docs/screenshots/error.jpg) |

### Screen Recording
https://github.com/user-attachments/assets/6a61c5f7-80e5-4816-b077-c9002462b87f


