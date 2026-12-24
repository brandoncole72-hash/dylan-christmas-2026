---
description: Create or finish CLAUDE.md, filling TODOs from the repo docs
---

Use when: before a big Claude Code session on FetchBid, whenever Claude Code keeps forgetting the stack, the money rules, or what it must not touch, or when CLAUDE.md still has TODOs to fill in.

Create or update CLAUDE.md at the root of the FetchBid repo. Read the repo first, then draft it. Keep it under 150 lines: short rules Claude Code will actually follow.

<fetchbid_context>
FetchBid (fetchbid.net) is a local home-services marketplace launching first in Tampa Bay, Florida, that connects homeowners with vetted local service contractors: "Priceline for local home services, except the homeowner picks the pro". Homeowners post for free and set a target price, or request up to 5 offers. Sparky AI scopes jobs from chat, photos, or video and runs an AI price check.
Stack: React 18 + Vite frontend; PHP API backend with JSON-file storage on Hostinger (fetchbid.net).
I build FetchBid with Claude Code, together with my mom, who is CEO.
</fetchbid_context>

<fetchbid_fee_rules>
Zero lead fees. Commission is charged only on completed jobs, by the pro's completed-job count:
- Starter: 10% (0-9 completed jobs)
- Established: 8% (10-49 completed jobs)
- Top Pro: 6% (50+ completed jobs)
Big-job discounts on the commission rate: -1% at $1,000+, -2% at $5,000+, -3% at $10,000+.
Hard floor: the final commission rate never goes below 3%.
Payments: card payments go into Stripe escrow and are released on homeowner approval; cash in person is also an option.
</fetchbid_fee_rules>

<claude_md_sections>
1. Project snapshot: what FetchBid is, launch market, and the stack above.
2. Repo map: where the React/Vite frontend, PHP API, JSON data files, Stripe integration, and tests live (use the real paths you find).
3. Commands: install, dev server, build, lint, frontend tests, PHP tests, and local API run. Only list commands that exist; mark missing ones as TODO. If CLAUDE.md already exists, finish it: fill the TODOs from package.json, READ-ME-FIRST.md, and DEPLOY.md.
4. Money guardrails (non-negotiable):
   - All commission, fee, escrow, and payment state changes happen server-side in PHP. The browser never decides an amount, a commission rate, or an escrow state.
   - Never trust prices, rates, tiers, or job totals sent from the client; recompute them on the server.
   - Any change to fee math requires updating and passing the fee-math boundary tests.
   - Stripe secret keys live only in server config, never in the frontend bundle or git.
   - Permissions and access checks are enforced server-side in PHP too, with tests.
   - Do not change fee or payment wording or escrow rules.
5. Data guardrails: JSON storage rules (locking, atomic writes), and no destructive changes to live data files without a backup.
6. Conventions: code style, naming, component patterns, API response shape, error handling.
7. Definition of done: tests pass, fee-math checks pass, mobile and dark-mode checked for UI changes, diff is scoped, and a short summary of what changed and why.
8. Ask first: payments, escrow, auth, data migrations, deploys to Hostinger, and anything that emails or texts users.
</claude_md_sections>

Show me the draft and a list of anything you could not verify from the repo before writing the file.
