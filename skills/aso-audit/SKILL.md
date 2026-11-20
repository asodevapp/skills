---
name: aso-audit
description: "Use when the user wants a full ASO audit, a health check, or asks to check their app and suggest improvements: metadata, keyword coverage, cross-localization, screenshots, reviews, ratings, update history, In-App Events, IAP/subscriptions, CPP/PPO, competitors, rankings, category rank, or ASO.dev ASO Check interpretation. Collects live listing data through ASO.dev Companion MCP and rank data through ASO.dev Data MCP when connected."
metadata:
  version: 1.1.0
---

# ASO Audit

Run a practical ASO health check across discoverability, conversion, localization, reputation, monetization surfaces, and competitive context.

## ASO.dev surfaces

Use these ASO.dev concepts when data is available from the user, MCP, exports, screenshots, or future API:

- App Info: title/subtitle length, screenshots/video counters, in-app events, IAP/subscriptions, ratings/reviews, category rank, keyword ranking overview, competitors.
- ASO Check: metadata and cross-localization quality across App Store locales.
- Global App Overview and App Clash: compare localization, screenshots, ratings, and keyword distribution across apps/locales.
- Changelog/Timeline: connect metadata, screenshot, icon, release, and keyword changes to performance changes.
- Measurements: correlate downloads, page views, revenue, retention, ratings, and releases.

## Data collection with ASO.dev MCP

When the servers are connected, collect evidence in this order. Companion MCP calls are free; Data MCP calls spend credits, so state the estimate first.

| Area | Server | Tool | Notes |
|---|---|---|---|
| Listing in every locale | Companion | `get_editor_data` (`asoOnly: false`), `get_google_editor_data` | current text, editor validation errors |
| Cross-locale repeats and limits | Companion | `validate_ai_companion_data` (`appMetadata`) | duplicate words across locales indexed together |
| Screenshots and previews | Companion | `get_apple_media_data`, `get_google_media_data` | sets per device and locale |
| Reviews | Companion | `get_reviews_data` (`badRatingOnly`, `unansweredOnly`), `get_google_reviews_data` | low-star themes, unanswered count |
| Events, IAP, subscriptions | Companion | `get_app_event_data`, `get_apple_in_app_purchases_data`, `get_apple_subscriptions_data` | discoverability surfaces |
| Ranked keywords | Data | `getAppKeywordRankingsCurrent` without keywords, `limit: 0` | own app: 3 credits per 250 keywords |
| Rank changes | Data | `getAppKeywordRankingsMovers` (`falling` and `growing`, 7 or 30 days) | own app: up to 10 credits each |
| Category rank trend | Data | `getAppRankingsHistory` (30 days) | 3 credits per 25 rows |
| Competitor listings | Data | `queryAppChartWithMeta` or `queryAppSummary` | 3 per 20 rows, or 1 per app |
| Competitor complaints | Data | `queryAppReviews` (ratings 1-2) | 9 credits per 100 reviews |

Without Data MCP, mark keyword performance `unknown` or use an export the user provides. Companion MCP never returns ranks or popularity.

## Check my app (quick mode)

For "check my app and suggest improvements", run the table above for one country, then answer in this order:

1. Five quick wins, each with evidence and the tool that produced it.
2. Drafts the user can approve: metadata (`bulk_fill`) and review replies (`fill_reviews`), validated first, filled only after approval.
3. Credits spent and what was not checked.

The built-in Companion prompt `aso-audit` adds a weighted score card; use it when the user wants a score.

## Workflow

1. Use `app-context` and `current-metadata-fetch` when this is the user's own app.
2. Use `keyword-research`, `keyword-coverage`, `competitor-analysis`, `reviews-ratings`, `screenshot-brief`, `app-analytics`, and `metadata-editor` as needed.
3. Separate current facts, missing data, assumptions, and recommendations.
4. Score areas directionally; do not imply Apple/Google will rank or feature the app because of a score.
5. Prioritize fixes by impact, confidence, effort, and ability to validate in ASO.dev.

## Directional scoring

When enough data exists, use a simple 100-point health score as an organizing device, not as a promise:

| Component | Weight | Evidence |
|---|---:|---|
| Metadata quality | 25 | Field usage, keyword placement, clarity, compliance, localization readiness |
| Ratings and reviews | 25 | Average rating, rating volume/velocity, unanswered reviews, low-star themes |
| Keyword performance | 25 | Top 10/50/100 coverage, trend, feasibility, competitor gaps |
| Conversion metrics | 25 | Impressions, product page views, downloads, conversion, creative/page changes |

If a component lacks data, mark it `unknown` and do not redistribute the score weight.

## Audit areas

| Area | What to inspect |
|---|---|
| Metadata | Title/name, subtitle/short description, keywords, descriptions, promo text, What's New |
| Keyword visibility | Current ranks, SAP/popularity, difficulty, competitors, coverage by field and locale |
| Cross-localization | Unique title/subtitle coverage, keyword distribution, local relevance |
| Creative conversion | Icon, first 3 screenshots, app previews, feature graphic, CPP/PPO variants |
| Reputation | Rating level/trend, unanswered reviews, low-star themes, response quality |
| Release/history | Update cadence, changelog, release notes, metadata changes around metric shifts |
| Monetization surfaces | IAP, subscriptions, pricing, event/IAP discoverability, paywall clarity |
| Competitive context | App Info, App Clash, Spy, competitor changelog, category rank, ad/CPP patterns |

## Output

```md
# ASO Audit

App:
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

## ASO health score
| Component | Weight | Score | Evidence | Data gaps |
|---|---:|---:|---|---|

## Findings
| Priority | Finding | Evidence | Recommended action | Skill/tool |
|---|---|---|---|---|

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
- Screenshots/CPP/PPO:
- Reviews:
- Analytics:
```

## Rules

- Do not invent rankings, ratings, revenue, downloads, or competitor data.
- Distinguish ASO.dev app data from public App Store/Google Play data.
- If the audit recommends live edits, hand off to the relevant editing skill and validate before filling.
- Treat legal, privacy, medical, financial, and subscription claims as high-risk.
