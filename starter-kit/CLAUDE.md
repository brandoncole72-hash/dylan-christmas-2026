# FetchBid rules for Claude Code

## Project
FetchBid (fetchbid.net): local home-services marketplace launching first in Tampa Bay, Florida, that connects homeowners with vetted local service contractors. Homeowners post free and set a target price or request up to 5 offers. Sparky AI scopes jobs from chat, photos, or video and runs an AI price check. Built by Dylan with Claude Code; my mom is CEO.

## Stack
- Frontend: React 18 + Vite
- Backend: PHP API with JSON-file storage on Hostinger
- Payments: Stripe escrow for card payments; cash in person also supported

## Commands
- Install: npm install
- Dev: npm run dev
- Build: npm run build
- Check (lint, tests, fee-math tests, undefined-name scan): npm run check
- Smoke test (Playwright: post a project with a budget, a pro offers, the customer hires): npm run smoke
- TODO: confirm each command exists in package.json, READ-ME-FIRST.md, and DEPLOY.md, and fill in any that are missing.

## Repo map
- TODO: frontend source, PHP API, JSON data files, Stripe integration, and tests, with real paths.
- DECISIONS.md: product and technical decisions (see /decisions-log).

## Commission rules (completion-only, zero lead fees)
- Starter 10% (0-9 completed jobs), Established 8% (10-49), Top Pro 6% (50+)
- Big-job discounts: -1% at $1,000+, -2% at $5,000+, -3% at $10,000+
- Hard floor: final commission rate never below 3%
- Card payments are held in Stripe escrow and released on homeowner approval
- Do not change fee or payment wording or escrow rules.

## Money and permission guardrails (non-negotiable)
- All amounts, commission rates, discounts, and escrow state changes are computed and enforced server-side in PHP. Never trust values sent from the browser.
- Permissions and access checks are enforced server-side in PHP, with tests.
- Stripe secret keys stay in server config, never in frontend code or git.
- Any change to fee logic must update and pass the fee-math boundary tests.

## Secrets
- Never paste secrets, keys, or passwords into chats.
- Your personal Claude login is for local testing only, never for app traffic.

## Data guardrails
- Back up JSON data files before migrations or bulk changes.
- Use safe writes so concurrent requests can't corrupt a file.

## Build loop
- Plan mode first; one feature per branch.
- Run `npm run check` before and after each round; every fixed bug gets a test named by its issue number.
- Review the diff with /review-changes before merge.
- One commit per round, one tag per upload; the git diff is the change report.
- Keep rounds small. A round with very many edits is too hard to check.

## Testing and evaluation
- Persona testers find bugs, but they don't score the product; real testers' numbers win.
- Use a cheap, fast model for persona testers and a stronger model for the checker.

## Definition of done
Before reporting done:
1. Run `npm run check` and paste the results.
2. For UI changes, verify mobile widths and dark mode.
3. Confirm the diff only touches files in scope.
4. Show the diff and summarize what changed, why, and anything I should check.
If a check fails, say so instead of reporting done.

## Ask first
Payments, escrow, auth, data migrations, Hostinger deploys, and anything that emails or texts users.
