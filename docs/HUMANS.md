# Playbook for the humans

The agents follow `AGENTS.md`. This page is for you: the people steering them.
The setup works only if humans do three jobs well: **split work, assign it, review it.**

## 1. One-time setup

1. Create the repo from this template (or fork it), then add your friends as collaborators.
2. **Protect `main`:** Settings → Branches → Add rule for `main`:
   - Require a pull request before merging, with 1 approval
   - Require status checks to pass (`check`)
   - Don't allow force pushes
3. Create the labels: `bash scripts/setup-labels.sh` (needs the `gh` CLI, logged in).
4. Fill in `docs/PROJECT.md` together. Agents lean on it heavily, so a vague brief
   gets you vague code.
5. Make issue #1 "Pick the stack and fill in Project conventions in AGENTS.md".
   Do it first, alone, before anyone else starts. Parallel work on an empty repo
   produces three incompatible skeletons.
6. Each person connects their tool:
   - **Claude Code:** clone, run `claude` in the repo. It reads `CLAUDE.md` → `AGENTS.md`.
   - **Codex (OpenAI):** connect the repo in Codex; it reads `AGENTS.md`.
     Plain ChatGPT chat can't push code, so use Codex.
   - **Cursor / Copilot / others:** most read `AGENTS.md` automatically.
     If not, paste "Follow AGENTS.md in this repo" as the first message.

## 2. Writing issues agents can finish

Use the **Task** issue template. A good issue has:
- **One outcome**, finishable in one sitting.
- **Acceptance criteria** a test can check ("POST /login returns 401 on bad password"),
  not vibes ("login should be robust").
- **Files likely touched.** This is how you keep two agents out of the same file at once.

Split by area, not by layer. "Agent A does settings page end-to-end" conflicts far less
than "Agent A does all the frontend, Agent B does all the backend".

## 3. Assigning

- Assign the issue to yourself and add the `agent:*` label for your tool.
- Before starting two issues in parallel, check their "files likely touched" don't overlap.
  If they do, run them one after the other.
- Start the agent with:
  > Read AGENTS.md. Work on issue #42.

## 4. Reviewing (cross-AI review)

Different models catch different mistakes. Before merging:
1. Ask a **different** AI to review the PR, e.g. Codex reviews Claude's PR and vice versa:
   > Review PR #57 against AGENTS.md and the issue's acceptance criteria.
   > List bugs, rule violations and anything claimed but not tested. Don't edit code.
2. Read the PR's "Shared files touched" and "Not tested" sections yourself.
   Those are where problems hide.
3. Merge with **squash**, so each issue is one commit on `main`.

## 5. When things go wrong

| Problem | Fix |
|---------|-----|
| Two PRs for the same issue | Keep the better one, close the other with a comment. |
| Constant merge conflicts | Issues are too big or overlap. Split them smaller and by area. |
| Agents undo each other's choices | That choice wasn't written down. Add a decision record. |
| Code style drifting between tools | Fill in "Project conventions" and add a formatter to `check.sh`. |
| Agent ignores the rules | Start its session with "Read AGENTS.md first", and point to the rule it broke in review. |
