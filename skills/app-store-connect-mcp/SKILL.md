---
name: app-store-connect-mcp
description: "Connect to ASO.dev Console MCP to inspect or change the selected App Store Connect or Google Play app. Use for tool discovery, scoped editor reads, draft fills, media, reviews and store operations."
metadata:
  version: 1.2.1
---

# ASO.dev Console MCP

Console MCP is the local AI Companion server in the ASO.dev desktop app on Console and higher plans. It uses the selected project's store connections. Use it for owned Apple and Google Play apps. For public App Store keyword ranks, popularity, movers, or charts, use the separate, metered ASO.dev Data MCP. Console calls use no Developer API credits.

## Connect and discover

Start Console MCP in ASO.dev and copy the client configuration. The default Streamable HTTP address is `http://127.0.0.1:42111/mcp`. The copied configuration supplies the actual port and local `X-Client-Secret`. Keep the desktop app running and the secret in the client's configuration. A hosted connector cannot reach the desktop's loopback address.

Use MCP `tools/list` and inspect a specific contract, e.g. `get_mcp_capabilities({"tools":["bulk_fill_google"]})`. Read the arguments, screen requirement and effects for the installed version. Client-added prefixes may differ. Project-context tools are debug-only. Use product facts already supplied by the user in release builds.

## Work with the selected app

1. Read the current entity. Match app ID or package, platform, locale and, where applicable, version, track, listing or review ID to the request. Use the returned or otherwise verified `pageId` when multiple editors are open. A Google metadata snapshot without a listing ID cannot establish a custom listing target. On `screen_required`, open the named screen in ASO.dev and retry after it is ready.
2. Draft the requested differences. For supported targets, validate the merged candidate with `validate_ai_companion_data`. Reads return editor state, which may include unsaved changes. Use an export or the user's current copy when disconnected.
3. For an authorized write, set `confirmApply: true`. Approval to draft text in chat authorizes no editor fill. Approval to stage a draft covers only that draft. Save, send, upload, create and store update operations need authorization for their actual effects.
4. Inspect applied, skipped or failed items and read back the same target. After a timeout, check the actual state before retrying. Report precisely what was staged, created remotely, uploaded or submitted.

| Work | Read first | Effect of the corresponding action |
|---|---|---|
| Apple listing | `get_editor_data` | `bulk_fill` stages localized fields in the editor |
| Google main listing or release notes | `get_google_editor_data` | `bulk_fill_google` stages main listing text in the metadata editor or `releaseNotes` on the verified Release screen. Prepare custom listing text and experiment variants for entry in Play Console. |
| Store reviews | `get_reviews_data`, `get_google_reviews_data` | `fill_reviews` and `fill_google_reviews` stage replies. Submit tools send replies to the store |
| Screenshots | `get_apple_media_data`, `get_google_media_data` | Import stages files. Saving media or enabling immediate save during import uploads files |
| Apple featuring and events | `get_nomination_data`, `get_app_event_data` | `fill_nomination` and `fill_app_event` change open forms. `create_nomination` creates an App Store Connect draft |
| Products and prices | `get_apple_subscription_pricing`, `get_google_pricing_data`, `get_google_subscription_details` | Regional price fills stage changes. `update_google_subscription_listings` writes product copy directly to Google Play |

**Example.** For “find terms we lost in France and stage a French subtitle”, use Data MCP for the French iOS rank evidence. Use Console MCP to inspect the French subtitle, verify the app ID, validate the replacement against the existing title, then stage just that subtitle. For an Android equivalent, obtain Google Play search evidence from the user's Play Console reports.

[ASO.dev Console MCP contract and setup](https://aso.dev/metadata/mcp-server/) · [ASO.dev Data MCP](https://aso.dev/tools/mcp/)
