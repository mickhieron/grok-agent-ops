---
name: grant-application-filler
description: >-
  use this when filling a grant, accelerator, or program application from a
  company fact file, stopping before Submit
---
# Fill an application from a fact file

Use when applying a company to a grant, accelerator, residency, or similar program.

## Hard rules
- Source every answer from the company fact file. Do not invent metrics. Mark unknown fields UNKNOWN for a human.
- Use the canonical numbers file for traction. Keep revenue, recurring revenue, pipeline and letters of intent clearly labeled and never blended.
- Check the program's rules for anything that conflicts with the company's policy (in-person residency, public announcement, live-revenue requirement) and flag it at the top of the draft.
- The applicant of record is the person named in the fact file. Use another founder only if the form requires it.
- Fill the form in the browser. STOP before Submit, 2FA codes, or payment unless the owner has said to submit.
- If a sign-in, code, or captcha fails once, stop. Log the platform and URL, release the browser lock, and move on.
- Do not post publicly, auto-follow, or email anyone from an application run.
- Follow the house copy rules (no em dashes, brand voice).

## Steps
1. Confirm fit against the fact file and the program's rules.
2. Take the browser lock for the platform. Open the live apply page. Extract every field, limit, and file requirement.
3. Draft answers in `applications/<program-slug>/answer-draft.md` from the fact file. Mark UNKNOWN fields.
4. Flag conflicts at the top of the draft.
5. Fill the form from the draft. Do not submit unless told to.
6. Message the owner: program, deadline, what's filled, what's blocked, and that it is waiting on them.
7. Release the lock and update the tracker (`applications/QUEUE.md`) with status and date.

## Tracker row shape
`program | deadline | status | notes | outcome`

Statuses: draft, filled (waiting on owner), submitted, accepted, declined, skipped. Record the date next to every change, and never reapply to a program the tracker marks declined.
