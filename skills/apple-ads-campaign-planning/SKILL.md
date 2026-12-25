---
name: apple-ads-campaign-planning
description: "Plan an Apple Ads Advanced campaign on the App Store (Apple Search Ads or ASA). Choose placements and bid strategy, structure discovery and exact-match ad groups, set budget guardrails and propose keyword or negative-keyword changes."
metadata:
  author: ASO.dev LLP
  version: 1.5.0
---

# Plan an Apple Ads campaign

Start with the app, storefronts, launch or pre-order status, acquisition goal, account currency, dates, and spend authorized for the period. If the business goal is a new subscriber, record the acceptable subscriber acquisition cost and the evidence connecting installs to subscriptions. For an Advanced search results campaign using Maximize Conversions, Apple optimizes for tap-through installs. Use downstream cohort data to assess the subscriber goal.

First check whether the advertiser uses Basic or Advanced. In Basic, plan around the monthly app-promotion budget and max CPI. Keyword, negative-keyword and ad-group plans require Advanced. For a reporting integration, an authorized Apple Ads Platform API connection supplies first-party data. [Compare Apple Ads solutions](https://ads.apple.com/app-store/help/apple-ads-basic/0001-compare-apple-ads-solutions) · [Apple Ads Platform API](https://ads.apple.com/app-store/help/campaigns/0022-use-the-apple-ads-platform-api)

For an existing Advanced account, read the placement, campaign settings and reporting period. In search results, use the Search Terms report to distinguish the actual query from the entered keyword and match source. For other placements, use campaign, ad group or ad reports at the available level. ASO.dev Data MCP can supply organic App Store rank and search popularity and, with a Marketing plan, who advertises on a term and the searches where a competitor's ads were seen. ASO.dev Console MCP can inspect the selected store listing. Campaign budgets, bids, paid performance and ad assignments belong to the advertiser's Apple Ads account. With only a product brief, deliver a proposed setup and label unmeasured economics as assumptions. [ASO.dev Data MCP](https://aso.dev/tools/mcp/) · [ASO.dev Console MCP](https://aso.dev/metadata/mcp-server/)

## ASO analysis: organic context before spending

Check what the listing already earns for each query theme, so paid coverage complements it.

1. ASO.dev Data MCP `getAppKeywordRankingsCurrent` with the planned terms as `keywords` for the storefront, and `getKeywordPopularityMetricsLatest` for the shortlist. Estimate the credits first.
2. ASO.dev Console MCP `get_editor_data` (`asoOnly: true`, the same `country`) for the title, subtitle and keyword field. Search Match draws on the listing, so a listing that omits a theme gives it little to match.
3. With a Marketing plan, `getKeywordAdvertisers` for the shortlist (30 credits per keyword with ads) to see who already advertises and on how many days. Competitor terms from `getAppAdKeywords` are candidates to check for relevance: an observed ad reveals neither the bid nor the result.
4. `get_apple_media_data` for the screenshots a default ad would show, and `get_reviews_data` for the recent reviews a searcher may read.

| Organic position for a relevant term | Paid reading | Metadata reading |
|---|---|---|
| Top 3, own brand | Defensive coverage only if competitors advertise on it. Check with `getKeywordAdvertisers`, or Share of Voice through `apple-search-ads-intelligence` | None |
| Top 10, non-brand | Paid adds a second position. Judge it on incremental downloads | Protect the tokens in any rewrite |
| Ranked below the top 10 | Paid can cover the gap now | Candidate for stronger placement through `metadata-editor` |
| Unranked, relevant | Discovery or an exact test | Candidate for the next metadata release if the query converts |
| Unranked, weak fit | Leave out | None |

List the listing fixes that should precede spend, such as a missing theme or screenshots that do not show the advertised feature. Paid results for a term later become evidence for `keyword-research`.

## Pick the placement and destination

| Goal | Placement | What to prepare |
| --- | --- | --- |
| Capture a specific search intent | Search results | Query themes, search bid strategy and the default product page or a relevant custom product page (CPP) ad variation |
| Reach users before they type a query | Search tab | Audience and budget for this placement, default page or CPP destination |
| Introduce the app on the App Store front page | Today tab | Approved localized CPP, assets and an eligible market |
| Reach people browsing other app pages | Product pages | Category relationship (all, similar or different categories) and a placement-specific budget |

Keywords, Search Match and the choice between Manage Bids and Maximize Conversions belong to search results. Check placement eligibility for the app and storefront. A request for a specific competitor's product page calls for explaining the available category control. A search for its brand can instead be evaluated as a search-results opportunity. [Apple placement options](https://ads.apple.com/app-store/help/ad-placements/0081-ad-placement-options) · [Campaign settings](https://ads.apple.com/app-store/help/campaigns/0005-create-campaigns)

## Choose the search results strategy

- **Manage Bids** gives the advertiser control over max cost per tap (CPT) and keyword selection. Use it when the brief calls for specific bids, strict query targeting or a pre-order plan. An individual keyword bid overrides the ad group's default. Search Match is set per ad group. [Bid controls](https://ads.apple.com/app-store/help/bids-and-budget/0062-set-and-adjust-bids)
- **Maximize Conversions** uses automatic bids to pursue a target average cost per tap-through install after launch. Its automatic ad group requires Search Match, reaches all eligible users and uses the default product page. An additional ad group can use specific keywords, an audience or a custom ad. Negative keywords are available. Use target CPA and daily budget as levers. Apple recommends allowing about two weeks for learning before assessing performance. When proposing a switch from Manage Bids, flag that Apple archives existing bids and adds an automated ad group. [Automatic bidding and strategy changes](https://ads.apple.com/app-store/help/campaigns/0095-maximize-conversions) · [Learning and pre-orders](https://ads.apple.com/app-store/best-practices/maximize-conversions)

## Route search terms to the right ad group

For Manage Bids, group known queries by intent: own brand, category, and relevant competitor terms where appropriate. Use positive exact match with Search Match off for these groups. Fund separate campaigns where budgets or market economics need independent control. With limited traffic, groups can share a campaign and its budget. For discovery, separate a broad-keyword group with Search Match off from a Search Match group seeded by the app listing and Apple's matching system, without manually added keywords. [Apple campaign structure](https://ads.apple.com/app-store/best-practices/campaign-structure) · [Search Match](https://ads.apple.com/app-store/help/campaigns/0006-understand-search-match)

- **Promote a query.** Work from the actual search term. Check relevance, spend, mature attributed installs, target CPA, and any available downstream outcome. Propose adding a worthwhile query to its destination group as exact. Once that group can serve, propose an exact negative in the discovery source. If discovery shares a campaign with the destination, scope the negative to the discovery ad group(s). A campaign-level exclusion there would also block the intended destination.
- **Exclude a query.** An exact negative blocks the literal query. Positive exact keywords can also match close variants, including reordered words or translations. A broad negative blocks searches containing all its words in any order. Review legitimate queries it could exclude. When changing an existing keyword's match type, specify a new keyword and a pause for the old one if required. [Positive and negative match types](https://ads.apple.com/app-store/help/keywords/0059-understand-keyword-match-types)
- **Hold for evidence.** A recent query with two taps and zero installs usually needs more observation. A query clearly requesting a feature the app lacks can justify an exact negative on relevance grounds immediately. Never turn a hidden or grouped reporting row into a literal keyword.

## Budget and decision

The daily budget controls average daily spend. Apple may spend more on an individual day. With a constant daily budget for a full month, Apple's monthly maximum is the daily budget times 30.4. After a mid-month change, Apple prorates the new budget for the remaining fraction of the month. Include spend already incurred when comparing the plan with the allowance. For a campaign with an end date, also check the scheduled number of days times the daily budget. Sum the planned exposure across campaigns sharing the allowance. If the user requires a hard cap on each day's spend, flag that constraint before suggesting an executable setup. [Apple budget rules](https://ads.apple.com/app-store/help/bids-and-budget/0016-manage-budgets)

For manual bids, derive an affordable average CPT from the user's economics: target cost per outcome × observed tap-to-outcome rate, using the same market and attribution basis. For first-time acquisition, count only tap-through new downloads in that rate. For a subscriber goal, use a mature, attributable subscriber cohort. For example, 50 taps, 10 mature tap-through installs and USD 32 spend imply a 20% conversion rate, USD 3.20 CPA and USD 0.64 average CPT. A USD 4 install target supports an average CPT of USD 0.80 if conversion holds. A max CPT bid is an auction control. The estimate alone does not justify raising a bid, particularly for brand traffic or when the actual goal is paid subscriptions.

Give the requester a reviewable setup or change list. Specify the target campaign/ad group, storefront, placement, destination, match or exclusion scope, bid strategy, budget and end date. For each proposed change, identify its supporting observation, success metric and the condition for revisiting it. A planning request finishes with the proposal. A live campaign change needs specific authorization and an Apple Ads account connection with the required access.
