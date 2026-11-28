# Changelog

All notable changes to this project will be documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.1.0+2] - 2026-04-05
### Features
- add automated release script and changelog generator to streamline versioning and deployment
- introduce reusable AppSegmentedControl widget and integrate into notification screen
- implement responsive 4-column grid system and platform-aware layout tokens
- Add new foundation demos for authentication, pagination, and global error handling to the explorer registry.
- Implement JWT-based authentication with token refresh and a generic pagination system.
- add `AppMetaPill` widget, introduce tests for locale and theme controllers, and remove `AddTaskModal`.
- Introduce `mobile-app-financial-planning` skill, update `design-research` and `mobile-product-leadership`, and remove nine other skills.
- Introduce system-design skill, remove multiple deprecated skills, and update flutter-development and ui-ux-pro-max skills.
- Add new mobile-focused skills covering system design, development, architecture, and more, and update the UX writing skill.
- Implement task feed feature with new widgets, update core components, and refine existing screens.
- Introduce `isRunningInTest` flag for cross-platform test environment detection, replacing platform-specific checks in widgets and enabling its use in integration tests.
- Adjust linter rules by re-enabling `prefer_const_constructors`, disabling `avoid_dynamic_calls` and `sort_pub_dependencies`, and adding rationales for all overrides.
- Add `AsyncValueX` extension with `toViewState` method for streamlined `AsyncValue` to `AsyncViewState` conversion.
- Introduce various new presentation widgets for the home and explore screens.
- Implement `Result` type for all task use cases and integrate failure handling in the task feed controller.
- centralize error reporter creation into a new factory function.
- add a feature scaffolding script and a guide for adding new features
- Update app name and ID placeholders across platforms, add customization documentation, and improve route matching robustness.
- Implement structured task management with domain entities, repositories, use cases, and Riverpod integration.
- Add localization for profile and task detail screens and update the locale controller warning message.
- Enhance accessibility by adding Semantics widgets and labels to core UI components.
- Enhance `AppTextField` with input assertions, improved controlled/uncontrolled state management, and `mounted` checks.
- Implement environment-aware error reporting with a factory.
- introduce `ApiClientInterface` and expand `ApiClient` with comprehensive HTTP methods including `getOne`, `post`, `put`, `patch`, `delete`, and `postForm`.
- Implement priority tasks and recent activity features on the home screen.
- Migrate from starkon feature to a new home feature, updating UI components, routing, and theme.
- Introduce a comprehensive component explorer with new generic UI widgets, replacing outdated project-specific components and refactoring theme definitions.
- Introduce `AppSlidableItem` for swipe actions on tasks and add new design tokens for task swipe and filter chips.
- add boolean key-value store functionality to FakeKeyValueStore
- Implement notification preference management, localize settings, and introduce a new switch component.
- add Starkon feature with new screens, shared widgets, and theme definitions.
- Add numerous agent skills and shared UI components, and update app theme, localization, and core project files.
### Refactors
- Remove redundant `SafeArea(top: false)` from explorer screens and demo scaffold.
- update agent skills by replacing general architecture and design with specialized mobile-centric capabilities.
- Remove various agent skill definitions.
- Remove sample items and extensive home feature components, adjust core UI, localization, and add range slider.
- reimplement ExplorerErrorBoundary to correctly catch and display Flutter rendering errors by overriding ErrorWidget.builder.
- extract task filtering logic into a new `TaskFilterService` and update its usage in the task feed screen.
- Enforce flavor-specific app entrypoints and add package info dependencies.
- Update TaskItem to use string keys for icons and hex color codes.
- Migrate routing to use `go_router_builder` for declarative route management.
- Standardize UI components with `App` prefix and update integration tests to cover the initial user journey.
### Other
- docs: add PROJECT_ANALYSIS.md to document technical architecture and project roadmap
- Refactor: Update agent skills by introducing mobile-first marketing, Flutter implementation planning, and mobile product leadership, while removing outdated planning and leadership skills.
- chore: Remove deprecated agent skill definitions.
- docs: Update release checklist with detailed CI/CD setup.
- docs: Update audit report to reflect the project's transformation into a production-grade, Clean Architecture-based framework with Typed Routing.
- test: add unit tests for AppSwitch, AppTextField, AppBadge, AppButton, and AppChip widgets
- docs: Enhance audit report with details on Dart 3 features, Riverpod Generator, BottomSheetService, design-first approach, and mocking strategy.
- docs: Add release checklist and clarify showcase screen data sources; refactor: Update task feed screen tests for state-driven behavior.
- docs: Add a comprehensive audit report for the Flutter template.
- first commit

## [1.0.0+1] - 2026-04-05

### Initial Milestone

- Modernize layout system to be platform-aware.
- Implement responsive grid and typography.
- Set up automated versioning and changelog system.
