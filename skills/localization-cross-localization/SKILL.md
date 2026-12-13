---
name: localization-cross-localization
description: "Use when the user wants to localize App Store or Google Play metadata, translate/adapt listings, expand to international markets, prioritize countries, adapt local keywords, localize screenshots, or use App Store cross-localization strategy. Also covers Game Center leaderboard, achievement, leaderboard set, activity and challenge localizations."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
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

## ASO analysis: audit existing localizations

Run this before adding locales, so the effort goes to the weakest market and not to the next language on the list.

| Check | Evidence |
|---|---|
| Completeness by locale: title, subtitle or short description, keyword field, description, screenshots | Console MCP `get_editor_data` / `get_google_editor_data`, `get_apple_media_data` / `get_google_media_data` |
| Untranslated fields: text identical to the primary locale | Same reads |
| Storefront set: the locales indexed in a target Apple storefront, empty locales in that set and words repeated across it | `get_editor_data` with `country`, and the duplicate-term warnings of `validate_ai_companion_data` |
| Local visibility: ranked terms and rank distribution in the storefront | ASO.dev Data MCP `getAppKeywordRankingsCurrent` per country. Estimate with `dry_run` before looping over countries |
| Local vocabulary: terms the top local apps use in title and subtitle | `getCollectedKeywordSearchResults` for native seed terms, `queryAppSummary` for the apps found |
| Performance by country: impressions and conversion against localization state | App Store Connect or Play Console export |
| Local reputation: rating and themes for the storefront | `get_reviews_data` with `country`, or `queryAppReviews` with `countries` |

Read the pattern. Traffic with weak conversion and no native listing points to localization. A native listing with few ranked terms points to keyword choice. An empty locale in a storefront's indexed set is unused keyword space, to be filled with terms that fit that storefront. Rank the fixes by market, then pass field changes to `metadata-editor`.

## ASO.dev localization tooling

Use these ASO.dev concepts when available:

- Cross Localization: one table for App Store localizations; optimize titles, subtitles, and keywords by country/localization coverage.
- Bulk Editor: translate or copy fields across many locales and detect duplicates.
- App localization tools: `.arb`, `.strings`, and `.xcstrings` may be relevant when the user asks for app UI strings, not only store listing metadata.
- Translation providers can include Google Translate, DeepL, OpenAI, Claude, or DeepSeek depending on the user's configured ASO.dev settings.

Store listing localization and app UI string localization are related but different tasks. Do not imply the app UI is localized just because the store listing is localized.

## Game Center localization

For a game, localize Game Center content into the same locales as the listing so leaderboards, achievements and challenges read naturally in each market. Use ASO.dev Console MCP:

1. `get_game_center_data` (works with the Game Center screen closed; includes unsaved changes). Narrow with `contentKinds` (`leaderboards`, `achievements`, `leaderboardSets`, `activities`, `challenges`), `resourceIds`, `locales` (App Store codes such as `de-DE`), `search` (reference name or vendor identifier) and `limit` (default 100, up to 500 per kind). It returns states, versions and current localizations.
2. Draft per resource and locale within the limits: name 30 characters; description and pre-earned description 120; score suffixes 15. Fields by kind:

   | Kind | Fields |
   |---|---|
   | Leaderboards | `name`, `description`, `formatterSuffix`, `formatterSuffixSingular` |
   | Achievements | `name`, `description` (earned), `preEarnedDescription` |
   | Leaderboard sets | `name` |
   | Activities, challenges | `name`, `description` |

   Keep game terms, scores and units consistent with the localized app and listing. Do not reveal hidden achievements in pre-earned text.
3. Show the table and get approval. There is no `validate_ai_companion_data` target for Game Center; check lengths yourself.
4. `fill_game_center_localizations` with `items: [{resourceId (or vendorIdentifier), contentKind, localizations: {"de-DE": {...}}}]` and `confirmApply: true`. It needs the Game Center screen open (`screen_required` otherwise), creates missing locales and stages unsaved changes; omitted fields keep their values.
5. Check `readyToSave` and `incompleteLocales` in the result. New achievement locales need an image per locale, which the user adds on the screen. The user reviews and presses **Save**; nothing reaches App Store Connect before that.

Workflow: `get_mcp_capabilities({"workflow":"game_center_localization"})`.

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

## Localization audit
| Storefront | Locales indexed | Complete | Untranslated or empty | Ranked terms and date | Conversion and source | Finding |
|---|---|---|---|---:|---|---|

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
