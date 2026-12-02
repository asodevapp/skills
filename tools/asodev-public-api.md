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
