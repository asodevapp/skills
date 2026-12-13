---
name: seasonal-calendar
description: "Plan time-bound App Store and Google Play ASO campaigns around verified regional dates, keyword demand, Apple In-App Events or Play promotional content, with measurement and rollback."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# Seasonal ASO Calendar

Use this for holiday-driven ASO planning, seasonal keyword opportunities, campaign timing, metadata changes, screenshot theming, In-App Events, and revert plans.

## Source

ASO.dev publishes an App Store marketing calendar with public holidays and seasonal planning links:

- `https://aso.dev/blog/calendar/`
- Google Calendar subscription is available from that page.
- Apple Calendar / Outlook subscription is also available from that page.

This calendar is a planning source, not MCP and not the ASO.dev product API.

## Workflow

1. Identify target countries, locales, app category, and planning horizon.
2. Use the ASO.dev calendar for discovery. Verify the date and year against the local organizer or public authority. Keep all-day holidays on their local calendar date. For a timed campaign, record the time zone and both the start and end times.
3. Pick only moments that fit the app and market. Do not force every holiday into every app.
4. For each moment, decide whether the app has a real seasonal use case, content angle, or user intent.
5. For Apple, compare a seasonal term with an evergreen term in the same country using Data MCP search results or available historical keyword ranks. For Play, use a previous campaign’s Play Console acquisition/search-term report or document the local query as a hypothesis. For Apple rank trends, request comparable windows of at most 60 days with `getAppKeywordRankingsHistory`. That measures the app’s position for a term. Data MCP’s latest popularity score and its historical average cannot reconstruct a chosen holiday week. Compare that week with a matched baseline using dated demand or acquisition data when available. If only ranks or a calendar date are available, label seasonal demand as a hypothesis.
6. Choose a surface the store supports. On Apple, consider promotional text, an eligible In-App Event, campaign-specific screenshots on a custom product page, or a product page optimization test. On Play, consider an eligible promotional content event, a targeted custom store listing or a listing experiment with a defined control. Record eligibility and targeting from the owner's account.
7. Work backward from the local start time through review, translation, creative production and rollout. Plan the end time and identify the release, review and owner for restoring the original copy and assets. Treat lead times as estimates.
8. Capture the baseline using Console MCP `get_editor_data` or `get_google_editor_data`, or a listing export. `in-app-events` and `google-play-promotional-content` can help prepare the campaign for the respective store. A calendar plan does not schedule a store promotion or a rollback.

## ASO analysis: read a seasonal change

| Phase | Evidence | Decision it supports |
|---|---|---|
| Before | Baseline fields from Console MCP `get_editor_data` or `get_google_editor_data`. Current ranks of the seasonal terms and of the evergreen terms they would displace, from ASO.dev Data MCP `getAppKeywordRankingsCurrent`. Last year's acquisition by source for the same window, if the owner has it | Whether the swap risks more than it can gain |
| During | Ranks of both term groups on matched days (`getAppKeywordRankingsHistory`). A latest popularity reading for the seasonal term beside its historical average (`getKeywordPopularityMetricsLatest`, `getKeywordPopularityMetricsAverage`; 6 and 60 credits at snapshot prices) as a dated signal of elevated demand | Hold, extend or revert early |
| After | Ranks of the restored evergreen terms, acquisition for the window against the matched baseline, and concurrent ads, events or featuring | Repeat, change or drop next year |

For every seasonal term placed in an indexed field, name the term it displaced, that term's rank before the swap and the date it returns. Take the popularity reading during the window, because a past week cannot be reconstructed later. Write the outcome with its dates into the project context, so the next plan starts from evidence.

## Seasonal ASO principles

- Seasonal rankings are competitive and time-sensitive.
- Plan indexed metadata changes before the event peak; do not wait until the day of the event.
- Apple keyword changes need an editable version and review. Check editability for both the campaign and its rollback. If the next release misses the end date, use promotional text or an eligible scheduled event for a promise that expires. [Apple editable properties](https://developer.apple.com/help/app-store-connect/reference/app-information/required-localizable-and-editable-properties/)
- Apple promotional text can carry a timely message without a new app version. On Google Play choose a supported surface and review its current eligibility and lead time.
- Never sacrifice a high-performing evergreen keyword for a speculative seasonal term.

## Metadata actions

| Surface | Seasonal action | Risk |
|---|---|---|
| Apple keyword field | Swap weak evergreen terms for 2-4 relevant seasonal terms | Ranking loss if evergreen terms were strong |
| Apple subtitle | Add a seasonal hook only when it fits and does not damage core positioning | High visible conversion risk |
| Promotional text | Add seasonal CTA, feature, event, or limited-time content | Lower risk, easiest to revert |
| Description | Add seasonal section only for real feature/content relevance | Can feel stale after event |
| Screenshots | Theme first 1-2 screenshots or CPP/PPO assets | Creative/localization workload |
| Apple In-App Events | Use for timely challenges, premieres or updates | Requires a real in-app experience |
| Play promotional content | Match an eligible in-app activity to an event or offer and its target countries | Scheduling, review and eligibility in Play Console |
| Play custom store listing | Align translated copy and assets with the campaign audience | Watch targeting, fallback language and metrics for this listing |

## Common seasonal windows

Use as starting hypotheses. Verify dates and relevance for each market.

| Moment | Typical window | Common intent |
|---|---|---|
| New Year | late Dec - early Jan | goals, habits, fitness, planning, fresh start |
| Valentine's Day | early Feb - Feb 14 | couples, gifts, love, dates, relationships |
| Spring/Easter | Mar - Apr | refresh, clean, family, travel, seasonal content |
| Mother's Day | varies by country | family, gifts, photos, messages |
| Summer | Jun - Aug in northern markets | travel, outdoor, vacation, events |
| Back to School | Jul - Sep | school, study, planner, student, homework |
| Halloween | Oct | spooky, costume, parties, games |
| Black Friday/Cyber Monday | late Nov | deals, shopping, discounts, gifts |
| Christmas/Holidays | Dec | gift, family, holiday, travel, recipes, cards |
| End of Year | late Dec | recap, review, goals, planning |

## Trending moments

For non-calendar trends:

- Choose a timely surface available on the target store. Include review time and the date the creative will expire.
- Avoid indexed metadata changes unless the trend is durable and relevant.
- Restore the saved baseline through the chosen surface’s release process when the trend fades.
- Do not use news, tragedy, crisis, or sensitive events as opportunistic marketing.

## Output

```md
# Seasonal ASO Plan

App:
Countries:
Locales:
Planning window:
Seasonal moment:
Peak window:

## Opportunities
| Date/window | Store and market | Moment | ASO action | Why it fits |
|---|---|---|---|---|

## Keyword opportunities
| Keyword | Locale/country | Evidence | Action |
|---|---|---|---|

## Metadata recommendations
| Field | Current | Proposed | Length (Apple keywords in UTF-8 bytes) | Restore date and release |
|---|---|---|---:|---|

## Campaign plan
| Deadline | Task | Skill/tool | Owner/status |
|---|---|---|---|

## Event ideas
| Moment | Apple event badge or Play event type | In-app experience | Target locales |
|---|---|---|---|

## Risks
- Cultural mismatch:
- Evergreen keyword loss:
- Localization workload:
- App Review timing:
- Asset readiness:
- Revert plan:
```

## Rules

- Respect regional/cultural relevance.
- Do not invent holidays or dates. If date accuracy matters, verify from the calendar or another trusted source.
- Do not claim seasonal traffic lift without data.
- Prefer a few strong campaigns over a crowded calendar.
- Do not recommend seasonal keywords without relevance to the app's real use case.
- Do not use sensitive or tragic events for opportunistic ASO.
