---
name: in-app-purchases
description: "Prepare localized Apple In-App Purchase or Google Play one-time product copy, confirm entitlements and regional availability, and stage supported changes with ASO.dev Console MCP. Also audits the purchase catalog for localization gaps, naming and consistency with the listing."
metadata:
  author: ASO.dev LLP
  version: 1.4.0
---

# In-App Purchases

Use this skill for Apple IAPs and Google Play one-time products. For recurring plans, use `in-app-subscriptions`.

## MCP workflow

1. Identify the store, app, product ID and purpose of the purchase. Confirm what the user receives, whether it is consumed and, for time-limited access or a rental, its duration. Preserve the store's configured type.
2. **Apple.** Use ASO.dev Console MCP `get_apple_in_app_purchases_data` for display names, descriptions and the working version. It includes non-renewing subscriptions. An open editor may return unsaved edits; retain them. Regional app/IAP prices are available separately via `get_apple_app_pricing`.
3. **Apple localization.** Show a field-by-locale diff for the exact product. With approval, stage the selected text using `fill_apple_in_app_purchase_localizations` on the open In-App Purchases screen. Send only changed `name` and `description` under `inAppPurchases[product ID or Apple ID].localizations[locale]`, with `confirmApply: true`. A new locale needs a display name. Apple requires 2–30 characters for that name and at most 45 for the description. A one-character name such as `金` fails the store minimum even if the editor accepts it. An invalid entry rejects the entire fill. Review the returned result and save the staged changes in the editor. [Apple IAP fields](https://developer.apple.com/help/app-store-connect/reference/in-app-purchases-and-subscriptions/in-app-purchase-information/)
4. **Google Play.** For a one-time product identify the package, product and purchase option (buy or rent). Read regional prices/availability with `get_google_pricing_data`. Use the one-time product editor or a supplied catalog export for its localized name and description. In the ASO.dev one-time product editor the title and description are required, with limits of 55 and 200 characters. Return a diff for the product’s localization, keeping buy/rent terms specific to each purchase option.
5. For price changes see `pricing-availability`. Data MCP's public App Store metadata cannot confirm product entitlements, an owned product's review state or transaction revenue.

## ASO analysis: audit the purchase catalog

Purchase names are store copy. A promoted Apple in-app purchase can appear on the product page and in search results, so the catalog belongs in a listing audit.

| Check | Evidence |
|---|---|
| Completeness: display name and description per product and locale, against the listing's locales | Console MCP `get_apple_in_app_purchases_data` with `get_editor_data`. For Play, the one-time product editor or an export |
| Untranslated or out-of-limit text | Same reads, against Apple's 2–30 characters for the name and 45 for the description |
| Naming system: one pattern across products, with quantities and durations stated | Same reads |
| Consistency: a feature or pack carries the same name in the listing description, screenshots and paywall | `get_editor_data` / `get_google_editor_data` and supplied paywall screenshots |
| Price ladder: prices by product and territory, gaps and outliers | `get_apple_app_pricing` with the IAP target, `get_google_pricing_data` |
| Promotion readiness: promoted image and review state for products worth showing on the page | IAP editor |
| Competitor catalogs: public in-app purchase names and, where returned, prices of category leaders | ASO.dev Data MCP `queryAppChartWithMeta` (3 credits per 20 rows at snapshot prices) |

Report findings by product ID, locale and field. A competitor's public catalog shows what is offered, not what sells. Stage text fixes through the localization fill above and send price findings to `pricing-availability`.

## Snapshot for the requested change

- Product ID
- Store and product type; for Google Play, purchase option ID and type
- Reference name
- Display name and description by locale
- Price or price tier
- Availability/territories
- Apple review screenshot and promoted IAP image, if applicable
- Status

## ASO.dev editor surfaces

In the Apple IAP editor, check the following when relevant.

- For an Apple product, check localization, country availability and review status independently of the app version; use the reported price points.
- IAP edit card: reference name, product ID, localizations, review notes, App Review image, Promoted IAP image, and missing-metadata status.
- Bulk localization: create/manage localizations for names and descriptions across supported locales; track character counters, readiness, and per-locale status.
- Action panel: regional availability, price tier editor, delete purchase, and notes/images for App Review.
- Review assets: IAP review images are required; review notes should explain the purchase clearly for App Review.
- Review and publication: Save sends the draft to App Store Connect. Changes to localized text require review and the old text remains visible until approval. Submit the first item of each IAP type with a new app version. Later items of that type can be submitted separately once the first is approved and the app has an approved version. [Apple submission rules](https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-in-app-purchase/)

## Copy rules

- Consumables must state what is consumed or topped up.
- For a permanent unlock, state what the user keeps. For time-limited access or a Play rental, use the configured access period.
- Do not invent quantities, features, duration, price, or availability.
- Do not use “lifetime” unless the product is truly permanent.
- Product IDs and reference names are internal; do not optimize them as user copy.
- Keep review notes factual and reviewer-facing, not marketing copy.
- Treat deletion as irreversible and never recommend it without explicit user intent.
- Treat price, availability, and submission actions as high impact; produce a diff and ask for explicit confirmation before applying.

## Output

```md
# In-App Purchase Update

Product ID:
Type:
Country:
Locale:
Status:

## Current state
| Field | Current | Issue |
|---|---|---|

## Proposed metadata
### Display name
`...`
Characters:

### Description
`...`
Characters:

## Diff
| Field | Current | Proposed | Reason |
|---|---|---|---|

## Validation
- Entitlement clear:
- Product type matches copy:
- Price/availability unchanged unless requested:
- Review asset present:
- Review notes needed:
- Promoted IAP ready:
- Local changes vs saved changes clear:
- Submit for review needed:
- MCP fill available:
```
