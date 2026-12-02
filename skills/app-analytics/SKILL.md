---
name: app-analytics
description: "Interpret App Store Connect Measurements or Google Play Console performance exports, including changes in traffic, conversion, listing experiments and before/after ASO results."
metadata:
  version: 1.2.1
---

# App Analytics

Interpret ASO and App Store performance data and turn it into decisions for metadata, creatives, pricing, reviews, releases, and experiments.

## Read the right performance report

**Apple.** Use ASO.dev Console MCP `get_measurements_options` on the Measurements screen to discover available measures, compatible dimensions and filters. For a readout, use an export or a supplied chart with visible values. When the user requests opening the chart, `open_measurements_query` takes a discovered `measureKey` and `confirmApply: true`, applies the selection in the desktop UI, and returns command status. Match country, acquisition source, app version and UTC/calendar boundaries where available. Mark metadata releases, ads and featuring on the same timeline.

**Google Play.** Use a Play Console export for the chosen package, country, language, traffic source and main/custom listing. Since July 2026 the listing report emphasizes user impressions, unique users clicking Install, Open or Pre-register, and CTR (the share of eligible visitors who clicked). Historical visitor/acquisition exports measure completed acquisitions among eligible visitors. Keep click-through and acquisition rates in separate series, and carry forward the report’s definition of the eligible audience. Use the reported total for the period. A user can appear in multiple days or traffic dimensions, so summing their unique-user counts can double-count people. Compare like periods with the same numerator and denominator. Report percentage-point changes for rates. Preserve suppressed or “Other” segments. [Play Console metric definitions](https://support.google.com/googleplay/android-developer/answer/9859173)

**Market context.** ASO.dev Data MCP `getAppKeywordRankingsHistory` and `getAppRankingsHistory` can show Apple search or category visibility around a release. They do not supply downloads, revenue, paid attribution or Play analytics. Use a dated export or supplied measurements when a connector is unavailable. For randomized listing experiments record the original variant, assignment, primary outcome, uncertainty and result window; a before/after release comparison alone cannot establish lift.

## Read App Store Search during an Apple Ads campaign

App Store Connect's **App Store Search** source includes search results ads. A rise in search downloads after a campaign starts can include paid traffic. Preserve the App Store Connect source type and download type. Beside it, report the Apple Ads placement, attribution window, first-time downloads versus redownloads and dates. Do not subtract a differently scoped ad-attribution total to produce an “organic installs” count. [App Store Connect acquisition sources](https://developer.apple.com/help/app-store-connect-analytics/acquisition/acquisition/) · [Apple Ads definitions](https://ads.apple.com/app-store/help/reporting/0023-reporting-options-and-definitions)

For a brand campaign, a low reported CPA can coexist with strong organic visibility. To test incremental acquisition, define the unit of comparison, eligible market and primary outcome (such as total first-time downloads). Use a credible control or a preplanned holdout where feasible. Check prior trends, releases, other media, attribution lag and cross-market differences. Report the uncertainty when a controlled comparison is unavailable.

## Workflow

1. Identify the question: conversion drop, install growth, revenue change, retention, experiment result, review/rating movement, or release impact.
2. Capture period, country, locale, source/channel, app version, and changed surfaces.
3. Compare current period to previous period and mark releases/campaigns.
4. Separate correlation from causation.
5. Recommend the smallest next experiment or investigation.

## Launch or major update readout

For a new launch or major update, inspect the first 14 days closely when data exists:

- compare daily trend against release markers and previous comparable period
- watch conversion, downloads, ratings/reviews, crashes/complaint themes if supplied, and revenue/subscription starts if relevant
- distinguish launch novelty, featuring/ad bursts, seasonality, and metadata/creative effects
- turn findings into the next metadata, screenshot, review, pricing, or CPP/PPO action

## Output

```md
# App Analytics Readout

App:
Market:
Period:
Comparison period:
Question:

## Metric changes
| Source and metric | Numerator / denominator or unit | Current | Previous | Change | Interpretation |
|---|---|---:|---:|---:|---|

## Timeline
| Date | Release/campaign/change | Metrics affected | Notes |
|---|---|---|---|

## Diagnosis
- Likely driver:
- Alternative explanations:
- Data gaps:

## Next actions
| Priority | Action | Skill/tool | Success metric |
|---|---|---|---|
```

## Rules

- Do not invent metrics or attribution.
- Do not call a change causal without enough evidence.
- Segment by country, locale, traffic source, and version when possible.
- For subscription-specific churn, trial, billing, or win-back analysis, use `subscription-lifecycle`.
