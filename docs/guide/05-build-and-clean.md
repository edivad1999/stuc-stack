# Build the change and clean the diff

The build playbooks share one discipline. Say what you observed, let the playbook demand the evidence. This page shows what to put in the prompt for each common build task, then the cleanup habit that keeps diffs reviewable.

## Prompt each build playbook with what you know

A bug prompt states the symptom and asks for a reproduction first:

```text
/stuc-mode this screen writes two records after a retry. repro first, then fix and prove it on a device.
```

A feature prompt states the behavior and what must not change:

```text
/stuc-mode add a confirm button on the save sheet. existing save still works. prove it with android-verify.
```

A refactoring prompt pins behavior before structure moves:

```text
/stuc-mode move parsing into one module, zero behavior change. record the current output first and prove it's unchanged after.
```

A perf prompt states the measurement, not a vibe:

```text
/stuc-mode startup takes 1.8s on this fixture. trace it, fix the measured cause, show me before and after.
```

Each of these routes to its playbook ([Bug fix](../../skills/stuc-mode/playbooks/bug-fix.md), [Feature](../../skills/stuc-mode/playbooks/feature.md), [Refactoring](../../skills/stuc-mode/playbooks/refactoring.md), [Perf issue](../../skills/stuc-mode/playbooks/perf-issue.md)), and the playbook supplies the steps you didn't type: reproduce before fixing, name the data shape before implementing, pin behavior before restructuring, profile before optimizing.

For sustained improvement of one number, there's the [Hillclimb playbook](../../skills/stuc-mode/playbooks/hillclimb.md). Give it the metric, a target, and a floor on attempts, and it loops one hypothesis at a time with a frozen measurement harness. It keeps wins and reverts everything else.

## Write the failing test first with `/tdd`

When a bug has a cheap local test path, the whole prompt can be two words:

```text
/tdd implement
```

In context, that's enough. [`/tdd`](../../skills/tdd/SKILL.md) writes the smallest test that fails for the intended reason, then the fix, then reruns the test. If a test would need broad harness setup or brittle mocks, the skill says so and uses the closest executable check instead. Don't force a test where a real command is stronger evidence.

## Load official Android and chrisbanes skills before coding

For Android or Kotlin work, the playbook looks up the task in [`android-skill-dictionary.md`](../../skills/stuc-mode/references/android-skill-dictionary.md) first. Official Google [`using-android-skills`](../../skills/using-android-skills/SKILL.md) leaves load first as the primary Android reference (`android skills add --all` or `android skills add <skill-id>`). [`stuc-chrisbanes`](../../skills/stuc-chrisbanes/SKILL.md) (and installed `using-chrisbanes-skills`) complements them with Kotlin/Compose code idioms (`kotlin-api-design`, `kotlin-concurrency-and-flow`, `kotlin-control-flow`, `compose-*`) and `gradle-run`. [`kotlin-best-practices`](../../skills/kotlin-best-practices/SKILL.md) and [`android-opinions.md`](../../skills/stuc-mode/references/android-opinions.md) apply the stuc overlays on top. Do not copy upstream skill bodies here.

## Clean before you commit

The [Opening a PR playbook](../../skills/stuc-mode/playbooks/opening-a-pr.md) runs [`/unslop`](../../skills/unslop/SKILL.md) on the diff before each commit (code slop and commit prose) and again on the PR description. There is no `/deslop` and no `cursor-team-kit` in this stack. Cut narrating comments, unsupported guards, dead compatibility paths, and unrelated edits as part of `/unslop`. Comments that need a second reader go to [`/no-comments`](../../skills/no-comments/SKILL.md).

For prose, `/unslop` takes a target and any extra rules you have:

```text
/unslop the readme changes, no emdashes
```

You'll develop your own shorthand. The skill reads intent fine from terse prompts like `unslop that, tighten it`.

## Strip the comments with `/no-comments`

Comments need their own pass, and not from the agent that wrote them. An author defends its comments the way you'd defend yours. So before review, hand them to fresh eyes:

```text
/no-comments the diff
```

[`/no-comments`](../../skills/no-comments/SKILL.md) spawns [Comment Sicko](../../agents/comment-sicko.md), a read-only reviewer with a short keep list: license headers, doc comments on a public API, links that explain what code can't, behavior forced by an external dependency you can't reshape. Everything else goes. A surprise in your own code gets no such pass. The comment comes back as a refactor flag, and `/no-comments` fixes the flags it accepts at the root cause. When a comment claims a constraint, "do not remove", the skill offers to encode the claim as a type, test, or lint. Either way, the comment comes out.

The division of labor is worth keeping straight. `/unslop` cleans slop out of prose and out of the code diff. `/no-comments` hands remaining comments to a reviewer who didn't write them.

**Pitfall:** cleanup is not optional polish. A diff with narrating comments and defensive dead weight reads as unfinished to reviewers, and the extra code is where the next bug hides. If the diff feels padded, run `/unslop` on it before you commit, not after review calls it out.

Next: [Verify and ship](./06-verify-and-ship.md).
