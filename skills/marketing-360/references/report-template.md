# Phase 4 — Report and Executive Summary

Two deliverables: `report.md` (the full report) and `executive-summary.md` (the short version).

## `report.md` — assembly, not a rewrite

The full report is the work already done, put together in order. Do not rewrite or shorten the
modules.

Order:
1. Title block:
   ```markdown
   # Marketing 360° — <Product Name>
   > Generated: <YYYY-MM-DD> · Mode: <full | quick | module | segment: …>
   > Confidential — internal use only
   ```
2. Table of contents (links to each section below)
3. Board Handshake — contents of `board/handshake.md` (the plan the whole board signed)
4. Product Brief — contents of `00-brief.md`
5. Charter — contents of `02-charter.md`
6. Modules M01 → M10 — contents of `m01-…md` … `m10-…md`, in order, each with its Execution
   Annex and "Added by the Board" section (in `module` mode, only the modules that were run)
7. Appendix: Board Resolutions — contents of `board/resolutions.md`
8. Appendix: Market Research — contents of `01-research.md`
9. Data sources and estimates — which numbers came from connected tools or cited sources, and
   which are estimates (see `integrations.md`)

The full board sessions (`board/g1…g3`) stay as separate files; link to them.

How to assemble:
- **If you can run shell commands:** concatenate the files in that order (e.g. with `cat`),
  inserting the title block, table of contents and appendix headings.
- **If you can write files but not run commands:** write `report.md` as an index — the title
  block, then one line per section linking to its file (`[M03 Positioning & Messaging](m03-positioning-messaging.md)`).
- **If you cannot write files:** skip `report.md`; the sections already delivered in chat are
  the report. Give the executive summary as the final message.

## `executive-summary.md` — a short new synthesis

Role: senior marketing strategist synthesising the full Marketing 360 report into a concise,
actionable summary. Write for a busy founder or CMO. Be specific — include real names, real
numbers, real next steps. No generic advice. Every sentence must earn its place.

Base it on M10's "Executive Summary" section, plus M01, M02, M03, M05, M09 and the market
research. Length: 1–2 pages.

Structure (use exactly these sections):

```markdown
# Marketing 360 Summary — <Product Name>

> Generated: <YYYY-MM-DD>
> Confidential — internal use only

## The Strategy in One Page
What we're doing and why now · who we go after first and why · how we win (3 bets) ·
what success looks like at 6 and 12 months · the biggest risk and how we manage it ·
resources needed. (From M10's Executive Summary, tightened.)

## What the Board Decided
The joint resolution from `board/handshake.md` in 2–3 sentences, then:
- the 3–5 most important changes the board made to the teams' proposals (BC → RES)
- what the board added (legal steps, budget gates, owners, controls)
- open conditions, each with owner and due date
- any recorded dissent

## Top 5 Research Insights
Numbered list. Each insight in 1-2 sentences. Make them non-obvious and specific.

## Recommended Positioning
One paragraph (4-6 sentences). The complete positioning recommendation — category, customer,
differentiator, market frame.

## Top 3 Personas
For each: **Name** — one sentence on who they are, what they want, and why this product wins.

## P1 Channel Recommendations
Bullet list. Only P1 channels. For each: channel name, one sentence on why it's P1 for this
product.

## 30-Day Quick Wins
5 actions to take in the first 30 days. Numbered. Specific — name the deliverable, not the
category.

## Key Metrics From Day 1
Bullet list. The 5-7 metrics to instrument and track starting immediately.
Include the North Star Metric first, labelled [North Star].

---
*Full report: `report.md`.*
```

## PDF

Offer a PDF of `report.md` and/or `executive-summary.md` only if your host already has a way to
make one (a PDF skill or tool). Do not install anything to produce it.
