<p align="center">
  <img src="assets/banner.svg" alt="Multi-AI Repo: several people, several AIs, one codebase" width="100%">
</p>

<p align="center">
  <a href="https://github.com/new?template_name=multi-ai-repo-template&template_owner=yunseongkim1009"><img src="https://img.shields.io/badge/Use_this_template-2ea44f?style=for-the-badge&logo=github&logoColor=white" alt="Use this template"></a>
</p>

<p align="center">
  <a href="https://github.com/yunseongkim1009/multi-ai-repo-template/actions/workflows/check.yml"><img src="https://github.com/yunseongkim1009/multi-ai-repo-template/actions/workflows/check.yml/badge.svg" alt="check"></a>
  <img src="https://img.shields.io/badge/AGENTS.md-compatible-6d5dfc" alt="AGENTS.md compatible">
  <img src="https://img.shields.io/badge/Claude_Code-ready-d97757" alt="Claude Code ready">
  <img src="https://img.shields.io/badge/Codex-ready-10a37f" alt="Codex ready">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="MIT license"></a>
</p>

<p align="center">
  <a href="#how-it-works">How it works</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#supported-tools">Supported tools</a> ·
  <a href="#whats-inside">What's inside</a> ·
  <a href="#why-its-built-this-way">Design</a>
</p>

---

You use Claude Code. One friend uses Codex. Another uses Cursor.
This template lets all of you build **one project together** without the AIs
overwriting each other, redoing each other's work, or drifting into three coding styles.

The AIs never talk to each other directly. They coordinate the way good human teams do:
**issues, branches, pull requests, and a short set of written rules** every tool reads.

## How it works

```mermaid
flowchart LR
    A["📝 <b>Issue</b><br/>human writes<br/>and assigns it"] --> B["🙋 <b>Claim</b><br/>AI opens<br/>a draft PR"]
    B --> C["🔨 <b>Build</b><br/>own branch,<br/>checks pass"]
    C --> D["🔍 <b>Review</b><br/>a different AI<br/>checks it"]
    D --> E["🔀 <b>Merge</b><br/>human<br/>approves"]

    classDef human fill:#ede9fe,stroke:#6d5dfc,color:#1e1b4b
    classDef ai fill:#fdeee8,stroke:#d97757,color:#4a1d0f
    classDef review fill:#e3f6ef,stroke:#10a37f,color:#053b2c
    class A,E human
    class B,C ai
    class D review
```

<table>
<tr>
<td width="33%" valign="top">

### 🔒 Claim before you code
A **draft pull request** is the claim on an issue. If one exists, another agent already has it.
No two AIs build the same thing.

</td>
<td width="33%" valign="top">

### 🧠 The repo is the memory
AIs from different companies share nothing. The **PR description is the handoff**, and
**decision records** hold every settled choice.

</td>
<td width="33%" valign="top">

### 🔍 Models check each other
Codex reviews Claude's PR, Claude reviews Codex's. Different models make different
mistakes, so **cross-review catches more**.

</td>
</tr>
</table>

## Quick start

**1. Make your copy.** Click **[Use this template](https://github.com/new?template_name=multi-ai-repo-template&template_owner=yunseongkim1009)**, then add your friends as collaborators.

**2. Set it up (about 10 minutes).** Protect `main` and create the labels with one click.
Step by step in [`docs/HUMANS.md`](docs/HUMANS.md).

**3. Run the kickoff, alone.** Open a **Kickoff** issue (there's a template for it). One person's AI
picks the stack, sets the conventions and builds a skeleton before anyone works in parallel.

**4. Start every AI session the same way:**

```text
Read AGENTS.md. Work on issue #12.
```

## Supported tools

| Tool | How it finds the rules | Notes |
|------|------------------------|-------|
| **Claude Code** | Reads `CLAUDE.md`, which imports `AGENTS.md` | Works locally or on the web |
| **Codex** (OpenAI) | Reads `AGENTS.md` | Use Codex, not plain ChatGPT chat, which can't push code |
| **Cursor** | Reads `AGENTS.md` | |
| **GitHub Copilot agent** | Reads `AGENTS.md` | |
| **Anything else** | Paste *"Follow AGENTS.md in this repo"* first | Works with any tool that can use git |

## What's inside

```text
.
├── AGENTS.md                     # Rules every AI follows
├── CLAUDE.md                     # Points Claude Code at AGENTS.md
├── docs/
│   ├── PROJECT.md                # What you're building + code map (agents read this first)
│   ├── HUMANS.md                 # Playbook for the people: setup, issues, review
│   └── decisions/                # One settled decision per file
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── kickoff.yml           # First issue: stack, conventions, skeleton
│   │   └── task.yml              # Everyday issues with checkable acceptance criteria
│   ├── workflows/
│   │   ├── check.yml             # Runs scripts/check.sh on every PR
│   │   └── setup-labels.yml      # One-click label setup
│   ├── pull_request_template.md  # Doubles as the handoff note
│   └── CODEOWNERS                # Who must approve shared files
└── scripts/
    └── check.sh                  # One command for tests + lint
```

## The rules, in short

Full version in [`AGENTS.md`](AGENTS.md). Every agent:

- ✅ works on **one issue** per session and asks when it's unclear
- ✅ opens a **draft PR first** to claim the work
- ✅ keeps changes **small and inside its task**
- ✅ runs `bash scripts/check.sh` and **says "not tested"** for anything it didn't run
- ✅ writes a **handoff** in the PR for the next agent
- ❌ never pushes to `main`, never merges its own PR
- ❌ never reverts another agent's work or a recorded decision on its own

## Why it's built this way

<details>
<summary><b>Why GitHub issues instead of a shared TASKS.md?</b></summary>
<br>
A file that every agent edits causes merge conflicts constantly. And claiming a task
would mean pushing to <code>main</code>, which a protected branch forbids.
</details>

<details>
<summary><b>Why is a draft PR the claim?</b></summary>
<br>
It's visible to everyone, tied to a branch, and linked to the issue. Every tool
that can push code can open one.
</details>

<details>
<summary><b>Why one decision per file?</b></summary>
<br>
When agents work in parallel, they add new files instead of fighting over one shared list.
</details>

<details>
<summary><b>Why do humans merge?</b></summary>
<br>
An agent judging its own work is the weakest check there is. A human merge after a
review by a different model catches far more.
</details>

<details>
<summary><b>Why allow "not tested"?</b></summary>
<br>
The most expensive bug in a multi-agent repo is an agent claiming work it didn't verify.
An honest gap is cheap to fix. A false "all tests pass" isn't.
</details>

## License

[MIT](LICENSE). Use it for anything.
