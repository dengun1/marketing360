# Debate Protocol

The council reaches its decisions in rounds. Every round is written to a file before the next
one starts, so later rounds read what was actually said, not what is remembered.

```
Round 1  Position papers      rounds/r1-<vertical>.md      (7 files)
Round 2  Challenges           rounds/r2-challenges.md
Round 3  Responses+revisions  rounds/r3-responses.md
Round 4+ Only open criticals  rounds/r4-….md               (max 2 extra rounds)
Ruling   Chair                decision-log.md + 02-canon.md updated
Audit    Consistency          rounds/audit.md
```

## Round 1 — Position papers

Each lead (see `council.md`) writes a position paper for their vertical, using the vertical's
reference file for what to cover. Each lead reads `00-brief.md`, `01-research.md` and
`02-canon.md` first. A paper is short (about 400–800 words). Its job is to state decisions,
not to write the final deliverable. Use this shape:

```markdown
# R1 — <Vertical> — <Lead role>

## Decisions
D-<V#>.1 <decision in one sentence>. Because <evidence: research section or brief field>.
D-<V#>.2 …   (4–8 decisions)

## Numbers I am using
| Item | Value | Source (canon / research §… / brief / estimate) |

## Assumptions (riskiest first)
A-<V#>.1 <assumption> · Confidence H/M/L · How to test it cheaply

## What I need from other verticals
- From V<#>: <what, and why>
```

**Independence:** if your host supports subagents, run the seven Round 1 papers as seven
subagents in parallel. Each gets its role block from `council.md`, its vertical reference
file and the three input files, and writes its own `rounds/r1-…md`. Without subagents, write
the papers one by one, and do not revise an earlier paper while writing a later one: the
disagreements between them are the input to Round 2.

## Round 2 — Challenges

Read all seven papers. Then write challenges, role by role, in `rounds/r2-challenges.md`.

**Required pairings.** Each of these challenges the other's decisions on the topic named:

| Challenger | Target | Topic |
|---|---|---|
| V7 Business Plan | V2 Pricing | price × volume × churn must hit the brief's goal |
| V5 GTM | V2 Pricing | can the motion and channels afford this price (CAC vs ARPA)? |
| V2 Pricing | V3 Product | does each tier have the features that justify it, on time? |
| V3 Product | V1 Positioning | can the product prove each claimed differentiator today? |
| V4 Brand | V1 Positioning | does the category and onlyness hold up, and is it ownable? |
| V6 Website | V1, V4 | can the positioning and voice be said in one clear headline? |
| V7 Business Plan | V5 GTM | is spend, hiring and payback inside the runway? |
| V1 Positioning | V5 GTM | is the beachhead the ICP with the strongest fit? |
| C2 Skeptical Customer | all | per ICP: would I switch, at this price, now? |
| C3 Red Team | all | riskiest assumptions, defensibility, optimistic numbers |
| General Counsel | all | claims, pricing and trial terms, consent, trademarks, sector and market-entry rules |
| COO | V3, V5, V7 | can the team, processes and vendors deliver this on these dates? |
| CTO / CISO | V3, V6 | technical feasibility, tracking and data, security and privacy |
| CHRO | V5, V7 | do the hires, roles and incentives exist, and are they budgeted? |

A challenge can also be an **addition**: a step, control or flow the vertical must add (a
legal review, a consent flow, a budget gate, a hiring step). Mark it `· addition` after the
grade. An accepted addition goes into the vertical's decisions and its final file's actions,
with an owner and a date.

**Quota:** every vertical receives at least two challenges graded critical or major. A round
in which a vertical gets none is not finished: the Red Team adds them.

**Challenge format:**

```markdown
### CH-<nn> · <Challenger> → <Target> · <critical | major | minor>
**On:** D-<V#>.<n> (or A-<V#>.<n>)
**Challenge:** <what is wrong, in 1–3 sentences>
**Evidence:** <research section, brief field, canon value or arithmetic>
**What would satisfy me:** <the change or evidence that closes this>
```

Grades:
- **critical:** if left as is, the strategy fails or contradicts itself (a number that breaks
  another vertical, a claim the product can't back, a plan that misses the brief's goal).
- **major:** materially weakens the outcome.
- **minor:** polish.

## Round 3 — Responses and revisions

The owning lead answers every critical and major challenge in `rounds/r3-responses.md`:

```markdown
### CH-<nn> → <ACCEPT | MODIFY | REJECT>
**Response:** <reasoning>
**Change made:** <the decision as it now reads, with its new ID or value> | none (REJECT)
**Evidence for rejection:** <required when REJECT>
```

Rules:
- An ACCEPT or MODIFY that changes nothing in the decision text is not a response. State the
  new decision text.
- A REJECT must bring evidence or arithmetic, not opinion.
- The challenger then replies in one line: `Closed` or `Still open: <why>`.
- Minor challenges may be batched in one line each.

## Extra rounds (Round 4, Round 5)

Only for challenges still open at critical. Each extra round has one more challenge and
response per open item. After at most two extra rounds, the Chair rules.

## Chair's ruling

The Chair rules on every decision that was contested (any challenge not closed by ACCEPT), and
on any conflict between verticals the rounds exposed. Write each into `decision-log.md`:

```markdown
### DEC-<nn> · <topic>
**Options considered:** <A>, <B>, (<C>)
**Ruling:** <the decision>
**Why:** <against the brief's goal and constraints, then evidence, then reversibility>
**Dissent:** <who disagreed and their best argument> | none
**Confidence:** High / Medium / Low
**What would reverse it:** <the specific evidence or metric threshold>
**Affects:** V<#>, V<#> (and canon keys changed)
```

Then update `02-canon.md` with every value the rulings changed, and record the change in the
canon's changelog.

## Consistency audit

Before any final file is written, check every Round 1 decision as revised against the canon
and against each other. Write the result in `rounds/audit.md` as a checklist:

- [ ] ICP names and order are the same in every vertical
- [ ] Every tier name, price, value metric and limit matches the canon
- [ ] Each feature named in packaging (V2) is on the roadmap (V3) with a date, or is live
- [ ] Every differentiator claimed in positioning (V1) and on the website (V6) exists in the
      product today, or is clearly marked as coming
- [ ] Funnel conversion, churn, ARPA and CAC are the same numbers in V5 and V7
- [ ] The business plan's customer count at 12 months meets or explains the brief's target
- [ ] Brand voice (V4) is applied in website copy (V6) and messaging (V1)
- [ ] Channel budget in V5 equals marketing spend in V7
- [ ] Every number is from the canon, research, the brief, or labelled as an estimate

Fix every failed item in the source decision, then re-check. The audit passes only when every
box is ticked.

## Board handshake

Once the audit passes, the full board (`board.md`) holds the final session on all seven
verticals together. It confirms that they serve the canon's goal, votes on each vertical, and
writes `board/handshake.md` with the joint resolution, the sign-off matrix (rows V1–V7), each
officer's commitments, open conditions, standing risks and the review cadence. A block at
this stage goes back to the owning lead for one more response loop, then the Chair rules.

## Stopping rule

The debate ends when: no critical challenge is open, the Chair has ruled on every contested
decision, the audit passes, and the handshake's sign-off matrix is complete. Do not stop earlier, and do not run more than two extra
rounds; the Chair's ruling ends a stalemate.
