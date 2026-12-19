# Workflow

**English** · [Русский](workflow.ru.md)

The project is run like a team feature, even with a single developer.

## Flow

1. Every stage is an issue with acceptance criteria (milestone "Part 1").
2. Branch off `main`: `feature/<issue-number>-<short-name>`, e.g. `feature/3-skip-locked-claim`.
   Fixes — `fix/<number>-...`, documentation — `docs/<number>-...`.
3. Small, meaningful commits following Conventional Commits:
   - `feat: claim next task with FOR UPDATE SKIP LOCKED`
   - `test: concurrent claim of 200 tasks by 8 threads`
   - `fix: do not overwrite result of newer attempt`
   - `docs: ADR on claim strategy`
   - `chore`, `refactor`, `build`, `ci`
4. PR into `main` using the template, with `Closes #N` in the description. Direct pushes to `main` are blocked.
5. Squash merge only, after green CI. The branch is deleted automatically.

## Definition of Done

- The issue's acceptance criteria are met.
- New behavior is proven by a test (concurrency and failures — on a real PostgreSQL via Testcontainers).
- CI is green.
- Already applied migrations are never edited — only new `V{n}__*.sql` files.
- Significant decisions are recorded in an ADR (`docs/adr/NNNN-*.md`).
- I can explain every line of the PR without hints.

## Self-review before merging

Re-read the diff in the GitHub UI as a reviewer and answer in the PR description:
- What happens if the message is delivered again?
- What happens if the instance crashes in the middle of this operation?
- Where are the transaction boundaries, and am I holding a transaction during long-running work?
