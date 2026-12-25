---
name: cpp-ppo-pages
description: "Use when the user wants App Store Custom Product Pages, Product Page Optimization, A/B testing, conversion rate optimization, product page variants, screenshot/icon/app preview tests, campaign pages, keyword/ad alignment, or CPP/PPO drafts in ASO.dev."
metadata:
  author: ASO.dev LLP
  version: 1.5.0
---

# CPP, PPO, and Store Listing Tests

Use this for App Store Custom Product Pages, Product Page Optimization tests, product page variants, campaign pages, and conversion test planning.

## MCP workflow

1. Establish whether the request is for a targeted CPP or a randomized PPO treatment, then capture the app, existing page or test, locale, device, baseline and traffic source. For research, ASO.dev Data MCP can supply iOS ranks and popularity by storefront. With Marketing, `getAppAdCustomProductPages` returns the custom product pages any app showed in its search ads, with screenshots and promotional text, and `getAppAdCustomProductPageKeywords` the searches of one page. It cannot identify the winning treatment.
2. For media already in Apple's library, inspect `get_asset_library_data` and `get_asset_library_asset_details` via ASO.dev Console MCP. For an authorized placement, call `add_asset_library_assets_to_pages` with `confirmApply: true`, the exact `customProductPageId` or `treatmentId`, `assetIds` and explicit `locales`. Supply `customProductPageVersionId` for a CPP with multiple versions and `places` for a specific placement type or group. Defaults cover every page locale and the first compatible placement. Match the returned `page` and inspect `queued` and `dropped` per asset and locale before reporting staged edits. They remain in that page's screenshot editor until saved.
3. The current catalog exposes asset placement on existing pages. For creating a page, writing promotional copy, assigning CPP keywords, configuring traffic or launching a test, prepare the needed values for App Store Connect unless the connected build explicitly exposes that operation. Keep these actions off the default listing editor.
4. Use App Analytics test results or an export for treatment impressions, conversion, confidence and the comparison baseline. Record dates, eligibility and concurrent campaigns. A cross-page conversion difference between independently targeted campaigns cannot establish causal lift.

## Decide the object

- PPO: native App Store A/B test against the default product page.
- CPP: targeted product page for a campaign, ad group, audience, keyword cluster, country, creator/partner link, or seasonal moment.
- Google Play Store Listing Experiment: use the available `google-play-listing-experiments` skill or design a Play Console test using its own audience, control and metrics.

## Apple PPO facts

- Tests app icons, screenshots, and app previews.
- Up to 3 treatments per test.
- You choose the traffic proportion shown test treatments.
- Tests run for up to 90 days or until manually stopped.
- App Analytics may label results when confidence reaches 90%.
- PPO is not available for custom product pages, Apple Watch product pages, or iMessage product pages.
- App icon variants must be included in the current app binary and meet icon requirements.

## Apple CPP facts

- Up to 70 custom product pages per app.
- Each page can customize screenshots, app previews and promotional text. Assign eligible keywords to the CPP for discovery and keep each combination unique to one page.
- CPPs are targeted pages with unique URLs; they are not randomized A/B tests.
- CPPs can be used in Apple Ads and can appear in relevant search results when configured with keywords.
- CPP metadata must be approved before it is visible. A page's optional deep link opens its in-app destination on iOS/iPadOS 18 or later after approval. App Analytics begins showing page metrics after five first-time downloads. Mark a below-threshold result as unavailable. [Apple CPP configuration and metrics](https://developer.apple.com/help/app-store-connect/create-custom-product-pages/configure-multiple-product-page-versions/)

## Connect a search results ad group to its page

1. Map a real user query or keyword theme to the ad group, storefront, device and supported product feature. Give the proposed page ID or name, primary screenshot, supporting UI and optional deep-link destination. Preview the assets for the intended device and language.
2. In App Store Connect, check that the custom product page is approved, visible and localized. Keywords for **organic** CPP discovery come from the latest approved app version and are selected for each localization. The advertiser selects the CPP for the ad variation in **Apple Ads**. A paid keyword by itself does not assign the page to organic searches. [App Store Connect CPP configuration](https://developer.apple.com/help/app-store-connect/create-custom-product-pages/configure-multiple-product-page-versions/)
3. Check which custom ad is active before proposing a switch. A search results ad group can run one active custom ad at a time. Activating another pauses the previous one. The default ad can still serve on ineligible devices or when the custom ad is on hold. Record ad and page IDs plus status and dates when comparing results. [Apple Ads ad variations](https://ads.apple.com/app-store/help/ads/0078-manage-ad-variations)
4. Report ad-level impressions, taps and attributed downloads from the Apple Ads export and page-level outcomes from App Store Connect. Other sources can visit the same CPP. If TTR rises but tap-through conversion falls, inspect whether the creative promises the same experience users find on the page. If only one group is available, preplan comparable time blocks and keep bidding, query mix and targeting as stable as possible. Report sequential results as observational. A causal lift claim needs a credible control.

For an invoice app, a “scan receipts” ad group could open a CPP whose first screenshot shows the actual capture flow. A “send invoices” group could open a page showing a finished invoice. Give each proposed page its own asset list and success measure. Activation takes place in the Apple Ads account after the advertiser selects the page.

## ASO analysis: page portfolio and test backlog

| Check | Evidence |
|---|---|
| CPP inventory: page, locales, assets, assigned keywords, linked ad groups, status | App Store Connect or the ASO.dev CPP screen. `get_asset_library_asset_details` shows where an asset is placed |
| Keyword assignment: each assigned keyword against the app's organic rank and the page's promise | ASO.dev Data MCP `getAppKeywordRankingsCurrent` with those `keywords` for the storefront |
| Competitor ad pages: message, first screenshots, days seen and keywords | Data MCP `getAppAdCustomProductPages` (150 credits per app and country, Marketing) and `getAppAdCustomProductPageKeywords`. Days seen show use, not performance |
| Default page baseline: the fields and screenshots a treatment is compared with | Console MCP `get_editor_data`, `get_apple_media_data` |
| Page results: page views, downloads and conversion per page and source, with pages under the reporting threshold marked unavailable | App Analytics or an export |
| Idle pages: pages with no traffic source and no keyword | The inventory against Apple Ads and campaign links |
| Test history: element, hypothesis, dates, result, confidence, decision | The team's log or App Analytics |

Build the backlog from evidence. A keyword cluster where the app ranks well but the default page shows a different promise is a CPP candidate. A storefront with large search traffic and conversion below the app's other storefronts is a PPO candidate, once the traffic mix is checked. Before proposing a PPO test, estimate whether daily impressions times the traffic share per treatment can reach a result inside the 90-day limit. When a treatment wins, carry its message into the default listing through `screenshot-brief` and `metadata-editor`, and record the result with its dates.

## Test design framework

Write the hypothesis before variants:

```text
If we [change], then [metric] will improve because [reason].
```

Good tests:

- Change one primary thing at a time.
- Make the variant meaningful enough to detect.
- Tie each variant to a user intent or conversion blocker.
- Define baseline, success metric, target locale/country, and minimum practical lift.
- Decide the confidence threshold and minimum runtime before launch; for PPO, treat 90% confidence as a minimum practical bar unless the user provides another standard.
- Avoid stopping early just because results look promising.
- Document the result and learning even when the test is inconclusive.

## Test prioritization

| Element | Why test it |
|---|---|
| App icon | Often high impact in search/listing attention; requires binary support for PPO icon tests |
| First screenshot | High impact in search and product page scanning |
| Screenshot order | Low effort, clarifies value sequence |
| Screenshot style/message | Tests benefit vs feature, proof vs workflow, audience angle |
| App preview | Useful when motion explains value better than stills |

Do not promise lift percentages without app-specific data.

## Strategy checklist

- Goal: conversion lift, ad relevance, market launch, seasonal campaign, or feature adoption.
- Audience: one intent segment per page/treatment.
- Traffic source: Search Ads, social ads, web, influencer, owned channel, or organic test.
- Locale and country are explicit.
- Screenshots and app previews match the promise in ad/keyword copy.
- Metadata does not make claims unsupported by the app or assets.
- Existing impressions/downloads are enough to run a meaningful PPO test, or the plan acknowledges low-sample risk.
- CPP performance is measured by page views, downloads, conversion, and downstream quality, not just click volume.

## Result interpretation

When results are available:

- Check confidence, conversion rate, and confidence interval/uncertainty.
- Compare by territory, source type, device, and localization when available.
- For CPP, compare traffic quality and downstream events, subscriptions, or sales if available.
- Decide: apply winner, iterate, keep current, or run a new hypothesis.
- Do not apply a treatment if results are inconclusive or the winning segment is not the target segment.

## Output

```md
# Store Listing Test Plan

Type:
App:
Country:
Locale:
Traffic source:
Goal:
Baseline:
Success metric:

## Hypothesis
If we ..., then ..., because ...

## Current state
| Field | Value | Notes |
|---|---|---|

## Variants
| Variant | Change | Hypothesis | Assets needed |
|---|---|---|---|

## Screenshot/app preview sequence
| Position | Message | Visual direction | Source asset/status |
|---:|---|---|---|

## Sample and timing
- Daily impressions:
- Required sample:
- Estimated duration:
- Low-sample risk:

## Results interpretation
| Variant | Conversion | Confidence | Decision |
|---|---:|---:|---|

## Roadmap
| Month | Test | Why |
|---|---|---|

## Validation
- Correct object selected: PPO/CPP/Play experiment:
- One clear audience:
- Matches ad/keyword promise:
- Locale ready:
- Assets available:
- Review/submission needed:
- Unsupported claims removed:
- MCP fill available:
```

## Rules

- Keep each CPP/PPO variant focused on one promise.
- Do not duplicate the default page without a meaningful hypothesis.
- Do not invent performance metrics, audience data, or Search Ads results.
- For PPO, define the baseline and success metric before writing fields.
- For CPP, do not call it an A/B test unless traffic is externally randomized and measured.

[Apple custom product pages](https://developer.apple.com/app-store/custom-product-pages/) · [Apple product page optimization](https://developer.apple.com/app-store/product-page-optimization/)
