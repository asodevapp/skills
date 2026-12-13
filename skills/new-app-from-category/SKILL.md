---
name: new-app-from-category
description: "Wizard for launching a new App Store app from category research: read the category chart, pick the apps that compete for the theme, collect their growing and ranked keywords, check popularity, create the bundle ID and App Store Connect app record, and fill the first metadata draft on a given theme. Use for requests like 'create a new app in category X, get the top competitors and their growing keywords, and fill the metadata about Y'."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# New App from Category Leaders

A guided workflow that combines ASO.dev Data MCP (research, credits) and ASO.dev Console MCP (app setup and drafts, no Developer API credits). Ask for approval at every gate marked **Approve**.

Read first: `asodev-data-mcp`, `app-store-connect-mcp`. For copy rules use `metadata-editor` and `keyword-coverage`. If the launch storefront is not decided yet, run `aso-market-entry` first.

## Before you start

Check with the user, and stop if something is missing:

- Data MCP for the research steps: an active Indie, Pro or Marketing plan or team seat with Developer API credits, connected through OAuth sign-in or a Developer API key (`asodev-data-mcp`). With OAuth, the connection must be allowed to spend credits.
- An Apple ID session in ASO.dev: the user signs in under **Developer -> Developer Portal** with their Apple ID, primary password and two-factor code. Only the user can do this, in the ASO.dev interface. Never ask for the password or the code in chat. An API key alone cannot create an app record.
- An Apple role that can create apps: Account Holder, Admin or App Manager.

## Inputs

Ask for anything missing before spending credits:

- Theme or positioning (one sentence), category (name or App Store category ID) and country, default `US`.
- Platform kit: `ios_app_store` (default), `macos_app_store` or `macos_dmg`.
- How deep to read the chart (default top 100 free) and the credit budget (default 200).

Ask for these before creating anything, and repeat them back for confirmation:

- **App name**: shown on the App Store, up to 30 characters, must not be used by another app. It can be a working name; the optimized title comes later through `bulk_fill`.
- **Bundle ID** (reverse-DNS, explicit, no wildcard). Permanent for the app.
- **SKU**: internal and permanent.
- **Primary language**, for example `en-US`.
- **Team**: if `get_apple_app_setup` shows several providers or teams, the user picks one; pass its exact ID as `providerId`.
- **Company name**: only for the first app in the account (`companyName`). It becomes the developer name on the App Store and cannot be changed.

## Steps

### 1. Competitors from the category chart (Data MCP)

1. `getSupportedAppCategories` -> category ID (1 credit). Skip if the user gave an ID.
2. `queryAppChartWithMeta` with `type: free`, `limit: 100` (3 credits per 20 rows, so 15). Add `paid` or `grossing` only if the user asks. The top 10 of a broad category often has no app about the user's theme.
3. Pick the competitors: the apps whose title, subtitle or description match the theme. List them with chart position and the reason for each choice. These apps are the competitor set for every following step; do not switch to other apps later.
4. If fewer than three apps match, find competitors through search results instead: `getCollectedKeywordSearchResults` for 2-3 seed keywords of the theme returns the top 10 organic apps for each (3 credits per keyword). Use the apps that appear for several seeds.
5. Summarize each competitor: title, subtitle, rating, rating count, price, in-app purchases, and the promise in the first lines of the description.

### 2. Competitors' keywords (Data MCP)

1. Estimate first: `getAppKeywordRankingsMovers` with `dry_run: true` for one competitor, multiply by the number of competitors, add 6 credits per keyword for the popularity check, and show the total.
2. **Approve** the research budget.
3. For each competitor from step 1: `getAppKeywordRankingsMovers` with `direction: growing`, `period_days: 30`, `limit: 25`, `max_rank: 50` (up to 10 credits each). It compares only keywords where the app had a rank on both the first and the last day, so newly gained keywords are not listed. For a competitor's full set of current keywords, call `getAppKeywordRankingsCurrent` without `keywords` and page with `offset` and `meta.pagination.cursor_id` (6 credits per 250 keywords; prices are a snapshot, estimate with `dry_run`).
4. Merge terms, count how many competitors rank for each, and drop brands, trademarks and irrelevant terms.
5. Shortlist 10-15 terms that fit the theme. Check popularity with `getKeywordPopularityMetricsLatest` (6 each). For 2-3 key terms, `getCollectedKeywordSearchResults` shows who holds the top 10 (9 each).

Without Data MCP: ask for an ASO.dev export of the competitors' keywords (Spy or Keywords) and continue from the file.

### 2a. ASO analysis of the niche (Data MCP)

Before the creation gate, turn the research into a go, narrow or stop recommendation. Use the rows already paid for and add calls only within the budget.

| Signal | How to read it | Source |
|---|---|---|
| Who holds the key terms | Count distinct apps across the top 10 of the 2-3 key terms. The same few apps on every term means a concentrated niche | `getCollectedKeywordSearchResults` from step 2 |
| Incumbent strength | Rating and rating count of those apps | Step 1 summaries, or `queryAppSummary` (1 credit each) |
| Listing fit of the top 10 | How many of them name the theme in the title or subtitle. Few exact matches leave room for a focused title | Chart metadata, `queryAppSummary` |
| Demand | Popularity of the shortlist with its `popularity_date` | `getKeywordPopularityMetricsLatest` from step 2 |
| Shared vocabulary | Terms where several competitors rank | Merged rankings from step 2 |
| Unmet needs | Repeated complaints in the competitors' 1-2 star reviews, usable as positioning | `queryAppReviews` with `ratings: [1, 2]` (9 credits per 100) |

A competitor's growing keyword shows that its rank improved. It does not show that searches for the term grew. Give the recommendation with its evidence, the positioning it implies for the title and subtitle, and what was not checked. Show it before the creation gate in step 3.

### 3. App setup (Console MCP)

1. Make sure the user has signed in to Developer Portal in ASO.dev.
2. `get_apple_app_setup` with the bundle identifier and preset: read what exists, what is missing, and which providers or teams the Apple ID session has. Or start the built-in prompt `new-apple-app`.
3. Show the user one summary: name, bundle ID, SKU, primary language, team, company name if needed, preset. **Approve** creating the bundle ID and the app record.
4. `create_apple_bundle_id` with `projectId`, `bundleIdentifier`, `name`, `platform` and `confirmApply: true`. It reuses an existing compatible identifier.
5. `create_apple_app` with `projectId`, `bundleIdentifier`, `name`, `sku`, `primaryLocale`, `providerId`, `preset` and `confirmApply: true` (plus `companyName` for the first app). It returns the new app ID and its first version (1.0 by default).
6. Errors: if the team is not available in the Apple ID session, ask the user to sign in again or select the team, then reread setup. If Apple rejects the request (for example, the name is taken), read the apps for this bundle ID before retrying, because Apple may have accepted it; then ask the user for another name.
7. Signing, profiles and builds stay with the user's toolchain; report them separately.

### 4. First metadata draft (Console MCP)

1. `create_apple_app` does not select the new app in ASO.dev, and no MCP tool sets the category. Ask the user to refresh the app list, open the new app's metadata editor and choose the primary category in the **Category** field.
2. `get_editor_data` to confirm the right app and see empty fields. Use the locale keys it returns (for example `EN_US`) in validation and fills.
3. Draft for the primary locale: title (30), subtitle (30), keywords (100, comma-separated, no spaces after commas, no words repeated from title or subtitle, no plurals of the same word), promotional text (170), description. Keep the brand in the title. Use the shortlisted terms by priority: strongest relevance and popularity in title and subtitle, the rest in keywords. Keep a placement table for the shortlist: term, field, and the step 2 evidence behind it (competitors ranking, popularity and date). It is the baseline for the first rank check after release.
4. `validate_ai_companion_data` with target `appMetadata` on the complete candidate for the locale; fix blocking issues and review duplicate-term warnings.
5. Show the draft with character counts and which competitor insight each choice comes from.
6. **Approve**, then `bulk_fill` with `confirmApply: true`. If it returns `screen_required`, ask the user to open the editor.
7. The user reviews and saves in ASO.dev. Nothing is submitted for review.

### 5. After release

Offer to add the chosen keywords to tracking with `updateKeywordList` (1 credit) once the app is live, and to re-run step 2 in 30 days. At that point, compare the placement table with `getAppKeywordRankingsCurrent` for the same terms (half price for an app in the owner's active projects) and read the live fields with `get_editor_data` (`asoOnly: true`). Terms that are placed but still unranked go to `keyword-coverage` for a second look.

## Output

```md
# New app: <name>

Category / country:
Competitors studied:
Credits used: <n> (balance after: <n>)

## Competitors
| Chart position | App | Subtitle | Rating | Why it was chosen |
|---:|---|---|---:|---|

## Niche read
| Signal | Observation | Source and date |
|---|---|---|

Recommendation (go / narrow the theme / stop) and why:

## Keyword shortlist
| Keyword | Competitors ranking | Growing in | Popularity | Where it goes |
|---|---:|---|---:|---|

## Draft metadata (<locale>)
| Field | Text | Length |
|---|---|---:|

## Done in App Store Connect
- Bundle ID:
- App record:

## Next steps
```

## Rules

- Never copy a competitor's brand, title or distinctive wording.
- Do not create anything in App Store Connect without explicit approval for that step.
- Stay within the credit budget; ask before exceeding it.
- Mark assumptions, and say which data came from which tool and date.
