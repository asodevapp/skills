---
name: aso-market-entry
description: "Choose the first storefronts or plan entry into a new country for an app or game. Compare local competitors, search intent, product readiness and measurement for the App Store and Google Play."
metadata:
  author: ASO.dev LLP
  version: 1.4.1
---

# Plan entry into a new market

Identify the decision (which store and country to launch in, or how to adapt for a chosen market), supported product languages, feature availability, local pricing and acquisition budget. Record storefront and listing language separately. For a prelaunch app, research competitors without requiring a store ID for the new app.

## Establish the opportunity

- **Apple.** For credit-capped research, estimate the first sample with `dry_run: true` and reserve room for competitor and popularity calls. For candidate iPhone storefronts, check keyword-country coverage with ASO.dev Data MCP's `getSupportedKeywordCountries`. Use `getCollectedKeywordSearchResults` for a few native-language terms to identify apps serving the same intent. For category-led discovery, use `getSupportedAppCategories` and a bounded `queryAppChartWithMeta`. A high chart position alone says little about competition for a specific term.
- Retain the relevant competitors and their Apple IDs. Compare their local promise, who they serve and whether they rank for candidate terms. Use `getKeywordPopularityMetricsLatest` on the resulting shortlist. Keep country, source and the reported observation date when available. For a source without one, label the retrieval time. Estimate credit use before expanding across terms, countries or apps.
- **Google Play.** Start with the named Play market, localized competitor listings, and any Play Console traffic or search-term export for the publisher's app. Use package names for competitor identity. For a market with no existing traffic, record the unanswered demand question and propose a small acquisition or listing test. Do not infer Play search volume from Apple popularity or an own-app traffic report.
- For both stores, verify that the app itself supports the language, feature or purchase the listing would promise. Surface gaps that affect the launch decision, such as a translated listing that would send buyers into an unsupported onboarding flow.

## ASO analysis: compare candidate markets

Fill one row per store and country from the same term set, so the markets are compared on the same basis.

| Column | Apple evidence (ASO.dev Data MCP) | Google Play evidence |
|---|---|---|
| Demand | Popularity of native-language terms with dates (`getKeywordPopularityMetricsLatest`) | Play Console search terms for the existing app, otherwise unknown |
| Who serves the intent | Distinct apps in the top 10 across the terms (`getCollectedKeywordSearchResults`) | Dated search observations by package |
| Incumbent strength | Rating and rating count per competitor (`queryAppSummary`) | Public listing |
| Localization gap | Top-10 apps whose title and subtitle are not in the local language | The same, from localized listings |
| Current footprint | The app's ranked terms and category rank in that storefront, if it is already live there | Country rows in the acquisition report |
| Product readiness | UI language, features, payment and price for the market | Same |

Then read the owned listing for that market with Console MCP. `get_editor_data` with the target `country` shows which locales are indexed there and what they contain. `get_google_editor_data` shows the Play language that would serve it. An existing footprint with an empty or untranslated locale is usually the cheapest first move. Name the weakest column for the recommended market and the evidence that would reverse the choice.

## Choose a market and prepare the listing

For each viable store and country, give the strongest local evidence, one competing promise, a user need the app actually meets, missing evidence, and the cost or work required to serve it. Recommend a first market or a bounded test and explain what outcome would change that decision.

For a requested listing draft, read the selected app with Console MCP's `get_editor_data` or `get_google_editor_data`. Match the version and locale to the brief. For an unreleased app without an editor record, draft from supplied product facts. Deliver the positioning, local metadata changes, first screenshot brief and any missing translation. Merge the proposed fields into the existing locale for validation with `validate_ai_companion_data` (target `appMetadata` or `googleMetadata`, `data.localizations` keyed by locale). For an Apple localization or a Google Play main listing, send only the approved changes through `bulk_fill` or `bulk_fill_google` with `confirmApply: true`. Re-read the local editor and report skipped fields. For a Play custom listing, deliver its localized draft for entry on that named page in Play Console. A missing editor locale requires a separate locale creation action. Opening a new market for distribution and creating a store app are separate decisions.

Set a baseline for the launch. For Apple this might be collected rank for the candidate terms plus App Store Connect conversion by source. For Play, use the listing and traffic breakdown in the current Play report. Choose a review date and record concurrent ads, releases and featuring so that the launch readout can account for them.

[ASO.dev two-server workflows](https://aso.dev/tools/mcp-workflows/) · [Play listing performance reports](https://support.google.com/googleplay/android-developer/answer/9859173?hl=en)
