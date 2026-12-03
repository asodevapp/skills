---
name: asodev-data-mcp
description: "Use ASO.dev Data MCP for App Store keyword movements, organic search, popularity, charts, public app details and reviews, project tracking lists, or a credit-bounded ASO report. Also use to connect a client to the remote server."
metadata:
  version: 1.2.1
---

# ASO.dev Data MCP

Connect to `https://mcp.aso.dev/mcp` over Streamable HTTP. The service name is `aso-dev-api`. Access requires a paid Pro or Marketing seat with Developer API access. Supported clients can sign in using OAuth, confirmed in the ASO.dev app. Key-based clients send a Developer API key in `X-API-Key`, sourced from a secret store or environment. Keep keys and sign-in codes out of chat. Select the offered tools in the current session and inspect their input schemas. Tool names match Developer API operation IDs. [Connection instructions](https://aso.dev/tools/mcp/)

Repository references: `tools/aso-dev-data-mcp.md` (server, tool selection, client setup) and `tools/asodev-public-api.md` (operations, price snapshot, errors). Before planning calls, confirm the client lists `aso-dev-api` tools. If it does not, say that Data MCP is not connected, point to the setup, and offer an ASO.dev export or the REST API. Never fabricate ranks, popularity or chart positions.

## Select data for the question

| Question | Calls and interpretation |
|---|---|
| Which US terms fell last week? | Use `getAppKeywordRankingsMovers` with the App Store `app_id`, `country: "US"`, `platform: "ios"`, `period_days: 7`, `direction: "falling"` and a bounded `limit`. The default delta compares yesterday UTC with the day seven days earlier. Terms missing a boundary drop out. For specific lost terms inspect history. |
| Which terms should we target? | Use `getAppKeywordRankingsCurrent` without keywords for a page of the app’s stored ranked keywords, or pass `keywords` for a shortlist. Current covers yesterday and today UTC. Use the history operation to specify comparison dates. Check `getKeywordPopularityMetricsLatest` with `term` and `country` for shortlisted terms. SAP measures relative Apple search popularity. Difficulty, downloads and exact search volumes need separate evidence. |
| Which apps appear for a query? | Use `getLatestKeywordSearchResults` for the latest stored result from today or yesterday UTC, or `getLiveKeywordSearchResults` for a direct Apple lookup. Both take `keyword`: omit `app_id` for the organic result page, supply it for the selected app’s rank. Neither returns a per-result observation timestamp. For stored top-ten apps across terms use `getCollectedKeywordSearchResults` with `keywords` and retain each term’s `last_updated` when present. Its optional `app_id` scopes access. |
| What changed around a release? | Use `getAppKeywordRankingsHistory` with `app_ids`, `keywords`, `country`, `platform: "ios"` and inclusive `date_from` / `date_to` (up to five apps, 100 terms and 60 days per request). Match days before/after and report observed ranks, checked-but-unranked days and missing days separately. Use first-party analytics for conversion or installs. |
| How did we perform in a category? | `queryAppChart` reads a daily chart. `getAppChartHourlyHistory` can narrow hourly snapshots to `app_ids`. Specify chart type, category, country and platform. `getAppRankingsCurrent` and `getAppRankingsHistory` follow an app across categories. Keep chart position separate from keyword rank. |
| What do customers say about another app? | Use `queryAppSummary` for stored public details or `getAppDetailsLive` to refresh from Apple. `queryAppReviews` filters by `countries`, `ratings`, `versions`, reply status or dates. Show the matching total, number of reviews analyzed and observation window. Public summaries omit the private keyword field. |
| What are we tracking? | Resolve the project via `getProjects` and `getProjectApps` if unknown. Read `getKeywordLists` for the intended project, iOS app and country. Its rows are tracking configuration. To add or remove requested terms use `updateKeywordList` with `add_keywords` / `remove_keywords`. Use `replaceKeywordList` only for an explicitly requested complete replacement and `deleteKeywordListEntry` only for the intended tracking ID. Verify the resulting list after a change. |

For charts, use `getSupportedCountries` for storefronts and `getSupportedAppCategories` for category IDs. Choose `queryAppChartWithMeta` when the comparison needs app details, `getAppChartHourly` for the latest hourly snapshot (it may refresh from Apple) or `getAppChartLive` for a fresh lookup. For search popularity questions spanning time, `getKeywordPopularityMetricsAverage` returns a historical average with its own coverage and price. Label that figure separately from latest SAP. For older integrations using `getAppKeywordRankings`, choose its current or history counterpart when writing a new report.

Keyword ranks, popularity, search and tracked terms cover the iPhone App Store. Check `getSupportedKeywordCountries` for a new market. Stored app summaries, charts and category ranks also support `ipad` and `mac`. `getProjectApps` can identify Google Play apps in the account. Play keyword, chart, review and acquisition data cannot be queried through these Apple data tools. For the selected Play app, read listings or reviews through **ASO.dev Console MCP**. Use a dated Google Play Console export for search terms or acquisition performance.

For Apple Ads analysis, use organic ranks and search popularity as context for the same term and storefront. Get advertiser spend, taps, attributed installs and bid settings from the advertiser's Apple Ads data. Competitor ad observations and slot-specific Share of Voice come from ASO.dev Ads Intelligence reports. Neither a paid auction nor its winner can be recovered from an organic results page.

## ASO analysis from the returned rows

Derive these measures from the rows. None of them is a traffic or download estimate. State the app ID, storefront, `platform: "ios"`, observation dates, number of distinct terms and credits charged.

| Measure | How to compute | Read it as |
|---|---|---|
| Rank distribution | From `getAppKeywordRankingsCurrent` without `keywords`, count distinct terms per rank bucket (default 1–3, 4–10, 11–50, deeper). Report `selection.total_keywords` and `selection.is_limited` | Breadth of visibility. Compare buckets between two dated runs |
| Brand and non-brand split | Tag terms that contain the app's brand tokens | Non-brand terms in the top 10 show discovery beyond people who already know the app |
| Momentum | `getAppKeywordRankingsMovers` for `growing` and `falling` with the same `period_days` and `limit` | Direction among terms ranked on both boundary days. Newly gained or fully lost terms need current or history rows |
| Demand context | `getKeywordPopularityMetricsLatest` for a relevant shortlist | Relative popularity per term. Do not add scores together or convert them to searches |
| Share of top-ten slots | `getCollectedKeywordSearchResults` for a fixed term set. Divide each app's appearances by the slots returned | A sample share for that term set and date |
| Category position | `getAppRankingsHistory` for the same dates | Chart trend beside the keyword trend, kept as a separate series |
| Rank change around a release | `getAppKeywordRankingsHistory` for matched days before and after | Observed, checked-but-unranked and missing days, counted separately |

Then connect the result to the metadata. Read the owned fields with ASO.dev Console MCP `get_editor_data` (`asoOnly: true`, the same storefront through `country`) and mark each term as present in the title, subtitle or keyword field, or absent. A ranked term missing from the fields and a field term with no rank are both findings for `keyword-coverage` or `metadata-editor`. For a competitor, `queryAppSummary` shows the public title and subtitle only.

## Work within the requested budget

- `getAccountUsage` is free. For a multi-call report, use `dry_run: true` with the actual arguments to estimate the upper reservation. Respect the remaining budget including discovery, pages and follow-up calls. A dry run returns an estimate. Check the actual call for observations, input errors or a completed list change.
- As reference points, a stored summary costs 1 credit, latest popularity 6 per term, a live search 15, and average popularity 60. Prefer the source the question needs. Current estimates and caps govern execution. Sum actual `meta.usage.credits_charged` and keep `meta.request_id` for traceability. [Prices and limits](https://aso.dev/tools/mcp/#credits-and-estimates)
- For current rankings with `keywords` omitted, read `meta.pagination.has_more`. Advance `offset` by the page limit and pass the same `cursor_id` from `meta.pagination` with unchanged dimensions. Pages count keyword-date rows. Count distinct terms across pages and inspect `selection.is_limited` / `selection.total_keywords` for selection coverage. An explicit shortlist has no cursor pagination. Request `all_keywords: true` only when full coverage is needed and budgeted.
- OAuth grants for list changes and spending additional credits are separate. On a missing grant, return the requested diff or already collected rows. If rate-limited, respect `Retry-After`; if the balance or monthly cap is reached, stop paid calls.
- Errors: `401` means a missing or revoked key, or a key not sent in `X-API-Key`. `no_data_rate_limit_exceeded` means too many empty calls: fix countries, IDs or terms before retrying. For `500`, report `meta.request_id`.
- Data MCP is for interactive questions. For scheduled or unattended reports, recommend the REST API (`asodev-public-api`).

Collected top-ten results page apps **within each term**. Keep the first response’s `meta.request_id` as the `request_id` argument for subsequent offsets. Tracking lists use one-based `page` and `page_size`. Treat `meta.timestamp_utc` as response time.

For a research-to-editor request, identify the selected app, storefront and locale again in Console MCP. Read the actual field, show the proposed change and validate the requested draft there. A Data MCP tool cannot fill a listing, publish a reply or read a competitor’s private metadata. If no connector is available, analyze supplied exports using their dates and coverage, and identify the missing observations.
