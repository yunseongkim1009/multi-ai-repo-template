# 0001. Coordinate AI agents through GitHub issues and PRs

- **Status:** accepted
- **Date:** 2026-12-11
- **Proposed by:** repo template

## Context
Several people each use a different AI tool on this repo. The tools share no memory
and can't talk to each other.

## Decision
- GitHub issues are the task list. Humans write and assign them.
- A draft PR is the claim on an issue. One issue, one branch, one PR.
- The PR description is the handoff note.
- Settled choices live in `docs/decisions/`, one file each.
- `main` is protected. Only humans merge, after review.

## Consequences
- No shared task or log file that every agent edits, so no merge conflicts on them.
- Agents need GitHub access or a human to open the draft PR for them.

## Alternatives considered
- A shared `TASKS.md` / `HANDOFF.md`: every agent edits the same file, which conflicts
  constantly, and claiming requires pushing to `main`, which protection forbids.
- A direct agent-to-agent orchestrator: ties everyone to one vendor or one account.
