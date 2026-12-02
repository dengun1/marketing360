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

**Deliverables:** a full report, a one-page executive summary and, if you want it, a 30-day
team execution plan. Every recommendation is tagged P1 / P2 / P3.

## Install

### Claude Code (plugin)

```
/plugin marketplace add denizgunay-rck/marketing-360
/plugin install marketing-360@marketing-360
```

### Claude Desktop and claude.ai

1. Download this repo (Code → Download ZIP) and unzip it.
2. Zip the `skills/marketing-360` folder on its own, so the zip contains the `marketing-360`
   folder with `SKILL.md` inside.
3. In Claude, open Settings → Capabilities → Skills and upload the zip.

Skills need code execution and file creation enabled in your Claude settings.

### OpenAI Codex

Copy the `skills/marketing-360` folder into a Codex skills directory:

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

The skill stops twice for you: to confirm the product brief, and after the research. Say "run
straight through" if you don't want to be asked. When your assistant can write files, results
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
examples/                a fictional product brief to try
```

## License

[MIT](LICENSE)
