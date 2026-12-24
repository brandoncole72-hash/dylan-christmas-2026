---
description: "Readiness check before real customers: backups, access codes, staging"
---

Use when: before real customers use FetchBid, when you need an honest readiness check on backups, shared access codes, and staging.

<objective>
Check whether FetchBid is ready for real customers, and mark each item done, missing, or needs decision.
</objective>

<checklist>
1. Backups: JSON data files and uploads are backed up on a schedule, and a restore has actually been tested, not just planned.
2. Access codes: shared access codes (including the beta password) are rotated at launch, and old codes stop working.
3. Staging deploys: there is a staging copy on Hostinger where changes are deployed and tested before production.
</checklist>

<process>
1. Inspect the repo and deploy setup. For each item, mark it Done / Missing / Needs decision, with the evidence (file, script, or config) behind the mark.
2. For Missing items, propose the smallest fix and what it would take.
3. For Needs decision items, write the question for me and Mom.
4. Do not change anything yet; report first.
</process>

Do not touch production data or deploy to Hostinger without my approval.
