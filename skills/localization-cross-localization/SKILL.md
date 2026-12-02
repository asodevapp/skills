---
name: localization-cross-localization
description: "Use when the user wants to localize App Store or Google Play metadata, translate/adapt listings, expand to international markets, prioritize countries, adapt local keywords, localize screenshots, or use App Store cross-localization strategy."
metadata:
  version: 1.2.1
---

# Localization and Cross-Localization

Localize metadata and optimize country-level keyword coverage. Treat localization as market adaptation, not literal translation.

## Workflow

1. Read the selected listing’s current locales with Console MCP `get_editor_data` (Apple) or `get_google_editor_data` (Play), or use the supplied listing export. Preserve default language and existing translations.
2. Read project context when available: current markets, app UI languages, audience, monetization, and brand tone.
3. Identify whether the app UI/content is localized or only the store listing is localized.
4. Prioritize target countries and locales.
5. For Apple, distinguish a supported display language from observed keyword indexing in that storefront. Record the date and source of a cross-localization claim. Keep the terms needed for a phrase in one localization. ASO.dev reports that Apple combines terms within a localization. Test the actual phrase in the target storefront. [Apple storefront languages](https://developer.apple.com/help/app-store-connect/reference/app-information/app-store-localizations/) · [ASO.dev cross-localization](https://aso.dev/metadata/cross-localization/) For Play, select the listing, its targeting and its translations. A Play language can serve several countries.
6. For Apple, compare local seed terms with Data MCP search results or popularity for the target supported country: check the country with `getSupportedKeywordCountries` (1 credit), then `getKeywordPopularityMetricsLatest` for candidate local terms (6 each) and `getCollectedKeywordSearchResults` for who holds the top 10 (prices are a snapshot; estimate with `dry_run`). For Play, use Play acquisition/search-term exports or dated local observations. Record the source and confidence for each theme.
7. Assign a keyword theme per locale.
8. Adapt the fields and screenshots actually present in that store. For Play, use title, short description and full description.
9. Validate the draft with `validate_ai_companion_data` using target `appMetadata` or `googleMetadata`, then check placeholders and URLs. Review duplicate-term warnings for words repeated across locales indexed in the same storefront. For a requested edit, match the open editor to the app and version/listing. If an approved locale is missing, use `create_editor_locales` or `create_google_editor_locales`, then re-read the locale set. Stage only the requested fields with `bulk_fill` (Apple) or `bulk_fill_google` (Play main listing) and review before Save. For a Play custom store listing, return its own localized diff unless a tool explicitly identifies that custom listing.

## ASO.dev localization tooling

Use these ASO.dev concepts when available:

- Cross Localization: one table for App Store localizations; optimize titles, subtitles, and keywords by country/localization coverage.
- Bulk Editor: translate or copy fields across many locales and detect duplicates.
- App localization tools: `.arb`, `.strings`, and `.xcstrings` may be relevant when the user asks for app UI strings, not only store listing metadata.
- Translation providers can include Google Translate, DeepL, OpenAI, Claude, or DeepSeek depending on the user's configured ASO.dev settings.

Store listing localization and app UI string localization are related but different tasks. Do not imply the app UI is localized just because the store listing is localized.

## Market prioritization

Score markets directionally. Do not invent market size, ARPU, or competitor data.

| Factor | What to inspect |
|---|---|
| Market size | App category demand, iOS/Android presence, current traffic |
| Competition | Localized competitors, keyword difficulty, category saturation |
| Effort | Language complexity, UI readiness, screenshot/content work |
| Revenue potential | Paid conversion, subscription/IAP fit, purchasing power |
| Strategic fit | Local need, seasonality, cultural fit, support capacity |

Use the app's current country visits, installs, conversion, support capacity and product-language coverage to rank candidate markets. Identify a native reviewer for unfamiliar terminology and markets where the store page will precede UI translation.

## Keywords are not translations

Never assume translated keywords are good ASO keywords.

For each market:

- Use local seed terms and autocomplete/search data when available.
- Check local competitors and category wording.
- Adapt concepts, not words.
- Preserve brand/product names intentionally.
- Avoid duplicated keyword coverage across title, subtitle, and keyword field unless deliberate.

Examples of concept adaptation:

- English "budget tracker" may become German "Haushaltsbuch" or Japanese "家計簿" depending on search behavior.
- English "planner" may map to task, calendar, habit, or study terms by market and app category.

## Cultural adaptation checklist

| Element | Check |
|---|---|
| Screenshots | UI language, text overlays, currency, dates, names, devices |
| Tone | Formal/informal, directness, emotional intensity |
| Imagery | Local relevance, diversity, taboo/sensitive symbols |
| Colors | Cultural associations and accessibility |
| Social proof | Local press, local users, local ratings only if true |
| Pricing | Local expectations and storefront price consistency |
| Legal/privacy | Required links, claims, regulated category wording |

## Metadata checklist

For each target locale:

- Title/name within limit
- Subtitle/short description within limit
- Apple keyword field is locally researched. Check the final comma-separated string, including separators, against Apple’s 100-byte limit, particularly for CJK and accented text. [Apple field reference](https://developer.apple.com/help/app-store-connect/reference/app-information/platform-version-information/)
- Description is culturally adapted, not word-for-word translated
- Apple promotional text matches local season/event if used
- What's New is localized for each release
- Screenshots/app preview text match the localized listing
- Native speaker or local ASO review marked when needed

## Rules

- Translate intent, not words.
- Do not blindly copy English keywords.
- Preserve brand and product names, placeholders and approved legal wording. Use verified localized destinations or approved legal translations when available.
- Avoid wasting Apple keyword space on duplicated tokens. For Play, keep phrases natural across the short and full descriptions.
- Mark locales needing native speaker review.
- Do not localize listing promises beyond what the app UI/content supports.
- Do not invent local competitors, keyword volume, market score, or revenue impact.
- For regulated categories, flag local compliance review.

## Output

```md
# Localization and Cross-Localization Plan

App:
Target countries:
Current localizations:
App UI/content localized:

## Market prioritization
| Market | Locale(s) | Size | Competition | Effort | Revenue fit | Priority |
|---|---|---|---|---|---|---|

## Current issues
| Locale | Issue | Fix |
|---|---|---|

## Keyword theme by locale
| Locale | Theme | Primary keywords | Avoid |
|---|---|---|---|

## Localized metadata
### locale-code
- Title:
- Apple subtitle, keywords and promotional text:
- Play short and full descriptions:
- Description notes:
- Screenshot notes:
- Native review needed:

## Cultural notes
| Market | Adaptation | Risk |
|---|---|---|

## Validation
- Character limits:
- Local keyword research:
- Placeholder/URL safety:
- App UI support:
- Translation provider/source:
- Native review:
```
