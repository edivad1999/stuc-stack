# Android and Kotlin skill dictionary (call chain)

Use this lookup whenever an Android or Kotlin task runs under `stuc-mode`.

## Precedence and call chain

Official Google **`android/skills`** are the primary source of truth for Android development. **`chrisbanes/skills`** complement them on Kotlin language idioms, Compose code structure where Google has no dedicated leaf, and Gradle runs. If guidance overlaps (`jetpack-compose-performance` vs `compose-performance`, `testing-setup` vs `compose-ui-testing-patterns`, `styles` vs `compose-component-design`), **read `android/skills` first and let official Android guidance win** (while existing repository precedent wins per `P8`).

1. **Match the intent below.** Pick every row that matches the task you are doing.
2. **Read official `android/skills` first.** Load every matching Google skill via [`using-android-skills`](../../using-android-skills/SKILL.md) (and `android-cli`) before designing or writing code. Install missing leaves on demand (`android skills add <skill-id>` or `android skills add --all`).
3. **Read complementary `chrisbanes/skills` second.** Load the listed Compose/Kotlin idioms or `gradle-run` via [`stuc-chrisbanes`](../../stuc-chrisbanes/SKILL.md) → installed `using-chrisbanes-skills` (`npx skills add chrisbanes/skills` if missing).
4. **Apply `stuc` overlays.** Read [`kotlin-best-practices`](../../kotlin-best-practices/SKILL.md) and [`android-opinions.md`](android-opinions.md) (`P#` rules) for that row.
5. **Run the `stuc-mode` playbook and verify.** Execute `Feature`, `Bug fix`, `Perf issue`, `Refactoring`, `Visual parity`, `Trace forensics`, `Runtime forensics`, or `Investigation`. Pass the exact official skill names into any `stuc-agent` subagent brief, then verify with `gradle-run` and `android-verify`.

---

## Compose UI, navigation, migrations, and form factors (`android/skills` primary)

Route through [`using-android-skills`](../../using-android-skills/SKILL.md) first; layer complementary `chrisbanes/skills` clusters second.

| When you are trying to... | Read official skills (order) | Apply stuc overlays | Playbook and proof |
|---|---|---|---|
| Audit or optimize Compose recomposition performance, frame drops, or stability | `jetpack-compose-performance`, then `compose-performance` (add `android-profiler` when measuring or querying a live Perfetto trace) | `stuc-chrisbanes`, `benchmark-checklist`, `android-opinions.md` (`P39` `derivedStateOf`, `P18`) | `Perf issue` / `Hillclimb` → `android-verify` |
| Adopt or migrate to Jetpack Compose Styles API (`Modifier.styleable`, component themes, Style attributes) | `styles`, then `compose-component-design` | `android-opinions.md` (`P4`, `P9`, `P63`) | `Feature` / `Refactoring` → `compose-ui-testing-patterns`, `android-verify` |
| Fix edge-to-edge overlaps with status/nav bars, IME insets, or system bar legibility | `edge-to-edge` | `using-android-skills`, `android-opinions.md` (`P13`, `P14`, `P66`) | `Bug fix` / `Feature` → `android-verify` |
| Adapt UI across phones, tablets, foldables, desktop, TV, Auto, or XR (MediaQuery, Nav3 Scenes, Grid/FlexBox, mouse/keyboard) | `adaptive`, then `compose-focus-navigation` (when keyboard/desktop/TV apply) | `android-opinions.md` (`P13`, `P14`) | `Feature` / `Visual parity` → `compose-ui-testing-patterns`, `android-verify` |
| Set up or migrate to Jetpack Navigation 3 (backstacks, scenes, dialogs/sheets, conditional nav, deep links, results, Hilt/ViewModel interop) | `navigation-3`, then `compose-state-and-effects` and `kotlin-control-flow` (for sealed keys) | `android-opinions.md` (`P11` VM per back-stack entry, `P45` `hasRoute<T>()`, `P56` unwrapped args, `P57` router gates) | `Feature` / `Refactoring` → `gradle-run`, `android-verify` |
| Intercept back gestures, run Predictive Back, scope parent-child dispatchers, or migrate `BackHandler` on SDK 36+ | `navigation-event`, then `compose-state-and-effects` (for Compose handlers) | `android-opinions.md` (`P13`, `P33` pin requests literal) | `Feature` / `Bug fix` → `gradle-run`, `android-verify` |
| Migrate XML Views / Fragments to Jetpack Compose | `migrate-xml-views-to-jetpack-compose`, plus `edge-to-edge` / `navigation-3` as needed, then `compose-state-and-effects` and `compose-component-design` | `using-android-skills`, `kotlin-best-practices`, `android-opinions.md` (`P8`, `P9`, `P20` dead-code sweep, `P38–P40`, `P60–P65`) | `Feature` / `Visual parity` → `compose-ui-testing-patterns`, `gradle-run`, `android-verify` |
| Design or set up unit, Compose UI, screenshot, or E2E test suites | `testing-setup`, then `compose-ui-testing-patterns` | `android-opinions.md` (`P15–P17`, `P42`, `P43`, `P60`, `P62`, `P66`, `P68`) | `Feature` / `Visual parity` → `gradle-run` (`--tests` class filters) |
| Build or update home screen widgets with Jetpack Glance | `glance-canonical-layouts` (layouts) and `glance-appwidget-updates-and-memory` (WorkManager/DataStore refresh, RemoteViews bitmap limits, API 37 receivers) | `kotlin-best-practices`, `android-opinions.md` (`P23`, `P45`) | `Feature` / `Bug fix` → `gradle-run`, `android-verify` |
| Add stylus/touch drawing or custom brushes with Jetpack Ink (`androidx.ink`) | `ink-app-builder` (surface/strokes/erasing/Room) and `ink-custom-brush-builder` (`BrushFamily` / `BrushBehavior`), then `compose-state-and-effects` and `kotlin-api-design` | `kotlin-best-practices` | `Feature` → `gradle-run`, `android-verify` |
| Migrate Android TV Leanback UI to Jetpack Compose for TV (`androidx.tv`) | `leanback-to-compose-tv-migration`, then `compose-focus-navigation` | `android-opinions.md` (`P8`, `P14`, `P20`) | `Feature` / `Refactoring` → `gradle-run`, `android-verify` |
| Build or migrate Wear OS Material 3 UI or Wear OS Glance/Remote Compose widgets | `wear-compose-m3` (or `jetpack-compose-m3`) for screens/navigation; `wear-widgets` for Glance Wear and Remote Compose tiles/widgets; then `compose-state-and-effects` | `android-opinions.md` (`P8`, `P11`) | `Feature` / `Refactoring` → `gradle-run`, `android-verify` |
| Build Android XR display glasses UI or access projected XR camera/mic hardware | `display-glasses-with-jetpack-compose-glimmer` for Glimmer UI; `projected-hardware` for hardware, permissions, and connection lifecycles; then `kotlin-concurrency-and-flow` | `android-permissions-security` | `Feature` → `gradle-run`, `android-verify` |
| Adapt video, game, or browser apps for parked Android Auto / Android Automotive OS | `android-for-cars-parked-apps` (add `edge-to-edge`) | `android-opinions.md` (`P13`) | `Feature` → `gradle-run`, `android-verify` |
| Port an iOS/Swift feature or subsystem (SwiftUI, CoreData, StoreKit, HealthKit, BLE, CoreLocation, BGTaskScheduler) to Android | `ios-to-android`, then matching target skills (`compose-state-and-effects`, `kotlin-concurrency-and-flow`, `kotlin-api-design`) | `android-opinions.md` (`P8` iOS reference is presentation pattern only; build with native DS) | `Feature` → `gradle-run`, `android-verify` |

---

## Build, R8, profiling, tracing, and device proof (`android/skills` primary)

| When you are trying to... | Read official skills (order) | Apply stuc overlays | Playbook and proof |
|---|---|---|---|
| Diagnose UI jank, dropped frames, ANRs, startup latency, memory pressure, or IPC/Binder stalls | `android-profiler` (covers both Perfetto `perfetto-trace-recording` and `system-trace-analysis` / PerfettoSQL; legacy aliases `perfetto-trace-analysis` / `perfetto-sql` if present locally), `anr-audit-and-fix` (ANR risks and stack dumps), `jetpack-compose-performance`, then `compose-performance` | `benchmark-checklist`, `android-opinions.md` (`P18`) | `Perf issue` / `Runtime forensics` / `Trace forensics` → `android-verify` |
| Upgrade a non-KMP Android project to AGP 9 | `agp-9-upgrade`, then `gradle-run` | `android-opinions.md` (`P33` literal pin requests, `P44` built-in Gradle/AGP features) | `Refactoring` / `Feature` → `gradle-run` |
| Audit or trim R8/ProGuard keep rules, or fix obfuscation/shrinker breakages | `r8-analyzer` | `kotlin-best-practices`, `android-opinions.md` (`P45` R8-safe code over keep rules, `hasRoute<T>()`, no generic `typeOf<T>()`) | `Refactoring` / `Bug fix` → `gradle-run` (minify release build) |
| Drive an emulator/device, inspect layouts, capture screens, render Compose previews, or run journeys | `android-cli` | `android-verify` (`Launch` → `Drive` → `Evidence` → `Cleanup`, `docs/verify-<app>/`, `P18`, one serial per run) | `Bug fix` / `Feature` / `Visual parity` |

---

## Security, Play compliance, media, camera, credentials, and on-device AI (`android/skills` primary)

| When you are trying to... | Read official skills (order) | Apply stuc overlays | Playbook and proof |
|---|---|---|---|
| Audit manifest components (`Activity`, `Service`, `Receiver`) or incoming `Intent` / Intent Redirection safety | `android-intent-security` | `android-opinions.md` (`P56`, `P69`) | `Investigation` / `Bug fix` → `gradle-run` |
| Audit custom permissions, Services/Receivers/Providers, Binder UID/signature checks, or runtime permissions | `android-permissions-security` | `kotlin-best-practices`, `android-opinions.md` (`P2`) | `Investigation` / `Feature` → `gradle-run` |
| Audit or harden JNI / native C/C++ boundaries (`System.loadLibrary`, TOCTOU, JNI refs, pending exceptions) | `android-jni-security` | `principle-boundary-discipline` | `Investigation` / `Bug fix` → `gradle-run` |
| Audit an app against Google Play Policy (permissions, identity, Data Safety disclosures) | `play-policy-insights` | `android-opinions.md` (`P18` cite only checked code/declarations) | `Investigation` |
| Upgrade Google Play Billing Library or integrate Play Engage SDK | `play-billing-library-version-upgrade` or `engage-sdk-integration` | `android-opinions.md` (`P33` literal pin requests) | `Feature` / `Refactoring` → `gradle-run` |
| Implement CameraX capture, recording lifecycles, hardware interop, or ML Kit / Media3 effects | `camerax`, then `compose-state-and-effects` and `kotlin-concurrency-and-flow` | `kotlin-best-practices` | `Feature` → `gradle-run`, `android-verify` |
| Add Google Cast playback with Jetpack Media3 (`CastPlayer`, `RemoteCastPlayer`) | `media3-cast-integration`, then `kotlin-concurrency-and-flow` | `android-opinions.md` (`P2`) | `Feature` → `gradle-run`, `android-verify` |
| Expose Android app workflows as AppFunctions (`androidx.appfunctions`) for agents and voice | `appfunctions`, then `android-permissions-security` and `kotlin-api-design` | `kotlin-best-practices` | `Feature` → `gradle-run`, `android-verify` |
| Implement Credential Manager flows (Restore Credentials, verified email, carrier TS.43 phone verification, or digital credential holder/issuer/verifier) | `restore-credentials`, `verified-email`, `phone-number-verification`, `credential-holder`, `credential-issuer`, or `credential-verifier`, then `kotlin-concurrency-and-flow` | `principle-boundary-discipline`, `android-opinions.md` (`P45`) | `Feature` → `gradle-run`, `android-verify` |
| Run on-device `.tflite` models or `.litertlm` text LLMs with LiteRT | `litert-runtime` (`.tflite` CompiledModel API) or `litert-lm` (`.litertlm` chat/summarization), then `kotlin-concurrency-and-flow` | `android-opinions.md` (`P53`, `P55`) | `Feature` / `Perf issue` → `gradle-run`, `android-verify` |
| Build on-device Gemini Nano / AICore features with ML Kit GenAI | `ml-kit-genai-prompt-api` (Prompt API), `ml-kit-genai-decision` (batched decisions), `ml-kit-genai-embedding` (embeddings/AppSearch), or `mlkit-agent-api` (autonomous tool-calling loops), then `kotlin-concurrency-and-flow` | `android-opinions.md` (`P53`, `P54`) | `Feature` → `gradle-run`, `android-verify` |

---

## Kotlin idioms, Compose code structure, and Gradle (`chrisbanes/skills` complementary)

Load via [`stuc-chrisbanes`](../../stuc-chrisbanes/SKILL.md) and installed `using-chrisbanes-skills` after checking whether an official `android/skills` row above also applies.

| When you are trying to... | Read official skills (order) | Apply stuc overlays | Playbook and proof |
|---|---|---|---|
| Build or review a Compose screen, local/hoisted state, state holder, `LaunchedEffect`/`DisposableEffect`/`SideEffect`, snackbar, analytics, or event Flow collection | `using-chrisbanes-skills` → `compose-state-and-effects` (add `kotlin-concurrency-and-flow` if event delivery semantics matter) | `stuc-chrisbanes`, `kotlin-best-practices`, `android-opinions.md` (`P40`, `P53`, `P55`, `P60`, `P61`, `P65`) | `Feature` / `Refactoring` → `gradle-run`, `android-verify` |
| Design a reusable Compose component API, modifiers, slot APIs, optional/variable content, or boolean flags | `styles` (when using Styles API), then `using-chrisbanes-skills` → `compose-component-design` | `stuc-chrisbanes`, `android-opinions.md` (`P4`, `P9`, `P25`, `P41`, `P60`, `P66`, `P67`) | `Feature` (`architect` when crossing boundaries) → `gradle-run`, `android-verify` |
| Add or fix Compose animations (`AnimatedVisibility`, `animate*AsState`, `rememberTransition`, `AnimatedContent`, `Crossfade`) | `using-chrisbanes-skills` → `compose-animations` (add `compose-state-and-effects` for ownership, `jetpack-compose-performance` + `compose-performance` for frame-rate values) | `stuc-chrisbanes`, `android-opinions.md` (`P55` no VM timings, `P66` sheet animations inside body) | `Feature` / `Bug fix` → `compose-ui-testing-patterns`, `android-verify` |
| Handle keyboard, D-pad, TV, desktop focus, `FocusRequester`, `focusProperties`, or initial focus | `adaptive` (when multi-window/desktop/TV layout applies), then `using-chrisbanes-skills` → `compose-focus-navigation` | `stuc-chrisbanes`, `android-opinions.md` (`P14`) | `Feature` / `Bug fix` → `compose-ui-testing-patterns`, `android-verify` |
| Write Compose UI tests, screenshot tests, previews, semantics assertions, fake image loading, or focus/interaction tests | `testing-setup` (first when harness setup is touched), then `using-chrisbanes-skills` → `compose-ui-testing-patterns` | `android-opinions.md` (`P15–P17`, `P42`, `P43`, `P60`, `P62`, `P66`, `P68`) | `Feature` / `Visual parity` → `gradle-run` (`--tests` class filters) |
| Design coroutine scope ownership, `StateFlow`, `SharedFlow`, `Channel`, `stateIn`, `SharingStarted`, cancellation, or one-shot events | `using-chrisbanes-skills` → `kotlin-concurrency-and-flow` | `kotlin-best-practices`, `android-opinions.md` (`P10`, `P40`, `P55`) | `Feature` / `Bug fix` → `gradle-run` |
| Design Kotlin functions, extension vs member placement, factories, `@JvmInline value class`, `data class`, or KMP `expect`/`actual` | `using-chrisbanes-skills` → `kotlin-api-design` | `kotlin-best-practices`, `principle-type-system-discipline`, `android-opinions.md` (`P5`, `P34–P36`, `P54`, `P56`) | `Feature` / `Refactoring` → `gradle-run` |
| Simplify `when` expressions, guard conditions, sealed exhaustiveness, smart casts, or `if`/`else` chains | `using-chrisbanes-skills` → `kotlin-control-flow` | `kotlin-best-practices`, `android-opinions.md` (`P67` `when`-branch comments above branch) | `Refactoring` / `Feature` → `gradle-run` |
| Run Gradle tasks, manage a compact Gradle ledger, or diagnose repeated Gradle failures | `using-chrisbanes-skills` → `gradle-run` | `android-opinions.md` (`P19`, `P43`, `P44` one Gradle build per checkout) | Any playbook running Gradle |
| Compare physical Android benchmark configurations, resolve reversed benchmark rankings, or choose a default from measured device runs | `android-profiler` (for trace evidence during measured intervals), then `using-chrisbanes-skills` → `android-benchmark-comparison` | `benchmark-checklist`, `principle-explain-the-number`, `android-opinions.md` (`P18`) | `Perf issue` / `Hillclimb` |
| Prepare, publish, or audit a Kotlin library release (Maven Publish, Metalava API snapshots, release changelog) | `using-chrisbanes-skills` → `release-kotlin-library` (+ `changelog`), then `gradle-run` | `kotlin-best-practices`, `android-opinions.md` (`P18`, `P46`) | `Feature` / `Shipping` → `gradle-run` |

---

## Multi-skill combinations (common Android chains)

- **Legacy XML screen → Compose + MVI + Nav3:** `migrate-xml-views-to-jetpack-compose` + `navigation-3` + `edge-to-edge` (+ `adaptive` if multi-form-factor) → then `compose-state-and-effects` + `kotlin-concurrency-and-flow` + `compose-ui-testing-patterns` → `android-opinions.md` (`P8`, `P20`, `P38–P40`, `P53–P65`) → `Feature` playbook → `gradle-run` + `android-verify`.
- **Slow screen / jank / ANR:** `android-profiler` (recording + `system-trace-analysis` + PerfettoSQL; add `anr-audit-and-fix` for ANRs) + `jetpack-compose-performance` → then `compose-performance` (+ `android-benchmark-comparison` for physical config comparisons) → `benchmark-checklist` → `Perf issue` or `Trace forensics` playbook.
- **New reusable Design System component:** `styles` (when using Compose Styles API) + `testing-setup` (if test harness changes) → then `compose-component-design` (+ `compose-animations` if animated, + `compose-focus-navigation` if interactive/keyboard) + `compose-ui-testing-patterns` → `android-opinions.md` (`P4`, `P9`, `P25`, `P41`, `P60`, `P66`, `P67`) → `Feature` (`architect` first) → `gradle-run` + `android-verify`.
- **R8 minification / release hardening:** `r8-analyzer` + `android-intent-security` + `android-permissions-security` → `kotlin-best-practices` (`P45`) → `Refactoring` / `Bug fix` → `gradle-run` (release minify build).
