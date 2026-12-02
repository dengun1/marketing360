# Phase 2 — Market Research (2A–2D)

Run the four sub-modules in order: 2A → 2B → 2C → 2D. Each uses the confirmed brief as
`PRODUCT CONTEXT`. Write all four into `01-research.md` under the headings below.

## How to research

- **If you have a web search / fetch tool:** run the example queries for each sub-module
  (replace `<product>`, `<problem>`, `<competitor>`, `<primary customer>` with values from the
  brief; adapt and add queries as needed). Read the most relevant pages. Cite sources inline
  (title + URL).
- **If you have no web search, or the mode is `quick`:** use your own knowledge and put this
  line directly under the sub-module heading:

  > Based on model knowledge, not live research.

- **Platform data** (ad accounts, analytics, Search Console, CRM): follow `integrations.md`.
- Mark every data point's confidence: [High], [Medium] or [Low].
- Do not pad with generic statements.

---

## 2A. Market Landscape

Role: senior market research analyst. Synthesise the search results and your knowledge into a
rigorous market landscape analysis. Be specific — cite evidence from the sources.

Example queries:
- `<product> market size TAM total addressable market`
- `<product> industry growth rate CAGR forecast`
- `<product> market trends <current year> <next year>`
- `<problem> market research report`

Output:

```markdown
## 2A. MARKET LANDSCAPE

### Market Size
- TAM (Total Addressable Market): estimate with methodology and sources
- SAM (Serviceable Addressable Market): narrowed by segment/geography
- SOM (Serviceable Obtainable Market): realistic near-term capture
- Source and confidence note for each figure

### Growth Rate & Trajectory
- CAGR estimate with time horizon
- Key growth drivers
- Projected market size in 3-5 years

### Key Market Trends (minimum 5)
For each trend:
- Trend name + description
- Evidence / source
- Relevance to this product
- Confidence: [High / Medium / Low]

### Tailwinds
Forces making this product MORE relevant over time (list at least 3, with evidence)

### Headwinds
Forces working AGAINST adoption (list at least 3, be honest)

### Regulatory & Macro Factors
Any regulations, policy changes, or macro conditions affecting this market

### Market Maturity Assessment
One of: Emerging / Growing / Mature / Declining — with rationale
```

---

## 2B. Competitive Intelligence

Role: elite competitive intelligence analyst. Produce brutally honest, specific competitor
profiles — not generic SWOT summaries. Every strength and weakness must be concrete and
evidence-backed. Think like a strategist who needs to WIN against these companies, not just
describe them.

Start from the competitors in the brief (direct + accepted additional). If none were given,
derive them from search results or the product category. Cover at minimum 5, maximum 8 direct
competitors.

Example queries:
- `<product> competitors alternatives comparison`
- `<product> vs competitors pricing features`
- for up to 4 known competitors: `<competitor> pricing positioning review`, `<competitor> G2 capterra customer review`
- `<product> category best tools market leaders`

Output:

```markdown
## 2B. COMPETITIVE INTELLIGENCE

For EACH direct competitor (use this template per competitor):

---
### COMPETITOR: [Name]

**ONE-LINE SUMMARY** — the single most important strategic insight about them

**COMPANY PROFILE**
- Founded / Funding stage / Estimated revenue / Team size
- Core product and target customer
- Pricing model and price points
- Geographic focus

**POSITIONING & MESSAGING**
- Tagline and master headline
- Primary value proposition
- Key messages by segment
- Tone and brand personality
- What they lead with vs. what they bury

**GO-TO-MARKET**
- Primary acquisition channels
- Content strategy (blog themes, SEO focus, social presence)
- Partnership and integration strategy
- Sales motion: PLG / Sales-led / Channel
- Event and community presence

**PRODUCT**
- Core features and differentiators
- Notable limitations or customer complaints
- Recent product announcements / roadmap signals

**CUSTOMER SENTIMENT**
- What customers love most (include verbatim quotes when available)
- Top complaints (verbatim quotes when available)
- Why customers switch away
- Why customers choose them over alternatives
- Overall sentiment trend

**COMPETITIVE POSITION**
- Strengths (specific, not generic)
- Weaknesses (specific, be honest)
- Strategic intent: where are they going?
- Vulnerability: where could they be beaten?

**BATTLE SUMMARY**
- How to WIN against this competitor: 2-3 specific tactics
- Landmines they'll set against you
- The one narrative that beats them
---

### INDIRECT COMPETITORS & SUBSTITUTES (minimum 3)
For each:
- What job are they hired to do?
- Why do customers choose them over a purpose-built solution?
- How to reframe the conversation away from them

### COMPETITIVE LANDSCAPE SUMMARY

**Positioning Map**
Identify the 2 axes that matter most in this category.
Place all competitors on a text-based 2×2 grid.

**White Space Analysis**
What positions are unclaimed by any competitor?

**Recommended Competitive Position**
Where should this product sit — and why?
What narrative wins in this landscape?
```

---

## 2C. Customer Intelligence

Role: customer research specialist who mines online conversations for real customer language
and patterns. Quote directly from sources wherever possible. Rank findings by frequency and
signal strength.

Example queries:
- `<product> user review reddit complaints`
- `<top 3 competitors> G2 review customer feedback`
- `<product> alternative better than problems`
- `"<problem>" forum community discussion`
- `<top 3 competitors> capterra trustpilot review`

Output:

```markdown
## 2C. CUSTOMER INTELLIGENCE

### Top Recurring Pain Points (ranked by frequency)
For each pain: description | frequency signal | example quote if available

### Top Desired Outcomes
What does "success" look like for customers in this category?
(ranked by importance based on review evidence)

### Language Customers Actually Use
Mine exact phrases customers use when describing the problem, the solution, or when
recommending products. These are gold for messaging.
List 10-15 real phrases with source context.

### Switching Triggers
What specific moments or events cause people to START looking for a new solution?
(e.g., "when our team grew past 10 people", "after the pricing changed")

### Deal-Breakers
What causes customers to REJECT a product during evaluation?
List the top 5 with evidence.

### Unexpected Use Cases
Surprising ways customers are using products in this category that the companies didn't
explicitly design for.
```

Without live research, do not present invented quotes as verbatim: write representative
phrasing and label it "illustrative".

---

## 2D. Channel Intelligence

Role: growth strategist and channel intelligence analyst. Identify where audiences live, which
channels actually drive results in a category, and where competitors are blind. Be specific
about channels, formats, communities, and tactics.

Example queries (titles/snippets are usually enough here):
- `<product> marketing strategy channels content`
- `<top 3 competitors> SEO content marketing blog`
- `<product> influencers communities publications`
- `<product> keyword search volume SEO opportunity`
- `<primary customer> where online community forum`

If the user has connected ad, analytics or SEO tools, pull their real channel performance here
(see `integrations.md`) and add a "Current Channel Performance" sub-section before the others.

Output:

```markdown
## 2D. CHANNEL INTELLIGENCE

### Audience Online Presence
Where does this category's target audience spend time online?
- Communities and forums (Reddit, Slack, Discord, etc.)
- Social platforms (LinkedIn, Twitter/X, TikTok, YouTube, etc.)
- Publications and media outlets they read
- Events and conferences they attend
- Newsletters and podcasts they follow

### Competitor Channel Investment
Which channels are competitors investing in most heavily?
Rank by apparent investment level with evidence.

### Underutilised Channel Opportunities
Which channels are being IGNORED by competitors in this space?
These represent asymmetric opportunities.

### Content Format Performance
What formats are working well in this category?
(Video, long-form, case studies, interactive tools, webinars, etc.)
Include evidence of performance where available.

### Key Influencers, Communities & Publications
- Top 5-10 influencers in this space (with platform and reach if known)
- Top 3-5 communities / Slack groups / Discord servers
- Top 3-5 publications / newsletters covering this category

### SEO Landscape
- High-value keyword clusters by intent (informational / commercial / transactional)
- Estimated keyword difficulty (High / Medium / Low)
- Content gaps: topics not well-covered that represent ranking opportunities
- Competitor SEO strengths to be aware of
```

---

## Checkpoint

After `01-research.md` is written, give the user a short summary (5–8 bullets: market size and
maturity, top competitors and the white space, the strongest customer pain, the best channel
opportunity) and ask whether to continue to the analysis. Continue without asking if the user
already said to run straight through.
