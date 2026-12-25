# ASO.dev Product Surface Map

Match the task to the source that owns the data. The Console MCP contract below was checked on 2026-12-01, the Data MCP and Developer API contract on 2026-12-03. For an installed server, discover the available tools before constructing a call.

## Covered by Skills

| ASO.dev surface | Skill coverage | Notes |
|---|---|---|
| Console MCP | `app-store-connect-mcp`, `tools/aso-dev-local-mcp.md` | Local project, connected Apple and Google Play accounts: 108 tools (snapshot) for listings, reviews, prices, subscriptions, media, events, releases and new Apple apps; drafts and store actions with approval. Inspect each tool's effect, required screen and input schema. |
| Data MCP | `asodev-data-mcp`, `new-app-from-category`, `aso-audit`, `keyword-research`, `competitor-analysis`, `tools/aso-dev-data-mcp.md` | Metered App Store market research and project tracking lists at `https://mcp.aso.dev/mcp`. An Android entry in a project's app inventory does not establish coverage of Google Play ranks. |
| Developer REST API | `asodev-public-api`, `tools/asodev-public-api.md` | OpenAPI operations for scripts and scheduled reports: keyword ranks, search results with optional live ads, popularity, charts, category ranks, app details, release history and changelog, ended In-App Events, reviews, projects and tracking lists. Use the published schema and per-operation credit estimates. The Partners API was retired on 2026-11-20. |
| Play Console acquisition and experiments | `android-aso`, `app-analytics`, `google-play-listing-experiments` | Use listing-level reports, targeting settings and the experiment result supplied by Play. |
| Google Play promotional content | `google-play-promotional-content`, `seasonal-calendar` | Plan offers, time-limited events and major updates using Play Console's eligibility and available audiences. |
| Applications / Projects | `app-context`, `current-metadata-fetch`, `metadata-editor` | Project app list, pinned/unpinned apps, `.p8` API-key app discovery, app switching, base locale, bundle ID, version, and app state. |
| Metadata Editor / Bulk Editor | `current-metadata-fetch`, `metadata-editor`, `metadata-validation`, `localization-cross-localization`, `keyword-coverage`, `app-store-connect-mcp` | App Store metadata workflow for versions, localizations, keyword metrics/suggestions, validation, import/export, Fastlane, direct App Store Connect save, review submission, and AI Companion draft fills. |
| Cross Localization | `localization-cross-localization`, `keyword-coverage` | App Store cross-locales and market adaptation. |
| Review Submissions | `aso-audit`, `app-analytics`, `metadata-editor` | Recent App Review submissions, status, submitted version/platform, submission date, actors, submitted items, and conversations with App Review. The ASO.dev screen distinguishes saving a reply draft from sending it. |
| Subscriptions | `in-app-subscriptions`, `subscription-lifecycle`, `pricing-availability` | Subscription metadata, localization, lifecycle, and pricing. |
| Subscription Pricing | `pricing-availability`, `monetization-strategy` | PPP, Big Mac, Spotify/Netflix, Starbucks, Numbeo, iPhone index, fixed payout, multiplier, downloadable/applicable CSV price templates, Excel import. |
| In-App Purchases | `in-app-purchases`, `pricing-availability` | Consumable/non-consumable IAP metadata, product IDs, bulk localization, regional availability, price tiers, review notes/images, local changes, saving, and App Review submission. |
| In-App Events | `in-app-events`, `seasonal-calendar`, `app-analytics` | Event strategy, metadata, localized media, deep links, badges, audience, cost, availability, review submission, analytics, and calendar planning. |
| Screenshots and Videos | `screenshot-brief`, `cpp-ppo-pages`, `figma-json-localization` | Briefing, ordering, bulk folder upload, localized media sets, device/file detection, uploader readiness, CPP/PPO assets. |
| Figma screenshot JSON localization | `figma-json-localization`, `localization-cross-localization` | Localize screenshot JSON for the requested store locales while preserving template tags and structure. |
| PPO / CPP | `cpp-ppo-pages`, `apple-search-ads-intelligence`, `screenshot-brief` | PPO default-page A/B tests; CPP direct-link campaign pages with localized promo text, screenshots/videos, keyword tags, analytics, and ad/keyword alignment. |
| Reviews | `reviews-ratings`, `review-replies` | Replies (staged, sent, edited), reports/complaints, CSV review analysis, sentiment, feature-request mining, rating strategy. |
| App Icon Generator | `app-icon-generator`, `cpp-ppo-pages`, `google-play-listing-experiments` | Select a generated logo as the source, resize for Apple, Android and web targets, export bundles; icon tests through PPO or Play experiments. |
| Keywords Color | `keyword-research`, `keyword-coverage` | Project color tags on exact keywords, workspace-wide or per app (`syncByApp`). |
| Game Center | `localization-cross-localization` | Leaderboard, achievement, leaderboard set, activity and challenge localizations staged for Save in ASO.dev. |
| Measurements | `app-analytics` | Metrics, release markers, before/after analysis. |
| ASO Check / App Info / Global Overview | `aso-audit`, `competitor-analysis` | Full ASO health and country/localization diagnostics. |
| Changelog / Timeline | `aso-audit`, `app-analytics`, `competitor-analysis`, `asodev-data-mcp` | Historical metadata, screenshots, icons, releases, ranking context. Data MCP `queryAppTimeline`, `queryAppChangelog`, `queryAppDetailsHistory` and `queryAppEventsHistory` return the public product page history of any app (Pro or Marketing). |
| Keywords / Spy / Search Term Rank | `keyword-research`, `keyword-coverage`, `competitor-analysis` | Keyword/search query CSV analysis, keyword discovery, competitor gaps, SAP and monthly search term data. |
| ASO.dev Ads Intelligence | `apple-search-ads-intelligence`, `cpp-ppo-pages` | App Ads and Keywords Ads for observed creatives, CPP Explorer for pages, SOV for sampled ad-slot share over time, Auction Insights for a point-in-time observation. With Marketing, Data MCP reads Share of Voice for tracked keywords, ad keywords, custom product pages and advertisers, and the ads of one live results page. |
| Advertiser's Apple Ads account | `apple-ads-campaign-planning`, `apple-ads-performance` | Campaign configuration, search terms, spend, taps and attributed downloads come from Apple Ads. Match the app, market and period before comparing them with ASO.dev organic data. |
| Security / Projects / Access | `app-context`, `app-store-connect-mcp` | Direct local requests, API keys, service accounts, proxies, permissions. |

## Public Docs Referenced

- `https://aso.dev/`
- `https://aso.dev/features/`
- `https://aso.dev/metadata/`
- `https://aso.dev/getting-started/applications/`
- `https://aso.dev/metadata/editor/`
- `https://aso.dev/metadata/bulk-editor/`
- `https://aso.dev/metadata/cross-localization/`
- `https://aso.dev/metadata/review-submissions/`
- `https://aso.dev/tools/timeline/`
- `https://aso.dev/metadata/mcp-server/`
- `https://aso.dev/metadata/editor-pricing/`
- `https://aso.dev/metadata/editor-subscriptions/`
- `https://aso.dev/metadata/editor-in-app-purchases/`
- `https://aso.dev/metadata/editor-in-app-events/`
- `https://aso.dev/metadata/editor-screenshots/`
- `https://aso.dev/metadata/ppo/`
- `https://aso.dev/metadata/cpp/`
- `https://aso.dev/tools/reviews/`
- `https://aso.dev/tools/measurements/`
- `https://aso.dev/aso/app-info/`
- `https://aso.dev/aso/aso-check/`
- `https://aso.dev/aso/app-clash/`
- `https://aso.dev/aso/spy/`
- `https://aso.dev/aso/keywords-list/`
- `https://aso.dev/aso/search-term-rank/`
- `https://aso.dev/ads/`
- `https://aso.dev/getting-started/security/`
- `https://aso.dev/getting-started/projects/`
- `https://aso.dev/blog/calendar/`
- `https://developer.aso.dev/docs/`
- `https://developer.aso.dev/openapi/developer-v1.json`
- `https://aso.dev/metadata/mcp-server/`
- `https://aso.dev/tools/mcp/`
- `https://aso.dev/tools/mcp-workflows/`
- `https://aso.dev/google-play/metadata/editor/`
- `https://aso.dev/google-play/metadata/reviews/`

## Not Yet Modeled as Separate Skills

- Developer account operations outside the current public OpenAPI contract: certificates, identifiers, devices, profiles, beta testers.
- Google Play Console operational setup: service accounts, tracks, release rollout.
- General project sharing/access-rights administration.

Add these later only if ASO.dev AI tasks need agent instructions for those surfaces.

## Metadata Section Notes

Use these ASO.dev docs as surface-specific context:

| Docs page | Agent notes |
|---|---|
| `https://aso.dev/getting-started/applications/` | App list is project-scoped. With a `.p8` API key, ASO.dev shows apps from the Apple Developer account; app cards expose app ID, bundle ID, base localization, version, state, platform, and project pinning. |
| `https://aso.dev/metadata/editor/` | Smart App Store metadata editor: versioning, localization management, keyword metrics/suggestions, validation, import/export, Fastlane, direct App Store Connect save, review submission, and AI Companion entry point. |
| `https://aso.dev/metadata/bulk-editor/` | Bulk-edit one metadata field across all App Store localizations; useful for What's New, mass translation, keyword validation, recommendations, and translation provider workflows. |
| `https://aso.dev/metadata/cross-localization/` | Cross-localization uses additional App Store localizations indexed in a country to expand title/subtitle/keyword coverage; avoid duplicate keywords, empty localizations, cross-locale phrase assumptions, and AI claims for mainland China unless certified. |
| `https://aso.dev/metadata/review-submissions/` | Shows recent submissions, their status, version, actor and items. In the Conversations view the team can read correspondence, save a reply draft with attachments or send it to App Review. |
| `https://aso.dev/tools/timeline/` | Timeline is App Store Connect API-backed release and metadata history: release dates, keyword changes, title/subtitle changes, and a limited API history for some fields. |
| `https://aso.dev/metadata/editor-subscriptions/` | Subscription editor covers subscription creation/management, durations, terms, payment frequency, automatic localization, and handoff to price editing. |
| `https://aso.dev/metadata/editor-pricing/` | Subscription price editor supports Apple price points, PPP, Big Mac, Spotify, Netflix, Starbucks, Numbeo, iPhone cost index, fixed payout, multiplier, Excel import/export, schedule changes, and per-country point editing. |
| `https://aso.dev/metadata/editor-in-app-purchases/` | IAP editor covers consumable/non-consumable products, product IDs, reference names, localization status, machine translation for names/descriptions, regional availability, price tiers, irreversible deletion, review notes/images, Promoted IAP images, local-before-save changes, saving to App Store Connect, and separate App Review submission. |
| `https://aso.dev/metadata/editor-in-app-events/` | In-App Events editor supports localized event metadata/media, deep links, badges, priority, audience, cost, availability, calendar planning, review submission, and analytics. Apple allows up to 15 approved events per app and 10 published at once. [Apple event limits](https://developer.apple.com/app-store/in-app-events/) |
| `https://aso.dev/metadata/editor-screenshots/` | Bulk Screenshot and Video uploader handles localized media sets, device/file detection from folders and filenames, alphabetical ordering, videos before screenshots, individual edits, and upload troubleshooting. |
| `https://aso.dev/metadata/ppo/` | PPO runs A/B tests on the default App Store product page with up to three treatments in one test at a time. Screenshot and preview tests can use reviewed assets. Icon tests require bundled icons. |
| `https://aso.dev/metadata/cpp/` | CPPs are direct-link campaign pages for targeted audiences; ASO.dev adds multi-localization creation, localization copying, bulk screenshots/videos, promo text translation, keyword tags from Apple suggestions, validation, save, review, and analytics workflows. |
| `https://aso.dev/tools/reviews/` | Reviews tool supports API-key based review filtering/replies, AI-generated replies, review reporting via app-specific password, complaint modes, AI templates, and translation language switching. |
| `https://aso.dev/tools/measurements/` | Measurements uses an app-specific password for App Store metrics, pinned metrics, current-vs-previous period comparison, release markers, and metrics such as impressions, page views, downloads, sales, revenue, sessions, and active devices. |

The App Store Metadata Editor is broader than text editing. It covers:

- current and previous app versions, app version number, release type, build selection, age rating, server notifications, and submission/release actions
- editable App Store metadata fields with character counts, change highlighting, previous-version copy, translation/reverse translation, and clear/diff controls
- keyword-aware fields with keyword breakdown, rank, SAP, difficulty, total app count, suggestions, tracked keyword management, and recommendations from current app keywords, saved keyword lists, and competitors
- localization management: add/delete localizations, set primary localization, auto-localize from the base localization, and bulk-edit the same field across all localizations
- validation before saving, including App Store Connect compliance errors/warnings and save-only-valid-localizations behavior
- direct save to App Store Connect, review submission/cancel/publish workflow, and data refresh from App Store Connect
- metadata import/export through zip, Fastlane, Excel, and Excel reports, plus copying metadata from another version, platform, or app

Use the editor and validation skills for field-level changes. Read the current contract of the installed Console MCP tool before applying a change. The ASO.dev screen can offer more actions than its tool.
