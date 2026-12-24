---
description: Map the posted, offers, hired, paid flow by file and server call
---

Use when: when you need to see how a job moves through FetchBid end to end, or before changing any step of that flow.

<objective>
Map FetchBid's core job flow, from posted to offers to hired to paid, by file and server call.
</objective>

<flow>
1. Posted: a homeowner posts a project or job.
2. Offers: pros send offers or counters.
3. Hired: the homeowner hires a pro.
4. Paid: payment, Stripe escrow, release on homeowner approval, or cash in person, and the completion commission.
</flow>

<deliverable>
1. For each step: the React components and screens, the API calls the frontend makes, the PHP endpoints that handle them, and the JSON data files read or written.
2. A table: Step | Frontend file(s) | Server call | PHP file(s) | Data file(s) | Money or permission checks.
3. Where money, permissions, or status changes are enforced, and any place the browser seems to decide something the server should decide.
4. Anything unclear or inconsistent. Do not change code.
</deliverable>
