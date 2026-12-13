---
name: subscription-lifecycle
description: "Use when the user wants to optimize subscription lifecycle and subscriber retention: trial start, trial conversion, renewal, churn, cancellation, grace period, billing retry, dunning, win-back offers, lapsed subscribers, subscriber LTV, renewal rate, or resubscribe strategy."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# Subscription Lifecycle

Use this for the end-to-end subscription journey: trial -> paid conversion -> renewal -> churn prevention -> billing recovery -> win-back.

Use `monetization-strategy` for paywall/pricing design. Use `in-app-subscriptions` and `pricing-availability` for App Store and Google Play subscription metadata, offer terms, prices and availability.

## Workflow

1. Scope the app, store, markets, product, billing period and signup cohort. Use an owner brief or available project context.
2. Identify subscription products, groups, durations, trials, intro offers, promo offers, win-back offers, price changes, and target territories.
3. Collect lifecycle metrics if available: trial starts, trial-to-paid, renewal rates, voluntary churn, billing retry/grace period recovery, win-back, LTV, MRR, refund rate, cancellation reasons, and cohort age.
4. Compare cohorts at the same age. Calculate trial conversion only after the trial and observation window have elapsed. Distinguish turning off auto-renew from losing paid access, and unpaid billing failures from voluntary churn.
5. Recommend actions without inventing metrics or benchmarks.
6. Source counts and renewal events from the owner's subscription or billing analytics. Data MCP's Apple reviews can surface billing complaints but cannot measure churn or establish why a subscriber left. Where outcomes are unavailable, present hypotheses with the specific cohort report needed to test them.

## Store evidence and action

- **Apple.** Console MCP `get_apple_subscription_offers` and `get_retention_messages` can confirm what is configured for the selected app. For copy edits use the existing `messageId` and matching editor `pageId` from `openEditors`. An approved `fill_retention_message` stages changes there. Saving `linkSubscriptionIds` moves a subscription from its previous message. A supplied `shownOffers[subscriptionId]` replaces its entire offer list, and `[]` clears it. Omit both for a text-only change. Creating a record with `create_retention_message` immediately reserves one of ten messages with an immutable reference name. Confirm that action and name first.
- **Google Play.** Confirm product, base plan, offer and region via `get_google_subscription_details` and `get_google_pricing_data`. For recovery after a payment decline, distinguish grace (access continues), account hold (access suspended), and a recovered renewal. Segment recovery metrics by the base plan and state in the owner's data. Return configuration changes as Play Console steps unless the connected tool explicitly supports them.

## ASO analysis: tie subscriber quality to acquisition

Downloads show how much traffic the listing wins. Subscriber outcomes show which of that traffic is worth winning.

| Segment | Evidence | Listing decision it informs |
|---|---|---|
| Acquisition source: search, browse, referrer, paid | The owner's cohort report by source | Where to spend optimization effort |
| Product page: default or a custom page | App Store Connect page metrics with cohort data | Which message attracts subscribers who stay |
| Storefront | Trial start, conversion and renewal by country at equal cohort age | Where localization or local pricing pays back |
| Paid query theme | Apple Ads search terms joined to cohorts at the level both support | Which terms deserve organic coverage (`keyword-research`) |
| Billing and cancellation complaints | Console MCP `get_reviews_data` / `get_google_reviews_data`. ASO.dev Data MCP `queryAppReviews` for competitors | Wording to correct in the listing or the offer |
| Promise against configuration | `get_editor_data` / `get_google_editor_data` against `get_apple_subscription_offers` and `get_google_pricing_data` | Trial or renewal claims that do not match what is configured |

When a segment brings many trials but few renewals at the same cohort age, compare what its entry point promised with what the paid tier delivers before changing the price. Data MCP supplies keyword ranks for the themes involved (`getAppKeywordRankingsCurrent`). It holds no subscriber data, so every lifecycle number here comes from the owner.

## Lifecycle map

```text
Install -> trial start -> trial activation -> paid conversion -> renewal
              |                  |                 |              |
              v                  v                 v              v
          no trial          no conversion     voluntary churn  billing issue
                                                    |              |
                                                    v              v
                                               win-back       grace/retry recovery
```

## Stage diagnostics

| Stage | Signals | Typical actions |
|---|---|---|
| Trial start | Low paywall view -> trial start | Improve paywall timing, value prop, eligibility clarity |
| Trial activation | Trial users do not reach aha moment | Nurture sequence, onboarding, feature prompts |
| Trial conversion | Trial starts do not become paid | Value recap, annual/monthly plan clarity, trial-end messaging |
| Renewal | Month 1/2/3 renewal drops | Improve activation, lifecycle messaging, product value delivery |
| Voluntary churn | Paid access expired after cancellation; report disabled auto-renew separately as intent | Exit survey, value recap, pause/discount if appropriate |
| Involuntary churn | Unrecovered billing failure and expired access; monitor active retry and grace separately | Grace period, payment update messaging, server entitlement handling |
| Win-back | Lapsed subscriber cohorts | New value, targeted offer, direct link/email/push where eligible |

## Trial strategy

- Match trial length to time-to-value.
- Nurture users with value, not pressure.
- Show trial users what they achieved before asking them to pay.
- Do not use fake urgency or hide renewal terms.
- If trial conversion is weak, diagnose activation before changing price.

Trial nurture examples:

| Moment | Message goal |
|---|---|
| Day 0 | Confirm trial start and first action |
| Early trial | Drive core feature use |
| Mid-trial | Show progress, proof, or advanced feature |
| Near end | Recap value and explain what continues after renewal |
| Last day | Clear renewal reminder and plan choice |

## Churn prevention

Common voluntary churn causes:

- Not enough usage or habit formation
- Paid value not understood
- Price sensitivity
- Missing feature
- Technical issue or bad support experience
- Seasonal use case
- Competitor switch

Cancellation flow ideas:

- Value recap based on real usage
- One-tap cancellation reason survey
- Support route for bugs/billing confusion
- Lower tier, pause, or limited discount only when product and platform support it
- Avoid blocking cancellation or hiding platform subscription management.

## Billing recovery and grace period

For Apple auto-renewable subscriptions, Billing Grace Period is configured per app in App Store Connect, not per product. Apple offers 3, 16 or 28 days. For weekly subscriptions the corresponding effective durations are 3, 6 and 6 days. Check the eligible renewal types (all renewals or paid-to-paid only) and deployment environment before estimating the affected cohort.

Use the entitlement state and expiry reported by the store. Record separately a failed charge, retained access during grace, loss of access and a later recovery. For example, if eight of 20 distinct failed renewals recover within the same follow-up window, recovery is 40%. Count each renewal opportunity once across retries and label immature windows separately.

## Win-back

Use for lapsed or churned subscribers.

- Segment by lapse age, prior tenure, plan, churn reason, and value reached.
- Start with product value/new feature messaging before deep discounts.
- Apple win-back offers can be configured in App Store Connect for eligible churned subscribers and merchandised through App Store surfaces, direct links, and in-app StoreKit experiences when implemented.
- Verify eligibility, regions, offer identifiers, images, and streamlined purchasing behavior before launch.

## Output

```md
# Subscription Lifecycle Report

App:
Subscription group/products:
Period:
Markets:

## Lifecycle metrics
| Stage | Metric and eligible cohort | Observation window | Value | Next action |
|---|---|---:|---|---|

## Diagnosis
Weakest stage:
Why:
Evidence:

## Recommendations
| Priority | Stage | Action | Expected effect | Related skill |
|---:|---|---|---|---|

## Trial and renewal plan
- Trial length/message:
- Activation milestone:
- Trial-end recap:
- Renewal nurture:

## Churn and win-back plan
- Cancellation survey:
- Voluntary churn action:
- Billing recovery action:
- Win-back segment:
- Offer/message:

## Store configuration follow-up
- `in-app-subscriptions`:
- `pricing-availability`:
- MCP/API availability:
```

## Rules

- Do not invent metrics, subscriber counts, benchmarks, offer eligibility, price points, recovery rates, or LTV.
- Label directional benchmarks as assumptions if the user has no data.
- Do not recommend dark patterns, hidden cancellation, misleading trial copy, fake urgency, or unclear renewal terms.
- Treat price changes, grace period changes, and win-back offers as high-impact configuration changes that need explicit approval and validation.
- Verify platform capabilities and App Store Connect settings before giving implementation-specific instructions.

## References

- [Google Play subscription lifecycle](https://developer.android.com/google/play/billing/lifecycle/subscriptions)
- Apple Billing Grace Period: `https://developer.apple.com/help/app-store-connect/manage-subscriptions/enable-billing-grace-period-for-auto-renewable-subscriptions/`
- Apple win-back offers: `https://developer.apple.com/documentation/storekit/supporting-win-back-offers-in-your-app`
