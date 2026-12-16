---
name: using-android-skills
description: >-
  Primary router for Google's official android/skills covering Android UI,
  insets, Styles API, adaptive layouts, Compose performance, Navigation 3,
  migrations, profiling/Perfetto/ANR, testing setup, R8, AGP 9, security, Play,
  form factors, and on-device AI. Stops if needed upstream skills are missing.
---

# Using android/skills

Official Google `android/skills` are the primary upstream source for Android work. Read them **first** whenever an Android leaf matches the task. `chrisbanes/skills` (`stuc-chrisbanes` → installed `using-chrisbanes-skills`) complement them with Kotlin/Compose code idioms and `gradle-run`; when both apply, `android/skills` leads and wins on guidance (while existing repo precedent wins per `P8`). Do not merge the two. Do not copy `android/skills` bodies into this repo. For combined call chains (official `android/skills` first, complementary `chrisbanes/skills` second, stuc overlays, and `stuc-mode` playbooks), see [`../stuc-mode/references/android-skill-dictionary.md`](../stuc-mode/references/android-skill-dictionary.md). (research split; P29)

## Fail closed

If the needed leaf **name** does not resolve:

1. Stop.
2. Tell the user:

```
android init
android skills add --all
```

Codex: `android skills add --agent=codex --all`. Or install one skill on demand: `android skills add <skill-id>` (Codex: `android skills add --agent=codex <skill-id>`).

Do not paste a remembered Google procedure. Do not vendor the skill. Do not treat the skydoves testing pack (if present on disk) as android/skills.

## Routing (HEAD leaf names)

### Build, Migration, Navigation & Architecture

| Task signal | Load |
|---|---|
| Android Gradle Plugin 9 upgrade | `agp-9-upgrade` |
| iOS to Android app migration | `ios-to-android` |
| XML views → Compose **workflow** | `migrate-xml-views-to-jetpack-compose` |
| Navigation 3 setup or migration | `navigation-3` |
| Predictive back & `NavigationEvent` (SDK 36+) | `navigation-event` |
| Unit / UI / screenshot **strategy** for the project | `testing-setup` |
| R8 keep rules & APK/AAB size shrinking | `r8-analyzer` |
| How to invoke the `android` CLI | official `android-cli` skill; device proof still goes through `android-verify` |

### UI, Insets, Styles & Form Factors

| Task signal | Load |
|---|---|
| Edge-to-edge / insets | `edge-to-edge` |
| Adaptive / window-size / foldable / desktop UI | `adaptive` |
| Compose Styles API / component theming | `styles` |
| App widgets (Glance layouts & updates/memory) | `glance-canonical-layouts`, `glance-appwidget-updates-and-memory` |
| Stylus / Ink drawing & custom brushes | `ink-app-builder`, `ink-custom-brush-builder` |
| Leanback → Compose TV | `leanback-to-compose-tv-migration` |
| Wear Compose Material 3 | `wear-compose-m3` (alias may be `jetpack-compose-m3`) |
| Wear OS Tiles / widgets | `wear-widgets` |
| Display glasses / Glimmer / Projected hardware | `display-glasses-with-jetpack-compose-glimmer`, `projected-hardware` |
| Android for Cars parked apps | `android-for-cars-parked-apps` |

### Performance, Profiling & Reliability

| Task signal | Load |
|---|---|
| ANR audit & stack dump triage | `anr-audit-and-fix` |
| Compose recomposition audit (Google primary) | `jetpack-compose-performance` first (complement with chrisbanes `compose-performance`) |
| Android Studio / Perfetto trace recording, trace RCA, and PerfettoSQL | `android-profiler` (consolidates `perfetto-trace-recording` and `system-trace-analysis` / SQL; legacy `perfetto-trace-analysis` / `perfetto-sql` remain aliases if present) |

### Security, Identity, Media, Play & Platform APIs

| Task signal | Load |
|---|---|
| Intents / exported-component security | `android-intent-security` |
| Permissions / Services / Receivers / Providers / Binder UID checks | `android-permissions-security` |
| JNI / native boundary security | `android-jni-security` |
| CameraX | `camerax` (install alias may be `camera1-to-camerax`; use what resolves, note the alias) |
| Media3 Cast | `media3-cast-integration` |
| On-device AppFunctions | `appfunctions` |
| Restore Credentials / passkeys-adjacent | `restore-credentials` |
| OTP-less email or phone verification | `verified-email`, `phone-number-verification` |
| Digital credentials (holder / issuer / verifier) | `credential-holder`, `credential-issuer`, `credential-verifier` |
| Play Billing library upgrade | `play-billing-library-version-upgrade` |
| Play Engage SDK | `engage-sdk-integration` |
| Play policy audit | `play-policy-insights` |

### On-Device AI (ML Kit & LiteRT)

| Task signal | Load |
|---|---|
| LiteRT runtime & on-device LLM (`LiteRT-LM`) | `litert-runtime`, `litert-lm` |
| ML Kit GenAI Prompt / Embedding / Decision / Agent APIs | `ml-kit-genai-prompt-api`, `ml-kit-genai-embedding`, `ml-kit-genai-decision`, `mlkit-agent-api` |

If a HEAD name is missing and only a local alias exists, use the alias and say so. Note that `styles` (if using Compose Styles API) and legacy `perfetto-sql`, `perfetto-trace-analysis`, and `jetpack-compose-m3` may still resolve locally (superseded in `android skills list` by `android-profiler` and `wear-compose-m3`). Do not copy either file into git.

## Stuc overlays

- Insets and gestures follow official specs. Load `edge-to-edge` for inset work. Do not invent custom physics when docs exist. (P13)
- View→Compose: load `migrate-xml-views-to-jetpack-compose` for the Google workflow, **and** follow the repo’s written plan plus how the last similar screen was done. Do not invent a new Compose architecture per screen. (P8)
- Compose test **setup and strategy** is `testing-setup` first; Compose test **shape** uses chrisbanes `compose-ui-testing-patterns`. Use the repo’s established screenshot/UI test path; do not add a second stack. (P15)
- Existing screenshot/preview Gradle tasks are blocking when present. Run the named task. (P16)
- When the user asks for official docs or exhaustive upstream research, fetch; do not summarize from memory. (P31)

Pin requests during dependency upgrades are literal. Do not bump a named pinned stack while you are here. (P33)
