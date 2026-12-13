---
name: featuring-nomination
description: "Use when the user wants App Store featuring, Apple editorial consideration, App of the Day/Today tab ideas, launch/update nomination strategy, or ASO.dev featuring nomination drafts. Reads and fills nomination drafts through the local MCP when available."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# App Store Featuring Nomination

Prepare an App Store featuring strategy and ASO.dev nomination draft.

## MCP workflow

1. Identify the app, the pitch's factual basis and whether the user wants a brief, a change to an existing form, or a new nomination record.
2. For an existing draft use ASO.dev Console MCP `get_nomination_data` in the open nominations screen. Match `selectedNominationId`, app and state. Submitted nominations lock `type` and `relatedApps`. Archived nominations cannot be edited. When disconnected, use the supplied brief and list missing proof.
3. Verify market availability, release milestones, Apple technologies, metrics and asset links against the app or the user's materials.
4. Assess readiness before writing the pitch.
5. Draft only nomination fields the user needs.
6. Validate the merged candidate using `validate_ai_companion_data` target `nomination` and the `data.nomination` object. For a fill or create, put fields such as `name`, `type` and `description` directly inside `data`. Include verified related event IDs when applicable. An empty `availableEvents` in the editor snapshot does not establish that the app has no events.
7. For an authorized edit, `fill_nomination` with `confirmApply: true` stages fields in the open form. To create a new App Store Connect draft, `create_nomination` with `confirmApply: true` creates a remote record and can work with the nominations screen closed. Identify the resulting draft before retrying an uncertain response. Neither operation submits a nomination to Apple editorial.

## Supported draft fields

- `name` up to 60 characters
- `type`: `NEW_CONTENT`, `APP_ENHANCEMENTS`, or `APP_LAUNCH`
- `description` up to 1000 characters
- `notes` up to 500 characters
- `publishStartDate`
- `publishEndDate`
- `deviceFamilies`
- `locales`
- `relatedApps`
- `relatedEvents`
- `supportedTerritories`
- `supplementalMaterialsUris`
- `hasInAppEvents`
- `launchInSelectMarketsFirst`
- `preOrderEnabled`

## Initial assessment

If the data is not already in the MCP result or project context, identify what is missing:

- App ID / App Store link
- Previous featuring history
- Upcoming launch, update, content drop, seasonal moment, or In-App Event
- Apple technologies used: SwiftUI, WidgetKit, Live Activities, App Intents, StoreKit 2, SharePlay, iPad/macOS/visionOS support, accessibility APIs, privacy-preserving on-device features
- Rating, review health, crash/stability posture, recent update cadence
- Screenshots, app previews, editorial/promotional assets
- Target countries, locales, device families, and supported territories

Do not block on missing data. Mark unknowns and turn them into action items.

## Readiness factors

For each area, record the supporting evidence, gaps and next action.

| Factor | What to inspect |
|---|---|
| Product quality | Stability, performance, polish, update cadence |
| Design | Clear UI, icon, screenshots, iPad/device support, Apple-like interaction quality |
| Apple technology | Meaningful use of current platform capabilities, not checkbox usage |
| Story | Human, product, creator, community, cultural, or technical angle |
| Timeliness | Launch, major update, season, event, Apple OS/device moment |
| User proof | Ratings, reviews, retention/community signals, press/awards if real |
| Accessibility/privacy | VoiceOver, Dynamic Type, contrast, privacy labels, data minimization |
| Localization | Markets/locales/assets ready for the nomination scope |

## ASO analysis: readiness evidence and featuring readout

Back each readiness factor with a read instead of an impression.

| Factor | Evidence |
|---|---|
| Listing and localization for the nominated territories | Console MCP `get_editor_data` per target `country`: locales present, empty or untranslated fields |
| Screenshots and previews for the nominated devices and locales | `get_apple_media_data` |
| Reputation in those territories | `get_reviews_data` with `countries` for recent low-star themes and unanswered reviews. Rating from the store or a report |
| Pre-release quality | `get_beta_feedback_data` for TestFlight feedback and crash details on the build |
| Related events and offers | `get_app_event_data`, `get_apple_subscription_offers` |
| Category standing | ASO.dev Data MCP `getAppRankingsHistory` for the app and `queryAppChartWithMeta` for the apps around it |

After a featuring, read its effect by territory: browse-source impressions and downloads in App Store Connect against a matched earlier period, chart movement from `getAppChartHourlyHistory`, and keyword ranks from `getAppKeywordRankingsHistory` for the same days. Record the dates, placement and territories in the project context. Name the releases, ads and seasonality of the same window beside the readout. It is the evidence for the next nomination.

## Placement thinking

Use these as strategy lenses, not promises:

- App of the Day / Today tab hero: exceptional product, design, story, and timing.
- Today tab story: strong editorial narrative or developer/user story.
- Apps We Love / category collection: strong category fit and quality signals.
- Search/category feature: relevance plus polished metadata/assets.
- In-App Events: strong self-serve editorial surface for timely campaigns.

## Nomination type mapping

- `APP_LAUNCH`: launch or pre-order of a new app or game. An existing app expanding to another market needs an eligible new-content or enhancement story.
- `APP_ENHANCEMENTS`: meaningful feature update, redesign, new platform support, accessibility/privacy improvement.
- `NEW_CONTENT`: content drop, new season, event, campaign, collection, challenge, or live moment.

Apple recommends sending the nomination at least three weeks ahead. Give the actual target date and flag a shorter lead time as a scheduling risk. [Apple featuring nomination guide](https://developer.apple.com/help/app-store-connect/manage-featuring-nominations/nominate-your-app-for-featuring/)

## Pitch checklist

- What is new
- Why it matters now
- Why users care
- Why it fits App Store editorial quality
- Which Apple technologies are meaningfully used
- Markets/locales ready
- Assets and related In-App Events ready
- Risks before nomination

## Output

```md
# Featuring Readiness and Nomination Draft

App:
Nomination:
Type:
Locales:
Territories:
Device families:

## Readiness
| Area | Evidence or gap | Next action |
|---|---|---|

## Current state
| Field | Current | Issue |
|---|---|---|

## Before pitching
1.
2.
3.

## Proposed fields
| Field | Value |
|---|---|

## Final pitch
...

## Timing and angle
- Recommended timing:
- Editorial angle:
- Apple tech to highlight:
- Assets needed:
- Related In-App Event:

## Validation
- Specific launch/update story:
- Supported by app facts:
- Assets ready:
- Locales/territories match:
- MCP validation:
- Ready for `fill_nomination`:
```

## Rules

- Do not oversell or invent awards, Apple relationships, metrics, assets, or launch dates.
- Connect the pitch to a real release, season, event, market, or product milestone.
- Do not fill nomination fields that would change dates, related apps/events, territories, device families, or URLs unless those values came from current data or the user.
- If the user asks for external Apple submission instructions, distinguish them from ASO.dev MCP draft filling.
