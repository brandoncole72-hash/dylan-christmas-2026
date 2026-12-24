---
description: Move decisions out of code comments into DECISIONS.md
---

Use when: when product or technical decisions live only in code comments, where nobody finds them and they drift out of date.

<objective>
Collect the decisions recorded in code comments across the FetchBid repo and move them into DECISIONS.md.
</objective>

<process>
1. Search comments for decisions: why something works a certain way, rules chosen by me or Mom, trade-offs, and "don't change this" notes.
2. Show me the list first: decision | file:line | comment text. Wait for my OK.
3. Write DECISIONS.md with one entry per decision: date (if known), decision, reason, where it applies, and who decided if the comment says.
4. Replace long decision comments with a short pointer to the DECISIONS.md entry, and only where it helps.
</process>

<rules>
- Do not change fee, payment wording, or escrow rules; copy them exactly.
- Do not invent reasons or dates. Mark unknowns as unknown.
- No behavior changes.
</rules>
