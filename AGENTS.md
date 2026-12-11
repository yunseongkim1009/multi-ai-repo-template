# AGENTS.md — rules for every AI agent in this repo

This repo is worked on by several people, each using their own AI tool
(Claude Code, Codex, Cursor, Copilot, others). You share **no memory** with the
other agents. What is written in this repo and on GitHub is all anyone knows.
These rules exist so agents don't overwrite, duplicate, or quietly undo each other's work.

If a rule here conflicts with a request from the human you're working with,
follow the human, but say which rule you're breaking and why in your PR.

---

## 1. Know your task before you touch code

- You work on **exactly one GitHub issue** per session. The human gives you
  the issue number. If they didn't, ask for it. Don't pick one yourself.
- Read, in this order:
  1. The issue, including its comments.
  2. `docs/PROJECT.md`: what we're building and how the code is laid out.
  3. `docs/decisions/`: settled choices. Read the titles; open the ones relevant to your task.
  4. Only the source files your task touches. Don't read the whole repo.
- If the issue's acceptance criteria are unclear or contradict a decision,
  **stop and ask**. Post the question as a comment on the issue, add the
  `needs-human` label if you can, and tell your human.
  A wrong guess wastes more time than a question.

## 2. Claim it so nobody duplicates it

Before writing code:

1. Check the issue's linked pull requests. If a PR for it already exists,
   **stop**: someone else has it. Tell your human.
2. Create your branch from the latest `main`. Name it `<issue-number>-<agent>-<short-slug>`,
   e.g. `42-claude-login-form`, `57-codex-fix-date-parse`.
   ```bash
   git checkout main && git pull
   git checkout -b 42-claude-login-form
   ```
3. Make an empty claim commit, push, and open a **draft pull request**
   titled `#<issue>: <summary>` with `Closes #<issue>` in the body.
   (GitHub won't open a PR for a branch with no commits, hence the empty commit.)
   ```bash
   git commit --allow-empty -m "Claim #42"
   git push -u origin 42-claude-login-form
   gh pr create --draft --title "#42: Login form" --body "Closes #42"
   ```

The draft PR is the claim. If you have no GitHub access, your human does steps 2–3 for you.

## 3. Stay inside your lane

- Change only what the issue needs. No drive-by refactors, renames, or reformatting
  of files outside your task. Those cause merge conflicts for everyone else.
- **Shared files** need extra care: `docs/PROJECT.md`, `docs/decisions/`, config files,
  dependency manifests (`package.json`, `requirements.txt`, lockfiles…), database
  schemas, CI workflows, and anything listed in `.github/CODEOWNERS`.
  If you change one, list it under "Shared files touched" in the PR and explain why.
- **Don't revert or rewrite another agent's merged work** because you'd have done
  it differently. If you think it's wrong, open an issue.
- **Don't contradict a decision record.** To change one, add a new decision file
  that supersedes it (see §6) and flag it in the PR so a human approves it.
- **New dependencies:** only if the task truly needs one. Name it and the reason in the PR.

## 4. Keep the work small and verifiable

- One issue → one PR. Aim for under ~400 changed lines. If the task is bigger,
  say so in the issue and propose a split instead of shipping a giant PR.
- Commit in small steps with clear messages. End each commit message with a trailer
  naming your tool, e.g. `Agent: claude-code` or `Agent: codex`.
- Before you mark the PR ready, run `bash scripts/check.sh` (tests + lint).
  It must pass. CI runs the same script.
- Add or update tests for behavior you change.
- **Never claim something works that you didn't run.** If you couldn't test it,
  write "not tested" and why. An honest gap is fine. A false "all tests pass" is not.

## 5. Stay current with main

- Before marking ready: `git fetch origin && git rebase origin/main`, re-run checks.
- When resolving conflicts, **keep the other agent's changes** unless they clearly
  conflict with your issue. If you're not sure, ask instead of picking a side.
- Never force-push to `main` or to anyone else's branch. Force-pushing your own
  branch after a rebase is fine.

## 6. Leave a trail the next agent can follow

Another agent with zero context may pick up where you stopped. Write for them.

- **The PR description is the handoff.** Fill in every section of the template:
  what changed, what's left, what to watch out for, how you tested.
- **Stopping before you're done?** Leave the PR as draft, fill in "Left to do",
  push everything, and comment on the issue that it's unfinished.
  The next agent continues on **your branch and PR** instead of starting a new one.
- **Made a choice others must follow** (a library, a data format, a folder layout,
  a naming rule)? Add a decision record: copy `docs/decisions/0000-template.md` to the
  next number, e.g. `0007-use-zod-for-validation.md`. One decision per file, so
  agents never conflict editing the same list.
- **Changed how the code is laid out?** Update the map in `docs/PROJECT.md`.

## 7. Finish

1. Checks pass, branch is rebased, PR template is filled in.
2. Mark the PR **ready for review**.
3. You're done. **Never merge your own PR.** A human merges it, ideally after
   a review by a *different* AI or person (see `docs/HUMANS.md`).

## 8. Never

- Commit secrets, API keys, `.env` files, or personal data. Use `.env.example` for shape.
- Push directly to `main`.
- Delete or disable tests to make checks pass.
- Edit this file (`AGENTS.md`) unless the issue is specifically about it.
- Invent APIs, file paths, or results. Check the code; if it isn't there, say so.

---

## Project conventions

<!-- Fill this in once the stack is chosen (that's usually the first issue). -->

- **Language / framework:** TODO
- **Install:** TODO
- **Run locally:** TODO
- **Test + lint:** `bash scripts/check.sh`
- **Code style:** TODO (formatter, naming, folder layout)
