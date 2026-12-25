---
name: asodev-public-api
description: "Build a scheduled report, script or external integration with the ASO.dev Developer REST API using its OpenAPI contract, API keys, pagination, usage estimates and request IDs."
metadata:
  author: ASO.dev LLP
  version: 1.5.0
---

# ASO.dev Developer API

Use the Developer API at `https://developer.aso.dev` for direct integrations. Look up the operation ID, method, path, arguments and response in the published contract before generating code. Legacy Partners API integrations should move to supported Developer API operations. [Developer OpenAPI](https://developer.aso.dev/openapi/developer-v1.json) · [Interactive reference](https://developer.aso.dev/docs/)

1. Map the job to the right dataset. For example, `getAppKeywordRankingsHistory` accepts multiple Apple app IDs, terms, one storefront and a date range. `getAppRankingsHistory` measures category chart positions. Tracking-list endpoints configure monitoring. Keyword research is iPhone App Store only.
2. Send the key from the environment in `X-API-Key`. Send `dry_run=true` as a query parameter even for POST. An estimate uses the real filters and limits. It does not execute the operation or fully validate the payload. Check `getAccountUsage` against the report budget before a large batch.
3. Preserve `meta.request_id`, the actual `meta.usage`, snapshot dates and pagination. Distinguish rows, distinct keywords and missing observations. For current rankings with omitted keywords, reuse `meta.pagination.cursor_id` and advance the row offset. For collected search results reuse the first `meta.request_id` in the body’s `request_id` and advance the per-term app offset. Keyword lists take one-based `page` and `page_size`. Stop at the budget or last page.
4. Inspect the error code for exhausted credit or permission limits. Honor `Retry-After` for rate limits. After an uncertain tracking-list write, read the affected list before retrying.

## ASO analysis as a recurring report

A scheduled report supports analysis only when its runs are comparable.

- **Fix the frame.** One app ID, storefront and platform per series. Version the keyword set and the competitor IDs, and record the date each changed.
- **Store observations.** Keep each row with its observation date, `meta.request_id` and run time. Store a checked-but-unranked result and a missing observation as different values.
- **Typical series.** Ranks for the tracked set (`getAppKeywordRankingsHistory`), weekly gains and losses (`getAppKeywordRankingsMovers`), category rank (`getAppRankingsHistory`), Apple Ads share of voice of the tracked terms (`getAppAdsShareOfVoice`, Marketing, one request per period because the answer has no days), competitor releases and field changes (`queryAppTimeline`, `queryAppChangelog` with `date_from` set to the previous run) and new low-star reviews (`queryAppReviews` with `ratings` and a date window). On Indie, where the history operations are not available, compare `queryAppSummary` snapshots between runs instead.
- **Mark metadata changes.** `queryAppChangelog` and `queryAppTimeline` return the visible public fields per observed release, for your app and competitors. The owned keyword field is never public: log it from the team or from an ASO.dev Console MCP `get_editor_data` snapshot taken at release, so rank changes can be read against it.
- **Budget.** Estimate one run with `dry_run=true`, multiply by the schedule and compare with the key's monthly cap. Keyword rank operations and `getAppAdsShareOfVoice` cost half for apps in the owner's active projects. The key allows 1,500 requests per minute, so a scheduled job is limited by credits, not by request count.

Report changes as observations against the previous comparable run. A rank change after a metadata release is a dated coincidence until ads, featuring and seasonality in the same window are checked.

Operations, prices snapshot, limits and error codes: `tools/asodev-public-api.md`. The live OpenAPI wins over that snapshot. Do not invent endpoints, fields, permissions, limits or prices.

| Need | Surface |
|---|---|
| Scheduled job, report, BI, own service, CI | Developer API (this skill) |
| Questions in an AI chat or agent about ranks, charts, popularity, reviews | ASO.dev Data MCP (`asodev-data-mcp`) |
| Edit listings, reply to reviews, stage prices in the desktop app | ASO.dev Console MCP (`app-store-connect-mcp`) |
| Large one-off dataset | Export from the ASO.dev app |

Use a separate key per job with a monthly cap set in the dashboard. Data is for the team's internal workflows; reselling it or building a competing service is not allowed. When the user needs something the API does not offer (Auction Insights, an advertiser's Apple Ads spend or bids, Google Play ranks, App Store Connect analytics, store changes), say it is not in the current contract and propose the closest workflow.

For a conversational report, ASO.dev Data MCP at `https://mcp.aso.dev/mcp` exposes the data operations as tools with the same usage accounting. For a selected app’s listing, replies and store drafts, use ASO.dev Console MCP in the desktop app. Project inventory may contain Play package names, but the Developer API does not provide Google Play search ranks or store listing performance. For those metrics use Play-specific data supplied by the user.
