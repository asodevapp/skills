---
name: asodev-public-api
description: "Build a scheduled report, script or external integration with the ASO.dev Developer REST API using its OpenAPI contract, API keys, pagination, usage estimates and request IDs."
metadata:
  version: 1.2.1
---

# ASO.dev Developer API

Use the Developer API at `https://developer.aso.dev` for direct integrations. Look up the operation ID, method, path, arguments and response in the published contract before generating code. Legacy Partners API integrations should move to supported Developer API operations. [Developer OpenAPI](https://developer.aso.dev/openapi/developer-v1.json) · [Interactive reference](https://developer.aso.dev/docs/)

1. Map the job to the right dataset. For example, `getAppKeywordRankingsHistory` accepts multiple Apple app IDs, terms, one storefront and a date range. `getAppRankingsHistory` measures category chart positions. Tracking-list endpoints configure monitoring. Keyword research is iPhone App Store only.
2. Send the key from the environment in `X-API-Key`. Send `dry_run=true` as a query parameter even for POST. An estimate uses the real filters and limits. It does not execute the operation or fully validate the payload. Check `getAccountUsage` against the report budget before a large batch.
3. Preserve `meta.request_id`, the actual `meta.usage`, snapshot dates and pagination. Distinguish rows, distinct keywords and missing observations. For current rankings with omitted keywords, reuse `meta.pagination.cursor_id` and advance the row offset. For collected search results reuse the first `meta.request_id` in the body’s `request_id` and advance the per-term app offset. Keyword lists take one-based `page` and `page_size`. Stop at the budget or last page.
4. Inspect the error code for exhausted credit or permission limits. Honor `Retry-After` for rate limits. After an uncertain tracking-list write, read the affected list before retrying.

Operations, prices snapshot, limits and error codes: `tools/asodev-public-api.md`. The live OpenAPI wins over that snapshot. Do not invent endpoints, fields, permissions, limits or prices.

| Need | Surface |
|---|---|
| Scheduled job, report, BI, own service, CI | Developer API (this skill) |
| Questions in an AI chat or agent about ranks, charts, popularity, reviews | ASO.dev Data MCP (`asodev-data-mcp`) |
| Edit listings, reply to reviews, stage prices in the desktop app | ASO.dev Console MCP (`app-store-connect-mcp`) |
| Large one-off dataset | Export from the ASO.dev app |

Use a separate key per job with a monthly cap set in the dashboard. Data is for the team's internal workflows; reselling it or building a competing service is not allowed. When the user needs something the API does not offer (Apple Ads Share of Voice, Google Play ranks, App Store Connect analytics, store changes), say it is not in the current contract and propose the closest workflow.

For a conversational report, ASO.dev Data MCP at `https://mcp.aso.dev/mcp` exposes the data operations as tools with the same usage accounting. For a selected app’s listing, replies and store drafts, use ASO.dev Console MCP in the desktop app. Project inventory may contain Play package names, but the Developer API does not provide Google Play search ranks or store listing performance. For those metrics use Play-specific data supplied by the user.
