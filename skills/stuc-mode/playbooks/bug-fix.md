### Bug fix

**You own this task. Plan, review, verify.** Delegate investigation and the fix to subagents, stay in the lead. Pick each subagent's reasoning level for the job, per the Subagents section.

Be scientific. Every shipped line traces to runtime evidence. Belt-and-suspenders that "might help" is a hypothesis, not a fix. It does not ship. When evidence refutes a hypothesis, revert what it motivated. The smallest change the evidence justifies ships, nothing more.

1. Reproduce it yourself on the matching surface, even when a debug or instrumentation protocol says to ask the user to reproduce. Android: **android-verify** (Gradle assemble, `android describe` / `run` / `layout` or `screen`), then `docs/verify-<app>/` when it exists. Do not call `control-ui` or `control-cli`. Ask the user only with a stated, specific reason the surface cannot be reached, and only after driving it as far as it goes. If it won't reproduce directly, synthesize the trigger, tighten conditions, or instrument until it fires.
2. Binary-search the cause. Form the candidate hypotheses, then rule them out until one survives. Seed them with a trace of the affected subsystem and the **why** skill for regression history. Each pass, take the split that cuts the most remaining problem space, get runtime evidence, eliminate. When program state is unclear, add instrumentation or logging and read it as the code runs. Don't guess. Drive a long or stubborn hunt with Cursor's `/loop` command. Confirm the surviving *mechanism* with runtime evidence before step 3's `architect` or an `interrogate` fan-out.
3. Plan the fix. Check [`../references/android-skill-dictionary.md`](../references/android-skill-dictionary.md) and read the matching official skills (official `android/skills` first via **using-android-skills** for Android/UI/ANR/security/migration issues, then complementary Kotlin/Compose idioms via **stuc-chrisbanes** / **using-chrisbanes-skills**) plus **kotlin-best-practices** and `../references/android-opinions.md`. If it crosses a function boundary, `architect` first. Copy-the-last-screen / smallest-diff may skip with `architect skipped: <reason>`. Delegate implementation to a `stuc-agent` subagent with a specific scope and those matched official skill names.
4. Verify on the same surface. The original repro now passes. "Inconclusive" or wrong-surface is not a pass. Flag it. Unit tests show branch behavior, not bug absence.
5. Stage the commits so the failing repro lands before the fix in git history. See the **tdd** skill for the failing-test-first cadence when the bug has a cheap local test path. Skip it when the test would be expensive, integration-heavy, or unclear.
   This is the canonical **sequence-verifiable-units** principle skill, the failing test first and the fix on top.
6. Run **Opening a PR**.

**Reply:** what was broken, root cause, fix, how you verified. Paste failing-then-passing repro output verbatim.
