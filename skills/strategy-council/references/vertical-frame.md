# Final Vertical Files: the Shared Frame

Every final vertical file (`verticals/v1-…md` … `v7-…md`) uses this frame, so readers can move
between verticals and drill down the same way. Section 2 (the breakdown) is specific to each
vertical and is defined in that vertical's reference file.

Write the final file after the debate and the audit, from the revised decisions, the decision
log and the canon. It is the deliverable, so write it in full depth, not as a summary of the
debate.

```markdown
# V<#> <Vertical name> — <Product Name>

> Owner: <Lead role> · Canon v<n> · Rulings: DEC-<nn>, …

## 1. The Decision
One paragraph: what we decided for this vertical and the single most important reason.
Then the 3–5 decisions that define it, each with its ID (D-V#.n or DEC-nn).

## 2. Breakdown
Level 1 → Level 2 → Level 3, as defined in this vertical's reference file. Level 1 is the
strategic choice, Level 2 its components, Level 3 the concrete detail someone can execute
(copy, numbers, specs, owners).

## 3. By ICP
| ICP | What changes for this ICP in this vertical | Why |

## 4. Actions
| # | Action (verb + object) | Priority (P1/P2/P3) | When | Owner | Done when |

## 5. Metrics
| Metric | Type (leading / lagging) | Target | Measured how | Source of target |

## 6. Risks and Assumptions
| ID | Assumption or risk | Confidence | Cheapest test | Kill / pivot threshold |

## 7. Dependencies
- **Takes from:** V<#> — <what> (canon key)
- **Gives to:** V<#> — <what> (canon key)

## 8. What the Council Changed
The challenges that changed this vertical (CH-nn → what changed) and the dissent that
remains, in 3–6 bullets.

## 9. Added by the Board
Every accepted `addition` (legal steps, controls, budget gates, hiring steps): what, why,
who raised it, owner and due date. Also listed in section 4 Actions. If there is none, say
"None".

## 10. Sign-off
| CEO | CFO | CLO | CMO | CPO | CRO | CTO | COO | CHRO |
|---|---|---|---|---|---|---|---|---|
(✓ or ✓c with the condition, copied from `board/handshake.md`)
```

Rules:
- Use canon values verbatim. If you find yourself writing a value that is not in the canon,
  stop and go back to the canon.
- Every recommendation is specific to this product. A sentence that would be true for any
  product in any category is cut.
- Numbers carry a source tag or `(estimate)`.
