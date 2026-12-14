---
name: keyword-coverage
description: "Compare chosen search terms with current Apple or Google Play listing fields across locales. Find missing or repeated terms, allocate Apple keyword bytes, and propose evidence-backed metadata changes."
metadata:
  author: ASO.dev LLP
  version: 1.4.1
---

# Keyword Coverage

Build a keyword strategy using ASO.dev keyword data, uploaded keyword CSV shortlists, competitor rankings, Search Ads Popularity, tracked keywords, and current metadata coverage from MCP.

If the shortlist is a raw CSV, map its columns, normalize dates and cluster terms by intent. Use `keyword-research` for a full opportunity analysis.

## Compare the shortlist with actual fields

1. Record the app, store, country, language, listing identity and comparison date. Read the selected Apple listing via Console MCP `get_editor_data` (`asoOnly: true`, country or locales as appropriate), or Google Play via `get_google_editor_data`. Use a user-supplied export if offline. Label drafts as drafts. The public Apple summary cannot establish a gap in a private keyword field.
2. Join only relevant market evidence. For iPhone use Data MCP `getAppKeywordRankingsCurrent` for the terms and optionally `getKeywordPopularityMetricsLatest` for shortlisted candidates. On Google Play use the app’s Play Console term report or a dated, market-specific rank export. Preserve missing observations.
3. Compare original and proposed text by locale. Preserve the original punctuation and spelling for display and limit checks. For matching, use case folding where appropriate, match whole tokens and use language-appropriate segmentation for scripts without spaces.
4. For each query, record exact phrase, constituent tokens, partial, absent, or unknown (field unavailable). Identify the specific field and locale. Repetition and token presence describe the copy; only a measured search result establishes a rank. Keep Apple description/promotional text as conversion copy, outside the name/subtitle/keyword-field coverage count. On Play, show natural coverage in the title and both descriptions, and avoid keyword repetition that impairs readability.
5. For a proposed Apple keyword field, show the exact comma-separated string and its UTF-8 byte count including commas. Check against 100 bytes, especially for multibyte characters, then validate the draft in the editor. For cross-localized storefronts keep per-locale evidence and identify the source of any assumed cross-localization. [Apple’s field specification](https://developer.apple.com/help/app-store-connect/reference/app-information/platform-version-information/)

## Classify keywords

- Primary - strongest relevant terms for the app name or title
- Secondary - relevant terms for the Apple subtitle/keyword field or Play short description
- Long-tail - specific intents suited to an available field, tracking, or a localized custom product page. An Apple PPO treatment can test creative for that audience. It has no keyword field.
- Defensive - protect current rankings
- Competitor gap - a measured competitor rank alongside a checked unranked or weaker result for this app
- Experimental - track first
- Avoid - irrelevant, risky, trademarked, too broad

Rank candidate changes by product relevance, evidence of demand, existing position and the cost of displacing covered terms. Keep a qualitative priority when key measurements are unavailable.

## ASO analysis: coverage against rank

Coverage describes the copy and rank describes the outcome. Cross them for the same storefront and date: fields from Console MCP `get_editor_data` (`asoOnly: true`, the target `country`), ranks from ASO.dev Data MCP `getAppKeywordRankingsCurrent` with the target `keywords`.

| | Ranked | Checked, unranked |
|---|---|---|
| **Covered** | Working. A low rank may gain from a stronger field | Covered without a result: relevance, competition or a recent change |
| **Not covered** | Ranking through partial matches. Decide on explicit coverage | Gap. Add by priority |

Token checks for the Apple keyword field:

- **Reuse.** Count how many target phrases each token completes. A token that completes several phrases earns its bytes. One that serves a single low-priority phrase is the first to go.
- **Waste.** List the bytes spent on title or subtitle repeats, on tokens repeated in another locale of the same storefront, and on tokens with no ranked phrase.
- **Displacement.** For each token proposed for removal, list the ranked phrases that contain it.

Report a coverage rate as fully covered target phrases divided by target phrases, per locale, with the phrase list attached. On Google Play, replace rank with the Play Console search-term rows and mark the rank cells unknown.

## Mark coverage with keyword color tags

When the user wants the result visible in ASO.dev, tag the keywords with Console MCP color tags, for example `Covered`, `Gap`, `Track first`, `Avoid`. Tags belong to the active ASO.dev project and attach to the exact keyword text. `get_keywords_color_data` returns `syncByApp`: when it is `false`, keyword lists are workspace-wide and a tag applies to that keyword for every app; when `true`, each app keeps its own lists. Assignments have no country dimension, so put the market in the tag name (for example `Gap DE`) when that matters.

1. `get_keywords_color_data` (works with the Keywords Color screen closed; `search`, exact `keywords`, `includeKeywords`, `limit` up to 2000) to reuse existing tags and see current assignments.
2. Show the planned tags and assignments and get approval.
3. Optionally `validate_ai_companion_data` with target `keywordsColor`: `{tags: [{id, name}], keywords: [{keyword, tagIds}]}`.
4. `create_keywords_color_tag` (`name`, `colorHex` such as `#34C759`, optional `keywords`), then `set_keywords_color_tags` with exact `keywords`, `tagIds` or `tagNames` and an explicit `mode`: prefer `add`; `remove` and `toggle` are incremental; `replace` overwrites every tag on those keywords. All need `confirmApply: true` and change ASO.dev data only.
5. Read back with `get_keywords_color_data` and suggest the `recommendedScreen` if the result returns one.

`update_keywords_color_tag` renames or recolors a tag; `delete_keywords_color_tag` removes it from every keyword. Use either only on the user's request. Workflow: `get_mcp_capabilities({"workflow":"keywords_color_tagging"})`.

## Output

```md
# Keyword Coverage Report

Source:
Country:
Locale:
Current metadata source: MCP / CSV / user-provided

## Current listing fields
| Locale | Field | Value | Length and unit | Role in coverage |
|---|---|---|---:|---|

## Coverage summary
| Segment | Keywords | Covered | Partial | Missing | Unknown | High-priority gaps |
|---|---:|---:|---:|---:|---:|---:|

## Best opportunities
| Keyword | Locale | Relevance | Popularity/SAP | Current rank | Difficulty | Coverage | Action |
|---|---|---:|---:|---:|---:|---|---|

## Metadata distribution
| Keyword | Title | Subtitle/short desc | Keyword field/full desc | Locale | Coverage | Notes |
|---|---|---|---|---|---|---|

## Coverage against rank
| State | Keywords | Examples | Action |
|---|---:|---|---|

## Coverage gaps
| Keyword | Missing tokens | Best field to add | Trade-off | Reason |
|---|---|---|---|---|

## Token review (Apple keyword field)
| Token | Phrases it completes | Ranked phrases | Bytes | Keep, move or remove |
|---|---:|---:|---:|---|

## Recommended Apple keyword field
`...`
UTF-8 bytes including commas: … / 100

## Proposed follow-ups
1. Terms to track:
2. Competitor comparisons:
3. Metadata change to test:
4. Custom page or creative hypothesis:
5. Color tags (tag -> keywords), applied or proposed:
```

## Rules

* Relevance beats popularity.
* Do not use competitor trademarks.
* Always specify country and locale.
* Use a current editor snapshot or user-supplied fields before declaring a gap.
* For Apple, do not duplicate title/subtitle words in the keyword field unless there is a deliberate reason.
* For Google Play, prefer natural semantic coverage over visible keyword stuffing.
