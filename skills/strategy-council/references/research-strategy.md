# Research Part 2 — Pricing, Product, Brand & Web, Business Benchmarks (2E–2H)

Run after 2A–2D (`research-market.md`), with the same rules: cite sources when you research
live, put "> Based on model knowledge, not live research." under any sub-module written without
live research, tag confidence [High] / [Medium] / [Low], and follow `integrations.md` for the
user's own data. Append these four sections to `01-research.md`.

---

## 2E. Pricing & Packaging Landscape

Role: pricing strategist at a monetisation consultancy.

Example queries:
- `<competitor> pricing` (fetch each direct competitor's pricing page)
- `<category> pricing benchmark per user per month`
- `<category> willingness to pay survey`
- `<competitor> price increase` · `<competitor> discount annual plan`

Output:

```markdown
## 2E. PRICING & PACKAGING LANDSCAPE

### Competitor Pricing Table
| Competitor | Value metric | Tiers and prices (monthly / annual) | Free plan / trial | What gates the upgrade | Source + date |

### Category Pricing Patterns
- Dominant value metric and why
- Price bands: entry / mid / premium, with the price range of each
- Typical packaging logic (what is free, what is paid, what is enterprise-only)
- Discounting and annual-plan norms

### Willingness-to-Pay Signals
- Evidence of price sensitivity or premium tolerance per segment (reviews, forums, surveys)
- What customers say is "too expensive" or "worth it" (labelled illustrative if not quoted)

### Pricing White Space
Where no competitor is priced or packaged, and who that would serve.
```

---

## 2F. Product & Feature Landscape

Role: product strategist doing a competitive feature teardown.

Example queries:
- `<competitor> features` · `<competitor> changelog` · `<competitor> roadmap`
- `<competitor> missing feature reddit` · `<category> feature request`
- `<category> integrations` (which integrations buyers expect)

Output:

```markdown
## 2F. PRODUCT & FEATURE LANDSCAPE

### Feature Matrix
| Capability | <Product> (from the brief) | <Competitor 1> | … | Customer importance (H/M/L) |
Mark: ✓ has · ◐ partial · ✗ missing · ? unknown

### Table Stakes
Features buyers expect from every product in the category; missing any is a deal-breaker.

### Differentiating Capabilities
Capabilities only one or two players have, and how much customers value them.

### Unmet Jobs and Feature Requests
Recurring requests no competitor solves well, ranked by signal strength.

### Expected Integrations
The integrations buyers in this category ask for, by ICP.

### Competitor Roadmap Signals
What competitors recently shipped or announced, and what it suggests they will do next.
```

---

## 2G. Brand & Website Audit

Role: brand strategist and conversion copywriter auditing the category.

Example queries / fetches:
- each direct competitor's homepage and pricing page (fetch them)
- the product's own website, if the brief gives a URL
- `<competitor> brand` · `<competitor> rebrand`

Output:

```markdown
## 2G. BRAND & WEBSITE AUDIT

### Competitor Brand and Web Teardown
| Competitor | Homepage headline (verbatim) | Sub-headline | Primary CTA | Tone in 3 words | Visual cues | Proof used |

### Category Clichés
Words, claims, colours and imagery every competitor uses; using them makes a brand invisible.

### Unclaimed Brand Territory
Personality, tone or story no competitor owns that fits this product's ICPs.

### Current Website Audit (if the product has a site)
Above-the-fold test (what / for whom / why better / what next), message clarity, proof, CTA,
pricing-page clarity. Top 5 issues.
```

---

## 2H. Business Model & Financial Benchmarks

Role: SaaS/venture CFO building the benchmark base for the business plan. Adapt the metrics if
the product is not subscription software (e.g. marketplace take rate, e-commerce AOV and repeat
rate).

Example queries:
- `<category> SaaS benchmarks churn CAC payback`
- `SMB SaaS monthly churn benchmark` (or the relevant segment)
- `<category> gross margin` · `<competitor> revenue funding`
- `<geography> <segment> number of businesses` (for bottom-up sizing)

Output:

```markdown
## 2H. BUSINESS MODEL & FINANCIAL BENCHMARKS

### Benchmarks for This Segment
| Metric | Low | Median | Top quartile | Source |
Cover: visitor→trial, trial→paid, monthly logo churn, net revenue retention, gross margin,
CAC by channel type, CAC payback, LTV:CAC, sales cycle, ARPA.

### Bottom-Up Market Count
Number of reachable target customers per market in the brief, with method and source.

### Competitor Business Signals
Funding, estimated revenue, headcount, and what they imply about how competitors will respond.

### Cost Benchmarks
Typical cost lines for this kind of company: hosting, support per customer, sales and
marketing as % of revenue, salaries by role and market.
```
