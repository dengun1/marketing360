# Marketing 360

A full marketing strategy for any product, written by your AI assistant in the style of a
senior CMO. It is packaged as an Agent Skill that runs inside Claude (Claude Code, Claude
Desktop, claude.ai) and OpenAI Codex.

Describe your product (or attach a deck, one-pager or URL). The skill asks about the gaps,
researches the market, and writes a specific, prioritised strategy. No server, database or
extra API key needed.

## What you get

**Research**
- 2A Market landscape: TAM/SAM/SOM, growth, trends, tailwinds and headwinds
- 2B Competitive intelligence: 5–8 competitor profiles, battle summaries, positioning map
- 2C Customer intelligence: pains, desired outcomes, the language customers actually use
- 2D Channel intelligence: where your audience lives, under-used channels, SEO landscape

**10 analysis modules**

| # | Module |
|---|---|
| M01 | Market Definition: category, TAM/SAM/SOM, timing, risks |
| M02 | Customer Segmentation & Personas: 3–5 persona cards, ICP, blind spots |
| M03 | Positioning & Messaging: April Dunford framework, message house, taglines, persona messaging |
| M04 | Value Proposition Deep Dive: value canvas, ROI and business case, comparison table |
| M05 | Go-to-Market Strategy: motion, beachhead, 30-60-90 day roadmap, channel plan |
| M06 | Content & Campaign Strategy: pillars, content matrix, campaigns, SEO clusters, email nurture |
| M07 | Sales Enablement: narrative, discovery questions, objection handling, battlecards |
| M08 | Launch Playbook: tiers, pre-launch, launch-day timeline, post-launch, asset checklist |
| M09 | Metrics & Measurement: North Star, funnel metrics and benchmarks, dashboard, attribution |
| M10 | Internal Alignment Guide: exec summary, product and sales briefs, brand voice, internal FAQ |

**Deliverables:** a full report, a one-page executive summary, the board's resolutions and
handshake, and, if you want it, a 30-day team execution plan. Every recommendation is tagged
P1 / P2 / P3.

### Run like a company board

Every module is written by a team: a C-level **sponsor**, a world-class **lead expert** for
that discipline, and an **execution manager** who adds an Execution Annex (owner, dates,
budget, dependencies, definition of done, KPI). A board of officers then reviews the work at
four gates: G1 Foundation (research, M01–M02), G2 Strategy (M03–M05), G3 Execution
(M06–M09) and G4 Handshake (M10 and the whole plan).

| Officer | Challenges |
|---|---|
| CEO (Chair) | fit with the common goal, focus, trade-offs |
| CFO | budget, ROI, CAC/payback, cash, realistic forecasts |
| General Counsel | claims substantiation, comparative ads, pricing and trial terms, GDPR/KVKK/ePrivacy consent, endorsements, trademarks, sector rules |
| CMO · CPO · CRO | message coherence · product truth · pipeline and revenue |
| CTO/CISO · COO · CHRO | tracking and security · execution capacity · people and hiring |
| Customer Advocate · Independent Director | the buyer's view · red team |

Officers raise objections, questions, risks and **additions**. An accepted addition, such as
a legal review step, a consent flow or a budget gate, is written into the module with an
owner and a date. Each officer votes approve, approve with conditions, or block. Blocks are
resolved or ruled on by the Chair, and any dissent is recorded. At G4 every officer signs the
handshake: a joint resolution, a sign-off matrix, each officer's commitments, open conditions
and standing risks. General Counsel flags risks to check; it is not legal advice.

## Which skill does what

| | `strategy-council` | `marketing-360` |
|---|---|---|
| Decides | positioning by ICP, pricing and packaging, roadmap, brand, GTM, website, business plan | marketing execution: research, personas, messaging, content and campaigns, sales enablement, launch, metrics |
| Board | debates and signs the company strategy | reviews marketing work at four gates |
| Works together | run it first | reads the council's signed canon as fixed inputs and doesn't re-decide it |

Both end with an **audience pack** in `pack/`:
- `team-plan.md`: the 30-day execution plan for the team
- `investor-memo.md`: narrative, market, unit economics, the ask
- `board-pack.md`: decisions requested, resolutions, KPIs, risks, commitments

## Strategy Council (second skill)

`strategy-council` decides the strategy for the whole company, not only marketing. Expert
roles sitting as a board debate seven verticals in written rounds until they reach a final
decision:

| Vertical | Lead (school of thought) |
|---|---|
| V1 Value proposition & positioning by ICP | Positioning Lead (Dunford, Moore, JTBD) |
| V2 Packaging & pricing | Pricing Lead (Ramanujam / Simon-Kucher, Campbell) |
| V3 Product requirements & roadmap | CPO (Cagan, Torres, RICE) |
| V4 Branding | Brand Lead (Neumeier, Byron Sharp, archetypes) |
| V5 GTM & sales | CRO (Winning by Design, Balfour's four fits, PLG) |
| V6 Website: messaging, structure, copy | Conversion Lead (Copyhackers, CXL, NN/g) |
| V7 Business plan | CFO (Skok SaaS metrics, Business Model Canvas, 3-year P&L) |

The **Chair (CEO)**, a **Skeptical Customer** for each ICP and a **Red Team** (investor and
strongest competitor) challenge every vertical. So do the board officers General Counsel,
COO, CTO/CISO and CHRO. The plan is final only when the whole board signs the handshake.

How it stays consistent and honest:
- **One canon:** a single source of truth for ICPs, prices, tiers, funnel rates and key
  numbers. Every file uses the same values, and a consistency audit must pass before the final
  files are written.
- **Real challenges:** every vertical receives at least two critical or major challenges.
  Every response has to show what changed, or bring evidence for rejecting the challenge.
- **A clear end:** at most two extra rounds, then the Chair rules. The decision log records
  each ruling, the dissent, the confidence level and what evidence would reverse it.

What you get, in `strategy-council/<product>-<date>/`:
1. `10-executive-summary.md`: the seven decisions, whether the goal is reachable, what the
   debate changed, top risks and the first 30 days
2. `verticals/v1…v7`: per-vertical breakdowns, from the strategic choice down to executable
   detail (copy, prices, user stories, P&L), split by ICP
3. `20-correlation-map.md`: dependency matrix, Mermaid graph, golden thread, trade-offs and
   change-impact scenarios
4. The full debate in `rounds/`, plus `decision-log.md` and `02-canon.md`

Try: "Run the strategy council on examples/sample-brief.md". Use "quick" for a run without web
research, or name the verticals you want to focus on. If you already ran Marketing 360 for the
same product, the council reuses its research.

## Install

### Claude Code (plugin)

```
/plugin marketplace add dengun1/marketing360
/plugin install marketing-360@marketing360
```

### Claude Desktop and claude.ai

1. Download the two ready-made zips. Don't unzip them.
   - [marketing-360.zip](https://github.com/dengun1/marketing360/raw/main/dist/marketing-360.zip)
   - [strategy-council.zip](https://github.com/dengun1/marketing360/raw/main/dist/strategy-council.zip)
2. In Claude, open Settings → Capabilities and turn on code execution and file creation.
3. On the same page, under Skills, choose Upload skill and upload each zip.

On a Team or Enterprise plan, an admin can upload them once for the whole organisation.

Maintainers: after changing a skill, rebuild the zips with `sh scripts/build-zips.sh` and commit
`dist/`.

### OpenAI Codex

Copy the `skills/marketing-360` and `skills/strategy-council` folders into a Codex skills
directory:

- for you, in every project: `~/.agents/skills/marketing-360`
- for one repository: `<repo>/.agents/skills/marketing-360`

Older Codex versions read `~/.codex/skills` instead. Check the skills list in Codex to confirm
it was picked up. See OpenAI's [Codex skills docs](https://developers.openai.com/codex/skills).

### Other hosts

Any assistant that supports the `SKILL.md` format can use the `skills/marketing-360` folder as
is.

## Usage

Just ask. The skill triggers on marketing strategy requests.

| You say | What happens |
|---|---|
| "Build a marketing strategy for my product" + a description or deck | **Full** run: intake → research → M01–M10 → report |
| "Quick marketing 360 for this, no research needed" | **Quick** mode: no web search; research from model knowledge, clearly labelled |
| "Just do positioning and messaging for Shiftly" | **Module** mode: only M03 plus the research it needs |
| "Run it focused on multi-location restaurant groups" | **Segment** focus: every module prioritises that segment |
| "Turn the analysis into a 30-day plan for my team" | **Team plan** after the report |

Try it on the fictional product in [`examples/sample-brief.md`](examples/sample-brief.md).

At the start, the skill asks whatever it still needs in one message: up to 10 short questions,
each answerable in one sentence. It then stops twice: to confirm the product brief, and after
the research. Say "run straight through" if you don't want to be asked. When your assistant can write files, results
go to `marketing-360/<product>-<date>/` in your working directory, one file per section.

It answers in the language you write in.

## Your own data (ads, analytics, CRM)

The skill doesn't ship its own connectors. If your assistant has an MCP server or connector
for a platform (Meta Ads, Google Ads, GA4, Search Console, LinkedIn, TikTok, HubSpot, Klaviyo,
Ahrefs, Similarweb and so on), the skill uses it **read-only** to pull real numbers into the
channel research, GTM, content and metrics modules. If not, it asks you for the key numbers,
uses public data, or makes clearly labelled estimates. It never changes anything in your
accounts.

## Good to know

- Numbers that don't come from a connected tool, a cited source or you are estimates, and are
  labelled that way. Validate them before you commit budget.
- A full run is long: four research sections and ten modules. Where the assistant can't create
  files, the skill pauses after each module; say "continue".
- Live research needs a web search tool in your assistant. Without one, the skill uses model
  knowledge and says so.

## Repository layout

```
.claude-plugin/          Claude Code plugin + marketplace manifests
skills/marketing-360/
  SKILL.md               the workflow
  references/            intake, research, integrations, 10 modules, report, team plan
skills/strategy-council/
  SKILL.md               the council workflow
  references/            roles, debate protocol, canon, research 2A–2H, 7 verticals,
                         correlation map, executive summary
examples/                a fictional product brief to try
dist/                    upload-ready skill zips (built by scripts/build-zips.sh)
```

## License

[MIT](LICENSE)
