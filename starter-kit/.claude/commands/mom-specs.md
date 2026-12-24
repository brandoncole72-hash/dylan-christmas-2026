---
description: Plan from Mom's Given/When/Then spec, keeping her wording
argument-hint: [Mom's spec]
---

Use when: when Mom sends a feature spec written as Given/When/Then scenarios and you want Claude Code to plan from it exactly, without drifting from her wording.

Run /plan-feature with Mom's spec pasted below, and stay in plan mode until I approve.

<mom_spec>
[PASTE MOM'S GIVEN/WHEN/THEN SPEC]

Example shape:
Given [the starting state]
When [the user or system does something]
Then [the expected result]
</mom_spec>

<rules>
1. Treat each Given/When/Then scenario as an acceptance criterion, and keep Mom's wording.
2. Turn each scenario into a planned test.
3. If a scenario is ambiguous, conflicts with another, or conflicts with the code, list it as a question for Mom instead of deciding.
4. Flag anything that touches fees, payments, escrow, or permissions; those rules are enforced server-side in PHP.
</rules>

<deliverable>
The plan, the scenario-to-test mapping, and the questions for Mom.
</deliverable>

Input from me (may be empty): $ARGUMENTS
