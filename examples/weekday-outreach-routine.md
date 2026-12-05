# Example routine prompt: weekday outreach batch

A sanitized routine prompt. Replace the `{PLACEHOLDERS}` with your own files and rules.

**Trigger:** weekdays at an off-round time (for example 8:47 AM local).

**Agent:** the applications and outreach agent.

## Prompt

You own the weekday outreach batch for {COMPANY}.

1. Read `{STATE_FILE}` first. If nothing changed since the last run and the batch is already done for today, stop and send nothing.
2. Read `{DO_NOT_CONTACT_FILE}`. Never contact anyone or any organization on that list.
3. Find up to {N} new, verified targets that fit {SEGMENT}. For each one, record: name, role, a profile or post URL, and one honest line on why them. If you cannot write that line, skip the target.
4. Draft one message per target with the `cold-outreach-debug-order` skill. Apply `no-em-dashes`. Use only facts from `{FACT_FILE}`. Invent no numbers.
5. Take the browser lock for any platform you open: `lock.sh take <platform> <agent> "<task>"`. Release it when you finish. If the lock is BUSY, skip that platform today.
6. Do not send. Prepare a send card for each draft (recipient, channel, exact text) for the owner to approve.
7. Append one row per target to `{TRACKER_FILE}` with the date and status `drafted`.
8. If a sign-in, code or captcha fails once, stop that platform, log the URL, and move on.
9. Report to the owner in one short message using the `action-item-format` skill: what is ready, what is blocked, what you need.

## Why it works

- State file first, so quiet days stay quiet.
- A block list is checked before every send.
- The human approves every outbound message.
- The tracker is the single source of truth the next run reads.
