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

Snapshot: OpenAPI of 2026-11-20 (29 operations), plus `getProjectApps` and `getAccountUsage` added later. Re-read the live OpenAPI before quoting parameters or prices: it is the contract and wins over this snapshot. Data MCP exposes every operation below as a tool named by its operation ID, except the two REST connection tests `testAuth` and `testDeveloperSurface`. The Partners API was retired on 2026-11-20; do not use `partners.aso.dev` or partner endpoints.

### Access

- Base URL: `https://developer.aso.dev` (all paths start with `/v1/`). Keys, balance and per-key monthly caps: [dashboard](https://developer.aso.dev/dashboard/). Product page: [aso.dev/tools/api](https://aso.dev/tools/api/).
- Auth: `X-API-Key: <key>` header. Optional `X-Request-ID` is echoed in `meta.request_id`.
- Access requires a paid Pro or Marketing seat with Developer API access; Indie has no API.
- Included credits (snapshot 2026-11-20): Pro 30,000 and Marketing 50,000 per month; unused credits expire at month end. Check the dashboard for current allowances.
- Each key can have a monthly credit cap in the dashboard; keys can be revoked there.
- Use is limited to the team's internal workflows. Reselling data or building a competing service is not allowed (`https://aso.dev/api-terms/`).
- Never put a real key in skill files, project context, README examples, commits or chat. Use `ASO_DEV_API_KEY` from the environment.

### Limits

| Limit | Value |
|---|---|
| All requests, including dry runs | 120 per UTC minute, 50,000 per UTC day, per key |
| Dry runs (`dry_run=true`) | additional 1 per 3 seconds |
| No-data guard | after more than 200 data requests in 900 s, a no-data share above 80% blocks the key until `blocked_until_utc` |
| Key monthly cap | set in the dashboard |

Operations that wait for Apple (`getAppChartLive`, `getAppChartHourly`, `queryAppChartWithMeta`) have a 10-minute request timeout.

### Billing model

- Every operation supports `dry_run=true` (query parameter, also for POST): it returns the estimate without reading data. `getAccountUsage` is free and shows the remaining balance.
- Before running, the API reserves the upper estimate; the balance and the key cap must cover it. Unused credits are refunded.
- Empty results cost 0. In rank history, a checked observation with no rank is billable.
- Keyword rank operations cost half for apps in the key owner's active projects (non-manual apps).
- `meta.usage` in every response: `credits_spent`, `credits_charged`, `balance_after`, `status` (`charged`, `tracked`, `dry_run`, `no_data`, `not_billable`, `duplicate`), `billing_unit`, `units`, `pricing_policy_version`.

### Errors

Errors use `application/problem+json` with `error_code` and `request_id`.

| Status | `error_code` | Action |
|---|---|---|
| 400 | validation problem details | fix the listed fields |
| 401 | `unauthorized` | missing, invalid or revoked `X-API-Key` |
| 402 | `insufficient_credits` | check balance; do not retry |
| 403 | operation-specific | operation or data scope not allowed for this key |
| 429 | `operation_quota_exceeded`, `no_data_rate_limit_exceeded`, monthly cap | wait for `Retry-After`; the body names `quota_scope`, `quota_limit_type`, `quota_limit`, `quota_window_seconds` |
| 500 | `internal_server_error` | retry later; report `request_id` to support@aso.dev |
| 503 | `credit_ledger_unavailable`, `public_api_storage_unavailable` | temporary; retry with backoff |

### Operations

Parameters: countries are two-letter codes (`US`); keyword operations support `platform: ios` only; charts, category ranks and app details accept `ios`, `ipad`, `mac`. App IDs accept the numeric id, an `id` prefix or an App Store URL where noted in the schema.

| Operation | Method and path | Returns | Credits |
|---|---|---|---|
| `getAppKeywordRankingsMovers` | `POST /v1/apps/keywords/rankings/movers` | keywords where an app grew or fell over 1/7/14/30 days ending yesterday UTC | `ceil(n * 2 / 5)` for n returned keywords; half for own apps |
| `getAppKeywordRankingsCurrent` | `POST /v1/apps/keywords/rankings/current` | yesterday and today ranks for listed keywords; without `keywords`, pages of the app's stored ranked keywords (`offset` + `meta.pagination.cursor_id`, `all_keywords: true` for full coverage) | 2.6 per keyword with data; without keywords 6 per 250 keywords; half for own apps |
| `getAppKeywordRankingsHistory` | `POST /v1/apps/keywords/rankings/history` | daily ranks for app and keyword pairs, up to 60 days | 12 per pair with data; half for own apps |
| `getAppKeywordRankings` | `POST /v1/apps/keywords/rankings/query` | legacy combined current/history | as current or history |
| `getLiveKeywordSearchResults` | `POST /v1/keywords/search-results/live` | live Apple results for one keyword, or one app's rank with `app_id` | 15 |
| `getLatestKeywordSearchResults` | `POST /v1/keywords/search-results/latest` | latest stored results page (up to 200 apps) or one app's rank | 9, or 3 with `app_id` |
| `getCollectedKeywordSearchResults` | `POST /v1/keywords/search-results/collected` | top 10 organic apps for several keywords from a stored collection | 9 per 10 keyword-app slots |
| `getKeywordPopularityMetricsLatest` | `GET /v1/keywords/metrics/popularity/latest?term=&country=` | latest Apple search popularity | 6 |
| `getKeywordPopularityMetricsAverage` | `GET /v1/keywords/metrics/popularity/average?term=&country=` | average since 2025-09-01, excluding 5s recorded from 2025-09-29 | 60 |
| `queryAppChart` | `POST /v1/apps/charts/query` | stored daily category chart, up to 500 | 4 per 200 rows, max 6 |
| `queryAppChartWithMeta` | `POST /v1/apps/charts/query-with-meta` | daily chart with title, subtitle, description, IAPs, rating | 3 per 20 rows |
| `getAppChartLive` | `POST /v1/apps/charts/live` | current chart from Apple (grossing up to 200) | 6 per non-empty response |
| `getAppChartHourly` | `POST /v1/apps/charts/hourly` | snapshot no older than one hour | 5 per 200 rows |
| `getAppChartHourlyHistory` | `POST /v1/apps/charts/hourly/history` | hourly snapshots up to 31 days, filter by `app_ids`, `max_rank` | 5 per 200 rows |
| `getAppRankingsCurrent` | `POST /v1/apps/rankings/current` | an app's latest category ranks | 6 per non-empty response |
| `getAppRankingsHistory` | `POST /v1/apps/rankings/history` | category ranks up to 180 days, from 2024-09-15 | 3 per 25 rows |
| `queryAppSummary` | `POST /v1/apps/details/summary` | stored compact metadata for one app and country | 1 |
| `getAppDetailsLive` | `POST /v1/apps/details/live` | same fields refreshed from Apple | 9 |
| `queryAppReviews` | `POST /v1/apps/reviews/query` | stored App Store reviews of any app, filters for country, rating, version, text, reply, dates | 9 per 100 reviews |
| `getProjects` | `GET /v1/projects` | active projects of the key owner | 1 |
| `getProjectApps` | see OpenAPI | apps of a project, including Google Play packages (inventory only) | see OpenAPI |
| `getKeywordLists` | `POST /v1/keyword-lists` | tracked keywords of a project, app, country, platform | 1 |
| `replaceKeywordList` | `PUT /v1/keyword-lists` | replaces the tracked list (write, destructive) | 1 |
| `updateKeywordList` | `PATCH /v1/keyword-lists` | adds or removes tracked keywords (write) | 1 |
| `deleteKeywordListEntry` | `DELETE /v1/keyword-lists/{tracking_id}` | deletes one entry, idempotent (write) | 1 |
| `getAccountUsage` | see OpenAPI | balance, usage and caps | free |
| `getSupportedCountries` | `GET /v1/dictionaries/countries` | App Store countries for app and chart operations | 1 |
| `getSupportedKeywordCountries` | `GET /v1/dictionaries/keywords/countries` | countries with keyword data | 1 |
| `getSupportedAppCategories` | `GET /v1/dictionaries/app-categories` | category ids, for example 6014 Games | 1 |
| `testAuth` | `GET /v1/auth/test` | key check | 1 |
| `testDeveloperSurface` | `GET /v1/developer/test` | Developer API access check | 1 |

Keyword list writes change tracking configuration only; they do not fetch fresh ranks.

### Not in the API

No operations for Apple Ads Share of Voice, Google Play keyword ranks, App Store Connect analytics, publishing metadata, screenshots or prices, or replying to reviews. Use ASO.dev Console MCP for store changes (`tools/aso-dev-local-mcp.md`).
