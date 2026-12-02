# ASO.dev Console MCP reference

The local AI Companion in the ASO.dev desktop app serves Streamable HTTP at `http://127.0.0.1:42111/mcp` by default. Use the port and `X-Client-Secret` in the configuration copied from ASO.dev. Store credentials stay in the app. For clients using raw HTTP, an authenticated `GET /status` checks reachability, `GET /openapi.json` lists supported routes, and MCP initialization establishes the session for `tools/list` and `tools/call`. Avoid putting secrets in chat or logs.

## Select the operation

| Task | Read | Write path and destination |
|---|---|---|
| Default Apple listing | `get_editor_data`, optionally expand locales for a storefront with `country` or select the title/subtitle/keyword trio with `asoOnly` | `bulk_fill` to open editor |
| Google main listing | `get_google_editor_data` with exact Play locale codes | `bulk_fill_google` to open editor. For custom listing or experiment text, prepare a diff for Play Console. |
| Google release notes | Same Google read on the Release page. Check returned package, track and release | Same Google fill scoped to `releaseNotes` on that page |
| Apple/Google missing locales | Read locale inventory first | `create_editor_locales` or `create_google_editor_locales` for explicitly requested locales in metadata editor |
| Apple/Google screenshots | `get_apple_media_data` or `get_google_media_data` | Import stages local files. `save_apple_media` or `save_google_media` uploads pending changes |
| Storyboard | `get_screenshot_generator_data`, `plan_screenshot_storyboard` | `apply_screenshot_generator_plan` updates the generator |
| Apple library assets | `get_asset_library_data`, `get_asset_library_asset_details` | `upload_asset_library_files` uploads to the library. `add_asset_library_assets_to_pages` stages placement on an existing version, custom page or treatment |
| Apple featuring | `get_nomination_data` | `fill_nomination` edits the form. `create_nomination` creates a remote draft. Submit in App Store Connect |
| Apple In-App Event | `get_app_event_data` | `fill_app_event` stages fields. `upload_app_event_media` uploads event media |
| Reviews | `get_review_data`, `get_reviews_data` or Google equivalents `get_google_review_data`, `get_google_reviews_data` | Stage replies with fill tools. Use the authorized submit operation for public replies |
| Prices and subscriptions | `get_apple_subscription_pricing`, `get_google_pricing_data`, `get_google_subscription_details` | Price fills stage changes. `update_google_subscription_listings` directly patches Play subscription text |

Check exact tool names and effects with `tools/list` and `get_mcp_capabilities` on the installed build. Context tools are debug-only. Saving a context can also update the canonical brand and aliases in the project. A read can succeed while the screen is closed even if the following fill requires it open. For `screen_required`, use the activity list's **Open** action and verify the target again. If a tool or connection is unavailable, produce the requested analysis or a paste-ready diff from supplied evidence.

## Validation and scoped writes

The validator takes a target and either the proposed `data` or the active screen's state. For a partial listing edit, validate the complete candidate for each affected locale by merging the changed fields with the current values. Fill only the requested delta. Review warnings, including duplicate terms. A successful validator result covers its field rules, and cannot establish indexing, traffic, policy approval or publication.

For example, after reading the existing title, validate a subtitle candidate:

```json
{"target":"appMetadata","data":{"localizations":{"EN_US":{"title":"Example Planner","subtitle":"Organize your study week"}}}}
```

For an authorized editor fill on that verified locale:

```json
{"locales":["EN_US"],"fields":["subtitle"],"data":{"EN_US":{"subtitle":"Organize your study week"}},"confirmApply":true}
```

Use the keys from the source snapshot. For example, the Apple editor returns enum names such as `EN_US`, while a Google listing can return `en-US`. Apple keyword-field text is a single comma-separated string. Other supported validation targets include `googleMetadata`, `keywordsColor`, `appEvent`, `nomination`, `review`, `reviewList`, `googleReview` and `googleReviewList`. For a different operation, inspect its own contract. Report actual results and partial failures. Before retrying an interrupted write, read its destination.

[Console MCP setup and full catalog](https://aso.dev/metadata/mcp-server/) · [Data MCP for App Store research](https://aso.dev/tools/mcp/)
