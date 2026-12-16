---
name: setup-stuc
description: >-
  Configure stuc-stack models per role and at what reasoning budget, doctor
  upstream installs (chrisbanes, android/skills, android CLI), and associate
  project-local stuc-stack verify skills with this harness. Use for /setup-stuc,
  "configure stuc-stack models", "stuc budget", or checking whether the stack
  is ready.
---

# Setup stuc-stack

Write `~/.cursor/rules/stuc-stack-models.mdc`, an always-applied rule that sets models per role. Skills read it and fall back to inline defaults when a line is absent.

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

If any required row fails, say the stack is **not ready**. Continue with model setup if the user wants it anyway.

### 1. Detect available models

Enumerate the model slugs you can pass to a `Task` subagent in this session. That is the dependable source. If Cursor also exposes a models API or CLI that lists the user's entitled models, prefer it for completeness. If you cannot detect any, ask the user to paste the slugs they have access to. Never write a real slug you have not confirmed is available. The aliases `inherit-parent` and `auto` are always valid even though they are not detected slugs.

### 2. Load current state

The default role-to-model mapping is the rule shape shown in step 5 below. If `~/.cursor/rules/stuc-stack-models.mdc` already exists, read it and treat its `# budget` line and its role values as the current choices. Otherwise start from those defaults. A line whose role is not in step 5, such as `hardest tasks`, `architect runners`, `reflect tooling`, or `why investigators`, is from a retired role. Drop it.

Older defaults put another Gemini model, then `gemini-4-neon-high`, in the panel seat. So in any rule, a `gemini-4-neon-high` entry, or a `gemini-4-*` entry other than `gemini-4-neon-*`, in a panel role (`arena runners`, `arena cross-judge pool`, `interrogate reviewers`) is an old default. Each one becomes `gemini-4-neon-xhigh`. A Gemini 4 Neon entry at any other level is the user's choice and stays. Tell the user which entries you replaced.

A rule without the `# defaults: 3` line comes from an older setup. That setup wrote a line for every role, so some of its values are old defaults, not choices. Before step 3, replace these values:

- An `arena cross-judge pool` list of exactly one `claude-fable-*` entry, one `claude-opus-*` entry, and one `gemini-*` entry, in any order, takes the role's step 5 list. Fable and Opus are one vendor, so the Fable entry could judge only where the Opus entry also could.
- A `# budget: unlimited` line becomes `large`, because no role runs above `xhigh`.
- If the rule has no `# defaults: 2` line either, an old slug is one that matches `grok-*`. An old slug in `feature, refactoring`, `bug-fix`, `perf-issue`, `hillclimb`, or `swarm workers` takes the role's step 5 default. In a panel role (`arena runners`, `arena cross-judge pool`, `interrogate reviewers`), a list of exactly one `claude-opus-*` entry and one old slug, in either order, takes the role's step 5 list. In any other list, each old slug becomes `claude-opus-5-5-high-fast`.

Every other value is the user's choice and stays, including an old slug in any other role and every `inherit-parent` or `auto` value. Tell the user which values you replaced.

### 3. Budget, map, and confirm

**(a) Ask for a budget.** Prefer AskQuestion over free text. Offer these three options with these exact labels, and name the current budget when the rule records one. With no rule, say that `large` matches the skill defaults.

- `large (xhigh reasoning)`
- `medium (high reasoning)`
- `small (medium reasoning)`

**(b) Apply it.** Build the working table from the skill defaults, and on a re-run keep any role you changed by family, list, or alias (`inherit-parent`, `auto`). Families are the ones Phase A of the **arena** skill defines, so Fable is its own family. Each role has a target effort, which is its default's effort moved by the budget. `large` keeps it, `medium` lowers it one step, and `small` lowers it two steps, on the ladder `xhigh` > `high` > `medium` > `low`. No role runs above `xhigh`, and a target at the bottom of the ladder stays there. Most defaults are at `xhigh`, and each budget label names where those land. Set the effort token of every real slug in the role, panel entries included, to the role's target. The effort token is the last token, or the one before a trailing `fast`. If the result is not a detected slug, use the same family's detected slug with the highest effort at or below the target, else mark the role as needing a choice. `inherit-parent` and `auto` do not change. So `medium` turns `claude-opus-5-5-xhigh-fast` into `claude-opus-5-5-high-fast` and `claude-opus-5-5-high-fast` into `claude-opus-5-5-medium-fast`, and `small` turns them into `claude-opus-5-5-medium-fast` and `claude-opus-5-5-low-fast`. Opus 5.5 always runs its `-fast` slug, so every Opus 5.5 value ends in `-fast`. Fable 5.2 and Gemini have no fast slug, so never write one. Gemini 4 Neon slugs run from `low` to `xhigh` with no `max` or `fast` slug, so its seat runs at `gemini-4-neon-xhigh`, its top slug. A Gemini 4 Neon entry in a panel role takes its own target, `xhigh` moved by the budget, so `large` keeps `gemini-4-neon-xhigh`, `medium` writes `gemini-4-neon-high`, and `small` writes `gemini-4-neon-medium`.

**(c) Show the roles and confirm.** Show every role with its model, marking any real slug not in the detected set as needing a choice. Also list each line step 2 dropped. Ask whether to accept as-is or change specific roles, offering the detected models at `xhigh` or below plus `inherit-parent` and `auto` (both mean this role runs on the parent chat model, which is how Auto users stay on Auto) as the options. Prefer AskQuestion over free text. For panel roles (arena runners, interrogate reviewers) the value is a list, and one subagent runs per entry, alias entries included, so the list length sets the count. `arena cross-judge pool` is also a list, but Arena runs one judge. It tries only values from a vendor other than the parent's, in list order, so order it by preference. Fable and the other Claude models are one vendor. An `inherit-parent` or `auto` value never judges. `swarm workers` is the default model for every worker unless a race or comparison assigns another model per arm.

### 4. Validate

Every real slug written must be in the detected set and at `xhigh` or below. `inherit-parent` and `auto` always pass. If a chosen real slug is not available, stop and ask again.

### 5. Write the rule

Write `~/.cursor/rules/stuc-stack-models.mdc` with `alwaysApply: true`, the `# defaults: 3` line, a `# budget` line with the chosen label and the effort that label names, and one line per role, using the same labels stuc-mode uses. Overwrite the whole file so re-runs stay idempotent. Shape:

```
---
description: stuc-stack per-role model choices (overrides skill defaults)
alwaysApply: true
---
# stuc-stack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit Task `model` and spawn `generalPurpose`). Alias entries in a panel list still count toward its fan-out.
# defaults: 3
# budget: large (xhigh)
feature, refactoring: claude-opus-5-5-xhigh-fast
bug-fix: claude-opus-5-5-xhigh-fast
perf-issue: claude-opus-5-5-xhigh-fast
hillclimb: claude-opus-5-5-xhigh-fast
judgment and prose: claude-opus-5-5-xhigh-fast
arena runners: claude-fable-5-2-high, claude-opus-5-5-high-fast, gemini-4-neon-xhigh
arena cross-judge pool: claude-opus-5-5-high-fast, gemini-4-neon-xhigh
swarm workers: claude-opus-5-5-high-fast
interrogate reviewers: claude-fable-5-2-high, claude-opus-5-5-high-fast, gemini-4-neon-xhigh
```

### 6. Associate stuc-stack project skills with this harness

Project-local stuc-stack skills live in `docs/` (canonical) plus a thin harness delegate. Do this every `/setup-stuc` run so a repo opened in a new agent still gets `/verify-<app>`.

1. Detect the current harness: Cursor → `.cursor/skills/`; Claude Code → `.claude/skills/`; Codex → `.codex/skills/`. If unsure, ask. Do **not** use `.agents/skills/` (upstream install cache).
2. Find canonical skills: `docs/verify-*/SKILL.md` whose frontmatter has `stuc-stack: true`. Ignore every other SKILL.md (chrisbanes, android/skills, personal `*-mode`, plugin skills).
3. For each, if the current-harness delegate is missing or is still a full copy of the skill, write or replace it with the thin pointer in `harness-delegates.md`. Keep `name` / `description` in sync with docs.
4. If a **full** `verify-*` skill still lives only under `.cursor/skills/` (or `.claude` / `.codex`) and `docs/verify-*` is missing, migrate it to `docs/` first, then write the delegate.
5. If other harness skill dirs already exist in this repo, refresh those delegates too. Do not create `.claude/` or `.codex/` from scratch unless this session is that harness.
6. Report what was associated. Do not claim chrisbanes skills were "installed" into the project.

### 7. Confirm

Tell the user the rule was written, whether required upstreams are ready, which stuc-stack project skills were associated with this harness, and that the model rule applies to new sessions.

### 8. Offer a verification skill (optional)

If the project has no `docs/verify-*` skill, offer once to generate one with `/create-verification-skill`. Android apps should Drive through **android-verify** and a `features/` map. Sample shape: `create-verification-skill/references/verify-notes-example/`.
