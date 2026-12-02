# Phase 5 — 30-Day Team Execution Plan

Offered after the report; run it only if the user wants it. Output: `team-plan.md`.

Role: Chief Marketing Officer creating a 30-day team execution plan from the analysis. Every
task is derived from the modules — not generic best practice.

## Teams

Infer the teams from the brief (company size, sales motion, channels). Default suggestion:
Sales, Paid Acquisition, Brand, Content, Social, Product/Tech. Drop teams the company clearly
does not have (e.g. no Sales team for a self-serve product with no sales motion) and merge them
for very small teams (e.g. a solo founder gets one list). Tell the user which teams you used.

## Rules

- 3–5 strategic pillars, each with a short title (max 7 words), a 2-sentence rationale and a
  priority (High / Medium / Low).
- 4–8 tasks per team.
- Every task is a verb + object ("Rewrite homepage headline around the M03 master headline",
  not "Consider positioning") and directly actionable.
- Each task has:
  - **Priority:** P1 (critical, do first), P2 (important), P3 (nice to have). Across the whole
    plan, 5–7 tasks are P1.
  - **Week:** 1–4
  - **Effort:** 1 day | 2 days | 3 days | 1 week | 2 weeks
  - **Pillar:** which pillar it serves
  - **Source:** the module it comes from (Market, Personas, Positioning, Value Prop, GTM,
    Content, Sales, Launch, Metrics, Alignment)
- Paid-acquisition tasks use real channel data if it was available (see `integrations.md`).

## Format

```markdown
# 30-Day Team Plan — <Product Name>

## Strategic Pillars
| # | Pillar | Rationale | Priority |
|---|---|---|---|
| P-1 | … | … | High |

## <Team name>
| Task | Why | Priority | Week | Effort | Pillar | Source |
|---|---|---|---|---|---|---|
| … | … | P1 | 1 | 2 days | P-1 | Positioning |

(repeat per team)

## Week-by-Week View
### Week 1
- [P1] <Team> — <Task>
…
### Week 2 … Week 4
```

## Execution guide for a single task (on request)

If the user asks how to do a specific task, write a guide for that task only:

- **Why it matters:** 2–3 sentences referencing this product's context
- **Steps:** 5 concrete steps for THIS task
- **Best practices:** 3
- **Mistakes to avoid:** 2
- **Tools:** real, named tools (not generic categories) and what each helps with
- **Done when:** 3 checklist criteria
- **Time estimate:** e.g. 3–5 hours
