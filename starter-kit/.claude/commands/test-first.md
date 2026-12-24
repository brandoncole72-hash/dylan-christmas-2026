---
description: Spec-first, test-driven feature loop
argument-hint: [feature or spec]
---

Use when: you start a multi-file FetchBid feature, or want a test-first build of a smaller one, and want the agent to prove each acceptance criterion with a test before calling it done.

<spec>
Feature: [FEATURE]
User story: [AS A ... I WANT ... SO THAT ...]
Acceptance criteria:
- [CRITERION 1]
- [CRITERION 2]
Out of scope: [WHAT NOT TO BUILD]
</spec>

<constraints>
- Only modify files under [REPO_MODULE]. Do not touch [OFF_LIMITS].
- Follow conventions in CLAUDE.md.
- Keep the diff as small as possible; no unrelated refactors.
</constraints>

<process>
1. Work in plan mode first. Read the relevant code and CLAUDE.md. List your assumptions and any open questions before editing. Wait for my OK.
2. Propose a short plan: files to change, data flow, edge cases. Work on one feature per branch.
3. Write failing tests for each acceptance criterion. Run [TEST_COMMAND] and show that they fail for the right reason.
4. Implement until all tests pass. Run `npm run check` before and after the change (or [TEST_COMMAND] and [LINT_COMMAND]).
5. Self-review the diff for scope creep, missing edge cases, and security issues.
6. Show the diff as the change report for this round, with a suggested commit message (one commit per round).
</process>

<done_when>
All acceptance criteria are covered by passing tests, lint is clean, and the diff touches only allowed files.
</done_when>

Input from me (may be empty): $ARGUMENTS
