# Platform Data and Integrations

Some of the analysis is much better with the user's real numbers: ad spend and results,
analytics, search queries, pipeline. This skill does not ship its own connectors. Instead,
for every platform, follow the same three rules.

## The three rules

1. **Use a connected tool if one exists.** Check whether your environment exposes a connected
   MCP server or tool for the platform (look at the available tool and server names — e.g. a
   name containing `meta`, `facebook`, `google-ads`, `ga4`, `analytics`, `search-console`,
   `linkedin`, `tiktok`, `hubspot`, `klaviyo`, `ahrefs`, `similarweb`, `supermetrics`).
   If one exists, use it **read-only** to pull the data the current phase needs, and say in the
   output which tool the numbers came from and for which date range.
2. **If there is no connected tool, decide for yourself** how to proceed, in this order of
   preference:
   - ask the user for an export (CSV) or the few key numbers you need;
   - use public data via web research (benchmarks, competitor ad libraries, public reports);
   - proceed with clearly labelled estimates.

   Never claim to have connected to, or pulled data from, a platform you have not. Label every
   number that is not from a connected tool, a cited source or the user:
   `(estimate — not from connected data)`.
3. **Never take write actions.** Do not create, edit, pause or delete campaigns, budgets,
   audiences, contacts or anything else as part of this analysis — even if the tool allows it.
   If a recommendation calls for a change, write it down as a task for the user.

If a tool asks for authentication, tell the user it needs to be connected/authorised in their
host and continue under rule 2 meanwhile.

## What to pull, and where it is used

| Platform | Data worth pulling (last 90 days unless the user says otherwise) | Used in |
|---|---|---|
| Meta Ads (Facebook/Instagram) | spend, impressions, CTR, CPC, CPA/ROAS, top campaigns and creatives, audiences | 2D, M05, M06, M09, team plan |
| Google Ads | spend, CTR, CPC, conversions, CPA, top keywords and search terms | 2D, M05, M09, team plan |
| Google Analytics 4 | sessions by channel, conversion rate by channel, top landing pages, key events | 2D, M05, M09 |
| Google Search Console | top queries, clicks, impressions, average position, top pages | 2D (SEO), M06 |
| LinkedIn (Ads / Pages) | spend, CTR, CPL, audience/job-title breakdown, follower growth | 2D, M05, M06 |
| TikTok Ads | spend, CTR, CPA, top creatives | 2D, M06 |
| HubSpot / CRM | pipeline by source, win rate, sales cycle, deal size, lifecycle stages | M05, M07, M09 |
| Email platforms (e.g. Klaviyo) | list size, open/click rates, revenue per flow/campaign | M06, M09 |
| SEO / web intelligence (e.g. Ahrefs, Similarweb) | domain traffic, top keywords, backlinks — for the product and competitors | 2B, 2D, M06 |

Pull only what the current phase needs. If the user names a platform that is not in this table,
apply the same three rules.

## Reporting

When real platform data was used, add a short "Data sources" note at the end of the section:
tool name, account (if shown), date range. When none was available, say which numbers are
estimates and what data would sharpen them.
