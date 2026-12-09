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
