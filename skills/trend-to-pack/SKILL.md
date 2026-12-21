---
name: trend-to-pack
description: >-
  Use this when turning a fresh daily trend into a finished multi-format posting
  pack (static, carousel, meme, text, or on-demand video) for a founder's
  personal pages or a company brand, with compliant copy, lint, and a one-tap
  approval bundle.
---
# Trend to Pack

Turn one fresh daily trend into a finished, linted, multi-format posting pack ready for the owner's one-tap GO, without relying on daily video supply.

## 1. Account routing (decide before writing)
- **Default:** the owner's chosen default lane, usually the founder's personal accounts (X, Instagram with Facebook share, and LinkedIn). Personal posts carry the owner's personal voice and **no company links, company branding, or company CTA** unless the owner says otherwise.
- **Exception:** the company brand accounts, **only when a trend is directly relevant to what the company does**. Only brand-routed packs carry brand design, value props, a signup CTA, and tracking links.
- Keep account-specific handles, brand rules and banned phrases in a separate account brief the skill reads. Do not hard-code them here.

## 2. Lean trend intake and format pick
1. Read one used-topics log (for example `used-topics.tsv`) to avoid repeating recent topics. Keep it to a single file; do not re-read old daily notes.
2. Scan fresh daily trends that overlap with the audience you want to attract. Pick **1 winning trend** (never write 3 dead-end briefs).
3. Decide routing per Section 1. If routed to the brand, map the trend to one of the brand's core value props.
4. Pick the format from a weekly rotation that puts non-video formats first, so the content supply never runs dry:
   - **Monday / Thursday:** static graphic (square for X, plus a 1080x1350 4:5 resize for Instagram, Facebook and LinkedIn).
   - **Tuesday:** carousel (5 to 7 slides, 1080x1350 4:5 for Instagram, Facebook and LinkedIn, plus the lead slide for X).
   - **Wednesday:** meme (unbranded static, or a short 6 s 9:16 plus 1:1 motion loop).
   - **Friday:** raw text post or quote post on X plus a clean 4:5 typographic card for Instagram, Facebook and LinkedIn, **or** an on-demand video reel briefed to the video editor agent when the trend genuinely fits video.
   - **Saturday / Sunday:** light non-video formats (static, meme, or raw text or quote post) so weekends stay covered without video.
5. Prepend the chosen winner to the used-topics log (`date\ttopic_slug\tformat\tsource_url\tstatus`).

## 3. Build finished assets
- Save every asset and caption file in one dated pack folder, for example `packs/<YYYY-MM-DD>-<slug>/`. Never stop at a text brief.
- Feed statics and carousel slides for Instagram, Facebook and LinkedIn must be 1080x1350 (4:5). Never ship 9:16 to feed slots.
- If the day picks video, write a short brief to the video editor agent; it renders the platform cuts with a closing card and a QC contact sheet.

## 4. Compliant copy and tracking links
- **Always:** attraction, not promotion. Zero em dashes and zero en dashes standing in for them (`no-em-dashes`). Zero hashtags unless the owner wants them. Pass `random-x-user-test`.
- **Personal pages:** authentic personal voice, no brand mentions, links or CTA unless the owner asks.
- **Brand accounts:** follow the account brief's brand name, CTA wording and banned-claim list.
  - Give every brand post its own unique tracking link, one per platform, claimed from a single links ledger with status `pending_approval`. Quote any CSV field that contains commas.
  - Never use placeholder links, a bare homepage, or a link reserved for paid ads.
  - Link placement: X in the first reply; Instagram, TikTok and LinkedIn in the first comment; Facebook as the last line of the caption; YouTube in the description. A quote post is one post, so its link goes in the same post.

## 5. Lint gate
- Run a copy lint on all generated copy before sending the preview (dash check, hashtag check, placeholder-link check, banned phrases). Fix any failure before proceeding.

## 6. One-tap approval bundle
Nothing publishes without the owner's explicit GO. Deliver one clean bundle labeled clearly with the lane (**Personal** or **Brand**):
1. Finished visual preview(s): static, carousel contact sheet, meme, or video QC frame.
2. **X paste-ready copy:** for a no-link post, one clean paste bubble with no labels. For a post with a tracking link, two clean separate paste bubbles (Bubble 1: post text; Bubble 2: first reply with the assigned link, no labels).
3. **Other platforms summary:** target accounts and platforms, captions, and any assigned links with their placement.

## 7. Publish and verify (after explicit GO only)
- Record the GO in a `go.txt` file for the pack.
- If the owner posts on a platform herself or himself, deliver paste-ready copy and stop there.
- For platforms an agent publishes: take the platform's browser lock, publish, release the lock, verify public visibility while logged out, update claimed link rows to `posted` with live URLs, and log the post to the single posting ledger.
- Report the live URLs back to the owner.
