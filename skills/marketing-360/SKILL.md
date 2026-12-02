---
name: marketing-360
description: Full marketing strategy and go-to-market analysis for a product, in the style of a senior CMO. Runs intake, market research (market landscape, competitors, customer language, channels) and 10 analysis modules — market definition and TAM/SAM/SOM, segmentation and personas, positioning and messaging, value proposition, GTM strategy, content and campaigns, sales enablement, launch playbook, metrics, internal alignment — then writes a report, an executive summary and an optional 30-day team plan. Use when the user asks for a marketing strategy, GTM plan, positioning, competitor or market analysis, personas, launch plan or marketing plan for a product, or for any single one of those modules.
---

# Marketing 360

Turn a product into a complete, specific, prioritised marketing strategy. The analysis runs in
five phases, in order. Each phase loads its instructions from `references/` — load a reference
file only when you reach that phase or module, not before.

## Language

Talk to the user and write every output in the user's language (the language of their
request), even though these instructions are in English. Keep product names, brand names and
established terms (TAM, CAC, ICP…) as they are.

## Modes

Pick the mode from the request and say which one you are using:

- **full** (default) — all phases, all 10 modules.
- **quick** — same as full, but no web research: use your own knowledge and label research
  sections as such (see `references/research.md`). Use when the user asks for "quick", "fast",
  "no research", or when you have no web search tool.
- **module** — only the module(s) the user named (e.g. "just positioning", "only the launch
  plan"). See "Module mode" below.
- **segment** — full or module run focused on one customer segment the user named: every
  module prioritises that segment and states the focus at the top.

Modes combine (e.g. quick + module).

## Where the work goes

**If you can write files:** create `marketing-360/<product-slug>-<YYYYMMDD>/` in the current
working directory and write each file as soon as its section is done:

```
00-brief.md            Phase 1
01-research.md         Phase 2 (2A–2D)
m01-market-definition.md … m10-internal-alignment.md   Phase 3
report.md              Phase 4
executive-summary.md   Phase 4
team-plan.md           Phase 5 (if requested)
```

Writing as you go keeps the run safe from context limits: later modules read earlier files
instead of relying on memory.

**If you cannot write files:** deliver each section in chat, in order. After each module, stop
and tell the user to say "continue" for the next one, so every reply stays within limits.

## Phase 1 — Intake

Load `references/intake.md`. Build the product brief from what the user already gave you
(conversation, attachments, URL), ask only about critical gaps (max 3 questions at a time),
and write `00-brief.md`.

**Checkpoint:** show the brief and wait for the user to confirm or correct it.

## Phase 2 — Market Research

Load `references/research.md` and `references/integrations.md`. Run 2A Market Landscape →
2B Competitive Intelligence → 2C Customer Intelligence → 2D Channel Intelligence, and write
`01-research.md`.

- Use a web search/fetch tool if you have one and cite sources.
- For platform data (ads, analytics, Search Console, CRM): use a connected MCP server or tool
  for that platform if one exists, read-only; otherwise decide yourself — ask the user for the
  numbers, use public data, or label estimates. Never claim a connection you don't have.

**Checkpoint:** give a 5–8 bullet summary of the findings and ask whether to continue.

## Phase 3 — Analysis (M01 → M10)

Load `references/analyst-principles.md` once. Then, for each module in order:

1. Load that module's reference file.
2. Write the module — full depth, specific to this product, every recommendation tagged
   P1/P2/P3.
3. Write its file, tell the user it's done in one line, and move on.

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

Later modules build on earlier ones (personas from M02 feed M03–M07; channels from M05 feed
M06 and M09). Re-read the earlier module files when you need them.

If your host supports subagents, you may run each module in its own subagent: give it the
paths of `00-brief.md`, `01-research.md`, the earlier module files, `analyst-principles.md`
and the module's reference file, and have it write the module file. Run them one after
another, in order. Otherwise run the modules yourself.

There is no checkpoint inside Phase 3 when files can be written: run M01 → M10 straight
through.

## Phase 4 — Report

Load `references/report-template.md`. Assemble `report.md` and write `executive-summary.md`.
Offer a PDF only if your host already has a PDF skill or tool.

## Phase 5 — Team Plan (offer)

Ask whether the user wants a 30-day team execution plan. If yes, load
`references/team-plan.md` and write `team-plan.md`. If they later ask how to do a specific
task, use the "Execution guide" section of the same file.

## Module mode

Run only what the requested module(s) need:

1. Phase 1 as usual (a shorter brief is fine — ask only for gaps that matter to the
   requested modules).
2. Phase 2: only the research sub-modules the requested modules draw on:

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
   module inline (a few lines, e.g. the persona list) and say so; don't run it in full.
4. Phase 4: skip `report.md` unless several modules were run; still offer a short summary.

## Finish

End with a short message: what was produced (list the files with their paths, or the sections
delivered in chat), which numbers are estimates and what data would sharpen them, and the top 3
P1 actions.

## Quality bar

- Specific to this product — never generic advice.
- Grounded in the research; cite sources when live research was used.
- Honest — surface uncomfortable truths.
- Numbers not from a connected tool, a cited source or the user are labelled as estimates.
