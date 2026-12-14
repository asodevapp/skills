---
name: pricing-availability
description: "Review App Store app, purchase and subscription prices or Google Play base plan, offer-phase and one-time product prices, availability and CSV templates using ASO.dev Console MCP."
metadata:
  author: ASO.dev LLP
  version: 1.4.1
---

# Pricing and Availability

Use this skill for price points, price schedules, territory availability, regional rollout, app pricing, IAP pricing, subscription pricing, intro/promo/win-back offer pricing, CSV price templates, and availability audits.

## MCP workflow

| Change | Read with ASO.dev Console MCP | Apply path after approval |
|---|---|---|
| Apple paid app or IAP price | `get_apple_app_pricing` with the app or IAP target. Inspect base territory, equalized and manual prices and schedules. | `fill_apple_app_prices` stages changes in the matching price editor. |
| Apple subscription or offer | `get_apple_subscription_pricing` for the billing plan and `get_apple_subscription_offers` for eligibility, territory and duration. | `fill_apple_subscription_prices` stages grid prices. `fill_apple_subscription_offer` stages new offer settings; for a saved win-back or retention offer, passing `existingOfferId` writes those settings directly to App Store Connect. |
| Google Play base plan, offer phase or one-time purchase option | `get_google_pricing_data` with the product, target type and regions. Distinguish saved values from `unsavedChanges`. | `fill_google_prices` stages only on the matching open price screen. Use the returned IDs. Rental options are read-only; a free-trial phase supports availability only. Percentage phases use percent units. |

For a proposed change, present the store, entity, region, currency, current and proposed value, availability, timing and any existing subscriber impact known from the configuration. When an editor is required, resolve a target mismatch before staging. The user reviews and saves staged prices in the editor. For a direct write, confirm that exact store action and verify by reading back. If the tool list lacks the needed operation (for example, app distribution territories), provide a scoped diff for the appropriate store console. Use the owner's pricing export when Console MCP is unavailable.

## Price changes with a wider effect

- **Apple app and IAP.** A new schedule needs a base-territory price and starts immediately. Changing that base price also changes prices in automatically equalized territories. Setting the app’s base price to zero makes the app free. A price entered for another territory creates a manual price there. If the request says “change only the base country”, show the affected equalized territories before staging. For an IAP pass `target: in_app_purchase` and the matching `inAppPurchaseId`. Invalid rows reject the full batch. [Apple app prices](https://developer.apple.com/help/app-store-connect/manage-app-pricing/set-a-price/)
- **Apple subscriptions.** Match the subscription, `pricingType` and `planType` to the open editor. A `monthly_commitment` plan bills monthly on a one-year commitment. On an existing win-back or retention offer, report any settings written directly separately from prices still awaiting Save.
- **Google Play.** Match the returned product, base plan, offer, zero-based phase or purchase option to the open editor. Enter currency amounts in regional currency units. For a 20% discount pass `price: 20` with `currencyCode: "%"`. The accepted percentage is above 0 and below 100. For a free-trial phase, change availability only. A rental option has no writable price here. Invalid regions stage nothing.

## ASO analysis: price and availability audit

| Check | Evidence |
|---|---|
| Listing locales against availability: a localized listing for a territory where the app or product is not sold, or a sold territory with no fitting locale | Console MCP `get_editor_data` / `get_google_editor_data` with the pricing reads. App distribution territories from the store console |
| Regional spread: each territory's price beside the base price, in its own currency | `get_apple_app_pricing`, `get_apple_subscription_pricing`, `get_google_pricing_data`. Compare across currencies only with a stated exchange rate and date |
| Copy against price: prices, trials or discounts stated in descriptions, promotional text or screenshots | Listing reads against the prices and `get_apple_subscription_offers` |
| Scheduled changes that land inside a campaign, event or featuring window | Price schedules in the same reads |
| Competitor price for a paid app in the same storefront | ASO.dev Data MCP `queryAppSummary` (1 credit per app and country) |
| Price change as a timeline marker | The change date and scope, for `app-analytics` |

Visibility starts with availability: an app that is not distributed in a storefront cannot rank there, whatever its metadata says. Report findings by entity, territory and currency. A price or territory finding is a recommendation for the owner. It is not an instruction to stage a change.

## Required snapshot

- Entity type: app, IAP, subscription, offer, or territory availability
- Entity ID/product ID/subscription ID
- Current regional price, currency, unit and Apple price point or Play target ID
- Current territories
- Scheduled price changes
- Start/end dates
- Offer/trial details, if relevant
- Status and editability

## ASO.dev pricing methods

When using ASO.dev pricing docs or exports, identify which pricing method is intended:

| Method | Use when |
|---|---|
| Apple price points | The user wants native App Store tier distribution without extra adjustment |
| Big Mac Index | Broad purchasing-power alignment with wide country coverage |
| Purchasing Power Parity | More formal country-level affordability strategy, often useful for B2B/long-term pricing |
| Spotify / Netflix index | Benchmarking against familiar subscription services |
| Starbucks / Numbeo / iPhone index | Audience-specific affordability benchmarks |
| Fixed payout amount | The user wants to target proceeds per sale across countries |
| Custom multiplier | The user has their own country coefficients |
| CSV price template | The user wants to download, edit, reuse, or apply an ASO.dev price template |
| Imported Excel prices | The user has a preapproved spreadsheet price list |

Also check whether the task is a recalculation, a scheduled/rescheduled price change, or a price point editor/import/export workflow.

## CSV price templates

The ASO.dev Apple subscription and IAP price editors import country prices from CSV or XLSX. Import creates a price reference that can be used to recalculate prices for a chosen product. A template is distinct from a store price schedule. [ASO.dev price editor and import](https://aso.dev/metadata/editor-pricing/)

1. Identify the target product and obtain the source file. Preserve a reusable original unless the user requests an in-place update.
2. Inspect the header and map the territory code or country name, price and currency columns. Confirm whether the import uses USD for all rows or the per-row currency. Resolve ambiguous country names against storefront IDs.
3. Check duplicate territories, malformed prices, missing currency and skipped rows. Where the importer reports a partial match, list the unprocessed rows before recalculation. An unmatched price is missing data, never a zero-price instruction.
4. Preview the recalculated store price points and differences from the current schedule. Confirm base-market effects, subscriber treatment and effective dates in the pricing editor. Extra CSV columns such as dates do not schedule a price change.
5. Report the stage reached (file prepared, imported reference, recalculated draft or saved schedule) and preserve the user’s requested scope.

## Output

```md
# Pricing and Availability Plan

Entity:
ID:
Country/territories:
Status:
Template source:
Template output:

## Current state
| Item | Value | Notes |
|---|---|---|

## Proposed change
| Scope | Current | Proposed | Effective date | Reason |
|---|---|---|---|---|

## Risk check
- Revenue impact:
- Existing subscribers affected:
- Territory removals:
- Scheduled changes conflict:
- CSV schema valid:
- Import/apply dry run:
- New template ready:
- User approval needed before write:
- MCP fill available:
```

## Rules

- Do not invent price points, currencies, exchange rates, tax treatment, or territory availability.
- Do not edit CSV template identifiers, headers, or locked/system columns unless explicitly requested.
- Do not apply a modified CSV template without showing the diff and getting explicit approval.
- Do not remove a territory or raise a price unless the user explicitly requested it.
- Mention subscriber impact when subscription prices change.
- Keep marketing wording separate from actual pricing configuration.
