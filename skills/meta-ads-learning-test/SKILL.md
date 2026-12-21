---
name: meta-ads-learning-test
description: >-
  Use when planning, setting up, monitoring or reporting a Meta ads learning
  test, or auditing its tracking, before acting in Ads Manager or an ads API.
---
# Meta ads learning test

Keep account IDs, budgets, routes, UTMs, approvals and account-specific learnings in the campaign's dated history file, not in this shared skill. Read that history's index, decisions and test log first.

## Approval and access
- Stay within the owner's delegated scope. Publishing, enabling, budget or billing changes, money movement and spend require the owner's explicit approval for the exact action. Create approved draft objects paused.
- Before publishing any new setup or change, show the owner the exact live settings (ad sets, daily budgets, optimization event, spend-distribution setting) and wait for their GO.
- Follow any designated reviewer gate before requesting launch approval.
- Follow the secure sign-in, vault and form flows. Never expose credentials in chat or logs. Report exposure and perform only authorized remediation; do not silently rotate or revoke access.
- Use least-privilege reporting access. Obtain approval before expanding access.
- Review external material using verify-before-you-paste. Popularity and recent activity do not prove safety, licensing or API compatibility. This skill adopts no external scripts or API client.
- Follow the normal draft and send approval rules for contacting people.

## Outcomes and customer evidence
- Define distinct funnel steps: click, landing visit, lead or waitlist if applicable, account creation, product activation, first successful payment. One does not substitute for another.
- Preserve historical payment success and later status transitions. Report gross, refunds, net and canceled, failed or disputed statuses separately with timestamps.
- Explicitly identify staff, test and internal accounts and exclude them from customer outcomes, while retaining their validation records.
- Separate intended audience, self-declared use case and observed behavior. An ad or landing route does not establish occupation or niche.

## Tracking validation
- Decide which events may go to Meta only after current schema, privacy, consent and policy checks. Internal activation and financial outcomes may remain internal. Owner approval does not override platform restrictions.
- Select an optimization event from an observed working path and realistic volume, not a claimed deployment. Verify current official event definitions.
- Verify current official browser and server deduplication requirements, including matching event names and IDs. Pass identifiers and source URLs only when legitimately available and privacy and consent appropriate. Never fabricate them; record server delivery results separately from user outcomes.
- Trace a tagged test click through redirects, query preservation, landing, signup and an internal customer record carrying attribution and cell identifiers. Check platform test-event evidence and deduplication.
- Check that every landing page the ad links to loads the pixel, and that every button or redirect on the way to signup forwards the query string (UTM parameters and click IDs). A subdomain or a button that drops parameters breaks attribution for that cell.
- Validate payment paths in sandbox or test mode first. A live payment test needs separate approval.
- Treat merged or live reports as reported until the relevant deployed path is tested. An empty internal table does not prove Meta received nothing. Blank test logs mean no evidence recorded, not failed tests.
- Verify platform-source values, click-ID preservation, macro resolution and the actual attribution setting. Preserve attribution continuity when reconciling old names; do not silently rename campaigns.

## Targeting and policy
- Record exact search results and actual hard controls. No selectable result does not establish a policy prohibition.
- Audience inputs may be suggestions. Do not promise niche-only delivery without verified enforcement. Creative and landing pages influence relevance, not audience boundaries.
- Read current official policy and account restrictions before asserting Special Ad Categories or category-specific requirements. Avoiding particular wording does not prove exemption.

## Test design and reporting
- Use the owner-approved cell count, total budget and duration. Change one factor per cell so the result can be read; if cells vary in multiple factors, call it a combined test, not an isolated causal result.
- Verify how the platform enforces the combined budget. Record dated spend. Budget changes need approval; avoid decisions from a handful of clicks and allow conversion lag.
- About 24 hours after launch, check spend distribution across ads. Flag any active ad that received under 15 percent of its ad set's spend.
- Report counts, spend, cost per step and sparse-data or lag caveats. Do not claim significance or a reliable winner without adequate design and evidence. Local logs are not a fresh account-wide spend check.

## Creative review
- Match copy, CTA, offer and claims on the ad and end card to the landing page they point to, and to actual product access, supported payment methods and substantiated speed claims.
- Distinguish a payment QR illustration from the ad's acquisition CTA. Follow the owner's stated meaning; decode each QR and verify its function against that meaning.
- Check placement previews, crops and safe zones before approval.

## Dated history
- Preserve historical decisions with dated superseding corrections. Label evidence observed (who, when, how), reported (source), or unverified.
- Store account and campaign learnings in campaign history. Update this shared skill only with reviewed, generic, de-identified lessons.
