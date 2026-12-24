---
description: Turn fixed issues into regression tests (Vitest wired into npm run check)
argument-hint: [issue numbers, optional]
---

Use when: after a bug is fixed, or when fixed issues from earlier rounds have no test, so the same bug can't quietly come back.

<objective>
Make every fixed issue a permanent regression test, so a fixed bug can't come back unnoticed.
</objective>

<setup>
- Set up Vitest for the React 18 + Vite frontend if it isn't set up yet.
- Wire Vitest into `npm run check`, beside the existing fee-math tests and the undefined-name scan, so one command runs everything.
- Show me the package.json scripts before and after.
</setup>

<issues>
[LIST THE FIXED ISSUES, WITH ISSUE NUMBERS, OR SAY "USE THE FIXED ISSUES IN THE ISSUE REGISTER / CHANGE REPORTS"]
</issues>

<process>
1. List the fixed issues that don't have a test yet. Show me the list first and wait for my OK.
2. For each issue, write a test named by its issue number (for example, `issue-042-...`), so a failure points straight to the issue.
3. Prove each test catches the bug: confirm it fails against the old behavior if practical, then passes on the current code.
4. Run `npm run check` and paste the result.
</process>

Do not change app behavior. If a test reveals a bug that is still present, report it instead of fixing it.

Input from me (may be empty): $ARGUMENTS
