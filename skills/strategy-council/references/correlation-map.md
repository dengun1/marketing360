# Correlation Map (`20-correlation-map.md`)

Shows how the seven verticals depend on each other: what flows between them, which decisions
hold the strategy together, and what breaks if one changes. Write it after the vertical files,
from the canon, the decision log and section 7 (Dependencies) of every vertical file.

````markdown
# Correlation Map — <Product Name>

> Canon v<n>

## 1. Dependency Matrix
Rows give, columns take. Each cell names the canon key or decision that flows, and its
strength: ●●● strong (the receiving vertical can't be decided without it), ●● medium,
● weak, — none. 

| Gives ↓ / Takes → | V1 Positioning | V2 Pricing | V3 Product | V4 Brand | V5 GTM | V6 Website | V7 Business |
|---|---|---|---|---|---|---|---|
| V1 Positioning | · | ●●● ICPs, quantified value | … | | | | |
| V2 Pricing | | · | | | | | |
| … | | | | | | | |

## 2. Dependency Graph
A Mermaid diagram of the strong (●●●) and medium (●●) links, labelled with what flows.

```mermaid
graph LR
  V1[Positioning] -->|ICPs, value| V2[Pricing]
  …
```

## 3. The Golden Thread
The 5–8 decisions that hold the strategy together. For each, where it appears in every
vertical, so a reader can check they all say the same thing.

| Decision (canon key) | V1 | V2 | V3 | V4 | V5 | V6 | V7 |
|---|---|---|---|---|---|---|---|
| Beachhead ICP: <name> | how V1 uses it | … | | | | | |

## 4. Tensions and Trade-offs
The places where verticals pull against each other, and how the council resolved each
(DEC-nn). Example shape: "V5 wants a free plan for top-of-funnel volume; V7 needs ARPA £X;
ruling DEC-04: 14-day trial, no free plan, because …".

| Tension | Verticals | Ruling | Residual risk |

## 5. Change-Impact Scenarios
For the 4–6 most likely changes, what else must change. Show the arithmetic when it moves a
number.

| If this changes… | Then (vertical: consequence) | Watch metric |
|---|---|---|
| Trial→paid comes in at half the target | V7: … · V5: … · V2: … | |
| A competitor cuts price by 30% | | |
| The top Now roadmap item slips one quarter | | |
| The beachhead ICP underperforms | | |

## 6. Leading Indicators Across Verticals
The metrics that give early warning for more than one vertical at once, with the threshold
that triggers a council review.
````

Rules: every link in the matrix must be backed by a dependency in at least one vertical
file's section 7; every golden-thread row must show the same canon value in each cell.
