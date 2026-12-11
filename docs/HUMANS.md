# Playbook for the humans

The agents follow `AGENTS.md`. This page is for you: the people steering them.
The setup works only if humans do three jobs well: **split work, assign it, review it.**

## 1. One-time setup

1. **Create your repo:** click **Use this template** on the template's page,
   then Settings → Collaborators → add your friends.
2. **Protect `main`:** Settings → Branches → Add branch protection rule for `main`
   (newer GitHub UIs call this a *ruleset*, under Settings → Rules):
   - Require a pull request before merging, with **1 approval**
   - Require status checks to pass: `check`
   - Block force pushes

   A person can't approve their own PR, so every merge needs a second human.
   That's intentional: it's your main safety net.
3. **Create the labels:** Actions tab → **setup-labels** → **Run workflow**.
4. **Run the kickoff:** New issue → **Kickoff (do this first)**. One person and their AI
   finish it alone. It fills in `docs/PROJECT.md`, the conventions in `AGENTS.md`,
   real checks in `scripts/check.sh`, a minimal skeleton, and a project README to
   replace the template one.
5. **Connect each tool:**
   - **Claude Code:** clone the repo and run `claude` in it. It reads `CLAUDE.md` → `AGENTS.md`.
     Install the [GitHub CLI](https://cli.github.com) (`gh`) so it can open PRs.
   - **Codex (OpenAI):** connect the repo in Codex; it reads `AGENTS.md`.
     Plain ChatGPT chat can't push code, so use Codex.
   - **Cursor / Copilot / others:** most read `AGENTS.md` automatically.
     If not, start with "Follow AGENTS.md in this repo".

Agents push and open PRs **as you**, with your GitHub account. You're responsible for
what your agent does, so read its PRs before asking someone else to approve them.

## 2. Writing issues agents can finish

Use the **Task** issue template. A good issue has:
- **One outcome**, finishable in one sitting.
- **Acceptance criteria** a test can check ("POST /login returns 401 on bad password"),
  not vibes ("login should be robust").
- **Files likely touched.** This is how you keep two agents out of the same file at once.

Split by area, not by layer. "Agent A does settings page end-to-end" conflicts far less
than "Agent A does all the frontend, Agent B does all the backend".

## 3. Assigning

- Assign the issue to yourself and add the `agent:*` label for your tool
  (`agent:claude`, `agent:codex`, `agent:cursor`, `agent:other`).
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
| An agent got stuck halfway | Its draft PR has a "Left to do" section. Start any agent on the same branch: "Read AGENTS.md. Continue PR #57." |
| Something has the `needs-human` label | An agent hit a question only a person can answer. Answer it in the issue, then remove the label. |
