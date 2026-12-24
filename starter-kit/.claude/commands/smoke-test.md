---
description: Add or run the Playwright smoke test as npm run smoke
---

Use when: before a Hostinger deploy or after a refactor, when you need one fast check that the core marketplace flow still works end to end.

<objective>
Add a Playwright smoke test, run with `npm run smoke`, that proves FetchBid's core flow still works: a customer posts a project with a budget, a pro offers, and the customer hires.
</objective>

Stack: React 18 + Vite frontend; PHP API backend with JSON-file storage on Hostinger (fetchbid.net).

<flow>
1. Customer posts a project with a budget.
2. A pro submits an offer.
3. The customer hires the pro.
</flow>

<requirements>
- Use test accounts and local or test data only; never real customers or production data.
- Use stable selectors (roles, labels, or test ids) rather than brittle CSS paths.
- Assert each step actually happened (the project appears, the offer is visible to the customer, the hire is recorded).
- Add `npm run smoke` to package.json and show me the script.
- Keep it fast and independent, so it can run before every deploy.
</requirements>

<done_when>
`npm run smoke` passes locally, you paste the output, and you list anything in the flow that could not be tested automatically.
