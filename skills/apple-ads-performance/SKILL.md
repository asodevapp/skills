---
name: apple-ads-performance
description: "Analyze an advertiser’s Apple Ads (Apple Search Ads, ASA) campaign, keyword, search-term or creative reports. Diagnose changes in spend and acquisition cost, reconcile attribution, and recommend bid, budget or ad tests."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# Apple Ads performance

Start with the advertiser's decision and success metric. Distinguish a first download from a first purchase, a paid subscription or D30 revenue. Apple’s new-download count answers the download question. For paying customers, use attributable purchase or subscription events. Use first-party Apple Ads Advanced reports for spend, placements, taps and attributed downloads. If the user supplies an Apple Ads Basic summary, work at its available app-promotion level. ASO.dev Data MCP can add App Store search popularity or organic rankings. ASO.dev Console MCP can inspect supported store assets. Neither provides an advertiser's campaign report or changes Apple Ads bids.

## Read the report at the right level

- Use campaign and ad-placement totals for budget allocation. For a **search results** campaign, use the Search Terms report for actual queries. Retain the associated bid keyword, match type, match source (bidded keyword or Search Match), campaign, and ad group when supplied. A keyword row can cover several queries. Use the Ads report with ad ID and creative source to evaluate a custom product page (CPP). [Apple Ads reporting views](https://ads.apple.com/app-store/help/reporting/0024-view-campaigns-dashboard-metrics)
- On CSV import, map the actual headers and record app, date range, extraction date, reporting time zone, currency, bid strategy, storefront and placement. Check filters and identify what one row represents. Choose daily rows **or** the period total. Joining an ad report to a search-term report on ad group alone repeats spend for every combination. Keep results at each report's own level unless common identifiers support the requested breakdown. [Apple Ads Insights reports](https://ads.apple.com/app-store/help/reporting/0091-explore-and-visualize-insights)
- Reconcile cost and counts against the matching parent total. Preserve a reported low-volume bucket as an aggregate. Apple can withhold the identities of queries with fewer than ten impressions in search-term charts. Show how much spend or traffic the named terms explain. A missing term or suppressed metric cannot support a zero or an individual keyword decision. [Apple Ads glossary](https://ads.apple.com/app-store/help-glossary)

## Measure the requested outcome

Sum counts and spend over disjoint, comparable rows before dividing. Separate currencies unless the report specifies a conversion basis. Return an unavailable rate for a zero or missing denominator.

| Measure | Calculation for the same scope |
| --- | --- |
| TTR, average CPT | Taps / impressions, spend / taps |
| Tap-through CR and average CPA | Tap-through installs / taps, spend / tap-through installs |
| Total CR and average CPA | Total attributed installs / taps (Apple's definition), spend / total attributed installs |
| Cost per tap-through new download | Spend / tap-through new downloads. Use this when the business goal is first-time downloads after a tap. |
| D7 or D30 ROAS | Attributed cohort revenue through the chosen age / associated spend in the same currency. Specify gross revenue or net proceeds, cohort dates and maturity. |

Within a common reporting scope, total installs equal new downloads plus redownloads. The same total also equals tap-through installs plus view-through installs. Sum either breakdown once. For cost per tap-through new download, use the column at the intersection of those two breakdowns. For downloads and redownloads, Apple uses a 30-day tap window and a one-day view window. Pre-orders are a separate event. Compare periods with similar reporting maturity and label the newest period provisional where late conversions could change the decision. [Metric definitions](https://ads.apple.com/app-store/help-glossary) · [Apple attribution windows](https://ads.apple.com/app-store/help/attribution/0027-mobile-measurement-providers)

For a disagreement with a mobile measurement provider (MMP), line up Apple downloads with the provider’s first opens, redownload rules, reporting dates, attribution windows and channels eligible for credit. For paid subscriptions or retention, use a first-party or MMP cohort at the finest level both datasets actually support. If a cohort has revenue only at campaign level, leave keyword ROAS unknown. [Apple Ads and mobile measurement providers](https://ads.apple.com/app-store/help/attribution/0027-mobile-measurement-providers)

## Diagnose and propose the change

1. Compare like periods by storefront and placement, then by brand, generic, competitor or discovery traffic where the search-term data support it. For tap-through CPA, the identity **average CPT / tap-through CR** shows whether the change came from average cost per tap, conversion, or both. If segment metrics stay stable while blended CPA shifts, check whether the spend mix changed.
2. For a relevant discovery query that repeatedly meets the chosen acquisition target, propose testing it under exact match in the appropriate group. Inspect the destination's status, targeting and coverage before suggesting a negative in the source. For irrelevant intent, specify the query, negative match type and scope. For small samples, give the spend, taps, conversion count and next observation needed.
3. Under **Manage Bids**, a tap-based target CPA multiplied by the observed tap-to-target-event rate gives an affordable **average** CPT at that rate. A max CPT bid controls auction participation. Recommend a bounded bid test with a spend ceiling where evidence supports one. For **Maximize Conversions**, assess the campaign's target CPA, budget and learning period before suggesting a change. Apple's target is averaged over a week and its guidance allows at least two weeks to assess a new campaign. Recommend additional budget only when there is evidence delivery is budget-constrained and the target outcome justifies more spend. [Apple's bidding guidance](https://ads.apple.com/app-store/best-practices/maximize-conversions)
4. For a CPP, check the ad's identity, status, dates, eligible devices and traffic mix. In a search results ad group, activating one custom ad pauses the other active custom ad. The default ad can serve as fallback. Different conversion rates across these rows alone cannot establish causal uplift. For an incrementality decision, design a holdout or a matched-market test with a comparable baseline and total first-time downloads or revenue as the outcome. Record simultaneous changes, possible spillover and uncertainty. [How Apple serves ad variations](https://ads.apple.com/app-store/help/ads/0078-manage-ad-variations)
5. Return the observed cause or competing explanations, supporting counts, recommended control and scope, the target metric and when to review or reverse the change. Specify the before/after settings if proposing an account edit. A performance review delivers recommendations.

Use the change in the funnel to choose what to inspect next:

| Symptom in comparable segments | What would discriminate between explanations? |
| --- | --- |
| Impressions fell, TTR and conversion held | Check eligibility, campaign status, and budget delivery. For search results, also check demand and the account’s Impression Share for that term and position. |
| TTR fell while impression volume held | Compare the actual query mix, ad creative, device and slot exposure where available. |
| Taps held but tap-through new downloads fell | Inspect attribution maturity, redownload share, the served CPP or fallback, and whether the page delivers the ad’s promise. |
| Reported install CPA held but subscription ROAS fell | Compare mature cohorts, trial-to-paid conversion and net proceeds. Identify any price, offer or onboarding change during the same period. |

## ASO analysis: what paid data says about the listing

Search results ads are built from the product page's own assets, so paid results carry information about the listing. Read each signal with its sample size.

| Paid signal | Listing reading | Check | Hand-off |
|---|---|---|---|
| A relevant query converts well and repeatedly | The term deserves organic coverage | ASO.dev Data MCP `getAppKeywordRankingsCurrent` for the term. Console MCP `get_editor_data` (`asoOnly: true`) for the fields | `keyword-research`, `metadata-editor` |
| High TTR, low tap-through conversion | The result promises more than the page shows | First screenshots and subtitle against the query | `screenshot-brief`, `cpp-ppo-pages` |
| Low TTR on a relevant query | Icon, name or subtitle do not signal the intent | Compare with the organic results for the query (`getLatestKeywordSearchResults`) | `metadata-editor`, `app-icon-generator` |
| A CPP converts better than the default ad on the same query mix | Its message may suit the default page | Confirm with a PPO test | `cpp-ppo-pages` |
| Search Match surfaces unrelated queries | The listing signals the wrong themes | Title, subtitle and keyword field for the misleading tokens | `metadata-validation` |
| Brand spend with organic rank 1 | Possible overlap with organic downloads | Incrementality design in `app-analytics` | `apple-ads-campaign-planning` |

Record organic ranks for the top spending terms on matched days (`getAppKeywordRankingsHistory`) beside the campaign timeline. Report the paid and organic series side by side, and leave the cause open unless a controlled comparison exists.

## Worked decision

A mature US search results cohort spent $120 on 4,000 impressions and 100 taps. It earned 20 tap-through installs (12 new, 8 redownloads) and 4 view-through installs. TTR is 2.5%, average CPT is $1.20, tap-through CR is 20%, tap-through CPA is $6, and total CPA is $5. The advertiser pays **$10 per tap-through new download**. Against an $8 goal for that outcome, the 12% new-download rate supports an average CPT of $0.96 if conversion holds. Inspect query relevance and redownload mix before raising budget or adjusting a bid. Incremental downloads still require a comparison group.
