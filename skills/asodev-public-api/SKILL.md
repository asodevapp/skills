---
name: asodev-public-api
description: "Use when the user asks about the ASO.dev Developer API: API keys, credits, limits, OpenAPI docs, endpoints, request and response schemas, pricing per operation, dry runs, errors, scheduled reports, BI or service integrations, or how an external system should call ASO.dev. For interactive use of the same data in an AI client, see asodev-data-mcp."
metadata:
  version: 2.0.0
---

# ASO.dev Developer API

ASO.dev has one public API, the Developer API. The Partners API was retired on 2026-11-20; do not describe it or use `partners.aso.dev`.

## Source of truth

1. `tools/asodev-public-api.md`: base URL, auth, limits, billing, errors and all 29 operations with prices.
2. Live OpenAPI: `https://developer.aso.dev/openapi/developer-v1.json` (docs UI `https://developer.aso.dev/docs/`). Re-check it before quoting parameters or prices; it wins over the snapshot.

Do not invent endpoints, fields, permissions, limits or prices.

## Choose the surface

| Need | Surface |
|---|---|
| Scheduled job, report, BI, own service, CI | Developer API (this skill) |
| Questions in an AI chat or agent about ranks, charts, popularity, reviews | ASO.dev Data MCP (`asodev-data-mcp`) |
| Edit listings, reply to reviews, stage prices in the desktop app | ASO.dev Companion MCP (`app-store-connect-mcp`) |
| Large one-off dataset | Export from the ASO.dev app (Pro and Marketing) |

## Rules

1. Base URL `https://developer.aso.dev`, header `X-API-Key`. Read the key from `ASO_DEV_API_KEY`; never put it in files, examples or chat.
2. Access is in closed alpha and starts with Pro. From release, Pro includes 30,000 credits per month and Marketing 50,000.
3. Use `dry_run=true` to estimate cost before loops or large pages; respect 120 requests per minute and 50,000 per day per key, plus 1 dry run per 3 seconds.
4. Handle 429 with `Retry-After`, stop on 402, and log `request_id`.
5. Use a separate key per job and set a monthly cap in the dashboard.
6. Data is for the team's internal workflows; reselling or building a competing service is not allowed.
7. When the user needs something the API does not offer (Apple Ads SOV, Google Play ranks, App Store Connect analytics, store changes), say it is not in the current contract and propose the closest workflow.
