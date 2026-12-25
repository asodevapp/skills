---
name: apple-search-ads-intelligence
description: "Analyze Apple Ads (ASA, formerly Apple Search Ads) competitor visibility, Share of Voice, auction snapshots, ad creatives and custom product pages. Read ad keywords, advertisers, custom product pages and Share of Voice through ASO.dev Data MCP and connect them to organic App Store keyword or creative tests."
metadata:
  author: ASO.dev LLP
  version: 1.5.0
---

# Apple Ads competitive intelligence

Start with the decision the user wants to make. Investigating a competitor's brand coverage calls for sampled ads. Deciding whether to raise your own bid also needs account performance. Keep the app ID, exact search term, storefront, period with time zone, device if available and source alongside every observation.

## Select an ASO.dev view

| Question | Evidence to collect |
|---|---|
| Where should we investigate an advertiser? | Ads Overview compares an app's average daily distinct observed search terms by country and slot. Check available days. A covered day with zero sightings counts as zero. A day without data drops out of the average. The cross-country summary uses dates with shared coverage. [Ads Overview](https://aso.dev/ads/overview/) |
| Where was a particular app or creative seen? | Start with the app ID in App Ads. Open a creative's keyword count to see queries associated with it in that country. The count measures distinct observed queries. [App Ads](https://aso.dev/ads/ad-info/) |
| Which ads show for a query right now? | With a Marketing plan, ASO.dev Data MCP `getLiveKeywordSearchResults` with `include_ads: true` and no `app_id` returns `sponsored_results` beside the organic page: advertiser apps with `rank` among the ads, in countries where ASO.dev reads Apple Search Ads. It is one live check (36 credits, 6 when the page has no ads), not a share over time. |
| Who appeared for a specific query? | Start with the exact query and storefront in Keyword Ads. Collect advertiser IDs, slot, observed creative and CPP link where available. Broad match and Search Match can surface an ad even when the advertiser never added that exact keyword. [Keyword Ads](https://aso.dev/ads/keywords-ads/) |
| Is another app gaining visibility over time? | Use the tracked keyword and country in Share of Voice, or `getAppAdsShareOfVoice` once per period. Record both slot counts, the comparison period, last check and personalization setting (standard, personalized or combined). [Share of Voice](https://aso.dev/ads/sov/) |
| Who was observed in one auction check? | Auction Insights produces a one-time task report. Preserve its run time and completion status. Report order lists the apps discovered during the run. Use the first observed ad position for the slot. A single run cannot establish a visibility trend or disclose bids. [Auction Insights](https://aso.dev/ads/auction/) |
| Which message does a competitor use for this intent? | CPP Explorer groups observed default creatives, A/B variants and custom product pages. Filter by app IDs, country, period and slot, then follow available keyword associations. An empty result means no matching evidence was returned. A variant appearing in this dataset gives no test outcome. [CPP Explorer](https://aso.dev/ads/cpp-explorer/) |

## Read ad data through Data MCP

With a Marketing plan, ASO.dev Data MCP answers most of these questions without an export. Other plans get `403 marketing_required` and spend nothing: use a shared ASO.dev view or export instead. All tools cover iPhone search. Prices are a snapshot; estimate with `dry_run: true`.

| Question | Tool | Credits |
|---|---|---:|
| Who advertised on these keywords in the last 7, 30, 60 or 90 days? | `getKeywordAdvertisers`, any keywords, up to 200 per call | 30 per keyword with ads |
| On which searches were this app's ads seen? This does not prove that it targets the exact keyword | `getAppAdKeywords` | 100 per started 1,000 returned keywords |
| Which custom product pages does it advertise with? | `getAppAdCustomProductPages` | 150 per app and country |
| Which searches is one page made for? | `getAppAdCustomProductPageKeywords` with that `cpp_id` | 100 per started 1,000 returned keywords |
| How often does one app hold Ads 1 and Ads 2? | `getAppAdsShareOfVoice`, tracked keywords only | 20 per keyword, 10 for own apps |
| How do all advertisers share a keyword? | `getKeywordAdsShareOfVoice`, tracked keywords only | 100 per keyword |
| Which keywords are tracked, and how many places are left? | `getAdsSovKeywordList` | 1 |
| Start or stop tracking | `updateAdsSovKeywordList` after approval | 1 |

Work from cheap and broad to exact:

1. **Find the terms.** `getAppAdKeywords` for one competitor, or `getKeywordAdvertisers` for the user's core terms. The keyword list is plain text, the most often observed first. Its order is not a share, and terms that someone tracks for Share of Voice stand higher because they are checked more often. When `total_keywords` exceeds `limit`, a larger `limit` reads and charges the list again from the start, so ask first.
2. **Read the message.** `getAppAdCustomProductPages`, then the keywords of one or two pages. An empty answer means the app advertised only with its ordinary product page or not at all. Pages with identical media share their days and keywords.
3. **Measure the few that matter.** Check the list with `getAdsSovKeywordList` and propose which keywords to track. After approval call `updateAdsSovKeywordList`. Data opens one hour later and never covers the time before tracking started, so give a new keyword a day or two before drawing conclusions. Removing a keyword from the last project that tracks it closes its data at once, and adding it again starts over: confirm removals by name.
4. **Compare periods.** Each answer is one total for its range (up to 90 days). For this week against last week, make two calls with their own `date_from` and `date_to`, and check `tracking_started_at`: a range that starts earlier is cut to the start of tracking.

Read the statuses before the numbers. `ready` with a share of 0 means others advertised and this app did not. `no_data` means no app advertised in the checks counted in `total_observations`. `collecting` and `not_tracked` say nothing about the ads. For one to four known apps `getAppAdsShareOfVoice` is cheaper than `getKeywordAdsShareOfVoice`.

`getKeywordAdvertisers` reports days seen in each place from 1 to 7 checks a day. Present it as regularity ("in the first place on 18 of 30 days") and never as Share of Voice. An advertiser that runs ads for a few hours can be missed.

## Interpret the share

ASO.dev labels the top Search Results ad **Ads 1** and the second ad, observed at the third result on the page, **Ads 2**. Both belong to the Search Results placement. Apple determines where an eligible ad appears. Advertisers cannot choose or bid for either slot individually. [Search Results placement](https://ads.apple.com/app-store/help/ad-placements/0082-search-results)

- **Per-slot SOV.** Divide the app's observations in that slot by the report's sample total for that slot. The detailed chart includes recorded “No ads” checks in the Ads 1 denominator. Ads 2 uses its own observed second-position total. A missed collection supplies no observation. For an overall sample share, sum the two numerators and denominators before dividing. If a denominator is unavailable or zero, report the coverage gap.
- **Changes.** Compare like query, storefront, slot, personalization mode and time windows. Give numerator, denominator and change in percentage points when available. ASO.dev checks a tracked term about every 7 minutes, with and without personalization; Data MCP returns both together, up to about 410 observations a day. Actual checks and gaps determine the sample. A lower top-slot share can accompany a change in ad coverage even if the advertiser's bidding is unchanged.
- **First-party Impression Share.** Apple's account report divides the advertiser's impressions in the first or any ad position by total searches for that term in the market. Keep the returned metric label and any range. Its Rank compares advertisers on impression share. Organic rank measures position in unpaid results. [Apple Ads metric definitions](https://ads.apple.com/app-store/help/reporting/0023-reporting-options-and-definitions)

## Turn an observation into a test

1. Identify the intent behind a recurring advertiser, screenshot or CPP. Keep the observed search term distinct from the targeting keyword. Record any claim and the actual screen or feature shown. A competitor sighting cannot reveal its spend, conversions, match type or campaign settings.
2. For **organic evidence** in the same iPhone storefront, use ASO.dev Data MCP. Choose `getLatestKeywordSearchResults` for a stored snapshot, `getAppKeywordRankingsHistory` for dated organic ranks and `getKeywordPopularityMetricsLatest` for current relative demand. Use history when the comparison needs dated evidence. Latest search results have no observation timestamp. Label the retrieval time separately. Estimate Data MCP credits before calling a metered tool. Preserve source and scale for popularity: Apple Ads Insights can report 1–5 while ASO.dev presents SAP on its own 1–100 scale. An ASO.dev SAP of zero indicates missing data. [ASO.dev SAP](https://aso.dev/aso/sap/) · [Data MCP](https://aso.dev/tools/mcp/)
3. For **campaign economics**, request the owner's Apple Ads Search Terms or Ads report scoped to the same app, market, dates and ad group, as appropriate. Compare matched queries or ad variations using compatible spend, taps and attributed installs. The ASO.dev MCP servers do not supply Auction Insights or an Apple Ads account's campaign figures. Without a Marketing plan, use a shared ASO.dev view, export or screenshot for sampled ad observations. With organic data alone, identify promising terms and leave paid exposure unknown.
4. Recommend a specific action tied to the evidence. For a localized creative test, state the audience, the original screenshot or message to try, how the app delivers it, the comparison and the primary measure. For an organic gap, inspect the editable localization through Console MCP before drafting a field change. For brand defense, check the owner's impression share and acquisition costs before proposing spend. Report the source, scope, strongest observation, alternative explanation and next measurement. Drafting a test requires no campaign activation or metadata write. [Console MCP](https://aso.dev/metadata/mcp-server/)

## ASO analysis: paid pressure on organic terms

For the terms that matter organically, show how much of the top of the results page ads take and who takes it. Build one row per term.

| Column | Source |
|---|---|
| Term, storefront, period | The agreed core set |
| Own organic rank on matched days | ASO.dev Data MCP `getAppKeywordRankingsHistory` |
| Popularity with its date | `getKeywordPopularityMetricsLatest` |
| Ads 1 sample: checks, share with no ad, leading advertisers and their shares | Data MCP `getKeywordAdsShareOfVoice` for tracked terms, or the ASO.dev Share of Voice view or export. For untracked terms, `getKeywordAdvertisers` gives days instead of shares |
| Own Ads 1 and Ads 2 sample share | Data MCP `getAppAdsShareOfVoice` (half price for own apps), or the same view |
| The term's tokens in the owned fields | ASO.dev Console MCP `get_editor_data` (`asoOnly: true`) |

| Pattern | Reading |
|---|---|
| Own brand term, a competitor holds a steady Ads 1 share | People searching the brand see a competitor first. Evaluate brand defense with the owner's account data |
| Generic term, organic top 3, one advertiser dominates Ads 1 | The organic position sits under a paid result. Weigh paid coverage against a stronger first screenshot or a CPP |
| Generic term, frequent no-ad checks | Little observed paid pressure in this sample. It says nothing about cost |
| A competitor CPP built around a feature, on a term the app ranks for | A message to answer with original creative or a subtitle change |

Keep the organic and paid series separate and dated. A metadata proposal from this table still starts from the current field read and goes through `metadata-editor`.

**Worked example.** In two synthetic, comparable weeks for the US query “Example Maps offline”, your Ads 1 sample share went from 15/50 to 12/60, a decline from 30% to 20% (10 percentage points). Twelve of the latest 60 checks showed no ad. Your Ads 2 share was 6/24, or 25%. A competitor's CPP emphasized offline use, while your organic rank stayed at 1. Check the owner's US search-term report for the same weeks before proposing a bid change. If your product supports offline use, test an original CPP showing the offline workflow for that intent and evaluate tap-through install conversion against a comparable baseline. Keep the observed competitor placement and your eventual campaign result as separate findings.
