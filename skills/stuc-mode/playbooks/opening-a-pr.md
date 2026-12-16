### Opening a PR

Invoked at the end of every other playbook.

Interactive work stays on the current branch in the main checkout and commits or pushes only on request (P46, P47). Autonomous runs work from a git worktree off trunk and keep unrelated work out of it. Rebase into small, landable commits only with explicit permission (P26). The user is the author. Never add `Co-authored-by`. (P27) Run `/unslop` over the diff before commit (code slop and commit prose, never `/deslop` or `cursor-team-kit`) and `/no-comments` before review. Write every title, description, and commit body with `/technical-writing` and `/unslop`.

Title: `type(scope): subject`, naming a real symbol when one carries the change. Body: a one-minute briefing under 40 lines with these `##` headings in order, dropping empty ones: `## Why`, `## What changed`, `## Scope`, `## Tradeoffs` (only rejected alternatives a reviewer would otherwise ask about), `## Blast Radius`, `## Verification` (name real paths such as `android-verify`, a named Gradle task, or `docs/verify-<app>/`; never claim checks not run, P18).

Detect the git host from remotes (`gh`, `glab`, or `origin pr` when Origin resolves; `gt` only if already in use). Stack follow-ups by base branch. Interactive work opens PRs and MRs as drafts with no reviewers unless the user says otherwise (P49). Autonomous runs open PRs ready, through the run's PR tool with `draft: false`, or `gh pr create` without `--draft`, `glab mr create`, or `origin pr create --status open`. Opening a PR does not start a babysit.
