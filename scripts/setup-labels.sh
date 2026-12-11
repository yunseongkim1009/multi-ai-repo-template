#!/usr/bin/env bash
# Creates the labels this workflow uses. Run once after creating the repo.
# Requires the GitHub CLI (gh), logged in, run from inside the repo.
set -euo pipefail

label() { gh label create "$1" --color "$2" --description "$3" --force; }

label "status:ready"       "0e8a16" "Ready to be picked up"
label "status:in-progress" "fbca04" "Claimed: a draft PR exists"
label "status:blocked"     "b60205" "Waiting on a question or another issue"
label "agent:claude"       "d97757" "Worked on by Claude"
label "agent:codex"        "10a37f" "Worked on by Codex / GPT"
label "agent:other"        "c5def5" "Worked on by another AI tool"
label "needs-human"        "5319e7" "Agent stopped and needs a human decision"
