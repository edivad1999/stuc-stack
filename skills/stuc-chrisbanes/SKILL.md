---
name: stuc-chrisbanes
description: >-
  Fail-closed stuc glue for chrisbanes/skills. Requires `npx skills add
  chrisbanes/skills`. Use on Android/Kotlin Compose and Kotlin design work in
  this stack. Cluster routing belongs to the installed chrisbanes skill
  `using-chrisbanes-skills`, not this file.
---

# Stuc chrisbanes glue

This file is **not** a Compose treatise and **not** a second router. Leaf and cluster routing belongs to the **installed** chrisbanes skill `using-chrisbanes-skills`. Do not copy cluster bodies into this plugin. Do not treat this glue as that router. (P29)

## When (Android / stuc tasks)

Official Google `android/skills` (`using-android-skills`) lead on Android tasks and take precedence whenever an official Android skill applies (`jetpack-compose-performance`, `testing-setup`, `styles`, `edge-to-edge`, `adaptive`, `navigation-3`, `navigation-event`, `migrate-xml-views-to-jetpack-compose`, profiling, security, Play, form factors, AI). Load this glue and the installed chrisbanes router **after** any matching `android/skills` (or on their own for pure Kotlin/Compose structure and Gradle runs) when the task needs:

- Compose state, effects, slots, animations, focus, or Compose test shape
- Kotlin Flow, coroutines, control flow, API/types, or KMP expect/actual
- Agent-initiated Gradle assemble or check (`gradle-run`)

Device proof stays `android-verify`. See [`../stuc-mode/references/android-skill-dictionary.md`](../stuc-mode/references/android-skill-dictionary.md) for the combined call chain.

HEAD cluster names (installed, not vendored): `compose-state-and-effects`, `compose-performance`, `compose-component-design`, `compose-animations`, `compose-focus-navigation`, `compose-ui-testing-patterns`, `kotlin-concurrency-and-flow`, `kotlin-api-design`, `kotlin-control-flow`, `gradle-run`, plus `android-benchmark-comparison` and `release-kotlin-library`.

Removed pre-cluster entrypoints (`compose-state-authoring`, `compose-state-hoisting`, `compose-side-effects`, `compose-recomposition-performance`, `compose-stability-diagnostics`, `compose-state-deferred-reads`, `compose-modifier-and-layout-style`, `compose-slot-api-pattern`, `kotlin-coroutines-structured-concurrency`, `kotlin-flow-state-event-modeling`, `kotlin-types-value-class`, `kotlin-multiplatform-expect-actual`) are **not** what a new install provides. Do not wait for them.

## Fail closed

Before advising or editing, confirm both of these resolve **outside this plugin tree** (agent skill dirs / chrisbanes install):

1. The chrisbanes router `using-chrisbanes-skills`.
2. `compose-state-and-effects` (or the named cluster for this task).

If either is missing:

1. Stop.
2. Tell the user to install:

```
npx skills add chrisbanes/skills
```

Claude Code: `/plugin marketplace add chrisbanes/skills` then `/plugin install chrisbanes-skills@chrisbanes-skills`.

Codex:

```
codex plugin marketplace add chrisbanes/skills --ref main
codex plugin add chrisbanes-skills@chrisbanes-skills
```

Do not invent Compose/Kotlin design advice to paper over the missing skill. Do not vendor a copy. Do not answer from this file's overlays alone.

## Route

1. Load the installed chrisbanes `using-chrisbanes-skills`. Follow its table. Do not duplicate it here.
2. Apply the stuc overlays below after the upstream skill is loaded, not instead of it.

`kotlin-control-flow` and `gradle-run` are chrisbanes skills on HEAD. This plugin does not ship their procedures.

## Stuc overlays (do not replace the clusters)

- Reuse existing design-system composables and modifiers. Search before reimplementing, and check prior migrations for the same legacy component. (P9)
- Keyboard, IME, and focus are product acceptance, not polish. Load `compose-focus-navigation` when that is the work. (P14)
- Nested routes get a ViewModel per back-stack entry. Do not reuse one VM across subroutes. (P11)
- Copy the last similar screen. Do not invent a new Compose architecture per screen. (P8)
- No local `@Composable` or local `fun` inside another `fun`; extract top-level or class-level `private` functions with parameters. (P38, P60)
- `XScreen` takes its concrete VM, hoists `Activity` callbacks (`LocalContext.current` suffices for context-only alerts), owns screen view tracking, and renders stateless `XContent(state, onIntent)`. WebView-only screens skip `@Preview`, screenshot tests, and `XContent` splits. (P40, P61, P62)
- Peek-style `HorizontalPager`s use fixed `contentPadding` plus a `PageSize` fraction object; never measure width with `onGloballyPositioned` or `BoxWithConstraints`. (P64)
- Animate modal bottom sheet size inside the sheet body, never on the host container; wrap sheet previews in the real sheet host with `SheetValue.Expanded`. (P66)
