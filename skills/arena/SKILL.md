---
name: arena
description: "Spawn N parallel candidates at the same task, pick a base, graft the strongest parts of the losers into it. Use for /arena, 'arena this', 'throw it in the arena', or when one attempt at a non-trivial artifact would lock in the wrong shape."
disable-model-invocation: true
---

# Arena

Open a todolist with one entry per phase (Frame, Fan out, Judge, Pick, Graft, Verify) before launching anything.

## Phase A: Frame

Every candidate gets the same task, so the task is the contract. Only the direction in step 3 differs.

1. State the artifact each candidate is producing.
2. Derive the rubric, 3-6 concrete gradeable criteria for what success looks like on *this* task. It is the picker's tool in Phase D. Candidates see only the task and their direction.
3. Give each candidate a different direction, because every runner is the same model and identical briefs converge on the same blind spots. A direction is one constraint the candidate must honor on top of the task, chosen so the directions pull apart. Defaults for a code or design brief: smallest diff that meets the task, a new type that owns the rule at the boundary, and no new module or abstraction. Pick directions that fit this task when those do not, and run three candidates unless the user names a count. Every runner inherits the parent model, so omit `model` and spawn `stuc-agent`. Repeat a direction only when the work is generation-bound, not judgment-sensitive. Pick each subagent's reasoning effort per the Subagents section of the **stuc-mode** skill.
4. Give each candidate its own output location (a git worktree where possible, otherwise `/tmp/arena-<slug>/candidate-<n>/`), per the **separate-before-serializing-shared-state** principle skill.

## Phase B: Fan out

Spawn all N subagents in one message with `run_in_background: true`, each with the task, its direction, the path to the shared grounding, its own output path, and instructions to produce the artifact and a short rationale naming the alternatives it considered and what it rejected.

If a candidate produces no output, proceed with N-1 and note the dropout.

## Phase C: Judge

After all Phase B candidates complete, run every deterministic check the task allows (build, tests, a probe script) on each candidate and record the results. Then spawn one readonly judge in a fresh context. It sees the rubric, those results, and each candidate by a sanitized label (`A`, `B`, `C`), never its direction or rationale, and none of your reasoning. Shuffle the label order. While you read in Phase D, the judge scores each candidate on each rubric criterion and recommends a base. The judge is the same model as the candidates, so blinding and fresh context guard against anchoring, not against the model preferring its own style. Say so in the synthesis note. Skip the judge when the deterministic checks already decide the base.

## Phase D: Pick a base

Read every candidate end to end before picking. Score each against the rubric criterion by criterion, not on holistic feel, and compare with the judge when Phase C ran one. Agreement on the base confirms the pick. Disagreement means the rubric was ambiguous or one of you anchored on something outside it. Read both rationales before deciding.

Pick the base a future maintainer can extend most easily without breaking invariants. When two feel tied, prefer the cleaner boundary or smaller API, per the Laziness Protocol.

## Phase E: Graft

Walk each losing candidate once more for what is worth porting into the base, usually one or two things per candidate, not most of it. Fold each graft in by hand, per the **redesign-from-first-principles** principle skill, so the result stays coherent under one mental model. Don't paste mechanically.

If the candidates converge on one shape despite different directions, that is real agreement. Note it and ship the consensus shape. No graft is needed. Convergence from identical briefs on one model is weak evidence, which is why directions differ. If they wildly diverge, Phase A was under-specified. Reframe and re-run rather than averaging the divergence.

## Phase F: Verify

Verify the synthesized artifact like any other output, per the **prove-it-works** principle skill. If verification finds a problem the arena missed, either Phase A was wrong (re-frame and re-run) or a candidate caught it and you missed the graft (go back to Phase E). Don't paper over it.

## Outputs

One synthesized artifact, with a short synthesis note alongside naming the base and why, each candidate's direction, the deterministic check results, the judge's verdict or that Phase C skipped the judge, each graft with its source candidate, what was rejected and why, any convergence or dropouts, and the verification result.
