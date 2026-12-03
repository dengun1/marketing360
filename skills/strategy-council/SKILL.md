---
name: strategy-council
description: Use when the user wants a complete product or company strategy decided across several areas at once, such as value proposition and positioning by ICP, packaging and pricing, product requirements and roadmap, branding, GTM and sales, website messaging and copy, or a business plan with financials. Also use when they ask for experts, C-levels or a board (including legal and finance) to debate, challenge and sign off a strategy, or for an overall summary, per-area breakdowns and how the areas connect.
---

# Strategy Council

A council of expert roles sits as a company board and decides a product's strategy across
seven verticals. The roles challenge each other in written rounds until a final ruling is
reached, the board adds whatever the plan is missing, and every officer signs off. The result
is one consistent strategy, not seven separate essays:

| # | Vertical | Lead |
|---|---|---|
| V1 | Value proposition & positioning (by ICP) | Positioning Lead |
| V2 | Packaging & pricing | Pricing & Packaging Lead |
| V3 | Product requirements & roadmap | Product Lead (CPO) |
| V4 | Branding | Brand Lead |
| V5 | GTM & sales | GTM & Sales Lead (CRO) |
| V6 | Website: messaging, structure, copy | Website & Conversion Lead |
| V7 | Business plan | Business Plan Lead (CFO) |

The challengers are the **Chair (CEO)**, the **Skeptical Customer** and the **Red Team**. The
board officers **General Counsel**, **COO**, **CTO/CISO** and **CHRO** challenge too. Every role
is defined in `references/council.md`, and the board's lenses and handshake are defined in
`references/board.md`.

Load each reference file only when you reach the step that needs it.

## Scope: what this skill does and does not do

This skill makes the **company-level decisions** and gets the board to sign them: who we
serve, how we position, what we charge, what we build, who we are as a brand, how we go to
market, what the website says, and whether the business adds up.

It does **not** write marketing execution: content calendars, campaigns, email sequences,
sales battlecards and scripts, launch-day playbooks, or marketing dashboards. Those belong to
the `marketing-360` skill, which reads this council's canon and handshake as fixed inputs.
When the user wants them, finish the council first, then suggest running `marketing-360` on
the same product.

## Language

Talk to the user and write every file in the user's language, even though these instructions
are in English. Keep product names and established terms (ICP, ARPA, CAC, RICE…) as they are.

## Modes

Pick a mode from the request and say which one you are using.

- **full** (the default): live research, all seven verticals, the full debate.
- **quick**: no web research; research from model knowledge, labelled as such. Use it when the
  user asks for quick or no research, or when you have no web search tool.
- **focus**: the user names some verticals. Run all seven Round 1 papers in short form,
  because the others constrain them, but run the challenges, rulings and final files only
  for the named verticals and the links between them.

## The run

When you can write files, create `strategy-council/<product-slug>-<YYYYMMDD>/` in the working
directory. Write every step to its file before starting the next one.

```
00-brief.md            1 Intake
01-research.md         2 Research
02-canon.md            3 Canon (kept up to date until the end)
rounds/                4 Debate: r1-v1…r1-v7, r2-challenges, r3-responses, (r4…), audit
decision-log.md        5 Chair's rulings
board/handshake.md     5 Board sign-off
verticals/v1…v7-*.md   6 Final vertical breakdowns
20-correlation-map.md  7 Correlations
10-executive-summary.md 8 Summary
pack/                  9 Audience pack: team-plan, investor-memo, board-pack
```

**1. Intake.** Load `references/intake.md` and write `00-brief.md`. **Checkpoint:** show the
brief and wait for confirmation.

**2. Research.** Load `references/research-market.md` (2A–2D), `references/research-strategy.md`
(2E–2H) and `references/integrations.md`. If a Marketing 360 run for this product exists
(`marketing-360/<product>-*/01-research.md`), reuse its 2A–2D and only add 2E–2H. Write
`01-research.md`. **Checkpoint:** give 5–8 bullets of findings and ask whether to continue.

**3. Canon.** Load `references/canon.md` and write the first `02-canon.md`.

**4. Debate.** Load `references/debate-protocol.md` and `references/council.md`. Run Round 1:
one position paper per vertical, using that vertical's reference file
(`references/v1-positioning.md` … `references/v7-business-plan.md`). Then run Round 2
(challenges), Round 3 (responses) and any extra rounds, exactly as the protocol says. There
is no checkpoint inside the debate.

**5. Ruling and handshake.** As Chair, write `decision-log.md` and update the canon. Run the
consistency audit (`rounds/audit.md`) until every box is ticked. Then load
`references/board.md` and hold the board handshake as `debate-protocol.md` describes, writing
`board/handshake.md`.

**6. Verticals.** Load `references/vertical-frame.md`. For each vertical, write
`verticals/v<#>-<name>.md` in full depth: the shared frame plus the breakdown from that
vertical's reference file.

**7. Correlations.** Load `references/correlation-map.md` and write `20-correlation-map.md`.

**8. Summary.** Load `references/executive-summary.md` and write `10-executive-summary.md`.

**9. Audience pack.** Load `references/audience-pack.md` and write `pack/team-plan.md`,
`pack/investor-memo.md` and `pack/board-pack.md` from the handshake, the vertical files and
the canon. Write only the packs the user asked for, if they named some.

**Subagents:** if your host has a subagent tool, use it. Run the seven Round 1 papers and the
seven final vertical files as parallel subagents, so that each lead forms its position
without seeing the others. Give each one its role block from `council.md`, its vertical
reference, the frame where relevant, and the file paths it must read (brief, research, canon,
decision log). Run the challenges, responses, rulings and audit yourself, because they need
every paper at once.

**No file writing:** deliver step by step in chat. Give the brief, then the research, then the
canon and the debate summary, then one vertical per reply, then the correlation map and the
summary. After each reply, ask the user to say "continue".

## What makes it bulletproof

| Failure | What prevents it |
|---|---|
| Verticals contradict each other (prices, ICPs, numbers) | The canon is the single source of truth, and the audit must pass before any final file is written |
| A polite debate where nothing changes | Every vertical gets at least two critical or major challenges, and every ACCEPT has to show the changed decision text |
| A debate that never ends | Up to two extra rounds, then the Chair rules and records any dissent |
| Generic advice | Each role's "never lets pass" list, plus the rule that a sentence that fits any product gets cut |
| Invented numbers | Every number has a source tag or is marked as an estimate, and V7 shows its arithmetic |
| A plan that is legally risky or that no one can deliver | General Counsel, the COO, the CTO and the CHRO challenge every vertical; accepted additions become owned actions; the plan is finished only when the whole board has signed off |
| A goal the plan cannot reach | V7 gives a plain verdict on whether the brief's goal is reachable, and the summary repeats it |

## Finish

End with a short message that covers:
- the files written, with their paths
- the seven decisions in one line each
- whether the goal is reachable
- the three P1 actions to take first
- which numbers are estimates, and what data would sharpen them

Then offer the follow-ups: run `marketing-360` on the same product to turn the signed strategy
into marketing execution, take a deeper dive on any one vertical, or re-run the council when a
canon value changes.
