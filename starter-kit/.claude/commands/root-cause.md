---
description: "Find the real cause of a bug: root cause, failing test, then fix"
argument-hint: [bug description]
---

Use when: a production or integration bug is intermittent, spans services, or showed up right after a deploy.

<incident>
Symptom: [WHAT USERS OR MONITORING SEE]
First seen: [WHEN]  Frequency: [ALWAYS / INTERMITTENT]
Environment: [PROD / STAGING]  Recent changes: [DEPLOYS, CONFIG, DEPENDENCY BUMPS]
</incident>

<evidence>
Logs / stack trace:
[PASTE]
Reproduction steps:
[STEPS OR "UNKNOWN"]
</evidence>

<process>
1. Trace the code path involved and list the 3-5 most likely root causes, ranked.
2. For each cause, state the evidence that supports or rules it out, and what to check next.
3. Reproduce locally if possible. Add temporary logging only if needed, and remove it afterward.
4. Write a failing regression test that captures the bug.
5. Apply the minimal fix, run [TEST_COMMAND], and confirm the regression test passes.
6. Only then call it fixed. Report: root cause, fix, why it happened, and how to prevent recurrence (monitoring, validation, test).
</process>

Do not change unrelated code. Do not run destructive commands against [PROD DATABASE / SERVICES].

Input from me (may be empty): $ARGUMENTS
