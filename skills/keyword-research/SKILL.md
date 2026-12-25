---
name: keyword-research
description: "Research and prioritize App Store or Google Play search terms using ranked keywords, Apple search popularity, competitors, Play Console search-term reports or uploaded CSVs."
metadata:
  author: ASO.dev LLP
  version: 1.5.0
---

# Keyword Research

Discover and prioritize ASO keywords before distributing them into metadata. Use this for uploaded keyword/search query CSV analysis as well as ASO.dev keyword surfaces. Use `keyword-coverage` after the keyword set is selected.

## Choose a source per store

**App Store.** In ASO.dev Data MCP, use `getAppKeywordRankingsCurrent` for ranked terms of one app in an iPhone storefront. Omitting `keywords` returns a paginated selection. Keep the cursor, relevant UTC observation date, number of distinct terms inspected and whether selection was limited. Passing `keywords` checks a specific shortlist. Use `getLatestKeywordSearchResults` to inspect a term’s stored organic results, or `getAppKeywordRankingsHistory` for a period around a launch. Shortlist by relevance before paying for `getKeywordPopularityMetricsLatest`. Use `dry_run` and actual charges for budgeted research. A rank observed as null and a missing observation have different meanings.

Use ASO.dev Spy, Search Term Rank Report, keyword-table exports or supplied screenshots for extra evidence such as difficulty, autocomplete or genre rank. Identify the source of each metric. For latest popularity retain `popularity_date`; a missing value or `found: false` gives no SAP measurement. For a historical average retain `average_from_date` and `average_checks_count` to describe coverage. A keyword marked for tracking in a report is a recommendation. Only a requested list update changes project tracking.

**Google Play.** Start from a Play Console store listing performance export, grouped by search term where available, plus the target listing text from Console MCP (`get_google_editor_data`) or a dated snapshot. Keep the package, main or custom listing, country, language, date range, traffic source and report metric. Impressions, clicks, CTR and legacy visitor/acquisition measures describe this app's funnel. Keep the two reporting systems separate. They do not establish market-wide search volume or organic position. Keep grouped “Other” rows out of keyword-level decisions. With no term report, derive candidate language from reviews, listing copy or a supplied competitor sample and mark these terms as hypotheses. [Google Play reporting dimensions](https://support.google.com/googleplay/android-developer/answer/9859173)

## Turn Apple Ads search terms into ASO candidates

In an Apple Ads Advanced Search Terms export, keep the actual query, bid keyword, match source, match type, storefront, dates and ad group together. A broad keyword or Search Match can produce several distinct intents. Preserve rows across ad groups until you can aggregate non-overlapping spend, taps and the same download measure. Leave “low volume” unattributed to individual terms. [Apple Ads reporting definitions](https://ads.apple.com/app-store/help/reporting/0023-reporting-options-and-definitions)

For a paid term that attracts relevant new users, check the same storefront's organic results with Data MCP and the owned listing's actual name, subtitle and keyword field via Console MCP or a supplied snapshot. If organic dates or device scope differ, show that next to the evidence. Choose a concrete destination:

| Finding | Next step |
| --- | --- |
| Relevant non-brand query with credible paid results and a gap in the local listing | Draft a field-level change and preserve the displaced term. Record the organic baseline and a follow-up date. |
| Query describes one niche feature and points to the wrong landing experience | Prepare a localized custom product page brief and identify the Apple Ads ad group that could use it. |
| Own-brand query already has a strong organic rank | Assess paid brand coverage and incrementality separately before using more metadata space or recommending more spend. |
| A competitor name, irrelevant use case, or too few observed conversions | Keep it out of the metadata proposal. For paid traffic, record the query and recommend a scoped exclusion or further observation according to the evidence. |

For example, a broad bid on “scanner” can surface both “receipt scanner” and “radio scanner.” A receipt app can investigate the first query for its listing while excluding the second from that discovery group. A broad negative for “scanner” would also block queries containing that word, including “receipt scanner.” A keyword tracking change, an organic metadata draft and a paid negative each have their own destination.

## Data MCP quick reference

Credits are a snapshot from `tools/asodev-public-api.md`; current estimates and caps govern execution.

| Need | Tool | Credits |
|---|---|---:|
| Search popularity now | `getKeywordPopularityMetricsLatest` | 6 per keyword |
| Popularity baseline since Sept 2025 | `getKeywordPopularityMetricsAverage` | 60 per keyword |
| Who ranks in the top 10 | `getCollectedKeywordSearchResults` | 3 per 10 keyword-app slots |
| Full stored results page (up to 200 apps) | `getLatestKeywordSearchResults` | 3 |
| Live results page, optionally with the ads above it | `getLiveKeywordSearchResults` (`include_ads: true` needs Marketing) | 6, or 36 with ads |
| All keywords a competitor ranks for | `getAppKeywordRankingsCurrent` without keywords, paged by `cursor_id` | 6 per 250 keywords |
| Rising terms of a competitor | `getAppKeywordRankingsMovers` (`growing`, 30 days) | up to 20 |
| Searches where a competitor's Apple Ads were seen | `getAppAdKeywords` (Marketing) | 100 per started 1,000 keywords |
| Own ranks for candidates | `getAppKeywordRankingsCurrent` with keywords | 2.6 per keyword, half for own apps |
| Start tracking chosen terms | `updateKeywordList` after approval | 1 |

Difficulty, total app count and suggestions are not in the Developer API; use ASO.dev screens or exports for them.

## Workflow

1. Identify app, platform, country, locale, category/genre, and audience.
2. Start from seed terms: app function, user problem, category, competitor positioning, seasonal intent.
3. Collect the source-specific evidence above and leave unavailable columns blank.
4. Cluster terms by intent, not just word similarity.
5. Mark avoid terms: irrelevant, trademarked, deceptive, adult/sensitive, too broad, or low-converting.
6. Qualify the candidates (see the ASO analysis section below), select a target set and hand it to `keyword-coverage` or `metadata-editor`.
7. On request, label the result in ASO.dev with keyword color tags (below) and add approved terms to tracking with Data MCP `updateKeywordList`.

When starting from scratch, choose a small seed set spanning the app’s main intents. Size the competitor sample to the market, available evidence and credit budget. Record when to revisit seasonal terms or release-sensitive findings.

## ASO analysis: qualify each candidate

Before a term enters the target set, read its results page, the app's position and the app's own fields.

1. **Results page.** `getLatestKeywordSearchResults` or `getCollectedKeywordSearchResults` for the storefront. Note how many of the top ten belong to one brand (a navigational query), how many name the term in the title or subtitle, and their rating counts. Join `queryAppSummary` (1 credit per app) when the rows lack those fields.
2. **Own position.** `getAppKeywordRankingsCurrent` with the candidates as `keywords`. Keep unranked and missing apart.
3. **Own fields.** Console MCP `get_editor_data` (`asoOnly: true`, the same `country`) shows whether the term's tokens are already in the title, subtitle or keyword field.

| Position and fields | Class | Next step |
|---|---|---|
| Top 10 | Defend | Keep its tokens and track it |
| Ranked below the top 10, tokens in a weak field or split across fields | Within reach | Strengthen placement through `keyword-coverage` |
| Unranked, tokens absent, relevant, results not dominated by one brand | Gap | Add by priority |
| Unranked although the tokens are present | Hard or weakly relevant | Check relevance and the results page before giving it more space |
| Brand or navigational results | Avoid for metadata | Consider only for a paid evaluation |

The rank buckets are defaults to agree with the user. Record the date, storefront and credits of each step, so the set can be checked again after the metadata release.

## Label clusters with keyword color tags

Color tags make the research visible on ASO.dev keyword screens: one tag per cluster or decision, for example `Primary`, `Secondary`, `Long-tail`, `Seasonal`, `Avoid`. Tags belong to the active ASO.dev project and attach to the exact keyword text; check `syncByApp` (workspace-wide or per-app keyword lists) before assuming the scope. Assignments have no country dimension, so include the market in the tag name when decisions differ by country. Tagging is not tracking: use `updateKeywordList` (Data MCP) to start rank tracking.

1. `get_keywords_color_data` with the shortlisted `keywords` to see existing tags (works with the Keywords Color screen closed).
2. Propose tag names, colors (`colorHex`, for example `#FF9500`) and assignments; get approval. Optionally validate with `validate_ai_companion_data` target `keywordsColor`.
3. Reuse matching tags; otherwise `create_keywords_color_tag` (it can assign `keywords` at creation). Assign the rest with `set_keywords_color_tags` (exact `keywords`, `tagIds` or `tagNames`, explicit `mode`: prefer `add`; `replace` overwrites all tags on those keywords). Each call needs `confirmApply: true` and changes ASO.dev data only.
4. Read back and report which keywords received which tags. Details and rename/delete rules: `keyword-coverage`.

## CSV keyword analysis

Use this mode when the user uploads a CSV of search queries/keywords for their app or a competitor.

Before analysis:

1. Identify source type: own keyword list, competitor Spy export, Search Term Rank export, tracked keywords, ad keywords, or mixed.
2. Map columns. Common columns: keyword/query, country, locale, app/package, competitor, rank, previous rank, trend, SAP/popularity, genre rank, difficulty, total apps/results, suggestions count, installs/downloads estimate, date/month, tags.
3. Normalize country/locale codes, keyword casing, whitespace, duplicates, missing popularity/rank values, and date/month fields.
4. Remove duplicate records using the grain of the export. Retain distinct dates, competitors, ad groups and match sources even when the query text repeats.
5. Segment by source, country, locale, competitor, rank bucket, popularity bucket, difficulty bucket, trend, and branded/non-branded intent.

Analyze for:

- Highest-priority opportunities: relevant, enough popularity, feasible difficulty, weak or missing current rank.
- Defensive keywords: current strong ranks to protect.
- Competitor gaps: separate measured organic rank gaps from observed competitor ads. An ad observation alone cannot establish organic rank or confirm another advertiser’s absence.
- Long-tail clusters: lower popularity but high relevance and conversion intent.
- Seasonal/trending terms: rising trend or month-specific Search Term Rank patterns.
- Avoid terms: competitor trademarks, irrelevant high-popularity queries, policy-sensitive terms, misleading intent.

CSV output should include counts, buckets, and a clean recommended target set. Do not paste the full raw CSV unless the user asks.

## Prioritization

Exclude misleading or disallowed terms first. Compare product fit, measured ranks, local demand, feasibility and intent. Retain uncertainty when a metric is missing. If the brief requires a numeric score, document common scales, weights and handling of unavailable inputs before comparing terms.

Use latest SAP for current demand. If an anomalous reading affects the decision, compare dated history or the separately priced historical average and label each measure.

## Output

```md
# Keyword Research

App:
Country:
Locale:
Category/genre:
Sources:
CSV source:

## Keyword clusters
| Cluster | User intent | Keywords | Notes |
|---|---|---|---|

## CSV summary
| Segment | Keywords | Avg popularity | Rank coverage | Notes |
|---|---:|---:|---|---|

## Opportunities
| Keyword | Intent | SAP/popularity | Difficulty | Rank and date | In own fields | Competitors | Class | Decision |
|---|---|---:|---:|---:|---|---|---|---|

## Avoid
| Keyword | Reason |
|---|---|

## Recommended target set
- Primary:
- Secondary:
- Long-tail:
- Track first:

## Next action
- Add to tracked list:
- Color tags (tag -> keywords):
- Send to `keyword-coverage`:
- Send to `metadata-editor`:
- Use in CPP/PPO or Apple Ads:
```

## Rules

- Do not assume CSV columns; map them first.
- Do not invent SAP, rank, difficulty, total app count, or search volume.
- Do not recommend competitor trademarks in metadata.
- Always specify country and locale; keyword value is market-specific.
- Treat monthly Search Term Rank Report data as trend/research input, not a fast A/B testing signal.
