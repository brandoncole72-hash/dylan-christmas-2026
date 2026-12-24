---
description: "Strict senior review of the current diff: ranked findings, no fixes"
---

Review my changes as a strict senior engineer. Review only: do not edit files or fix anything.

Scope: $ARGUMENTS
If no scope is given, review the uncommitted changes (`git diff HEAD`, plus untracked files). If there are no uncommitted changes, review the last commit.

Check, in this order:
1. Correctness: logic errors, edge cases, race conditions, error handling.
2. Money and permissions: amounts, commission, and escrow enforced server-side in PHP; fee math at tier and discount boundaries and the 3% floor; permission checks that can't be bypassed from the browser.
3. Security: auth checks, input validation, secrets or keys in code or logs, injection.
4. Tests: does every fixed bug have a test? Do tests prove the acceptance criteria, including boundaries? Did `npm run check` pass? Run it and paste the result.
5. Scope: unrelated changes, formatting churn, leftover debug code, a round too large to review.
6. Conventions: compliance with CLAUDE.md.

Output:
- Findings ranked by severity, as a table: # | Severity (Blocker / Major / Minor / Nit) | File:Line | Issue | Why it matters | Suggested fix.
- Merge readiness: Ready / Ready after fixes / Not ready, with the top reason.
- If there are no findings in a category, say so. Don't invent issues.
