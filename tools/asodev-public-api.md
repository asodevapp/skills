# ASO.dev Developer API and Data MCP

| Interface | Address | Use |
|---|---|---|
| Developer API | [OpenAPI contract](https://developer.aso.dev/openapi/developer-v1.json) · [REST documentation](https://developer.aso.dev/docs/) | Scripts, scheduled reports and product integrations. Resolve each operation ID to its method, path and schema here. |
| ASO.dev Data MCP | `https://mcp.aso.dev/mcp` · [Client setup and credit rules](https://aso.dev/tools/mcp/) | Remote connector for ad hoc App Store market data and tracked keywords. Inspect the connected tool catalog. The two REST connection tests are outside this catalog. |
| ASO.dev Console MCP | [Desktop setup and tool catalog](https://aso.dev/metadata/mcp-server/) | Selected project’s App Store Connect and Google Play data, draft editing and supported store operations. The app supplies the local connection details. |

The Developer API replaces the retired Partners API for external integrations. REST clients authenticate with `X-API-Key`. Data MCP supports OAuth for interactive sign-in and `X-API-Key` for key-based clients. REST and Data MCP use the same Developer API credits. Use the tools or REST methods corresponding to the requested task. Do not derive REST paths from MCP names.

## Worked REST request

For a nightly US iPhone report, estimate the cost of comparing yesterday’s ranks with those seven days earlier. Replace the app ID placeholder with the app’s numeric Apple ID. Inject the API key from the environment. Avoid verbose HTTP logging that records request headers.

```bash
curl --fail-with-body --silent --show-error \
  --header "X-API-Key: ${ASO_DEV_API_KEY}" \
  --header 'Content-Type: application/json' \
  --data '{"app_id":"<APP_STORE_ID>","country":"US","platform":"ios","direction":"falling","period_days":7,"limit":10}' \
  'https://developer.aso.dev/v1/apps/keywords/rankings/movers?dry_run=true'
```

After the estimate fits the budget, repeat without the dry-run query for observations. Store `meta.request_id`, `meta.usage.credits_charged` and the boundaries in `comparison.date_from` / `date_to`. Summarize the returned declines and `summary.matched_keywords` before the limit. If either boundary lacks a rank, that term cannot appear in this delta report; query its daily history separately.

Keyword operations use iOS storefront data. A Google Play package returned by project inventory can be used to identify the selected app in Console MCP. Play search reports, listing experiment outcomes, and campaign performance need the appropriate first-party reports.

## Full reference

Snapshot: Developer OpenAPI of 2026-12-25 (56 operations). Re-read the live OpenAPI (`https://developer.aso.dev/openapi/developer-v1.json`) before quoting parameters or prices: it is the contract and wins over this snapshot. Each operation carries its price in `x-aso-pricing` (`own_app_discount: true` marks the half price for own apps) and, when it needs Pro or Marketing, `x-aso-plan: {"minimum": "pro"}` or `{"minimum": "marketing"}`. Data MCP exposes every operation below as a tool named by its operation ID (43 tools), except the two REST connection tests `testAuth` and `testDeveloperSurface` and the `…Batch` operations, which the matching tool runs when its `app_ids`, `keywords` or `countries` list has several values; descriptions, input and output fields of every tool: https://mcp.aso.dev/mcp/tools. The Partners API was retired on 2026-11-20; do not use `partners.aso.dev` or partner endpoints.

### Access

- Base URL: `https://developer.aso.dev` (all paths start with `/v1/`). Keys, balance and per-key monthly caps: [dashboard](https://developer.aso.dev/dashboard/). Product page: [aso.dev/tools/api](https://aso.dev/tools/api/).
- Auth: `X-API-Key: <key>` header. Optional `X-Request-ID` is echoed in `meta.request_id`.
- Paid requests need an active Indie, Pro or Marketing subscription, trial, promotion or team seat; without one the API returns `402 subscription_required` and spends nothing. Free and dry-run requests stay available.
- Plan gates: Indie reads keyword rank history for the last 30 days (Pro and Marketing up to 60). The product page history operations (`queryAppDetailsHistory`, `queryAppChangelog`, `queryAppTimeline`, `queryAppEventsHistory`) and hourly charts (`getAppChartHourly`, `getAppChartHourlyHistory`) need Pro or Marketing. Apple Ads data (share of voice, ad keywords, custom product pages, advertisers and `include_ads` in live search) needs Marketing. A blocked request returns `403` (`plan_upgrade_required` or `marketing_required`) and spends nothing; dry runs are not plan-checked.
- Included credits (snapshot 2026-12-03): Indie 10,000, Pro 30,000 and Marketing 50,000 per paid seat and month; unused credits expire at the end of the period. Included credits are spent before purchased ones. Check the dashboard for current allowances.
- Each key can have a monthly credit cap in the dashboard; keys can be revoked there.
- Use is limited to the team's internal workflows. Reselling data or building a competing service is not allowed (`https://aso.dev/api-terms/`).
- Never put a real key in skill files, project context, README examples, commits or chat. Use `ASO_DEV_API_KEY` from the environment.

### Limits

| Limit | Value |
|---|---|
| All requests, including dry runs | 1,500 per minute per key (about 25 per second on average); no daily request limit, credits limit the volume |
| Live Apple lookups (`getAppDetailsLive`, `getAppChartLive`, `getLiveKeywordSearchResults`) | 150 per minute per account and operation |
| Dry runs (`dry_run=true`) | additional 1 per 3 seconds |
| No-data guard | after more than 200 data requests in 900 s, a no-data share above 80% blocks the key until `blocked_until_utc` |
| Key monthly cap | set in the dashboard |

The windows are fixed, not sliding. Operations that wait for Apple (`getAppChartLive`, `getAppChartHourly`, `queryAppChartWithMeta`) have a 10-minute request timeout.

### Billing model

- Every operation supports `dry_run=true` (query parameter, also for POST): it returns the estimate without reading data. `getAccountUsage` is free and shows the remaining balance.
- Before running, the API reserves the upper estimate; the balance and the key cap must cover it. Unused credits are refunded.
- Empty results cost 0. In rank history, a checked observation with no rank is billable.
- Keyword rank operations and `getAppAdsShareOfVoice` cost half for apps in the key owner's active projects (non-manual apps). Other Apple Ads operations have no own-app discount.
- `meta.usage` in every response: `credits_spent`, `credits_charged`, `balance_after`, `status` (`charged`, `tracked`, `dry_run`, `no_data`, `not_billable`, `duplicate`), `billing_unit`, `units`, `pricing_policy_version`.

### Errors

Errors use `application/problem+json` with `error_code` and `request_id`.

| Status | `error_code` | Action |
|---|---|---|
| 400 | validation problem details | fix the listed fields |
| 401 | `unauthorized` | missing, invalid or revoked `X-API-Key` |
| 402 | `insufficient_credits` | check balance; do not retry |
| 402 | `subscription_required` | no active Indie, Pro or Marketing plan, trial, promotion or team seat; do not retry |
| 403 | `plan_upgrade_required` | Indie key: rank history older than 30 days or a Pro-only operation (product page history, hourly charts); the detail names the earliest allowed date |
| 403 | `marketing_required` | `include_ads` or an Apple Ads operation without Marketing |
| 403 | `ads_sov_keyword_limit` | the share of voice list is full; propose keywords to remove |
| 429 | `ads_sov_daily_additions_limit` | more additions in a UTC day than the list has places; wait until 00:00 UTC (`Retry-After`) |
| 403 | operation-specific | operation or data scope not allowed for this key |
| 429 | `operation_quota_exceeded`, `no_data_rate_limit_exceeded`, `api_key_credit_limit_exceeded` | wait for `Retry-After`; the body names `quota_scope`, `quota_limit_type`, `quota_limit`, `quota_window_seconds`. A reached key monthly cap needs a higher cap in the dashboard |
| 500 | `internal_server_error` | retry later; report `request_id` to support@aso.dev |
| 503 | `credit_ledger_unavailable`, `public_api_storage_unavailable`, `live_data_unavailable` | temporary; retry with backoff after `Retry-After` |

### Operations

Use two-letter country codes (`US`). Keyword operations support `platform: ios` only. Charts, category ranks and stored app summaries accept `ios`, `ipad`, `mac`. App IDs accept the numeric id, an `id` prefix or an App Store URL where noted in the schema.

| Operation | Method and path | Returns | Credits |
|---|---|---|---|
| `getAppKeywordRankingsMovers` | `POST /v1/apps/keywords/rankings/movers` | keywords where an app grew or fell over 1/7/14/30 days ending yesterday UTC | `ceil(n * 2 / 5)` for n returned keywords; half for own apps |
| `getAppKeywordRankingsCurrent` | `POST /v1/apps/keywords/rankings/current` | yesterday and today ranks for listed keywords; without `keywords` (Ranked Keywords), pages of the app's stored keyword rows (`offset` + `meta.pagination.cursor_id`). By default the keywords of the ASO.dev Keywords table over the last 7 days (up to 20,000 best positions, 20,000 largest growth and 20,000 largest decline); `all_keywords: true` for every stored keyword | 2.6 per keyword with data; without keywords 6 per 250 keywords; half for own apps |
| `getAppKeywordRankingsHistory` | `POST /v1/apps/keywords/rankings/history` | daily ranks for app and keyword pairs, up to 60 days (Indie: `date_from` within the last 30 days) | 12 per pair with data; half for own apps |
| `getAppKeywordRankingsCurrentBatch` | `POST /v1/apps/keywords/rankings/current/batch` | current ranks of named keywords for up to 5 apps, 100 keywords and 10 countries, up to 500 combinations; for `all_keywords` use the single read | `ceil(2.6 * keywords with data)` per app and country; half for own apps |
| `getAppKeywordRankingsHistoryBatch` | `POST /v1/apps/keywords/rankings/history/batch` | daily ranks for up to 500 app-keyword-country combinations grouped by country, up to 60 days | 12 per app, keyword and country with data; half for own apps |
| `getAppKeywordRankingsMoversBatch` | `POST /v1/apps/keywords/rankings/movers/batch` | growing or falling keywords for up to 500 combinations; `limit` per app and country | `ceil(n * 2 / 5)` per app and country; half for own apps |
| `getAppKeywordRankings` | `POST /v1/apps/keywords/rankings/query` | deprecated. One app and country, up to 100 distinct normalized keywords. At most one row per keyword per day, sorted by keyword then date, with no pagination | current ranks cost `ceil(2.6 * keywords with data)`. History costs 12 per keyword with data for the full range. Half price for own apps |
| `getLiveKeywordSearchResults` | `POST /v1/keywords/search-results/live` | live Apple results for one keyword, or one app's rank with `app_id`. `include_ads: true` (Marketing, full page only) adds `sponsored_results`, the Apple Search Ads above the organic results | 6; 36 with `include_ads` (6 when the page has no ads) |
| `getLatestKeywordSearchResults` | `POST /v1/keywords/search-results/latest` | latest stored results page (up to 200 apps) or one app's rank | 3 |
| `getCollectedKeywordSearchResults` | `POST /v1/keywords/search-results/collected` | top 10 organic apps for several keywords from a stored collection | 3 per 10 keyword-app slots |
| `getLatestKeywordSearchResultsBatch` | `POST /v1/keywords/search-results/latest/batch` | latest stored pages for up to 100 keyword-country pairs (up to 2,000 organic rows and 200 app cards in total); a pair without a stored page is searched live at the same price | 3 + 3 per started 50 app cards, per keyword and country |
| `getCollectedKeywordSearchResultsBatch` | `POST /v1/keywords/search-results/collected/batch` | collected top apps for up to 100 keyword-country combinations; continue a page with the single operation and `meta.request_id` | `3 * ceil(keywords * limit / 10)` per country with data |
| `getKeywordSuggestions` | `POST /v1/keywords/suggestions` | App Store autocomplete suggestions for up to 100 seed-country pairs | 3 per seed and country with results |
| `getKeywordGuidedSearch` | `POST /v1/keywords/guided-search` | App Store Guided Search refinements for up to 100 seed-country pairs | 3 per seed and country with results |
| `getKeywordPopularityMetricsLatest` | `GET /v1/keywords/metrics/popularity/latest?term=&country=` | latest Apple search popularity | 6 |
| `getKeywordPopularityMetricsAverage` | `GET /v1/keywords/metrics/popularity/average?term=&country=` | average since 2025-09-01, excluding 5s recorded from 2025-09-29 | 60 |
| `getKeywordPopularityMetricsLatestBatch` | `POST /v1/keywords/metrics/popularity/latest/batch` | latest popularity for up to 100 keyword-country pairs | 6 per pair with data |
| `getKeywordPopularityMetricsAverageBatch` | `POST /v1/keywords/metrics/popularity/average/batch` | average popularity for up to 100 pairs, with the number of checks behind each average | 60 per pair with data |
| `getAppAdsShareOfVoice` | `POST /v1/apps/ads/sov/query` | one app's share in the first and the second ad place for up to 200 tracked keywords, one total per range of up to 90 days (Marketing) | 20 per keyword with status `ready`; half for own apps |
| `getKeywordAdsShareOfVoice` | `POST /v1/keywords/ads/sov/query` | every advertiser of up to 200 tracked keywords with shares and observations in both places; `limit` shortens the answer at the same price (Marketing) | 100 per keyword with status `ready` |
| `getAdsSovKeywordList` | `POST /v1/ads/sov/keyword-lists` | share of voice tracking list of a project with statuses, tracking start and account limits (Marketing) | 1 |
| `updateAdsSovKeywordList` | `PATCH /v1/ads/sov/keyword-lists` | adds or removes up to 200 tracked keywords each in one country, whole or not at all (Marketing, write) | 1 |
| `getAppAdKeywords` | `POST /v1/apps/ads/keywords/query` | keywords where any app showed search ads over the last 7, 30, 60 or 90 complete days: a plain list, the most observed first, with `total_keywords` (Marketing) | 100 per started 1,000 returned keywords, up to 5,000 |
| `getAppAdCustomProductPages` | `POST /v1/apps/ads/cpp/query` | custom product pages seen in an app's search ads: `cpp_id`, dates, `keywords_count`, promotional text, screenshots, videos (Marketing) | 150 per app and country with pages |
| `getAppAdCustomProductPageKeywords` | `POST /v1/apps/ads/cpp/keywords/query` | keywords where the app showed one custom product page (`cpp_id`) (Marketing) | 100 per started 1,000 returned keywords, up to 5,000 |
| `getKeywordAdvertisers` | `POST /v1/keywords/ads/advertisers/query` | apps that advertised on up to 200 keywords, tracked or not, with days seen in each ad place; up to 100 apps per keyword (Marketing) | 30 per keyword with ads |
| `queryAppChart` | `POST /v1/apps/charts/query` | stored daily category chart, up to 500 | 4 per 200 rows, max 6 |
| `queryAppChartWithMeta` | `POST /v1/apps/charts/query-with-meta` | daily chart with title, subtitle, description, IAPs, rating | 3 per 20 rows |
| `getAppChartLive` | `POST /v1/apps/charts/live` | current chart from Apple (grossing up to 200) | 6 per non-empty response |
| `getAppChartHourly` | `POST /v1/apps/charts/hourly` | snapshot no older than one hour (Pro or Marketing) | 5 per 200 rows |
| `getAppChartHourlyHistory` | `POST /v1/apps/charts/hourly/history` | hourly snapshots up to 31 days, filter by `app_ids`, `max_rank` (Pro or Marketing) | 1 per 40 returned rows, rounded up once per page. Empty pages are free |
| `getAppRankingsCurrent` | `POST /v1/apps/rankings/current` | an app's latest category ranks | 6 per non-empty response |
| `getAppRankingsHistory` | `POST /v1/apps/rankings/history` | category ranks up to 180 days, from 2024-09-15 | 3 per 25 rows |
| `getAppRankingsCurrentBatch` | `POST /v1/apps/rankings/current/batch` | current category ranks of up to 10 apps; `limit` and `offset` per app | 6 per app with data |
| `getAppRankingsHistoryBatch` | `POST /v1/apps/rankings/history/batch` | category rank history of up to 10 apps, up to 180 days | 3 per 25 rows per app |
| `queryAppSummary` | `POST /v1/apps/details/summary` | public product page of one app in one storefront and optional `lang`: title, subtitle, description, release notes, ratings, price, IAPs, version history, screenshots and video previews, chart positions, privacy, accessibility, current and upcoming In-App Events, page reviews. Stored data older than 14 days or missing is fetched from Apple (`data.source: live`) at the same price | 1 |
| `queryAppSummaryBatch` | `POST /v1/apps/details/summary/batch` | stored summaries for up to 20 apps, 10 countries and 20 combinations | 1 per app and country with data |
| `getAppDetailsLive` | `POST /v1/apps/details/live` | Fetch one App Store page from Apple by `app_id`, `country` and optional `lang`. The `data` object includes title, subtitle, description, version, release notes, price, ratings and screenshots. A delisted app may return its last page with `source=stored` and `removed_from_store=true` | 9 including a delisted app's stored page. No data costs 0 |
| `queryAppDetailsHistory` | `POST /v1/apps/details/history` | stored product page of each release of up to 5 apps in one storefront language, newest first, with promotional text (Pro or Marketing) | 30 per app with data, up to 20 releases |
| `queryAppChangelog` | `POST /v1/apps/changelog` | fields that changed between consecutive releases of up to 5 apps: title, subtitle, promotional text, description, icon, screenshots, videos, price, IAPs, languages and more (Pro or Marketing) | 30 per app with changes, up to 20 releases |
| `queryAppTimeline` | `POST /v1/apps/timeline` | releases of up to 5 apps in up to 10 storefronts: version, release date, first and last observation, title, subtitle, icon, release notes (Pro or Marketing) | 30 per app and country with data, up to 100 releases |
| `queryAppEventsHistory` | `POST /v1/apps/events/history` | ended In-App Events of one app in one storefront, latest start first, paged by `limit`/`offset` (Pro or Marketing) | 30 per non-empty page of up to 100 events |
| `queryAppReviews` | `POST /v1/apps/reviews/query` | stored App Store reviews of any app, filters for country, rating, version, text, reply, dates | 9 per 100 reviews |
| `getProjects` | `GET /v1/projects` | active projects of the key owner | 1 |
| `getProjectApps` | `GET /v1/projects/{project_id}/apps` | apps of a project, including Google Play packages (inventory only) | 1 |
| `getKeywordLists` | `POST /v1/keyword-lists` | tracked keywords of a project, app, country, platform | 1 |
| `getKeywordListsBatch` | `POST /v1/keyword-lists/batch` | tracked keywords of one project app in up to 10 countries; `page` and `page_size` per country | 1 per non-empty country |
| `replaceKeywordList` | `PUT /v1/keyword-lists` | replaces the tracked list (write, destructive) | 1 |
| `updateKeywordList` | `PATCH /v1/keyword-lists` | adds or removes tracked keywords (write) | 1 |
| `deleteKeywordListEntry` | `DELETE /v1/keyword-lists/{tracking_id}` | deletes one entry, idempotent (write) | 1 |
| `getAccountUsage` | `GET /v1/account/usage` | balance, usage and caps | free |
| `getSupportedCountries` | `GET /v1/dictionaries/countries` | App Store countries for app and chart operations | 1 |
| `getSupportedKeywordCountries` | `GET /v1/dictionaries/keywords/countries` | countries with keyword data | 1 |
| `getSupportedAppCategories` | `GET /v1/dictionaries/app-categories` | category ids, for example 6014 Games | 1 |
| `testAuth` | `GET /v1/auth/test` | key check | 1 |
| `testDeveloperSurface` | `GET /v1/developer/test` | Developer API access check | 1 |

Keyword list writes change tracking configuration only; they do not fetch fresh ranks.

Product page history covers the original product page that ASO.dev observed: one release is the first iOS version on the page, described by its latest observation; `date_from` / `date_to` filter by observation date. These operations never return custom product pages, product page test treatments, ad creatives or Asset Library placements (pages seen in search ads come from `getAppAdCustomProductPages`), and the private keyword field is not public. Apple's rating is cumulative per storefront, not per version.

### Apple Ads data

- **Places.** The first place is the ad above the first organic result, the second is the ad after it (Ads 1 and Ads 2 in the ASO.dev app). They are always reported separately.
- **Share of voice needs tracking.** Only keywords in the project's share of voice list are answered. Data opens one hour after a keyword is added and never covers the time before that. Statuses: `ready` (charged, also with a share of 0), `collecting`, `not_tracked`, `no_data` (free).
- **Observations.** ASO.dev checks a tracked keyword about every 7 minutes, with and without ad personalization, up to about 410 observations a day. `total_observations` of the first place includes searches without ads (`no_ads_observations`); the second place counts only searches that showed a second ad.
- **No days in the answer.** One request returns one total for its range. Compare periods with one request per period.
- **Limits.** 200 keywords per active Marketing subscription across all projects; each project and country entry takes a place. `limits` in the list response shows the places used and the additions left today.
- **Operations without tracking.** `getAppAdKeywords`, both custom product page operations and `getKeywordAdvertisers` read the last 7, 30, 60 or 90 complete UTC days. Most keywords are checked 1 to 7 times a day, so their order and days are not shares of voice.
- **iPhone only.** `platform: ipad` returns 400 until iPad data opens.

### Not in the API

No operations for Auction Insights or an advertiser's campaign figures (spend, bids, taps, attributed downloads), Google Play keyword ranks, App Store Connect analytics, publishing metadata, screenshots or prices, or replying to reviews. `include_ads` returns the ads of one live results page, not a sampled share over time. Use ASO.dev Console MCP for store changes (`tools/aso-dev-local-mcp.md`).
