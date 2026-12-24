---
description: Break up App.jsx safely, one small move at a time
---

Use when: when App.jsx has grown past 14,000 lines and you want to split it into smaller pieces without breaking FetchBid.

<objective>
Break up App.jsx, which is 14,000+ lines, into smaller modules without changing behavior.
</objective>

<process>
1. Map App.jsx first: its major sections, components, state, and dependencies. Propose a split plan and wait for my OK.
2. Start with the smallest, safest move: one self-contained piece with few dependencies.
3. Move one piece at a time. No behavior changes, no renaming beyond what the move needs, no cleanup on the side.
4. After each move, run `npm run check` (and `npm run smoke` if it exists) and paste the result.
5. After each move, stop so I can test manually, then commit that move before the next one.
6. If a check fails, fix only that move or undo it. Use Esc Esc to rewind if a move goes wrong.
</process>

<report>
After each move: what moved, where it went, the new line counts, check results, and the suggested commit message.
</report>
