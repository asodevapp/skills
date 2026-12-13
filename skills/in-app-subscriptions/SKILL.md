---
name: in-app-subscriptions
description: "Prepare Apple subscription group and product localizations or Google Play subscription titles, descriptions and benefits. Check supporting plans and offers before editing. Also audits the subscription catalog for localization gaps and for trial or price claims in the listing that no configured offer supports."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# In-App Subscriptions

Use this skill for Apple auto-renewable subscriptions and Google Play subscription products, including localized copy, billing plans and offer wording.

## MCP workflow

1. Identify the store, product ID, target locales and requested operation (copy, pricing, or offer configuration). Separate the product's recurring benefit from the price and eligibility of one specific plan.
2. **Apple.** Console MCP `get_apple_subscriptions_data` reads groups, products, localizations and any reported unsaved edits. Use `get_apple_subscription_pricing` and `get_apple_subscription_offers` for configured regional terms. For an approved text diff, `fill_apple_subscription_localizations` stages localized fields in the open Subscriptions editor with `confirmApply: true`. Use `subscriptions[id or productId].localizations[locale]` for name and description (Console limits 35 and 55 characters) or `groups[groupId].localizations[locale].name` for a group display name (2–75 characters). For storefront copy, use Apple’s published IAP limits of 2–30 characters for the name and up to 45 for the description. Apple asks for the duration in a promoted subscription’s display name. A 35-character name can pass the Console check but exceeds Apple’s published limit. [Apple IAP fields](https://developer.apple.com/help/app-store-connect/reference/in-app-purchases-and-subscriptions/in-app-purchase-information/) · [Promoting IAPs](https://developer.apple.com/app-store/promoting-in-app-purchases/)

   The group’s custom app name is read-only. Include a name for any new locale, and correct invalid fields before retrying the whole batch. Review the staged diff before Save.
3. **Google Play.** Read subscription-level titles, descriptions and ordered benefits via `get_google_subscription_details`. Separately read the base plan, regional availability and offer phases via `get_google_pricing_data`. The same product copy can appear with multiple base plans. Avoid presenting a single trial or billing period as universal.
4. **Play listing edits write directly to Google Play.** When asked to draft or translate, return the diff only. Apply an explicitly approved diff with `update_google_subscription_listings` and `confirmApply: true`. Scope the payload by product ID, then locale and changed fields. Use `data[productId][locale]` with a nonblank title for any new locale. The Console limits are 55 characters for the title, 80 for the description and four ordered benefits of up to 40 characters each. Omit untouched fields. Sending a benefits list replaces it, including an empty list to clear it. Inspect `verification` and re-read any `pendingProductIds` or interrupted writes before retrying.
5. Use supplied catalog/offer exports when a connection is unavailable. Price and offer actions have separate permissions and effects (see `pricing-availability`). Data MCP does not return subscriber-level records.

## ASO analysis: audit the subscription catalog

| Check | Evidence |
|---|---|
| Completeness: group and product names and descriptions per locale, against the listing's locales | Console MCP `get_apple_subscriptions_data` with `get_editor_data`. For Play, `get_google_subscription_details` with `get_google_editor_data` |
| Clarity: duration and tier readable from each name, and names distinguishable inside the group | Same reads |
| Claim match: every trial, intro price or discount stated in the description, promotional text or screenshots exists as a configured offer in each territory where that copy is shown | `get_apple_subscription_offers`, `get_apple_subscription_pricing`, `get_google_pricing_data` |
| Play benefits: benefit lists present, ordered and translated | `get_google_subscription_details` |
| Billing complaints: confusion about trials, renewals or cancellation | `get_reviews_data` / `get_google_reviews_data`. ASO.dev Data MCP `queryAppReviews` for competitors |
| Competitor plans: public subscription names and, where returned, prices of category leaders | Data MCP `queryAppChartWithMeta` |

A listing that promises a free trial in a territory with no such offer is the first finding to report: give the locale, the sentence and the missing offer. The owner decides whether to fix the copy through `metadata-editor` or the offer through `pricing-availability`. Public catalogs show what competitors offer, not their conversion or revenue.

## Snapshot for the requested change

- Apple group ID and display name, or Google Play package, base plan ID and offer ID if applicable
- Product ID
- Reference name
- Duration
- Display name and description by locale
- Price and territories
- Free trial, intro offer, promo offer, win-back offer
- Upgrade/downgrade relationship
- Apple review screenshot or other required assets
- Status

## ASO.dev subscription workflow

When ASO.dev subscription data or docs are relevant, account for:

- Localized group and product copy. Verify the subscription’s actual terms against the store configuration independently of the translation.
- Subscription group and product relationship, including upgrade/downgrade levels.
- Terms, payment frequency, trial, intro offer, promo offer, and win-back offer wording.
- Transition to the price editor for country-level pricing and purchasing-power adjustments.
- Save, submission and approval are separate states. Apple requires a new app version for the first auto-renewable subscription and at least one subscription with a new group. [Apple submission rules](https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-in-app-purchase/)

## Copy rules

- Ground renewal and cancellation wording in the actual plan. On Play, prepaid access expires unless topped up, while an installment plan carries a payment commitment. If the same subscription has prepaid and auto-renewing base plans, keep shared listing copy focused on the entitlement and put plan-specific renewal or trial wording on the matching offer. [Google Play subscription plans](https://support.google.com/googleplay/android-developer/answer/12154973)
- Never call a subscription “lifetime”.
- Do not say “free” without trial/renewal context.
- Do not hardcode prices in descriptions unless the user specifically requests it.
- Do not present an introductory offer as a permanent discount.

## Output

```md
# Subscription Update

Subscription group:
Product ID:
Duration:
Country:
Locale:
Status:

## Current state
| Field | Current | Issue |
|---|---|---|

## Proposed metadata
### Group display name (Apple) or benefits (Play)
`...`
Characters:

### Product display name
`...`
Characters:

### Description
`...`
Characters:

## Plan naming system
| Product ID | Current | Proposed | Reason |
|---|---|---|---|

## Validation
- Renewal, expiry or installment commitment clear:
- Duration clear:
- Trial/offer wording safe:
- Price/availability unchanged unless requested:
- Localizations checked:
- Change status: proposed, staged in Apple editor, Play verification pending, or verified in Play:
```
