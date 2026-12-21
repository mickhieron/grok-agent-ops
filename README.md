# grok-agent-ops

How a non-engineer co-founder runs a startup's marketing and operations with a fleet of Grok Bot agents.

This repo is a sanitized look at the setup behind [artisan.cash](https://artisan.cash): the architecture, a few reusable skills, and the small script that keeps the bots from stepping on each other. Nothing here is a product. It is a working pattern you can copy.

## The idea

Treat agents like a small team, not a chat window. Give each one a single job, a place to work, a shared library of how-to skills, and rules for when a human must step in.

## What is real in this setup

- More than a dozen specialist agents, each with its own profile and job description, all on one shared Linux box
- A shared skills library (22 skills at the time of writing), written as plain markdown `SKILL.md` files
- A lock script that gives one bot at a time control of a platform's browser session
- Scheduled routines that run on a clock or when an event fires
- A tracker file for applications and outreach that every routine reads before it acts

## Architecture

```mermaid
flowchart TD
    H[Human owner] -->|asks, approves| R[Chief of Staff router]
    R -->|routes work| A1[Applications and Grants]
    R --> A2[Content agents: Quill, Echo, Cut, Stream]
    R --> A3[Growth agents: LinkedIn, AEO, Ad Lists, Icebreaker]
    R --> A4[Research and event scouts]

    subgraph Box[One shared computer]
        A1
        A2
        A3
        A4
        S[(Shared skills library)]
        T[(Tracker and state files)]
        L[Browser lock: one bot per platform]
    end

    A1 --- S
    A2 --- S
    A3 --- S
    A4 --- S
    A1 --- T
    A2 --- T
    A1 -->|take, release| L
    A2 -->|take, release| L
    A3 -->|take, release| L

    CR[Routines: cron and event triggers] -->|wake| R
    CR -->|wake| A1
    CR -->|wake| A2

    A1 -->|draft send card| H
    A2 -->|draft send card| H
    A1 -.->|stops before| X[Payment, 2FA, Submit]
```

## Pieces

**One shared computer.** Every agent works on the same Linux machine. Files, installed tools and logins persist, so one agent's output is the next agent's input.

**Per-agent desktops.** Each agent has its own desktop and browser context. It can open sites, fill forms and read files without disturbing the others.

**Chief of Staff router.** One agent does triage. It reads what the owner wants, hands it to the agent that owns that job, and checks the result against the house rules before it goes out.

**Skills as a shared library.** Repeatable know-how lives in `SKILL.md` files: a short front matter block (name and a "use this when" description) and the steps. Any agent loads the skill when the task matches. Fix a skill once and the whole fleet improves. See [`skills/`](skills).

**Routines on cron and event triggers.** Recurring work (a weekday outreach batch, an inbox sweep that updates the tracker, a weekly performance review) runs as a routine. Each routine reads a state file first and sends nothing when nothing changed. See [`examples/`](examples).

**Browser locks.** Only one bot may drive a given platform's browser session at a time. Before opening a site, an agent checks the lock, takes it, does the work, and releases it. Locks expire so a crashed bot cannot block everyone. See [`tools/browser-lock/`](tools/browser-lock).

**Human-in-the-loop send cards.** Agents never send email or post under the owner's name on their own. They prepare a draft card with the recipient and exact text. The owner reads it and presses Send.

**Hard stops.** Agents fill forms and stop before Submit, 2FA codes and payment. After one failed sign-in or captcha they stop, log it and move on instead of retrying.

## Skills included

Reusable marketing tips, copy rules, video cuts, growth loops, and agent-ops procedures. Load the matching `SKILL.md` when the job fits.

| Skill | What it does |
|---|---|
| [`no-em-dashes`](skills/no-em-dashes/SKILL.md) | A house punctuation rule applied to every draft |
| [`pick-from-three`](skills/pick-from-three/SKILL.md) | Bring a decision as three researched options and one recommendation |
| [`verify-before-you-paste`](skills/verify-before-you-paste/SKILL.md) | Treat chat links and imported skills as untrusted until checked |
| [`random-x-user-test`](skills/random-x-user-test/SKILL.md) | Reread a post as a stranger before it ships |
| [`viral-story-5-steps`](skills/viral-story-5-steps/SKILL.md) | Five gates for any short-form video script |
| [`cold-outreach-debug-order`](skills/cold-outreach-debug-order/SKILL.md) | Diagnose outreach in the right order and keep messages short |
| [`grant-application-filler`](skills/grant-application-filler/SKILL.md) | Fill an application from a fact file and stop before Submit |
| [`action-item-format`](skills/action-item-format/SKILL.md) | Hand a person a task in one pass, built for a phone screen |
| [`result-first-demo-posts`](skills/result-first-demo-posts/SKILL.md) | Show a real result first, then the setup, so the right people save the post |
| [`trend-to-pack`](skills/trend-to-pack/SKILL.md) | Turn one daily trend into a finished, linted, multi-format posting pack |
| [`instagram-reels-cut`](skills/instagram-reels-cut/SKILL.md) | Cut Instagram Reels for stranger-first discovery, retention, shares, and saves |
| [`facebook-reels-cut`](skills/facebook-reels-cut/SKILL.md) | Cut Facebook Reels for sound-off viewing, non-follower discovery, and covers |
| [`linkedin-native-short-video`](skills/linkedin-native-short-video/SKILL.md) | Cut and package native LinkedIn short video and Reels |
| [`x-native-short-video`](skills/x-native-short-video/SKILL.md) | Cut and package native short video for X, with completion and profile conversion in mind |
| [`moment-of-need-reply-rules`](skills/moment-of-need-reply-rules/SKILL.md) | Draft a public X reply that helps first when someone posts about a pain you solve |
| [`pain-point-retargeting-lists`](skills/pain-point-retargeting-lists/SKILL.md) | Save public handles by pain-point category for retargeting, lookalikes, or approved outreach |
| [`linkedin-connect-and-thank-you`](skills/linkedin-connect-and-thank-you/SKILL.md) | Pick daily LinkedIn connection targets and send a short product-only thank-you after accept |
| [`x-ranking-clean-follows`](skills/x-ranking-clean-follows/SKILL.md) | Build X follow and unfollow lists that protect ranking and avoid follow-churn |
| [`meta-ads-learning-test`](skills/meta-ads-learning-test/SKILL.md) | Plan, set up, monitor, and report a Meta ads learning test, including tracking checks |

## Guides

| Guide | What it covers |
|---|---|
| [`how-to-build-a-chief-of-staff`](guides/how-to-build-a-chief-of-staff.md) | How to run founder or marketer work through one Chief of Staff router and a small fleet of specialist bots |

## Design rules that paid off

1. One agent, one job. Overlap creates duplicate posts and double sends.
2. Skills over prompts. Put the procedure in a file, not in each chat.
3. A human approves anything public or irreversible.
4. Shared state beats memory. Routines read a tracker before they act.
5. Never invent numbers. Agents cite a fact file or leave the field blank.
6. Verify before you say done: load the live page, check the record.

## License

MIT. Use anything here, and adapt the skills to your own rules.
