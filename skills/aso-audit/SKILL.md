---
name: aso-audit
description: "Audit App Store and Google Play listings, discoverability and conversion using store-specific metadata, keyword evidence, reviews, creative and acquisition baselines. Also use for a quick \"check my app and suggest improvements\" pass."
metadata:
  author: ASO.dev LLP
  version: 1.5.0
---

# ASO Audit

Run a practical ASO health check across discoverability, conversion, localization, reputation, monetization surfaces, and competitive context.

## ASO.dev surfaces

Resolve each store, app identity, country, language, date range and traffic source. For an app on both stores, keep two baselines. Record the version and whether each snapshot is public, owned, an editor draft or an export.

| Evidence | App Store | Google Play |
|---|---|---|
| Owned metadata and creative | Console MCP `get_editor_data` and `get_apple_media_data` | Use `get_google_editor_data` for main listing text and check the listing ID returned by `get_google_media_data` for media. Use the named Play Console listing or its export for custom text. |
| Search and competitors | Data MCP `queryAppSummary` for public metadata, `getAppKeywordRankingsMovers` for changes, `getLatestKeywordSearchResults` for a stored country/keyword snapshot and, with Pro or Marketing, `queryAppChangelog` / `queryAppTimeline` for release history. Estimate the credits for the research requested. | Play Console acquisition/search-term exports where available, localized competitor listings and dated Play search observations. Record the country, language and observation method. Apple ranks and popularity cannot measure Play demand. |
| Reputation | Console MCP `get_reviews_data` for the selected app; Data MCP `queryAppReviews` for stored public reviews | Console MCP `get_google_reviews_data` or a Play Console reviews export |
| Conversion | App Store Connect acquisition report, product page and comparable traffic source. App Store Search includes search results ads. | Play listing user impressions, clicks and CTR, or visitors and acquisitions if the export uses the older definitions. Compare like metrics for the same listing, country and traffic source. |

If the user has ASO.dev ASO Check, App Clash or Measurements exports, cite the specific observations they add. The connected tools list determines which data can be read directly. When only public evidence exists, deliver the public audit and identify the private report needed for each unresolved question.

## Data collection plan with both servers

When the servers are connected, collect evidence in this order. Console MCP calls use no Developer API credits; Data MCP calls do, so state the estimate first (prices below are a snapshot from `tools/asodev-public-api.md`).

| Area | Server | Tool | Notes |
|---|---|---|---|
| Listing in every locale | Console | `get_editor_data` (`asoOnly: false`), `get_google_editor_data` | current text, editor validation errors |
| Locales indexed in the audited storefront | Console | `get_editor_data` with `country` and `asoOnly: true` | title, subtitle and keywords of every locale that feeds that storefront |
| Cross-locale repeats and limits | Console | `validate_ai_companion_data` (`appMetadata`) | duplicate words across locales indexed together |
| Screenshots and previews | Console | `get_apple_media_data`, `get_google_media_data` | sets per device and locale |
| Reviews | Console | `get_reviews_data` (`badRatingOnly`, `unansweredOnly`), `get_google_reviews_data` | low-star themes, unanswered count |
| Events, IAP, subscriptions | Console | `get_app_event_data`, `get_apple_in_app_purchases_data`, `get_apple_subscriptions_data` | discoverability surfaces |
| Ranked keywords | Data | `getAppKeywordRankingsCurrent` without keywords, paged by `cursor_id` | own app: 3 credits per 250 keywords |
| Rank changes | Data | `getAppKeywordRankingsMovers` (`falling` and `growing`, 7 or 30 days) | own app: up to 10 credits each |
| Demand for the core terms | Data | `getKeywordPopularityMetricsLatest` for a relevant shortlist | 6 credits per term; keep `popularity_date` |
| Who holds the core terms | Data | `getCollectedKeywordSearchResults` | top 10 per term, 3 credits per 10 keyword-app slots |
| Ads on the core terms | Data | `getKeywordAdvertisers` (Marketing) | who advertised over 30 days, 30 credits per term with ads |
| Category rank trend | Data | `getAppRankingsHistory` (30 days) | 3 credits per 25 rows |
| Release history and field changes | Data | `queryAppTimeline`, `queryAppChangelog` (Pro or Marketing) | 30 credits per app (and country for timeline) |
| Past In-App Events | Data | `queryAppEventsHistory` (Pro or Marketing) | 30 credits per page |
| Competitor listings | Data | `queryAppChartWithMeta` or `queryAppSummary` | 3 per 20 rows, or 1 per app |
| Competitor complaints | Data | `queryAppReviews` (ratings 1-2) | 9 credits per 100 reviews |

Without Data MCP, mark keyword performance `unknown` or use an export the user provides. Console MCP never returns ranks or popularity.

## Join the two servers on the metadata

The core of an App Store audit is one table per storefront that puts the owned fields beside their market result. Build it before scoring.

1. From Console MCP `get_editor_data` (`asoOnly: true`, the storefront as `country`), list every token in the title, subtitle and keyword field of each locale indexed in the storefront, with its field and locale.
2. From Data MCP, take the app's ranked terms (`getAppKeywordRankingsCurrent` without `keywords`) and check the field terms that are missing from that set (the same tool with `keywords`). Attach each rank with its date, and `getKeywordPopularityMetricsLatest` for the shortlist.
3. Classify each term. Record the field, rank and date behind every class.

| Term state | Meaning | Hand-off |
|---|---|---|
| In a field, top 10 | Working. Protect in any rewrite | `metadata-editor` |
| In a field, ranked lower | Relevant but weakly placed | `keyword-coverage` |
| In a field, checked and unranked | Space without a result so far | `keyword-coverage` |
| Ranked, in no field | Ranking through other tokens | `keyword-research` |
| Relevant, in no field, unranked | Gap | `keyword-research` |
| Repeated across fields or locales of the storefront | Wasted space | `metadata-validation` |

For Google Play, build the same table from `get_google_editor_data` and the Play Console search-term report, and leave the rank columns unknown.

## Grade the evidence

Give every finding one grade, so the reader knows what it rests on.

- **Measured.** A first-party report, or a Data MCP row with its storefront and date.
- **Observed.** A dated public snapshot or a sampled report: a store page, a results page, an ad sighting.
- **Inferred.** A hypothesis drawn from the above, with the observation that would test it.

## Diagnose where growth is lost

Use the comparison to decide which area to inspect first. Each row is a direction to check, not a proven cause.

| Observation in comparable periods | Area | Check next |
|---|---|---|
| Few non-brand terms in the top 10, or many relevant terms unranked | Visibility | Field coverage of those terms, then `keyword-coverage` |
| Tracked ranks fell after a listing release | Metadata change | Tokens removed or moved in that release, and `getAppKeywordRankingsHistory` around its date |
| Ranks held but search impressions fell | Demand or mix | Popularity of the core terms, seasonality, Apple Ads coverage, storefront mix in the acquisition report |
| Impressions held but conversion fell | Product page | Rating and new low-star themes, creative changes, competitors shown in the same results |
| Conversion differs sharply between storefronts | Localization | Locale completeness, untranslated fields and screenshots for the weak storefront |
| Category rank fell while keyword ranks held | Browse traffic | Chart history, and the end dates of featuring or campaigns |
| Rating fell after a version | Product quality | Review themes by version (`queryAppReviews` with `versions`, or the Console review lists) |

## Check my app (quick mode)

For "check my app and suggest improvements", run the data collection plan and the metadata join above for one store and one country, then answer in this order:

1. Five quick wins, each with evidence and the tool that produced it.
2. Drafts the user can approve: metadata (`bulk_fill` or `bulk_fill_google`) and review replies (`fill_reviews` or `fill_google_reviews`), validated first and filled only after approval.
3. Credits spent and what was not checked.

The Console MCP built-in prompt `aso-audit` adds a score card; use it when the user wants a score, with the scoring rules below.

## Workflow

1. Confirm the selected app and market. The Console MCP built-in `aso-audit` prompt can start an audit when advertised. Use the evidence above even if optional companion skills are unavailable.
2. Use `keyword-research`, `keyword-coverage`, `competitor-analysis`, `reviews-ratings`, `screenshot-brief`, `app-analytics`, and `metadata-editor` as needed. Each companion skill has an `ASO analysis` section with the checks for its surface (see the map below).
3. Separate current facts, missing data, assumptions, and recommendations. Grade each finding as measured, observed or inferred.
4. Rate each area from the observed evidence. Mark missing inputs and explain how they affect the conclusion.
5. Prioritize fixes by impact, confidence, effort, and ability to validate in ASO.dev.

## Directional scoring

Give each store its own qualitative scorecard. If the user wants a numeric health score, agree or state the scoring rubric and thresholds. The following example assigns equal weights:

| Component | Weight | Evidence |
|---|---:|---|
| Metadata quality | 25 | Field usage, keyword placement, clarity, compliance, localization readiness |
| Ratings and reviews | 25 | Average rating, rating volume/velocity, unanswered reviews, low-star themes |
| Keyword performance | 25 | Top 10/50/100 coverage, trend, feasibility, competitor gaps |
| Conversion metrics | 25 | Impressions, product page views, downloads, conversion, creative/page changes |

If a component lacks data, mark it `unknown`. Report observed points out of the assessed weight (e.g. 32/50 with two components unknown). A total out of 100 requires all four components.

## Audit areas

| Area | What to inspect |
|---|---|
| Metadata | Title/name, subtitle/short description, keywords, descriptions, promo text, What's New |
| Keyword visibility | Apple ranks and SAP by storefront; Play query evidence by country and source, with unsupported metrics left unknown |
| Localization | Apple name/subtitle/keywords and country-to-locale coverage; Play localized title, short/full descriptions and graphic assets, with custom listing targeting when applicable |
| Creative conversion | Icon, first 3 screenshots, app previews, Play feature graphic and store listing experiments, Apple CPP/PPO variants |
| Reputation | Rating level/trend, unanswered reviews, low-star themes, response quality |
| Release/history | Update cadence, changelog, release notes, metadata changes around metric shifts (`queryAppTimeline`, `queryAppChangelog`) |
| Monetization surfaces | IAP, subscriptions, pricing, event/IAP discoverability, paywall clarity |
| Competitive context | App Info, App Clash, Spy, competitor changelog (`queryAppChangelog`), category rank, ad/CPP patterns |
| Live surfaces | Apple In-App Events, Play promotional content, featuring history, seasonal changes and their restore dates |
| Paid and organic overlap | Apple Ads coverage of the terms the app already ranks for, competitor ads on the brand term |
| Availability and price | Territories sold against locales published, price or trial claims in the copy against the configured products |
| Technical quality | TestFlight feedback (`get_beta_feedback_data`), crash themes in reviews, Android vitals in Play Console |

## Where each area's analysis lives

| Area | Skills |
|---|---|
| Field-level metadata diagnosis | `metadata-editor`, `metadata-validation`, `current-metadata-fetch` |
| Keywords | `keyword-research`, `keyword-coverage` |
| Localization and markets | `localization-cross-localization`, `aso-market-entry` |
| Creative | `screenshot-brief`, `app-icon-generator`, `cpp-ppo-pages`, `google-play-listing-experiments` |
| Reputation | `reviews-ratings`, `review-replies` |
| Performance | `app-analytics` |
| Competitors | `competitor-analysis`, `apple-search-ads-intelligence` |
| Live surfaces | `in-app-events`, `google-play-promotional-content`, `featuring-nomination`, `seasonal-calendar` |
| Monetization surfaces | `in-app-purchases`, `in-app-subscriptions`, `monetization-strategy`, `pricing-availability`, `subscription-lifecycle` |
| Paid search | `apple-ads-campaign-planning`, `apple-ads-performance` |
| Google Play | `android-aso` |
| Servers and reports | `app-store-connect-mcp`, `asodev-data-mcp`, `asodev-public-api` |

Run only the areas the question needs. When a companion skill is not installed, use the evidence table at the top of this skill.

## Output

```md
# ASO Audit

Store and app ID:
Version or draft:
Observation dates:
Country:
Locale:
Data sources:

## Executive summary
- Biggest growth blocker:
- Highest-confidence fix:
- Data missing:

## Scorecard
| Area | Score | Evidence | Priority |
|---|---:|---|---|

## ASO health score (when numeric scoring is requested)
| Component | Weight | Score | Evidence | Data gaps |
|---|---:|---:|---|---|

## Findings
| Priority | Finding | Evidence (source, scope, date) | Grade | Recommended action | Skill/tool |
|---|---|---|---|---|---|

## Metadata and rank table
| Term | Locale and field | Rank and date | Popularity | State | Action |
|---|---|---:|---:|---|---|

## Proposed metadata changes
| Store | Locale | Field | Current | Proposed | Length and unit | Evidence |
|---|---|---|---|---|---:|---|

## Quick wins
1.
2.
3.

## 30-day plan
| Week | Action | Owner/input needed | Validation metric |
|---|---|---|---|

## Hand-offs
- Metadata:
- Keywords:
- Creative tests (Apple PPO or Play store listing experiments):
- Reviews:
- Analytics:

## Sources and spend
- Console MCP reads (tool, locale or scope, draft or saved):
- Data MCP calls (tool, storefront, dates), credits charged and balance after:
- Not checked:
```

## Rules

- Do not invent rankings, ratings, revenue, downloads, or competitor data.
- Distinguish ASO.dev app data from public App Store/Google Play data.
- If the audit recommends live edits, hand off to the relevant editing skill and validate before filling.
- Treat legal, privacy, medical, financial, and subscription claims as high-risk.
