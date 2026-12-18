---
name: setup-stuc
description: >-
  Set the reasoning effort stuc-stack subagents start from, doctor upstream
  installs (chrisbanes, android/skills, android CLI), and associate
  project-local stuc-stack verify skills with this harness. Use for /setup-stuc,
  "stuc effort", "stuc budget", or checking whether the stack is ready.
---

# Setup stuc-stack

Every stuc-stack subagent inherits the parent chat model. There are no per-role models. This skill writes `~/.cursor/rules/stuc-stack-models.mdc`, an always-applied rule whose only setting is the optional reasoning effort subagents start from. With no `effort` line, subagents inherit the parent's effort too.

This skill also **doctors upstreams**. Cursor `plugin.json` has no `dependencies` field. chrisbanes and android/skills are not in this plugin tree. If they or `android` are missing, print install commands and **do not claim the stack is ready**. (P29)

Harness association for project-local **stuc-stack** skills (verify skills under `docs/verify-*/`) is [`create-verification-skill/references/harness-delegates.md`](../create-verification-skill/references/harness-delegates.md). Associate those only. Never copy chrisbanes, android/skills, or `android-cli` into `.cursor/skills`, `.claude/skills`, or `.codex/skills`.

## Steps

### 0. Doctor upstreams (required)

Check, do not vendor:

| Need | How to check | If missing, print |
|---|---|---|
| `android` binary | `which android` and `android -V` (binary exists; this is not a device proof) | https://developer.android.com/tools/agents/android-cli/download |
| Official `android-cli` skill | skill name `android-cli` resolves (not a file under this plugin) | `android init` |
| chrisbanes HEAD clusters + router | Installed `using-chrisbanes-skills` resolves **outside this plugin** (chrisbanes HEAD router). `compose-state-and-effects` resolves the same way. This plugin's glue is `stuc-chrisbanes`; do not count a same-named file under this plugin as the router. Also probe `kotlin-api-design`, `kotlin-control-flow`, `gradle-run` if those tasks are in scope. Do **not** probe removed leaves such as `compose-state-authoring`. | `npx skills add chrisbanes/skills` (plus host-specific install below) |
| android/skills leaves | `edge-to-edge` resolves (or on-demand leaves listed in [`../stuc-mode/references/android-skill-dictionary.md`](../stuc-mode/references/android-skill-dictionary.md)) | `android init` then `android skills add --all` (or `android skills add <id>`; Codex: `android skills add --agent=codex --all`) |

Host-specific chrisbanes and android/skills install if `npx skills add` / `android skills add` is not how this agent loads skills. On Claude Code, add these marketplaces and install these plugins **before** stuc-stack. Bare names would resolve as `…@stuc-stack`; do not install chrisbanes or android from this marketplace.

```
# Claude Code
/plugin marketplace add chrisbanes/skills
/plugin install chrisbanes-skills@chrisbanes-skills
/plugin marketplace add android/skills
/plugin install android-skills@android-skills

# Codex
codex plugin marketplace add chrisbanes/skills --ref main
codex plugin add chrisbanes-skills@chrisbanes-skills
```

Fail closed on missing **current** names. If `compose-state-authoring` is absent but `compose-state-and-effects` is present, that install is healthy. If `compose-state-and-effects` is absent, the stack is **not ready** even if old cache leaves exist.

Optional Cursor settings in the **consuming** project (not a substitute for skills.sh):

```json
{
  "plugins": {
    "stuc-stack": { "enabled": true }
  }
}
```

Do not instruct `plugins.chrisbanes-skills.enabled` until chrisbanes ships `.cursor-plugin/`.

If any required row fails, say the stack is **not ready**. Continue with effort setup if the user wants it anyway.

### 1. Load current state

If `~/.cursor/rules/stuc-stack-models.mdc` exists, read it. An `effort` line is the current choice. A rule without the `# defaults: 4` line comes from an older multi-model setup. Drop every role line in it (`feature, refactoring`, `arena runners`, `interrogate reviewers`, and the rest), and take its `# budget` label as the current choice: `large` is `xhigh`, `medium` is `high`, and `small` is `medium`. Tell the user which lines you dropped.

### 2. Ask for an effort

Prefer AskQuestion over free text. Offer these options with these exact labels, and name the current choice when there is one:

- `inherit (match the parent chat)`
- `xhigh`
- `high`
- `medium`

Tell the user that effort applies only on a host whose Task tool takes an effort setting without naming a model, such as Claude Code. Elsewhere subagents inherit the parent's effort and the line is ignored. stuc-mode still raises or lowers effort one step per job from this start.

### 3. Write the rule

Write `~/.cursor/rules/stuc-stack-models.mdc` with `alwaysApply: true`, the `# defaults: 4` line, and an `effort` line unless the user chose `inherit`. Overwrite the whole file so re-runs stay idempotent. Shape:

```
---
description: stuc-stack subagent effort. Every subagent inherits the parent model.
alwaysApply: true
---
# stuc-stack configuration. Subagents never pick a model. Delete the effort line to inherit the parent's effort.
# defaults: 4
effort: xhigh
```

### 4. Associate stuc-stack project skills with this harness

Project-local stuc-stack skills live in `docs/` (canonical) plus a thin harness delegate. Do this every `/setup-stuc` run so a repo opened in a new agent still gets `/verify-<app>`.

1. Detect the current harness: Cursor → `.cursor/skills/`; Claude Code → `.claude/skills/`; Codex → `.codex/skills/`. If unsure, ask. Do **not** use `.agents/skills/` (upstream install cache).
2. Find canonical skills: `docs/verify-*/SKILL.md` whose frontmatter has `stuc-stack: true`. Ignore every other SKILL.md (chrisbanes, android/skills, personal `*-mode`, plugin skills).
3. For each, if the current-harness delegate is missing or is still a full copy of the skill, write or replace it with the thin pointer in `harness-delegates.md`. Keep `name` / `description` in sync with docs.
4. If a **full** `verify-*` skill still lives only under `.cursor/skills/` (or `.claude` / `.codex`) and `docs/verify-*` is missing, migrate it to `docs/` first, then write the delegate.
5. If other harness skill dirs already exist in this repo, refresh those delegates too. Do not create `.claude/` or `.codex/` from scratch unless this session is that harness.
6. Report what was associated. Do not claim chrisbanes skills were "installed" into the project.

### 5. Confirm

Tell the user the rule was written and with which effort, whether required upstreams are ready, which stuc-stack project skills were associated with this harness, and that the rule applies to new sessions.

### 6. Offer a verification skill (optional)

If the project has no `docs/verify-*` skill, offer once to generate one with `/create-verification-skill`. Android apps should Drive through **android-verify** and a `features/` map. Sample shape: `create-verification-skill/references/verify-notes-example/`.
