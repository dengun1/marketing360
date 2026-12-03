---
name: marketing-360
description: Full marketing strategy and go-to-market analysis for a product, run like a company board. Expert-led teams write intake, market research (market landscape, competitors, customer language, channels) and 10 modules (market definition and TAM/SAM/SOM, segmentation and personas, positioning and messaging, value proposition, GTM strategy, content and campaigns, sales enablement, launch playbook, metrics, internal alignment). A board of C-level officers (CEO, CFO, General Counsel and others) challenges each stage, adds the controls it needs and signs off. The output is a report, an executive summary, the board's resolutions and handshake, and an audience pack: a 30-day team plan, an investor memo and a board pack. Pricing, roadmap, brand, website and business plan decisions belong to the strategy-council skill. Use when the user asks for a marketing strategy, GTM plan, positioning, competitor or market analysis, personas, launch plan or marketing plan for a product, or for any single one of those modules.
---

# Marketing 360

Turn a product into a complete, specific, prioritised marketing strategy that a whole company
can stand behind. Expert teams write the work. A board of C-level officers challenges it
stage by stage, adds what is missing (legal checks, budget gates, owners) and signs it off.
At the end, the officers shake hands on one plan that serves one common goal.

Load each reference file only when you reach the phase or module that needs it.

## Scope: what this skill does and does not decide

This skill owns **marketing**: research, market definition, personas, positioning and
messaging, the value story, the GTM plan, content and campaigns, sales enablement, launch,
metrics and internal alignment.

It does **not** decide pricing and packaging, the product roadmap, the brand platform and
identity, the website's structure and copy, or the business plan. Those are company-level
decisions owned by the `strategy-council` skill. When the user asks for any of them, tell
them, and suggest running the strategy council (first, if it hasn't been run).

**If a strategy council run exists for this product** (`strategy-council/<product>-*/` with
`02-canon.md` and `board/handshake.md`), its signed decisions are fixed inputs:
- Phase 1: start from its `00-brief.md`. Ask only about marketing gaps.
- Phase 2: reuse its `01-research.md`. Build the charter from its canon: copy the goal,
  ICPs, positioning, prices, beachhead, channels, budget and funnel targets verbatim, and tag
  them `[council]`.
- M01–M05 **adopt and translate**: they do not re-decide what the council signed. Each one
  opens with "Adopted from the council: …", then adds only the marketing depth the council
  didn't write (for example persona cards, the message house, channel-level plans). If the
  team finds evidence that a council decision is wrong, it raises it at the gate as a
  `council-change` challenge. The board records it as a request to reopen the council. It
  does not change the decision here.
- Board gates G1 and G2 review the translation and its execution, not the strategy itself.

## Language

Talk to the user and write every output in the user's language (the language of their
request), even though these instructions are in English. Keep product names, brand names and
established terms (TAM, CAC, ICP…) as they are.

## Modes

Pick the mode from the request and say which one you are using:

- **full** (default): all phases, all 10 modules, all board gates.
- **quick**: the same as full, but with no web research. Use your own knowledge and label the
  research sections as such (see `references/research.md`). Use it when the user asks for
  quick, fast or no research, or when you have no web search tool.
- **module**: only the module(s) the user named. See "Module mode" below.
- **segment**: a full or module run focused on one customer segment the user named. Every
  module prioritises that segment and states the focus at the top.

Modes combine (for example, quick + module).

## Where the work goes

**If you can write files:** create `marketing-360/<product-slug>-<YYYYMMDD>/` in the current
working directory and write each file as soon as its section is done:

```
00-brief.md            Phase 1
01-research.md         Phase 2 (2A–2D)
02-charter.md          Phase 2 (common goal, guardrails, shared values)
m01-market-definition.md … m10-internal-alignment.md   Phase 3
board/                 g1-foundation.md, g2-strategy.md, g3-execution.md,
                       handshake.md, resolutions.md
report.md              Phase 4
executive-summary.md   Phase 4
pack/                  Phase 5: team-plan.md, investor-memo.md, board-pack.md
```

Writing as you go keeps the run safe from context limits. Later modules and board sessions
read the earlier files instead of relying on memory.

**If you cannot write files:** deliver each section in chat, in order. After each module and
each board session, stop and tell the user to say "continue", so every reply stays within
limits.

## Teams

| Work | Sponsor | Lead Expert | Execution Manager | Gate |
|---|---|---|---|---|
| 2A–2D Research | CMO | Head of Market & Competitive Intelligence | Research Operations Lead | G1 |
| M01 Market Definition | CEO | Chief Strategy Officer | Head of Strategy & Planning | G1 |
| M02 Segmentation & Personas | CMO | Head of Customer Insight | Research Operations Lead | G1 |
| M03 Positioning & Messaging | CMO | Head of Product Marketing | PMM Manager | G2 |
| M04 Value Proposition | CPO | Head of Product Marketing + Value Engineering Lead | Pricing & Packaging Manager | G2 |
| M05 GTM Strategy | CRO | Head of Growth | Revenue Operations Lead | G2 |
| M06 Content & Campaigns | CMO | Head of Content & Brand | Demand Generation Manager | G3 |
| M07 Sales Enablement | CRO | Head of Sales Enablement | Sales Operations Manager | G3 |
| M08 Launch Playbook | COO | Head of Launch & Programs | Program Manager | G3 |
| M09 Metrics & Measurement | CFO | Head of Marketing Analytics | Marketing Operations Manager | G3 |
| M10 Internal Alignment | CEO | Chief of Staff | Internal Communications Lead | G4 |

The board and every officer's lens are defined in `references/board.md`.

## Phase 1: Intake

Load `references/intake.md`. Build the product brief from what the user already gave you
(conversation, attachments, URL). Then ask everything that is still missing in one message:
at most 10 questions, each one answerable in a single sentence. Write `00-brief.md`.

**Checkpoint:** show the brief and wait for the user to confirm or correct it.

## Phase 2: Research and Charter

Load `references/research.md` and `references/integrations.md`. Run 2A Market Landscape →
2B Competitive Intelligence → 2C Customer Intelligence → 2D Channel Intelligence, and write
`01-research.md`.

- Use a web search or fetch tool if you have one, and cite sources.
- For platform data (ads, analytics, Search Console, CRM), use a connected MCP server or tool
  for that platform if one exists, read-only. Otherwise decide for yourself: ask the user for
  the numbers, use public data, or label estimates. Never claim a connection you don't have.

Then load `references/charter.md` and write `02-charter.md`.

**Checkpoint:** give a 5–8 bullet summary of the findings and the charter's goal, and ask
whether to continue.

## Phase 3: Modules and Board Gates

Load `references/analyst-principles.md` and `references/board.md` once. Then work through
the gates in order. Inside each gate:

1. For each module in the gate: load its reference file, write the module as its Lead Expert
   (full depth, specific to this product, every recommendation tagged P1/P2/P3), have the
   Execution Manager append the Execution Annex, and write the file.
2. Hold the board session for the gate, as `board.md` describes: presentation, challenges
   from every officer's lens, responses, additions written into the modules, the vote and the
   resolutions. Write `board/<gate>.md`, append to `board/resolutions.md`, and update the
   charter with every value the board changed.
3. Tell the user in one line what the gate resolved, then move on.

| Gate | Session file | Reviews |
|---|---|---|
| G1 Foundation | `board/g1-foundation.md` | research, M01, M02 |
| G2 Strategy | `board/g2-strategy.md` | M03, M04, M05 |
| G3 Execution | `board/g3-execution.md` | M06, M07, M08, M09 |
| G4 Handshake | `board/handshake.md` | M10, then the whole plan |

| # | Module | Reference |
|---|---|---|
| M01 | Market Definition | `references/m01-market-definition.md` |
| M02 | Customer Segmentation & Personas | `references/m02-segmentation-personas.md` |
| M03 | Positioning & Messaging | `references/m03-positioning-messaging.md` |
| M04 | Value Proposition Deep Dive | `references/m04-value-proposition.md` |
| M05 | Go-to-Market Strategy | `references/m05-gtm-strategy.md` |
| M06 | Content & Campaign Strategy | `references/m06-content-campaign-strategy.md` |
| M07 | Sales Enablement | `references/m07-sales-enablement.md` |
| M08 | Launch Playbook | `references/m08-launch-playbook.md` |
| M09 | Metrics & Measurement | `references/m09-metrics-measurement.md` |
| M10 | Internal Alignment Guide | `references/m10-internal-alignment.md` |

Later modules build on earlier ones and on the resolutions of earlier gates. Personas from M02
feed M03–M07, and channels from M05 feed M06 and M09. Re-read the earlier module files and
`board/resolutions.md` when you need them.

**G4 Handshake:** write M10, then hold the final session on the whole plan. Check that every
module serves the charter's goal, that the modules agree with each other and with the
charter, and that every condition from G1–G3 has an owner. Then write `board/handshake.md`
with the joint resolution, the sign-off matrix, each officer's commitments, open conditions,
standing risks and the review cadence.

If your host supports subagents, you may write each module in its own subagent. Give it the
paths of `00-brief.md`, `01-research.md`, `02-charter.md`, the earlier module files,
`board/resolutions.md`, `analyst-principles.md`, `board.md` and the module's reference file,
and have it write the module file with its Execution Annex. Run the modules one after another,
in order. Hold the board sessions yourself, because they need every module of the gate at
once. You can, though, run each officer's review as its own subagent (see `board.md`).

When files can be written, there is no user checkpoint inside Phase 3: run straight through.

## Phase 4: Report

Load `references/report-template.md`. Assemble `report.md` and write `executive-summary.md`.
Offer a PDF only if your host already has a PDF skill or tool.

## Phase 5: Audience Pack

Load `references/audience-pack.md` and write the three packs from the handshake, the
Execution Annexes and the charter:
- `pack/team-plan.md`: the 30-day plan for the team
- `pack/investor-memo.md`: the memo for investors, covering the market, GTM, traction and
  marketing efficiency. If a council run exists, use its unit economics and funding ask;
  otherwise mark those sections "not covered: run the strategy council".
- `pack/board-pack.md`: for board meetings

If the user asked for only some of these, write only those. If they later ask how to do one
task, use the execution guide in the same file.

## Module mode

Run only what the requested modules need:

1. Phase 1 as usual. A shorter brief is fine: ask only about gaps that matter to the
   requested modules.
2. Phase 2: only the research sub-modules the requested modules draw on, plus a short charter:

   | Module | Research | Earlier modules it relies on |
   |---|---|---|
   | M01 | 2A, 2B | — |
   | M02 | 2A, 2C | — |
   | M03 | 2B, 2C | M02 |
   | M04 | 2B, 2C | M02 |
   | M05 | 2A, 2D | M02 |
   | M06 | 2C, 2D | M02, M03 |
   | M07 | 2B, 2C | M02, M03 |
   | M08 | 2D | M03 |
   | M09 | 2D | M05 |
   | M10 | 2A–2D | all |

3. If a requested module relies on one that wasn't run, write a short version of the earlier
   module inline (a few lines, such as the persona list) and say so. Don't run it in full.
4. Board: hold one session on the requested modules, using only the officers whose lens the
   modules touch (always including CFO and General Counsel), then a short handshake.
5. Phase 4: skip `report.md` unless several modules were run. Still offer a short summary.

## Finish

End with a short message covering:
- what was produced: the files with their paths, or the sections delivered in chat
- the board's joint resolution in one line
- the open conditions
- which numbers are estimates, and what data would sharpen them
- the top 3 P1 actions

If no strategy council run exists for this product, offer it as the follow-up for pricing,
roadmap, brand, website and the business plan.

## Quality bar

- Specific to this product. Never generic advice.
- Grounded in the research. Cite sources when live research was used.
- Honest: surface uncomfortable truths.
- Numbers that don't come from a connected tool, a cited source or the user are labelled as
  estimates.
- Real board work: every officer applies their lens. Every blocking challenge is resolved or
  ruled on, and every accepted addition appears in its module with an owner and a date.
