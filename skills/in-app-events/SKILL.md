---
name: in-app-events
description: "Use when the user wants to create, plan, audit, optimize, localize, or fill App Store In-App Events in ASO.dev: event cards for Today/Games/Apps tabs, search, product pages, re-engagement, challenges, competitions, live events, premieres, seasons, major updates, and special events."
metadata:
  author: ASO.dev LLP
  version: 1.4.0
---

# In-App Events

Use this for App Store In-App Event strategy, metadata, media direction, localization, validation, and ASO.dev draft filling.

## MCP workflow

1. Confirm the event is an Apple In-App Event for a real time-limited activity. Get the feature, eligible audience and dates from the product or release owner.
2. In ASO.dev Console MCP, read the open event with `get_app_event_data` and match its app, event ID and locales. Without Console, prepare the brief from the user's current draft.
3. Keep the participation requirements, claims, destinations and tone grounded in that event's brief.
4. For seasonal ideas, use the target market calendar. Confirm the event actually runs in that market before scheduling.
5. Identify event goal, badge/type, audience, territories, dates, and localization scope.
6. Draft event fields, locale copy, and media direction.
7. Validate merged `attributes` and `localizations` with `validate_ai_companion_data` target `appEvent`. The validator requires primary locale, purpose, priority, purchase requirement and all three localized strings (at least two characters each). Check the badge, the real deep-link destination, dates and territories separately.
8. For an authorized text change, use `fill_app_event` with the changed attributes directly inside `data` and localized text under `data.localizations`. Supply `confirmApply: true` in the open editor. Use locales present in the snapshot and read back each changed field: the handler skips missing localizations even when the overall command succeeds. The tool stages text. `upload_app_event_media` uploads assets to Apple, so pass the approved absolute `filePath`, `assetType` (`CARD` or `DETAILS_PAGE`) and matching saved `localizationId` or exact `locale`. Omitting the target can select the primary locale and card. A newly added localization needs to be saved before a media upload. Verify its delivery state on the same localization. Scheduling and submitting the event are separate actions.

## What events do

In-App Events are time-limited App Store cards for timely content or activities inside the app. They can appear on the product page, in search, and in editorial/personalized placements across App Store surfaces. They can support acquisition, re-engagement, feature adoption, and seasonal campaigns.

Anchor the event in a limited-time experience people can participate in. A price-only discount, routine update or general awareness campaign is a poor fit. [Apple In-App Event guidance](https://developer.apple.com/app-store/in-app-events/)

## Supported fields

- `referenceName`
- `badge`
- `priority`
- `primaryLocale`
- `purpose`
- `purchaseRequirement`
- `deepLink`
- `localizations`: locale -> `name`, `shortDescription`, `longDescription`

## Apple constraints

| Item | Constraint |
|---|---:|
| Reference name | 64 chars |
| Event name | 30 chars |
| Short description | 50 chars |
| Long description | 120 chars |
| Duration | 15 minutes to 31 days |
| Publish start | Up to 14 days before event start |
| Published events | Up to 10 at a time |
| Overlapping event schedules | Up to 10 across draft and approved events |
| Regional start times | All starts must be within 48 hours of one another |
| Approved events | Up to 15 per app at a time |

Media specs:

| Asset | Ratio | Minimum | Maximum |
|---|---|---:|---:|
| Event card image/video | 16:9 | 1920x1080 | 3840x2160 |
| Event details image/video | 9:16 | 1080x1920 | 2160x3840 |

Use JPG/PNG for images and MOV/M4V/MP4 for videos. Preview both crops at card size. Keep essential artwork clear of interface overlays and avoid text or logos where possible.

[App Store Connect event configuration](https://developer.apple.com/help/app-store-connect/offer-in-app-events/offer-in-app-events/)

## Event badge strategy

| Badge | Best for |
|---|---|
| `Challenge` | Goal completion, streaks, fitness, education, game progress |
| `Competition` | Rankings, tournaments, scored contests, leaderboards |
| `Live Event` | Real-time sessions users experience together |
| `Major Update` | Significant new feature/content beyond bug fixes |
| `Premiere` | First release of new media or content |
| `New Season` | New content season, battle pass, content library refresh |
| `Special Event` | Seasonal, themed, collaboration, or limited-time campaign |

By app type:

- Games: Challenge, Competition, New Season, Major Update
- Fitness/wellness: Challenge, Live Event, Major Update
- Productivity/utility: Major Update, Special Event
- Social/community: Live Event, Challenge, Competition
- Streaming/content: Premiere, New Season, Special Event

## Improvement checklist

- Event has a real reason to exist: challenge, competition, live event, major update, new season, premiere, or special event.
- Name is specific and timely.
- Short description gives immediate value.
- Long description says what happens, who it is for, and how to participate.
- Purchase/subscription requirement is clear.
- Deep link is preserved unless the user asks to change it.
- Localizations translate intent, not words.
- Event media shows the outcome, reward, content, or activity rather than a generic UI screenshot.

## Copy rules

- Use the event's actual distinctive name. For English, use title case for the name and sentence case for both descriptions. Adapt case to local conventions. Keep calls to action, taglines and repetitions of the badge out of the event name.
- Short description should answer "what is in it for me?"
- Long description should cover what, why, and how to participate.
- Use 1-2 keywords only when natural; do not keyword-stuff event names.
- Write the event name as if it may appear alone in notifications, search, and cards.

## Planning workflow

1. Choose primary goal: acquisition, re-engagement, feature launch, content launch, seasonal visibility, or community activation.
2. For seasonal ideas, use ASO.dev's calendar at `https://aso.dev/blog/calendar/` or the Google Calendar subscription linked there.
3. Choose badge/type based on the real user activity.
4. Choose dates and submit early enough for review; flag if start date is too close.
5. Draft copy for each locale.
6. Specify card and details media direction.
7. Define KPIs: event impressions, event page views, reminders, notification taps, app opens, downloads, subscriptions, or sales.
8. Build a monthly calendar when the user asks for ongoing strategy.

## ASO analysis: event portfolio and readout

| Check | Evidence |
|---|---|
| Portfolio: events by badge, purpose, dates, territories and locales. Gaps in the calendar. One badge used for everything | Event list in ASO.dev or App Store Connect, and `get_app_event_data` for the open event |
| Localization: event locales against the listing's locales | `get_app_event_data` and Console MCP `get_editor_data` |
| Message match: the event name and short description use the vocabulary of the locale's title, subtitle and keywords where it reads naturally | Same reads |
| Search context: who ranks for the terms the event relates to, and the app's own position | ASO.dev Data MCP `getLatestKeywordSearchResults`, `getAppKeywordRankingsCurrent` |
| Outcome: event impressions, event page views, reminders, app opens and downloads as reported, against a matched period without an event | App Store Connect event analytics or an export |
| Halo: keyword and category ranks on matched days around the event | `getAppKeywordRankingsHistory`, `getAppRankingsHistory` |
| Competitor practice: badges, cadence, length and wording of a competitor's events | ASO.dev Data MCP `queryAppEventsHistory` for ended events (Pro or Marketing, 30 credits per page) and `queryAppSummary` for current and upcoming ones |

Compare events of the same badge, length and audience. For each, state whether it served acquisition or re-engagement, using the `purpose` it was configured with, and whether to repeat, change or drop it. Keep the event name written for people. Search terms that do not fit it belong in the listing fields through `metadata-editor`.

## Output

```md
# In-App Event Brief and Draft

Event:
App:
Primary locale:
Goal:
Badge:
Dates:
Status:

## Current state
| Field | Current | Characters | Issue |
|---|---|---:|---|

## Strategy
- Audience:
- Primary goal:
- Why this is event-worthy:
- KPI:
- Submit/review risk:

## Proposed fields
| Field | Value | Reason |
|---|---|---|

## Localizations
| Locale | Name | Short description | Long description |
|---|---|---|---|

## Media direction
- Event card media:
- Event details media:
- Key visual:
- Thumbnail risk:
- Text on image:

## Event calendar
| Week/date | Event | Badge | Goal | Notes |
|---|---|---|---|---|

## Validation
- Clear event angle:
- Access/cost clear:
- Deep link preserved/tested:
- Character limits:
- Dates within constraints:
- Media specs:
- MCP validation:
- Ready for `fill_app_event`:
```

## Rules

- Do not invent dates, prizes, access terms, or availability.
- Do not claim urgency unless current data supports it.
- If extra payment is required, say it clearly.
- Do not use In-App Events for minor bug fixes, normal evergreen features, or generic promotions with no timely user activity.
- Do not promise Today tab placement or App Store notifications. Treat placement and reminders as opportunities, not guarantees.
