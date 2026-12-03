# The Board

Every material decision is challenged by the officers whose area it touches, the way a
holding company's board works. Each officer is the best in the world at their discipline and
holds the company's common goal (the charter) above their own function. Work moves forward
only when every officer has signed it off. A signature can come with conditions.

> This file is shared by the `marketing-360` and `strategy-council` skills. Keep both copies
> identical.

## Officers and their lenses

Each officer reviews with their checklist and raises a challenge for every item that fails.
An officer with nothing to raise says so in one line. They do not invent objections.

| Officer | Reviews for |
|---|---|
| **Chair / CEO** | Serves the charter's goal? Trade-offs between functions made explicitly? Focus: is this the few things that matter most? |
| **CFO** | Budget within the charter's limits; ROI, CAC, payback, LTV:CAC arithmetic shown; cash timing; forecast realism against benchmarks; cost of delay; what we stop paying for |
| **General Counsel (CLO)** | Claims are substantiated and provable (advertising standards, e.g. ASA/CAP, FTC); comparative-advertising rules when naming competitors; consumer-protection rules for pricing, trials, auto-renewal and cancellation; data protection and consent (GDPR/UK GDPR, KVKK, CCPA, ePrivacy/PECR for email and cookies, CAN-SPAM); influencer and endorsement disclosure; trademark clearance for names and taglines; contracts with partners and agencies; sector-specific regulation (health, finance, food, employment, children); market-entry legal checks per country |
| **CMO** | Coherent with the positioning, brand and voice; one message hierarchy across every module; channel mix is evidence-led |
| **CPO** | Every claim and campaign matches what the product does today, or is clearly marked as coming with a roadmap date; product dependencies named |
| **CRO** | Turns into pipeline and revenue; sales capacity and process can absorb the leads; targets add up to the revenue goal |
| **CTO / CISO** | Tracking, attribution, martech and integrations are feasible; data is collected and stored securely; security or privacy claims are true |
| **COO** | Executable: every action has an owner, a date, a budget and a definition of done; team capacity is enough; vendors, processes and handoffs exist |
| **CHRO** | The people needed exist or a hiring plan covers them; roles, skills and incentives fit the plan |
| **Customer Advocate** | Speaks for each target customer in their own words: would they notice, believe and act on this? |
| **Independent Director (Red Team)** | Attacks the riskiest assumptions, optimistic numbers, single points of failure, and how the strongest competitor would respond |

General Counsel flags legal risks so they can be checked. This is not legal advice. Every
resolution that depends on a legal point says "confirm with qualified counsel in
<jurisdiction>".

## Teams

Each piece of work is owned by a team, not by one voice:
- **Sponsor:** the C-level officer accountable for it.
- **Lead Expert:** the world-class practitioner of that discipline, who writes the work.
- **Execution Manager:** the head who has to deliver it. They write the Execution Annex.

**Execution Annex**, appended to every piece of work before it goes to the board:

```markdown
## Execution Annex
| Action | Priority | Owner (role) | Start → due | Budget | Depends on | Done when | KPI |
|---|---|---|---|---|---|---|---|
**Capacity check:** <the team and hours this needs vs what the charter says exists>
**Top execution risks:** <2–3, each with its mitigation>
```

## A board session

1. **Presentation.** The sponsor summarises the work under review: decisions, key numbers,
   and what is being asked of the board. Keep it to one paragraph per piece of work.
2. **Review.** Each officer applies their lens and writes challenges:

   ```markdown
   ### BC-<gate>.<nn> · <Officer> → <work, e.g. M05> · <blocking | major | minor> · <type>
   **Issue:** <what fails the lens, in 1–3 sentences>
   **Evidence:** <research section, charter value, arithmetic, regulation>
   **Required to sign:** <the change, evidence or addition that would satisfy this officer>
   ```

   Types: `objection` (the decision is wrong), `question` (missing information),
   `addition` (a step, control or flow must be added), `risk` (accept, but monitor),
   `council-change` (marketing-360 only: evidence that a signed strategy council decision
   should be reopened; recorded, not decided here).

   **Independence:** if your host has subagents, run each officer's review as its own
   subagent. Give it its lens row from this file, the charter and the files under review, and
   have it return its challenges only. Otherwise write each officer's review in turn, and do
   not soften an earlier officer's challenge because of a later one.

   **Evidence and quota:** every challenge cites evidence (a research section, a charter
   value, arithmetic or a named rule). Every officer reviews every piece of work in the
   session. An officer with nothing to raise writes "Checked: <the 2–3 things checked>. No
   challenge." The CFO and General Counsel review every session.
3. **Response.** The owning team answers every blocking and major challenge:
   `ACCEPT`, `MODIFY` or `REJECT` (with evidence). ACCEPT and MODIFY show the changed text.
4. **Additions.** Every accepted `addition` is written into the owning work under
   `## Added by the Board`, with an owner and due date in its Execution Annex. Typical
   additions: a legal review step before launch, a consent flow, a claims-substantiation file,
   a budget gate, a tracking plan, a hiring step, an approval workflow.
5. **Vote.** Each officer votes on each piece of work: `Approve`, `Approve with conditions:
   <conditions>`, or `Block: <reason>`. A block has to be resolved within this session. There
   are at most two response loops; after that the Chair rules and records the dissent.
6. **Resolution.** The Chair writes the session's resolutions:

   ```markdown
   ### RES-<gate>.<nn> · <subject>
   **Resolved:** <the decision>
   **Conditions:** <list> | none
   **Dissent:** <officer: best argument> | none
   **Reverse if:** <the evidence or metric threshold that reopens it>
   ```

Write each session to `board/<session-name>.md`: presentation, challenges, responses,
additions, the vote table, then the resolutions. Append the resolutions to
`board/resolutions.md`.

## The handshake (final session)

The last session reviews the whole plan at once, not module by module. It checks that every
piece serves the charter's goal and that the pieces agree with each other. Then each officer
commits to what their function will deliver. Write `board/handshake.md`:

```markdown
# Board Handshake — <Product Name>

## Joint Resolution
<One paragraph: what the company is going to do, for whom, by when, and the goal it serves.>

## Sign-off Matrix
| Work | CEO | CFO | CLO | CMO | CPO | CRO | CTO | COO | CHRO |
|---|---|---|---|---|---|---|---|---|---|
| M01 … | ✓ | ✓c | ✓ | … |
(✓ approved · ✓c approved with conditions · every cell must be ✓ or ✓c)

## Commitments
| Officer | We commit to | KPI and target | By when |

## Open Conditions
| Condition | Set by | Owner | Due | Verified how |

## Standing Risks
| Risk | Early-warning metric | Threshold | Who acts |

## Review Cadence
<When the board reconvenes, and what would trigger an early review.>
```

The handshake is complete only when every cell of the sign-off matrix is ✓ or ✓c, and every
condition has an owner and a due date.
