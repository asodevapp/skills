---
name: monetization-strategy
description: "Use when the user wants to design or optimize app monetization: pricing, paywalls, subscriptions, in-app purchases, free trials, intro offers, revenue optimization, conversion to paid, paid app strategy, freemium strategy, or ads/IAP/subscription mix."
metadata:
  author: ASO.dev LLP
  version: 1.4.0
---

# Monetization Strategy

Use this for high-level app monetization strategy. Use `subscription-lifecycle` for trial conversion, renewal, churn, billing recovery, and win-back. Use `in-app-subscriptions`, `in-app-purchases`, and `pricing-availability` for Apple and Google Play product copy, regional pricing and offers.

## Workflow

1. Identify the store, app, audience, countries, acquisition channels and current model. Separate the storefront promise (“what can I do with this app?”) from what the paywall actually unlocks.
2. Verify the current offering. ASO.dev Console MCP reads Apple IAPs and subscriptions through `get_apple_in_app_purchases_data`, `get_apple_subscriptions_data` and `get_apple_subscription_pricing`. For Google Play use `get_google_subscription_details` and `get_google_pricing_data` to identify the actual product, base plans and regional terms. Use a catalog export or paywall screenshots if those tools are unavailable.
3. Source financial outcomes from the owner's revenue reports, subscription cohorts or billing analytics. Separate store, currency, period, gross customer price and net proceeds. Data MCP provides public App Store metadata and reviews for positioning; it cannot establish competitor revenue, trial conversion, LTV or Play pricing.
4. Connect one observed bottleneck to one experiment. For a listing with strong acquisition but weak paid activation, compare what the listing promises, what the app delivers and which eligible users reached the paywall before proposing a price change. Specify the decision metric, comparison group and a refund or retention guardrail.
5. Return strategy and a store-specific implementation handoff. A pricing recommendation or copy draft carries no authorization to change a store product.

## ASO analysis: monetization signals in the store

| Signal | Evidence | Reading |
|---|---|---|
| Listing promise against the paywall | Console MCP `get_editor_data` / `get_google_editor_data`, the product reads above and paywall screenshots | Features presented as free that sit behind payment lead to low-star reviews |
| Price and paywall complaints | `get_reviews_data`, `get_google_reviews_data`. Give the share of low-star reviews with this theme and the sample size | Whether the objection is the price, the timing or unclear terms |
| Competitor models | ASO.dev Data MCP `queryAppChartWithMeta` for the price and public in-app purchases of category leaders | Which models the category uses. Not what they earn |
| Free and grossing positions | `queryAppChart` for the category's free and grossing charts, `getAppRankingsHistory` for the app | A rank comparison only. It gives no revenue figure |
| Competitor monetization complaints | `queryAppReviews` with `ratings: [1, 2]` for competitor IDs | Objections to avoid or to position against |
| Outcome by acquisition source | The owner's revenue or cohort report by source, campaign or product page | Which traffic pays |

Keep store signals and financial results apart. The first show positioning and objections. The second decide the experiment. When reviews show an expectation gap, correct the listing wording through `metadata-editor` before changing the price.

## Model selection

| Model | Best for | Watch-outs |
|---|---|---|
| Freemium + subscription | Productivity, health, education, content, pro tools | Needs recurring value and churn control |
| Freemium + consumable IAP | Games, credits, boosts, repeatable purchases | Revenue can be volatile |
| Non-consumable IAP | Permanent feature or content unlock | Explain what persists and how access is restored |
| Paid upfront | Niche/pro tools with clear value | Lower install volume and harder UA |
| Free + ads | Content, casual games, high-volume apps | UX impact and lower ARPU |
| Hybrid | Mature apps with multiple user segments | Complexity and paywall confusion |

## Subscription strategy

- Free tier should create habit and show value, not replace paid value.
- Check the commitment period as well as the billing interval. An annual commitment billed monthly carries different terms from a cancellable monthly subscription.
- Compare annual and monthly plans at equal cohort ages, accounting for refunds and retention before choosing which plan to emphasize.
- Free trial length should match time-to-value.
- Do not recommend "lifetime" for subscriptions; lifetime belongs to non-consumable IAP or paid unlocks.
- Do not invent prices or discounts. Use category benchmarks only as directional inputs, not facts.

## Paywall strategy

Choose timing based on value moment:

| Timing | Best for |
|---|---|
| Onboarding | Strong brands or apps where value is obvious |
| After aha moment | Most freemium apps |
| Feature gate | Utility/productivity when intent is clear |
| Usage limit | Content/tools with measurable usage |
| Trial start | Apps with enough value during trial to convert |

Paywall checklist:

- Benefit-led headline, not only "Go Premium"
- 3-5 clear paid benefits
- Pricing options with annual value shown if true
- Trial/intro offer wording is explicit
- Eligible returning purchasers can recover their entitlements through the platform’s supported flow
- Close/back affordance is visible
- Claims are consistent with subscription/IAP metadata

## Metrics

Use one reporting period, store, currency and revenue basis per calculation. Count distinct users in the corresponding eligible cohort. Mark ratios with zero denominators as unavailable. Match acquisition cost and contribution to the same cohort.

| Metric | Formula |
|---|---|
| ARPU | Revenue / total users |
| ARPPU | Revenue / paying users |
| Conversion | Paying users / eligible users |
| Trial-to-paid | Distinct first-paying users from matured trials / eligible users in those matured trials |
| Observed revenue per acquired user | Cumulative cohort revenue through a stated age / acquired users in that cohort. For a lifetime forecast, specify future retention and margin assumptions. |
| Payback period | First cohort age at which cumulative contribution after variable costs covers cohort acquisition spend. Report “not reached by [age]” if the data ends earlier. |

For example, a cohort of 100 acquired users costs $600 to acquire. Contributions of $400 and $300 in the first two months recover the acquisition spend during month two. Dividing CAC by one month’s profit per user assumes constant contribution.

## Optimization levers

- Improve paywall timing and message.
- Clarify paid value in subscription/IAP metadata.
- Test annual emphasis, trial length, intro offers, and price points.
- Add a secondary revenue stream only if it fits user intent.
- Reduce churn before raising prices when retention is weak.
- Localize price/value messaging for high-priority territories.

## Output

```md
# Monetization Strategy

App:
Category:
Markets:
Current model:
Current prices/offers:

## Diagnosis
| Area | Current | Issue | Opportunity |
|---|---|---|---|

## Recommended model
Model:
Why:
Risks:

## Pricing and offer direction
| Product/tier | Current | Recommendation | Rationale |
|---|---|---|---|

## Paywall strategy
- Timing:
- Headline angle:
- Benefits to show:
- Trial/offer wording:
- Required trust elements:

## Roadmap
| Timing | Action | Related skill |
|---|---|---|

## Metrics to track
| Metric | Current | Target/decision rule |
|---|---|---|

## Store configuration follow-up
- `in-app-subscriptions`:
- `in-app-purchases`:
- `subscription-lifecycle`:
- `pricing-availability`:
```

## Rules

- Do not invent revenue, conversion, retention, CAC, LTV, category benchmarks, prices, or competitor data.
- Avoid dark patterns: hidden close buttons, unclear renewal, misleading "free", fake scarcity, or confusing cancellation wording.
- Make subscription renewal, trial, intro offer, and paid access clear.
- Treat price changes and territory availability as high-impact; require explicit user approval before any fill/write.
