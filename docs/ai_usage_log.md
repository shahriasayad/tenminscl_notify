# AI Usage Log

## Prompt 1 — Architecture Audit & Foundation Setup

```markdown
# Task
Inspect and establish the foundational architecture of the existing Flutter project in preparation for implementing the assessment requirements.

# Context
Source of truth: `Assessment Brief.pdf`.

Mandatory technology stack:
- Flutter / Dart 3
- flutter_riverpod
- riverpod_annotation
- go_router
- dio
- freezed
- easy_localization

Architectural constraint:
`features/<feature>/{data,domain,presentation}`

# Requirements

## 1. Project Audit
- Inspect the complete existing project structure and relevant source files.
- Read all applicable `.agent` instructions.
- Inspect `pubspec.yaml`, existing dependencies, SDK constraints, application entry points, routing, theme, and state management.
- Identify reusable implementations and existing architectural inconsistencies.
- Determine the minimum changes required to satisfy the assessment architecture.

## 2. Architecture Initialization

Establish the following structural boundaries:

- `core/`: shared infrastructure, configuration, theme, localization, and reusable utilities.
- `features/notices/data/`: data sources, DTOs, models, and repository implementations.
- `features/notices/domain/`: domain entities, repository contracts, and business logic.
- `features/notices/presentation/`: screens, widgets, and state management.

Maintain strict dependency direction:
- Presentation → Domain
- Data → Domain
- Domain must not depend on Data or Presentation.
- Screens must not directly access data sources or repository implementations.

Do not create unnecessary abstractions or empty placeholder files.

## 3. Application Infrastructure

Implement or configure the following foundations:

- Riverpod initialization and application-level ProviderScope.
- GoRouter initialization using the existing routing conventions.
- Centralized theme configuration with light and dark theme support.
- Centralized design tokens for colors, typography, and spacing.
- Easy Localization initialization with English and Bangla locale support.
- Appropriate localization asset structure.
- Code-generation configuration for Riverpod and Freezed.

Do not implement notice-specific business logic at this stage.

## 4. Dependency Management
- Reuse compatible installed dependencies.
- Add only missing mandatory dependencies.
- Preserve existing version constraints wherever possible.
- Do not upgrade Flutter, Dart, or unrelated packages.
- Resolve dependency conflicts without introducing unnecessary packages.

# Implementation Constraints
- Preserve existing working functionality.
- Follow existing project conventions and `.agent` rules.
- Prefer minimal, surgical modifications.
- Avoid duplicated infrastructure and redundant abstractions.
- Maintain null safety and type safety.
- Handle initialization and asynchronous lifecycle correctly.
- Do not introduce hardcoded user-facing strings.
- Do not implement mock API, notice models, notice screens, or notice interactions in this phase.
- Do not modify unrelated configuration or build files.

# AI Usage Documentation
Create or update a dedicated AI usage log at `docs/ai_usage_log.md`.

Record this complete prompt verbatim as the first development prompt. Preserve subsequent prompts in chronological order without rewriting their original content.

# Verification
Execute the relevant commands:

1. `flutter pub get`
2. Run required code generation if applicable.
3. `dart format .`
4. `flutter analyze`
5. Run existing relevant tests.

Inspect all modified files and verify:
- Dependency resolution succeeds.
- Application initializes successfully.
- ProviderScope is configured correctly.
- Routing is functional.
- Localization initialization works.
- Light and dark themes are configured.
- Existing functionality remains intact.

Resolve all errors introduced by implementation.

# Completion Report
Provide:
1. Initial project audit findings.
2. Implemented architecture and final directory structure.
3. Modified and created files.
4. Dependency changes with justification.
5. Code-generation results.
6. Verification commands and actual results.
7. Remaining issues and blockers.

Do not proceed to the next implementation phase. Do not report successful verification unless the corresponding commands have actually passed.
```


## Prompt 2 — Notices Data & Domain Layers

```markdown
Implement the Notices `data` and `domain` layers per `Assessment Brief.pdf`:
- Freezed `Notice` entity, `NoticeFailure`, and JSON-serializable DTOs
- Mock Dio `HttpClientAdapter` serving 12 English/Bangla notices from local JSON (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`) with in-memory read state and one-shot load/save failure switches
- `NoticeRepository` contract in `domain/` and `NoticeRepositoryImpl` in `data/`
- Persistent `{noticeId: bool}` read-state overrides via `shared_preferences` (persisting only on successful saves)

Add unit tests for serialization, endpoints, persistence across restarts, and failures.
```

## Prompt 3 — Notices Riverpod State Management

```markdown
Implement Riverpod state management for Notices using `riverpod_annotation`:
- Separate canonical notice data (`NoticesNotifier`) from UI interaction state (`NoticesUiNotifier`) and derived filter/unread-count providers
- Optimistic `markAsRead` and `markAllAsRead` with scoped rollback, duplicate/overlap guards, and pull-to-refresh preserving existing content

Add provider unit tests covering loading, empty/error states, filtering, optimistic updates, rollback isolation, concurrency, and retry.
```

## Prompt 4 — Notice Board Presentation Layer

```markdown
# Task
Implement the complete Notice Board presentation layer and integrate it with the existing Riverpod state-management layer.

# Requirements

## 1. Main Screen
- Implement a single-screen notice board.
- Display application header and unread count badge.
- Add All and Unread filter chips.
- Add Mark all read action.
- Display notices using reusable, independently maintainable widgets.

## 2. Notice Card
- Display localized title, category, and publishing time.
- Differentiate read and unread notices using visual hierarchy, typography, indicators, and appropriate styling.
- Make unread status identifiable without relying on color alone.
- Support in-place card expansion to display the complete localized notice body.
- Opening an unread notice must invoke the existing optimistic mark-as-read operation.
- Support expanding and collapsing notices without navigating to a separate screen.

## 3. UI State Rendering
Implement dedicated presentation states:

- Loading: skeleton notice cards.
- Success: notice list.
- Empty: friendly empty-state illustration/icon and message.
- Unread filter empty: "You're all caught up".
- Error: readable error message and Retry action.

Preserve existing content during refresh when supported by the current state architecture.

## 4. Interaction Integration
- Connect All/Unread filters to existing providers.
- Bind unread count to provider state.
- Connect Mark all read to the existing notifier.
- Display mutation failure through a snackbar with Retry action.
- Ensure snackbar retry invokes the appropriate existing mutation.
- Implement pull-to-refresh.
- Prevent duplicate interactions during active mutations.
- Preserve optimistic updates and rollback behavior.

## 5. Localization and Theming
- Use existing Easy Localization configuration for English and Bangla.
- Add all required UI strings to the appropriate translation files.
- Use existing theme tokens for colors, typography, spacing, and component styling.
- Support light and dark modes.
- Avoid hardcoded user-facing strings and arbitrary styling values.

## 6. Component Structure
Create reusable presentation components where justified:
- Notice screen.
- Notice card.
- Notice list.
- Filter controls.
- Unread count indicator.
- Loading skeleton.
- Empty state.
- Error state.

Keep screen-level orchestration separate from individual widget rendering.

# Constraints
- Integrate with existing providers and domain models.
- Do not duplicate business logic or introduce new state-management mechanisms.
- Do not access data sources directly from widgets.
- Do not modify the repository or mock API implementation.
- Do not introduce unnecessary dependencies.
- Preserve existing navigation and application infrastructure.
- Keep the implementation aligned with the supplied assessment wireframes.

# Verification
- Run `dart format .`.
- Run `flutter analyze`.
- Run `flutter test`.
- Verify notice expansion and collapse.
- Verify All/Unread filtering and unread count.
- Verify optimistic read updates and rollback feedback.
- Verify loading, empty, and error presentations.
- Verify pull-to-refresh and retry.
- Verify English/Bangla switching and light/dark themes.
- Inspect the UI on an emulator or physical device and correct layout issues.


# Completion Report
Report implemented widgets, screen integration, modified localization resources, interaction behavior, test results, and any remaining UI issues.
```




## Prompt 5 — Visual & Functional Compliance Audit + Gap Fixes

```markdown
## Task
Perform a comprehensive visual and functional compliance audit of the existing application against the original assignment PDF and the six reference screens I will provide.
```
