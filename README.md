# Multi-AI repo template

A starting point for a project where **several people each bring their own AI**
(Claude Code, Codex, Cursor, Copilot…) and they all work on one codebase
without stepping on each other.

The AIs never talk to each other directly. They coordinate the way human teams do:
through GitHub issues, branches, pull requests and a few written rules.

## How it works

```
 human writes issue ──► assigns it ──► their AI opens a draft PR (the claim)
                                              │
                                     works on its own branch
                                              │
                    a different AI reviews ◄── marks PR ready, handoff in description
                              │
                        human merges
```

| Piece | Why it's there |
|-------|----------------|
| [`AGENTS.md`](AGENTS.md) | Rules every agent follows. Read automatically by Codex, Cursor, Copilot and others. |
| [`CLAUDE.md`](CLAUDE.md) | Points Claude Code at `AGENTS.md`, so every tool follows the same rules. |
| [`docs/PROJECT.md`](docs/PROJECT.md) | What we're building and where code lives. Every agent reads it first. |
| [`docs/decisions/`](docs/decisions) | Settled choices, one file each, so agents don't undo each other. |
| [`docs/HUMANS.md`](docs/HUMANS.md) | Playbook for the people: setup, writing issues, assigning, cross-AI review. |
| PR template | The PR description doubles as the handoff note for the next agent. |
| `scripts/check.sh` + CI | One command for tests and lint, run by agents locally and by CI on every PR. |

## Quick start

1. Click **Use this template** to create your own repo, then add your friends as collaborators.
2. Follow [`docs/HUMANS.md`](docs/HUMANS.md) §1. It takes about 10 minutes.
3. Open issue #1: pick the stack and fill in the conventions.
4. Start each AI session with:
   > Read AGENTS.md. Work on issue #N.

## Design choices

- **GitHub issues, not a shared task file.** A file every agent edits conflicts
  constantly, and claiming would mean pushing to `main`.
- **Draft PR = claim.** It's visible to everyone and tied to a branch.
- **One decision per file.** Parallel agents add files instead of fighting over one list.
- **Humans merge, a different AI reviews.** Models make different mistakes,
  so cross-review catches more.
- **"Not tested" is allowed; faking it isn't.** The most expensive bug in a
  multi-agent repo is an agent claiming work it didn't verify.

## License

MIT
