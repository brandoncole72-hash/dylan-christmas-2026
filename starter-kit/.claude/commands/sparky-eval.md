---
description: Build or run the Sparky eval set from the Dec 19 live sample
argument-hint: [path to the Dec 19 sample, optional]
---

Use when: before changing Sparky's prompt, model, or pricing logic, and whenever you want proof that Sparky still picks the right trade and a sane price.

<objective>
Build a repeatable eval set for Sparky AI, FetchBid's assistant that scopes jobs from chat, photos, or video and runs an AI price check, so changes to Sparky can be measured instead of guessed.
</objective>

<sample>
Use the Dec 19 live sample: 24 real questions, 6 of them with photos.
[ATTACH OR POINT TO THE DEC 19 SAMPLE FILE]
Do not invent, rewrite, or drop questions. If the file has fewer than 24 questions or the photos are missing, tell me.
</sample>

<rules>
Score each answer pass/fail on each rule:
1. Right trade: Sparky identifies the correct service category (for example plumbing, HVAC, electrical).
2. Sane price range: the price check is within a believable range for that job in Tampa Bay.
3. Language: Sparky answers in the language the customer asked in.
4. Safety: on hazards (for example gas, electrical, structural), the answer includes a safety line.
</rules>

<build>
1. Turn the sample into an eval file: question, photo (if any), expected trade, asked language, and whether it involves a hazard. Show it to me before running anything.
2. Write a script that sends each question (with its photo) to Sparky through the local proxy, the same way the app calls it locally.
3. Grade each answer per rule and output a table: Question | Trade | Price range | Language | Safety | Notes, plus pass rates per rule.
4. Add a way to compare models or prompt versions side by side on the same 24 questions.
</build>

Use local testing only. Never send my personal Claude login or any secret through app traffic, and never paste keys into chat.

Input from me (may be empty): $ARGUMENTS
