---
description: "Put the repo under git before the next round: .gitignore, secret scan, first commit, tag, private GitHub repo walkthrough"
---

Use when: before your next FetchBid round, while rounds are still saved as zips plus change reports, so every round from here on has a diff you can read and undo.

<objective>
Put the FetchBid repo under git before the next round. Until now, rounds have been saved as zips plus change reports; from now on, the git diff is the change report.
</objective>

Stack: React 18 + Vite frontend; PHP API backend with JSON-file storage on Hostinger (fetchbid.net).

<process>
1. Check whether this folder is already a git repo (`git status`). If it is, show me the current state and stop before changing anything.
2. Propose a .gitignore and show it to me before writing it. It must exclude at least:
   - node_modules/
   - dist/
   - .env and other .env files
   - deploy/_stage/
   - local test data
   - configs that hold real keys
   Add anything else you find that is generated, secret, or local-only, and explain each addition in one line.
3. Before the first commit, scan the files that would be committed for secrets (keys, passwords, tokens, real customer data). List anything suspicious by file and line; do not print the secret values. Wait for my OK.
4. Make the first commit of the current state.
5. Tag today's upload, for example `upload-YYYY-MM-DD`, so this version can always be found again.
6. Walk me through creating a private GitHub repo and pushing to it, one step at a time, including how to confirm the repo is private. Do not create the repo or push without my approval.
</process>

<going_forward>
- One commit per round, one tag per upload.
- Keep rounds small enough to review; a very large round is too hard to check.
- After each round, show `git diff` against the previous commit as the change report.
</going_forward>
