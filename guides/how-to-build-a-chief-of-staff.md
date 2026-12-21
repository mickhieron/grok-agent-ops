# How to build a Chief of Staff

A practical guide to running a founder or marketer's work through one Chief of Staff router bot and a small fleet of specialist marketing bots. It covers the architecture, the approval gates, how work gets verified, shared skills, routine hygiene, and token budget discipline.

## 1. The idea in one paragraph

Treat agents like a small team, not a chat window. One bot, the Chief of Staff, talks to the owner, triages every request, routes it to the specialist that owns that job, checks the result against house rules, and brings it back for approval. Specialists do the deep work in their lane. Nothing public, outbound, or paid happens without the owner's explicit GO. Shared files, not memory, are the source of truth.

## 2. Architecture

```mermaid
flowchart TD
    O[Owner] -->|requests, GO or NO| C[Chief of Staff router]
    C -->|route| W[Writer and strategy]
    C -->|route| V[Video editor]
    C -->|route| P[Publisher and scheduler]
    C -->|route| G[Growth: outreach, lists, ads reporting]
    C -->|route| R[Research and analytics]
    C -->|escalate| B[Bot and skill builder]
    W --> S[(Shared skills library)]
    V --> S
    P --> S
    G --> S
    R --> S
    C --> S
    W --> L[(Ledgers: posts, links, outreach, decisions)]
    P --> L
    G --> L
    C --> L
    P -->|take, release| K[Browser lock per platform]
    G -->|take, release| K
    C -->|approval bundle| O
    P -->|live URLs, verification| C
```

### Roles

| Role | Job | Does not |
|---|---|---|
| Chief of Staff | Triage, routing, quality check, approvals, alerts, owner-facing summaries | Do every specialist's work itself, or build every new system |
| Writer and strategy | Post copy, captions, content plans | Publish |
| Video editor | Cuts, platform renders, QC sheets | Publish |
| Publisher and scheduler | Schedule and post approved assets, verify live | Change copy after approval |
| Growth | Outreach drafts, audience lists, ad reporting | Send, spend, or change ads without GO |
| Research and analytics | Weekly scorecards, competitive and trend research | Hand ideas to the owner with no path to publication |
| Bot and skill builder | Design new skills, bots, and multi-bot workflows | Run daily operations |

Rules that keep roles clean:
1. One bot, one job. Overlap creates duplicate posts and double sends.
2. Name an owner for every recurring deliverable, and a backup who is alerted if it slips.
3. Keep the Chief of Staff focused on executive operations. Hand system-building to the builder bot.

## 3. Approval gates

Nothing posts, sends, or spends without the owner's explicit GO. Approval from another bot never counts.

### What always needs a GO
- Publishing or scheduling any post on any account.
- Sending any email, DM, comment, or reply under the owner's name.
- Publishing an ad, enabling an ad, or changing a budget or bid.
- Submitting a form or application, paying, or accepting terms.

### The approval bundle
Bring the owner one clean bundle per decision:
1. The finished asset preview (image, contact sheet, or phone-size video preview).
2. Paste-ready copy, one bubble per paste, with no labels inside the bubble.
3. Target accounts, platforms, time slots, and any tracking links.
4. One question with clear choices (for example GO, revise, hold).

For bigger decisions, use the `pick-from-three` pattern: three researched options and one recommendation.

### Paid ads pre-publish checklist
Before any ad setup or change goes live:
1. Screenshot the live Ads Manager settings.
2. Check every setting against the brief: ad set structure, daily budgets, optimization event, and spend-distribution setting.
3. Post a short checklist in chat (ad sets, daily budgets, optimization event, even-spend status) and wait for GO.
4. Create drafts paused. Publish only after GO.
5. About 24 hours after launch, check spend distribution and flag any ad getting under 15 percent of spend.

### Hard stops
- Stop before Submit, payment, and 2FA unless the owner has approved that exact action.
- After one failed sign-in or captcha, stop, log it, and move on. Do not retry in a loop.
- Never invent a number, link, handle, or quote. Cite a source file or leave it blank.

## 4. Single-ledger verification

Shared state beats memory. Keep one ledger per kind of work, and make every bot read it before acting and write to it after.

| Ledger | One row per | Key fields |
|---|---|---|
| Posting ledger | Scheduled or published post | date, platform, account, asset, status, live URL, verified_public |
| Links ledger | Tracking link | code, post, platform, status (pending_approval, posted), live URL |
| Outreach log | Outbound message | date, name, company, channel, status |
| Decisions log | Owner decision | date, decision, scope, superseded_by |
| Used-topics log | Content topic | date, topic, format, source, status |

Verification rules:
- A task is not done when a bot says it is done. It is done when the live page loads as expected.
- Verify posts while logged out, and reload tracking links to confirm they resolve.
- Record the live URL in the ledger. If there is no URL, the status is not "posted".
- Assign real, unused tracking codes. Never send a placeholder link.
- Read the ledger before scheduling so two bots never claim the same slot or code.

## 5. Shared, de-identified skills

Skills are plain markdown files with a short front matter block (name, and a "use this when" description) and the steps.

- Put the procedure in a skill, not in each chat. Fix it once and the whole fleet improves.
- Keep account-specific facts (handles, brand rules, budgets, account IDs) in separate account briefs or campaign history files that skills reference by placeholder.
- Keep skills generic so they can be reused, audited, and published.
- Before sharing any skill outside the team, scrub names, handles, emails, internal paths, bot IDs, and client details, then grep for each term.
- Review imported skills and chat links with `verify-before-you-paste` before installing them.

Starter skills for a marketing fleet:
- Copy and voice: `no-em-dashes`, `random-x-user-test`, `result-first-demo-posts`
- Video: `viral-story-5-steps`, platform cut skills for Instagram, Facebook, LinkedIn, and X
- Planning: `trend-to-pack`, `pick-from-three`
- Growth: `pain-point-retargeting-lists`, `moment-of-need-reply-rules`, `linkedin-connect-and-thank-you`, `x-ranking-clean-follows`
- Paid ads: `meta-ads-learning-test`
- Operations: `action-item-format`, `cold-outreach-debug-order`, `verify-before-you-paste`

## 6. Anti-spam routine hygiene

Routines run on a schedule or an event. Badly designed routines waste tokens, annoy the owner, and can look like spam to platforms.

Routine design rules:
1. **State first.** Every routine reads a state or ledger file first. If nothing changed and the work is already done, it stops and sends nothing.
2. **No unchanged repeats.** Do not send the owner a daily report whose numbers have not changed. Report when something moved, or on a cadence the owner asked for.
3. **Off-round times.** Schedule at odd minutes (for example 8:47) to avoid load spikes.
4. **Quiet when empty.** If there is nothing to approve, nothing to flag, and nothing new, stay silent.
5. **Dedupe.** Check sent logs before any outreach, and never contact someone twice in a cooldown window.
6. **Human pace on platforms.** Keep follows, unfollows, and connection requests at manual volume with spacing. Never automate mass actions.
7. **One message per event.** Specialists report to the Chief of Staff; the Chief of Staff sends the owner one consolidated update.
8. **Retire dead routines.** When a routine's output stops being used, pause it and tell the owner.

## 7. Alerts so nothing silently fails

Missed posts usually fail quietly. Build the alert path on purpose:
- The publisher bot alerts the Chief of Staff whenever expected content is unapproved near its cutoff, or misses a posting slot.
- Daily approval asks are mirrored to the Chief of Staff so they do not get buried in a specialist's chat.
- The Chief of Staff alerts the owner right away, with the item, the slot, and the one action needed.
- After a slot passes, check the ledger and the live account, and report any gap.

## 8. Token budget discipline

- **Route, don't redo.** The Chief of Staff hands work to the specialist that owns it instead of rebuilding it.
- **Read narrow.** Read the one state file or ledger a routine needs, not a folder of old notes.
- **Deliver finished work.** Every content request should end in a finished, approvable asset with a path to publication, not a list of ideas with no next step.
- **Answer from common sense.** Before asking a teammate or the owner a question, check whether it can be answered from existing files or does not need an answer yet.
- **Keep reports short.** Lead with flags, then numbers. Use `action-item-format` for asks.
- **Batch.** Group updates into digests when the owner prefers that, and alert immediately only for real blockers.
- **Reuse skills.** A good skill avoids re-explaining the procedure in every prompt.

## 9. Build order

1. Write the owner's house rules in one file: voice, banned phrases, approval rules, and who posts what.
2. Create the Chief of Staff and give it the rules and the ledgers.
3. Add one specialist at a time, starting with the bottleneck (usually writing or publishing).
4. Add ledgers for posts, links, and outreach before adding routines.
5. Add routines one at a time, each with state-first and quiet-when-empty behavior.
6. Add the alert path from publisher to Chief of Staff to owner.
7. Turn repeated procedures into skills, and de-identify any you plan to share.
8. Review weekly: what shipped, what slipped, which routines are noise, and which skill needs a fix.

## 10. Quick checklist

- [ ] One router bot owns triage and owner communication.
- [ ] Each specialist has one job and a named deliverable.
- [ ] Every public, outbound, or paid action waits for the owner's explicit GO.
- [ ] Ledgers exist, are read before acting, and hold live URLs after.
- [ ] "Done" means verified live, logged out where it matters.
- [ ] Skills are shared, generic, and de-identified.
- [ ] Routines read state first, stay quiet when nothing changed, and never repeat unchanged reports.
- [ ] Missed slots and unapproved content trigger an alert to the owner.
- [ ] Reports lead with flags and stay short.
