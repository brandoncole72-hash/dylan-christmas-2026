---
description: Plan a feature in plan mode before any edits
argument-hint: [feature or spec]
---

Use when: before any FetchBid feature that touches more than a couple of files, or when a spec from Mom needs a plan you approve before code changes.

Stay in plan mode. Do not edit files or run commands that change anything until I approve the plan.

<feature>
[FEATURE NAME AND GOAL]
</feature>

<spec>
[PASTE THE SPEC, USER STORY, OR MOM'S GIVEN/WHEN/THEN SPEC]
</spec>

<plan>
1. Read CLAUDE.md and the relevant code. Summarize how the affected flow works today.
2. Propose the plan: files to change, data flow between the React frontend and the PHP API, edge cases, and anything that touches money, permissions, or data.
3. List acceptance criteria and the tests that will prove each one.
4. Split the work into small rounds, each small enough to review in one diff, ideally one feature per branch.
5. List assumptions and open questions.
</plan>

Wait for my OK, then implement one round at a time: run `npm run check` before and after, and show the diff.

Input from me (may be empty): $ARGUMENTS
