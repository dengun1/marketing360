# Audience Pack (`pack/`)

The same decisions, packaged for the three audiences the user meets: the team that executes,
investors, and the board. Write the pack last, from the signed handshake and the files it
references. Every number is copied from the canon or charter with its source tag. Nothing new
is decided here. If writing a pack exposes a gap, record it under "Open questions"; do not fill
it in silently.

> This file is shared by the `marketing-360` and `strategy-council` skills. Keep both copies
> identical. Each skill fills the pack from its own outputs.

## `pack/team-plan.md` — for the team

The 30-day execution plan.
- Teams: inferred from the brief. Drop the teams the company doesn't have, and merge teams for
  a small company. Say which teams you used.
- 3–5 strategic pillars, each with a title (max 7 words), a 2-sentence rationale and a priority.
- 4–8 tasks per team. Each task is a verb plus an object and can be acted on directly. Each has:
  priority (P1/P2/P3, 5–7 P1 tasks across the plan), week (1–4), effort, pillar, source (the
  module or vertical, or the board addition it comes from), owner role and done-when.
- Every board addition and open condition appears as a task.
- A week-by-week view.

Format:

```markdown
# 30-Day Team Plan — <Product Name>
## Strategic Pillars
| # | Pillar | Rationale | Priority |
## <Team>
| Task | Why | Priority | Week | Effort | Owner | Pillar | Source | Done when |
## Week-by-Week
### Week 1
- [P1] <Team> — <Task>
```

If the user later asks how to do one task, write a guide for that task only: why it matters
(2–3 sentences, this product), 5 concrete steps, 3 best practices, 2 mistakes to avoid,
named tools, 3 done-when criteria, and a time estimate.

## `pack/investor-memo.md` — for investors

A 3–4 page narrative memo, not a deck. It is honest: risks and estimates are stated plainly.

```markdown
# <Product Name> — Investor Memo
> <date> · Confidential · Figures marked (estimate) are not yet validated

## The Opportunity in One Paragraph
## Problem and Why Now
## Solution and Why We Win (positioning, proof, defensibility)
## Market (bottom-up TAM/SAM/SOM with method)
## Traction (only facts from the brief or connected data)
## Business Model and Unit Economics (ARPA, gross margin, CAC, payback, LTV:CAC, churn)
## Go-to-Market (beachhead, motion, P1 channels, expansion sequence)
## Plan and Milestones (12 / 24 / 36 months)
## The Ask and Use of Funds (only if the plan has a funding need; otherwise "No raise planned")
## Key Risks and How We Manage Them
## Appendix: Assumptions and Sources
```

## `pack/board-pack.md` — for board meetings

What a board member needs before the meeting: decisions, numbers, risks and what is asked of
them.

```markdown
# Board Pack — <Product Name> — <date>

## 1. Decisions Requested from the Board
| # | Decision | Recommendation | Options | Deadline |
## 2. Resolutions Passed (from the handshake and RES-…)
## 3. KPI Dashboard
| KPI | Target | Current (or baseline) | Source | Owner | Review cadence |
## 4. Risk Register
| Risk | Likelihood | Impact | Early-warning metric | Owner | Mitigation |
## 5. Officer Commitments
| Officer | Commitment | KPI | Due |
## 6. Open Conditions and Legal Checks
(General Counsel items: "confirm with qualified counsel in <jurisdiction>")
## 7. Recorded Dissent
## 8. Next Review and What Triggers an Early One
```
