# FetchBid Claude Code starter kit

Merry Christmas, Dylan! This is a ready-to-copy setup for the FetchBid repo, built to match the Claude Code workflows in your playbook: the build loop, the habits, and the copy-ready prompts.

## What's inside

```
starter-kit/
├── README.md                      this file
├── CLAUDE.md                      FetchBid rules: stack, commission rules, money and permission guardrails, secrets, build loop, definition of done
└── .claude/
    ├── settings.json              Stop hook that runs npm run check when Claude finishes a round
    ├── hooks/
    │   └── npm-check.sh           the hook script
    ├── commands/                  slash commands that match the playbook prompts
    │   ├── git-setup.md           /git-setup: git before the next round
    │   ├── plan-feature.md        /plan-feature: plan a feature in plan mode
    │   ├── mom-specs.md           /mom-specs: plan from Mom's Given/When/Then spec
    │   ├── test-first.md          /test-first: spec-first, test-driven build
    │   ├── review-changes.md      /review-changes: strict senior review, ranked, no fixes
    │   ├── fixed-to-tests.md      /fixed-to-tests: fixed issues become Vitest tests
    │   ├── root-cause.md          /root-cause: find the real cause, failing test, fix
    │   ├── sparky-eval.md         /sparky-eval: Sparky eval set from the Dec 19 live sample
    │   ├── smoke-test.md          /smoke-test: Playwright smoke test as npm run smoke
    │   ├── split-app.md           /split-app: break up App.jsx safely
    │   ├── before-customers.md    /before-customers: backups, access codes, staging
    │   ├── finish-claudemd.md     /finish-claudemd: fill CLAUDE.md TODOs from the repo docs
    │   ├── decisions-log.md       /decisions-log: move decisions into DECISIONS.md
    │   ├── map-codebase.md        /map-codebase: posted, offers, hired, paid by file and server call
    │   └── teach-me.md            /teach-me: 5 riskiest parts, 3 quiz questions each
    └── agents/
        ├── code-reviewer.md       strict senior reviewer, ranked findings, read-only
        └── findings-checker.md    re-tests findings and persona-tester reports, throws out overstated ones
```

## Install

1. Put the repo under git first if it isn't yet (`/git-setup` walks you through it), and commit, so you can undo anything.
2. Copy `CLAUDE.md` and the `.claude/` folder from this kit into the FetchBid repo root.
   - If FetchBid already has a `CLAUDE.md`, don't overwrite it. Merge the rules you want, or run `/finish-claudemd`.
   - If FetchBid already has a `.claude/settings.json`, merge the `hooks` block instead of replacing the file.
3. Make the hook executable: `chmod +x .claude/hooks/npm-check.sh`.
4. Start Claude Code in the repo root. Type `/` to see the commands. Ask for "the code-reviewer agent" or "the findings-checker agent" to use the reviewers.

## Notes

- **Commands:** fill in anything marked TODO in `CLAUDE.md` from `package.json`, `READ-ME-FIRST.md`, and `DEPLOY.md`. Only list commands that exist.
- **`/review-changes` instead of `/review`:** Claude Code now has a built-in `/review` (an alias of `/code-review`), so this kit names the strict review command `/review-changes` to avoid a clash.
- **The hook:** when Claude finishes a round, it runs `npm run check`. If the check fails, Claude gets the failure output and keeps working. If it fails again in the same stop cycle, the hook lets Claude stop and asks it to tell you the check failed. If there is no `check` script in `package.json`, the hook does nothing. On Windows, run Claude Code hooks from Git Bash, which Claude Code uses for shell hooks.
- **Command files:** `.claude/commands/*.md` is the older custom-command format and still works. You can move any command to `.claude/skills/<name>/SKILL.md` later; the name you type stays the same.
- **Secrets:** never paste secrets, keys, or passwords into chats. Your personal Claude login is for local testing only, never for app traffic.

Love, Dad
