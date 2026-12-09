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
# Task
Implement the Notices feature's data and domain layers, including typed models, mock API, repository abstraction, and persistent read-state storage.

# Context
Source of truth: `Assessment Brief.pdf`.

The existing project foundation has already been established. Inspect the actual implementation before making changes.

Mandatory stack:
- flutter_riverpod
- riverpod_annotation
- dio
- freezed
- Dart 3

Architecture:
`lib/features/notices/{data,domain,presentation}`

# Requirements

## 1. Existing Architecture Inspection
- Inspect existing project structure, dependencies, generated files, and `.agent` instructions.
- Review the current theme, localization, and architecture without modifying unrelated components.
- Reuse existing infrastructure and conventions.
- Read the complete assessment brief, including the mock JSON data and API contract.

## 2. Domain and Data Models
Implement immutable, strongly typed models using Freezed where appropriate.

Notice fields:
- id
- category
- title_en
- title_bn
- body_en
- body_bn
- published_at
- is_read

Also model the API response structures:
- GET response: server_time, notices
- Single-read response: id, is_read
- Read-all response: updated

Implement appropriate JSON serialization and deserialization.

## 3. Mock API
Implement the mock API using Dio with a mock adapter or a plain fake implementation, selecting the approach that best fits the existing architecture.

Support these endpoints:

- GET `/notices`
- GET `/notices?filter=unread`
- POST `/notices/{id}/read`
- POST `/notices/read-all`

Requirements:
- Load fictional notice data from a local JSON asset.
- Include all 12 notices required by the assessment.
- Maintain read flags in mock API memory.
- Return updated state on subsequent GET requests.
- Implement a one-shot debug failure mechanism for the next load or save operation.
- Reset the failure flag after triggering it.
- Return appropriate response structures and error behavior.

Do not introduce a real backend or API credentials.

## 4. Repository Layer
Implement:
- Abstract repository contract in the domain layer.
- Concrete repository implementation in the data layer.
- Data-source abstraction where justified.
- Typed return values and predictable error propagation.

The presentation layer must not depend on Dio, mock API internals, or data-layer implementations.

## 5. Persistent Read State
Persist notice read/unread flags using an existing compatible storage solution or the smallest appropriate additional dependency.

Requirements:
- Restore saved read states after application restart.
- Preserve server-provided initial states when no local override exists.
- Synchronize persisted states with successfully completed read operations.
- Ensure failed save operations do not persist unsuccessful changes.
- Keep mock API memory and local storage consistent.

Do not persist unnecessary notice content when only read-state overrides are required.

## 6. Technical Constraints
- Keep domain models independent of infrastructure.
- Use proper asynchronous handling and null safety.
- Avoid duplicated serialization or repository logic.
- Avoid unnecessary abstractions and dependencies.
- Do not implement presentation screens or UI.
- Do not implement Riverpod presentation providers in this phase.
- Do not modify routing, theme, or unrelated application infrastructure.
- Follow existing naming conventions and `.agent` rules.


# Verification

Implement relevant unit tests covering:

1. JSON deserialization and serialization.
2. Fetching all notices.
3. Fetching unread notices.
4. Single-notice read operation.
5. Mark-all-read operation.
6. Initial read-state restoration.
7. Persistence across repository reinitialization.
8. One-shot mock API load failure.
9. One-shot mock API save failure.
10. Error propagation through the repository.

Run:
- `dart run build_runner build --delete-conflicting-outputs` when code generation is required.
- `dart format .`
- `flutter analyze`
- `flutter test`

Fix all errors introduced by the implementation.

# Completion Report

Report:
- Implemented files and responsibilities.
- Final data/domain architecture.
- Mock API implementation details.
- Persistence strategy.
- Dependency changes and justification.
- Test coverage and actual results.
- Remaining issues or blockers.

Do not proceed to presentation providers or UI implementation. Stop after completing and verifying this phase.
```


## Prompt 3 — Notices Riverpod State Management

```markdown
# Task
Implement the Notices feature's Riverpod state management, including asynchronous data loading, filtering, optimistic mutations, rollback, and refresh coordination.

# Context
Use the existing domain models, repository contract, and data-layer implementation.

# Requirements

## 1. Provider Architecture
- Implement providers using `riverpod_annotation`.
- Create the necessary generated provider declarations.
- Separate data-fetching state from UI interaction state where appropriate.
- Keep repository access behind the domain contract.
- Avoid duplicated state and unnecessary provider dependencies.

## 2. Notice State
Support:
- Initial loading.
- Successfully loaded notices.
- Empty notice collection.
- Fetch failure.
- Refreshing existing data.
- Current All/Unread filter.
- Dynamically calculated unread count.
- Currently expanded notice ID.

## 3. Filtering
- All: display every notice.
- Unread: display only notices where `is_read == false`.
- Calculate unread count from the canonical notice state.
- Filter changes must not trigger unnecessary API requests.
- Preserve notice state when switching filters.

## 4. Optimistic Mutations

**Single notice:**
- Immediately update the selected notice to read.
- Immediately recalculate unread count.
- Execute repository mutation.
- On failure, restore the previous state.
- Expose a recoverable mutation error with retry capability.

**Mark all read:**
- Optimistically mark all unread notices as read.
- Update unread count immediately.
- Execute repository mutation.
- On failure, restore the complete previous read-state snapshot.
- Expose a recoverable error.

## 5. Concurrency and Consistency
- Prevent duplicate mutations for the same notice.
- Prevent overlapping mark-all operations.
- Handle concurrent single-notice and mark-all operations without stale-state overwrites.
- Ensure rollback only affects state owned by the failed operation.
- Prevent asynchronous responses from overwriting newer state.
- Keep repository persistence and provider state consistent.

## 6. Refresh and Retry
- Implement pull-to-refresh-compatible state operations.
- Preserve existing content during refresh where appropriate.
- Support retry after initial fetch failure.
- Reconcile refreshed repository data with persisted read states.

## 7. Presentation Integration
Expose typed, UI-consumable state and notifier methods for:
- Loading notices.
- Changing filters.
- Expanding/collapsing notices.
- Marking individual notices as read.
- Marking all notices as read.
- Refreshing.
- Retrying failed mutations.

Do not implement widgets or screens in this phase.

# Verification

Add focused provider/unit tests covering:
- Initial loading and successful fetch.
- Empty and error states.
- All/Unread filtering.
- Unread count updates.
- Optimistic single-read operation.
- Single-read rollback.
- Optimistic mark-all operation.
- Mark-all rollback.
- Duplicate mutation protection.
- Concurrent mutation consistency.
- Refresh and retry behavior.

Run code generation, `dart format .`, `flutter analyze`, and `flutter test`.


# Completion Report
Summarize implemented providers, state ownership, mutation coordination, rollback strategy, test results, and modified files.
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


