---
name: kotlin-best-practices
description: >-
  Opinionated Kotlin type and API discipline for this stack. Use when editing
  .kt/.kts types, signatures, Flow/StateFlow, coroutines, KMP boundaries, or
  JSON/codegen. Loads chrisbanes Kotlin clusters by name; does not replace them.
---

# Kotlin best practices

Syntax and coroutine/Flow/API rules live in **chrisbanes/skills**. This file adds opinionated overlays and fail-closed routing. Do not duplicate those clusters.

If a named chrisbanes skill does not resolve, stop and print `npx skills add chrisbanes/skills`. (P29)

## Load upstream (required)

| Concern | Skill |
|---|---|
| Types, signatures, illegal states, exhaustive `when` at the type level | `principle-type-system-discipline` then chrisbanes `kotlin-api-design` |
| `when` shape / guard conditions / smart casts | chrisbanes `kotlin-control-flow` |
| State vs events, `stateIn`, one-shot delivery, scopes, cancellation, `runBlocking` | chrisbanes `kotlin-concurrency-and-flow` |
| expect/actual vs interfaces, function placement, value classes | chrisbanes `kotlin-api-design` |
| Agent-initiated Gradle assemble / check | chrisbanes `gradle-run` |

Android UI, navigation, insets, performance, and platform workflows: `using-android-skills` first. Compose code idioms/state/effects/slots: complement with `stuc-chrisbanes` then installed `using-chrisbanes-skills`, not this file.

## Overlays (evidence-backed)

**Simplest change that fits the existing architecture.** Extra layers need demonstrated duplication, not a hypothetical future. (P1)

**App/UI modules never import data-layer DTOs or entities.** Domain models and interfaces on the app-facing side; data maps and implements repositories. Do not add new app→data model imports. (P2)

**Ask, do not pick** library vs dynamic-feature extraction, tracking module shape, shared app-layer, flavors-on-every-module, Robolectric expansion, or error-handling unification. See `stuc-mode/references/android-opinions.md`.

**KMP.** When migrating, share data/domain. Keep resources native unless the user says otherwise. Do not assume shared Compose UI. Close with a real Android assemble. Load `kotlin-api-design`. If the user points at a sibling repo, copy that Gradle/KMP layout. (P5)

**LiveData → StateFlow** when touching a screen that still uses LiveData, including result wrappers if the project has them. Load `kotlin-concurrency-and-flow`. (P10)

**Nested routes:** new ViewModel instance per back-stack entry. (P11)

**Handler names describe the next action**, not the past event. (P22)

**Boolean behavior changes** are named parameters with safe defaults (off) unless the user specifies otherwise. (P25)

**One JSON stack.** Do not add a second serializer beside the house stack. For new Kotlin JSON, kotlinx.serialization is the default destination. Shared serializers live in the module that already owns them. (decision 2026-03-04; P21)

**Codegen.** If the repo already has a codegen DSL, new generated code uses it. Do not mass-rewrite existing call sites in the same change. (P24)

**Generated sources** (i18n/keys/copies): accept conflict, regen via Gradle, then the project’s format/lint. Do not hand-merge generated files. (P23)

**Environment flags are product boundaries.** Do not apply a change across environments the project treats as separate. (P32)

**Minimal public surface.** Declarations only the module uses are `internal`. (P34)

**Reuse before wrapping.** Prefer existing stdlib, platform, or design-system types over a new wrapper model. (P36)

**Variants are one sealed hierarchy** declared in one file with nested implementations, not parallel draft models. Load `kotlin-api-design`.

**Per-ViewModel effects.** Each ViewModel owns a nested sealed `Effect` type with only the effects it emits. (P40)

**Use cases in domain.** Extracted use cases go in the domain module whenever their dependencies allow; keep them in the app module only when they need app-only dependencies. (P54)

**ViewModel internal state and mapper.** Hold mutable flow/draft/flag/step data in one private `InternalState` updated atomically (never loose private `var`s beside `StateFlow`; `Job` handles may stay as `var`s). Map `InternalState` to a minimal, UI-shaped public `State` (never a 1:1 field copy) in a dedicated testable mapper class. Keep UI animation and display delays out of ViewModels. (P55)

**Unwrapped nav and launch args.** Pass unwrapped, typed launch or nav arguments directly to the screen or ViewModel via DI parameters (`parametersOf`). Do not inject `SavedStateHandle` solely to unpack nav args, and do not pass raw `Bundle`s or Safe-Args wrapper classes into ViewModels. Multi-param Activity launches use one `@Parcelize` args class. (P56)

**No local functions anywhere.** Never declare `fun` inside another `fun` (composables, ViewModel methods, `when` branches, or test helpers); extract top-level or class-level `private` functions with parameters. (P60)

**when-branch comments.** Place comments on `when` branches on their own line above the branch so ktlint does not detach trailing comments onto the next branch. (P67)

**No "chrome" wording.** Never use `"chrome"` in identifiers, KDoc, comments, deprecation messages, or copy; name the concrete parts or use `"options"`. (P67)

**R8-safe code over keep rules** when the library supports R8: no `Resources.getIdentifier` or unannotated `Class.forName`, use `NavDestination.hasRoute<T>()` instead of `::class.qualifiedName` comparisons, and never use runtime `kotlin.reflect.typeOf<T>()` on generic classes. (P45)

**Case-insensitive renames.** On macOS, rename casing-only `.kt` file changes through a temporary name (`git mv` twice) so the old casing does not stay on disk. (P71)
