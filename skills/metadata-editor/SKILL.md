---
name: metadata-editor
description: "Use when the user wants to write, rewrite, optimize, compare, validate, or bulk-fill Apple App Store or Google Play metadata in ASO.dev: title, subtitle, keyword field, description, promotional text, short description, full description, or What's New."
metadata:
  author: ASO.dev LLP
  version: 1.4.0
---

# Metadata Optimization

Write App Store and Google Play metadata that balances search visibility, conversion, clarity, and compliance.

## Workflow

1. Read the selected app and current values with ASO.dev Console MCP: `get_editor_data` for Apple or `get_google_editor_data` for Play. With no connection, use a supplied export or pasted baseline and identify missing fields.
2. Take positioning, tone and product facts from the brief, current app or supplied context. The optional project-context tool is debug-only.
3. Identify platform, country, locale, target keywords, and page type: default listing, release metadata, CPP/PPO draft, or Google listing.
   For CPP/PPO, route page-specific assets and copy to the custom page or treatment workflow. Prepare Google custom listing and experiment text for the matching object in Play Console. The available Google editor text fill serves the main listing or release notes.
4. For iOS research, use ASO.dev Data MCP ranks or popularity for the requested storefront, date and app. For Google Play, use actual Play acquisition terms, localized listing evidence or user-supplied research. Label unmeasured suggestions.
5. Draft only requested locales and fields.
6. Validate each merged locale record with `validate_ai_companion_data` using `appMetadata` or `googleMetadata` and `data.localizations`.
7. When authorized to stage the draft, send only the changed fields and requested locales with `confirmApply: true` to `bulk_fill` or `bulk_fill_google`. Verify the locale-by-field result and report `fallbackLocales`, `skippedFields` or `skippedInfoOnlyLocales` and inspect the actual field values. Use the exact existing locale keys because the Apple editor can resolve an unsupported regional variant to a different localization. Store saving and submission are separate actions.

## ASO analysis before a rewrite

Diagnose the current fields before drafting. For the App Store, join the owned fields (Console MCP `get_editor_data` with `asoOnly: true` and the target `country`) with rank evidence for the same storefront: ASO.dev Data MCP `getAppKeywordRankingsCurrent` with the field's terms as `keywords`, and `getKeywordPopularityMetricsLatest` for a shortlist. Estimate the credits first. For Google Play, join `get_google_editor_data` with the Play Console search-term report.

| Current state of a term | Reading | Typical proposal |
|---|---|---|
| In a field and ranked in the top 10 | Working | Keep its tokens in place |
| In the keyword field, ranked lower | Relevant but weakly placed | Test it in the subtitle or title, if it fits the positioning |
| In a field, checked and unranked | Low relevance or strong competition | Candidate to replace, unless the field changed recently |
| Ranked but in no field | Ranking through other tokens or signals | Decide whether explicit coverage is worth the space |
| In the target set, absent and unranked | Gap | Add by priority |

Record per field as well: the share of the title used by the brand, title words repeated in the subtitle or keyword field, unused keyword bytes, and whether the first lines of the description state the main benefit.

For every token a draft removes, list the ranked terms that depend on it with their current ranks. Save the pre-change ranks with their date and note the release date. Afterwards compare matched days with `getAppKeywordRankingsHistory`. A rank change after the release is an observation. Check ads, featuring and seasonality before calling it an effect.

## Quality gate

- Recommended fields must be copy-paste ready: no placeholders, no unresolved brackets, exact character counts, and platform-specific limits respected.
- If app positioning, audience, monetization, proof, support URLs, or target keywords are missing, ask or mark the gap in analysis; do not invent it inside final metadata.
- Provide alternatives for high-impact fields, but clearly label one recommended option.
- Treat implementation steps separately from metadata copy so the user can paste fields without cleanup.

## ASO.dev editor context

When ASO.dev editor data is available, use it instead of guessing:

- Smart Metadata Editor: current values, length checks, preview, previous-version reuse/rollback, import/export, Fastlane, direct App Store Connect save, and review submission context.
- Bulk Editor: all localizations, duplicate detection, copy from past versions, AI/Google/DeepL translation state.
- Cross Localization: title/subtitle/keyword coverage by country-localization combination.
- Timeline/Changelog: previous metadata and release history for before/after comparisons. ASO.dev Data MCP `queryAppChangelog` and `queryAppTimeline` return the same public release history for the app or a competitor (Pro or Marketing); the keyword field is never in it.
- Version workflow: app version, release type, build selection, age rating, server notifications, primary localization, and localization add/delete state may affect what is safe to draft or fill.

## Platform limits

### Apple App Store

| Field | Limit | Search role |
|---|---:|---|
| `title` | 30 | Search relevance and visible identity |
| `subtitle` | 30 | Indexed |
| `keywords` | 100 bytes including commas ([Apple field specification](https://developer.apple.com/help/app-store-connect/reference/app-information/platform-version-information/)) | Indexed, hidden |
| `promotionalText` | 170 | Conversion, not indexed, can change without app version |
| `description` | 4000 | Product positioning and conversion |
| `whatsNew` | 4000 | Update communication |

### Google Play

| Field | Limit | Search role |
|---|---:|---|
| `title` | 30 | Indexed |
| `shortDescription` | 80 | Indexed and visible |
| `fullDescription` | 4000 | Indexed and conversion |

## Optimization framework

### Title

- Include the strongest target keyword naturally when possible.
- Keep the canonical brand when the project or brief specifies it, including in a descriptor-first title. Confirm the accepted spelling for the target locale.
- When positioning allows, compare a functional descriptor first with a brand-first option. Choose the clearest wording for the target audience.
- Keep it readable in search results.
- Avoid wasting characters on legal marks unless required.
- Provide 3 options when optimizing a title.

Good structures:

- `Primary Keyword: Benefit Phrase`
- `Primary Keyword - Secondary Intent`
- `Primary Keyword by Brand`
- `Known Brand: Primary Keyword`

### Apple subtitle

- Add secondary keywords and benefit language.
- Do not repeat title keyword words unless there is a clear strategic reason.
- Make it conversion-friendly, not just a keyword list.
- Provide 3 options when optimizing a subtitle.

### Apple keyword field

- Separate terms with commas and omit padding after separators. Keep internal spaces in meaningful phrases when intentional.
- Send the Apple editor field as a single comma-joined string. Count the UTF-8 bytes in the final value, including separators.
- Exclude duplicates of the app name, subtitle and category. Check each keyword against Apple's field specification, which calls for more than two characters per keyword.
- Prefer singular forms unless data supports plural.
- Do not include app name, competitor brands, `app`, or `free`.
- Prioritize by relevance first, then popularity/opportunity.

### Apple description

- Write primarily for conversion. Apple identifies title, subtitle, keywords and primary category as textual relevance signals. Use the description to explain the product in the user's language. [Apple App Store search](https://developer.apple.com/app-store/search/)
- The first 2-3 lines should communicate the core user benefit before users tap "more".
- Use benefits before feature lists.
- Include only real proof: ratings, awards, press, usage numbers, or testimonials the user provides.
- Do not add emoji unless the brand tone supports it.

Suggested structure:

1. Hook
2. Main benefits
3. Key features
4. How it works
5. Trust/proof
6. Call to action

### Google description

- Balance conversion and natural keyword coverage.
- Front-load the most relevant terms in the first paragraph; the first ~250 characters should stand alone before expansion.
- Use variants and synonyms; do not keyword-stuff.
- Use bullets and line breaks for scanning.
- Keep density natural and readable.

### Promotional text

Use for timely messaging:

- feature launches
- seasonal campaigns
- In-App Events
- limited-time content
- real awards or milestones

Do not hardcode prices, dates, discounts, or availability unless current data or the user confirms them.

## Apple rules

- Check the exact Apple keyword string at the locale boundary, including separator bytes.
- Remove duplicate words across the title, subtitle and keyword field when they consume keyword space.
- Do not add competitor trademarks or unsupported claims.
- Do not change URLs, privacy text, or legal copy unless explicitly requested.
- Flag weak hooks such as "Welcome to..." or generic "best app for..." claims.
- Flag unused character budget only when adding characters would improve relevance or conversion.

## Output

```md
# Metadata Optimization Package

App:
Platform:
Country:
Locales:
Target keywords:

## Diagnosis
| Locale | Field | Issue | Fix |
|---|---|---|---|

## Rank evidence
| Term | Locale and field | Rank and date | Popularity | Decision (keep, move, replace, add) |
|---|---|---:|---:|---|

## Recommended metadata
### locale-code
| Field | Recommended | Length and unit | Keywords covered | Rationale |
|---|---|---:|---|---|

## Alternatives
| Field | Option | Copy | Length and unit | Angle |
|---|---|---|---:|---|

## Keyword coverage matrix
| Keyword | Title | Subtitle/short description | Keyword field | Description | Notes |
|---|---|---|---|---|---|

## Before/after
| Field | Current | Recommended | Improvement |
|---|---|---|---|

## Validation
- Field limits (characters, except Apple keywords in UTF-8 bytes including commas):
- Keyword duplication:
- Ranked terms removed or moved (term, rank, date):
- Keyword research source:
- Unsupported claims:
- URLs/privacy/legal unchanged:
- MCP validation:
- Ready for scoped editor fill:
```

## Fill payload rule

For an approved Apple fill, use the locale keys returned by the editor and a locale-to-fields map, as in this illustrative example:

```json
{
  "locales": ["EN_US"],
  "fields": ["title", "subtitle", "keywords"],
  "data": {
    "EN_US": {
      "title": "Example Planner",
      "subtitle": "Organize your study week",
      "keywords": "timetable,homework"
    }
  },
  "confirmApply": true
}
```
