---
name: keyword-coverage
description: "Compare chosen search terms with current Apple or Google Play listing fields across locales. Find missing or repeated terms, allocate Apple keyword bytes, and propose evidence-backed metadata changes."
metadata:
  version: 1.2.1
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

## Coverage gaps
| Keyword | Missing tokens | Best field to add | Trade-off | Reason |
|---|---|---|---|---|

## Recommended Apple keyword field
`...`
UTF-8 bytes including commas: … / 100

## Proposed follow-ups
1. Terms to track:
2. Competitor comparisons:
3. Metadata change to test:
4. Custom page or creative hypothesis:
```

## Rules

* Relevance beats popularity.
* Do not use competitor trademarks.
* Always specify country and locale.
* Use a current editor snapshot or user-supplied fields before declaring a gap.
* For Apple, do not duplicate title/subtitle words in the keyword field unless there is a deliberate reason.
* For Google Play, prefer natural semantic coverage over visible keyword stuffing.
