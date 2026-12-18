# Design before you write code

One attempt at a hard design locks in the first shape the model thought of. `/architect` settles types and boundaries before implementation. `/arena` runs several attempts at the same task, each pushed in a different direction, and merges the best parts. `/interrogate` has adversaries, each with its own lens, try to break the result. When the job is coverage rather than design synthesis, `/swarm` fans out slices or races and aggregates their results.

## Settle the shape with `/architect`

```text
/architect design the import pipeline before writing any code. i care most about how callers use it.
```

[`/architect`](../../skills/architect/SKILL.md) traces every system the change touches first. Then it sketches two different shapes, each with types, signatures, and module boundaries, and picks the one where each piece of state has one owner, each task has one way to do it, and callers need to know least. It runs `/arena` only when you ask. When the two sketches stay tied and the choice is expensive to reverse, it says so and offers `/arena`. If you want to see the design before any code, say so in the prompt.

Copy-the-last-screen and smallest-diff work may skip `/architect` with `architect skipped: copy last similar screen`. That is an exception, not a different design skill.

## Fan out attempts with `/arena`

```text
/arena take my prompt to the arena verbatim. i want to compare their proposals with yours.
```

[`/arena`](../../skills/arena/SKILL.md) is the general tool underneath. N subagents attempt the same design or code task in parallel, each writing to its own worktree or directory. Every candidate runs on the same model, so each gets a different direction, such as smallest diff, a new type at the boundary, or no new module. Without that, identical briefs on one model converge on the same blind spots. Deterministic checks run first. Then a read-only judge in a fresh context scores every candidate against a rubric, seeing only sanitized labels. It can still prefer its own model's style, and the synthesis says so. The coordinator reads each candidate end to end, picks a base, grafts in the best ideas from the losers, and verifies the result.

```mermaid
flowchart LR
    A[One task] --> B[One direction per candidate]
    B --> C[Candidate 1]
    B --> D[Candidate 2]
    B --> E[Candidate N]
    C --> F[Checks, then blinded judge]
    D --> F
    E --> F
    F --> G[Pick a base]
    G --> H[Graft the best parts]
    H --> I[Verify]
```

Arena defaults to three candidates. Ask for more when the decision matters, fewer when it doesn't, and name directions when you have them in mind:

```text
/arena this, 5 candidates. the cache key format is expensive to change later.
```

## Cover slices and races with `/swarm`

```text
/swarm check every Android module that has unit tests. one worker per module. one report.
```

[`/swarm`](../../skills/swarm/SKILL.md) fans N workers across independent slices, coverage matrices, gauntlet lanes, exploration partitions, or declared race arms. Each worker gets its own scope and check, then reports `PASS`, `ISSUES`, or `BLOCKED`. The parent waits for the workers and returns one compact report with any gaps or dropouts.

Reach for it when parallelism buys coverage or lets independent checks race. `/arena` gives every worker the same design or code brief, then picks a base and grafts the best parts. `/swarm` covers slices or runs a race with a selection rule declared up front. It does not use the base-selection and grafting ceremony.

## Break it with `/interrogate`

```text
/interrogate the whole branch, but skeptically. no nitpicks unless it's an actual bug or regression.
```

[`/interrogate`](../../skills/interrogate/SKILL.md) gives the diff and its intent to several adversaries, one lens each: lifecycle and config changes, concurrency, edge-case inputs, process death, and migration. Each must prove a finding by running something. The lead reruns every command, keeps only findings whose output breaks the intent, reports how many each adversary had dropped and why, and applies nothing automatically.

Read the dropped counts too. The lead is a pragmatic senior engineer, not an oracle, and you can override it.

## How much design work does a task deserve?

You might be wondering whether every change needs this. No. Most changes need none of it. A rough ladder:

- A small, finished change you're unsure about needs `/interrogate` alone.
- A change that crosses function boundaries or moves ownership earns `/architect`. Ask for `/arena` on top when the design is large or contested. Copy-the-last-screen / smallest-diff may skip.
- A standalone decision where independent attempts would help, like naming, formats, or an algorithm, is `/arena` directly.
- A coverage matrix, set of parallel checks, or race with declared arms is `/swarm`.
- A contested design that's expensive to reverse gets `/architect`, then `/interrogate` before shipping.

`/stuc-mode` already applies this ladder. Boundary-crossing work triggers `/architect` on its own, so you reach for these directly mainly when you want more or less scrutiny than the default.

Next: [Build and clean the change](./05-build-and-clean.md).
