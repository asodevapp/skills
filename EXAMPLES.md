# ASO.dev Agent Skills Examples

Use these prompts to test the skill pack after installing it in Codex, Claude Code, Cursor, or another agent that supports `SKILL.md` folders.

Replace the app name, platform, locales, and product details with real project context. For active ASO.dev pages, keep the relevant editor page open and ask the agent to read current state before drafting changes.

## Quick Smoke Tests

```text
What ASO.dev skills are available? Group them by workflow.
```

```text
Check whether ASO.dev Console MCP (aso-dev) and ASO.dev Data MCP (aso-dev-api) are connected.
Tell me which current page data can be read, but do not fill anything.
```

```text
Read the current iOS metadata from the active ASO.dev Metadata Editor.
Find missing or weak fields, draft improvements for en-US, validate them, and wait for approval before filling.
```

```text
Read unanswered low-star reviews from the active ASO.dev Reviews page.
Group complaints by theme and draft replies for the 5 highest-impact reviews.
Do not fill replies until I approve.
```

## Metadata

### iOS Metadata Refresh

```text
I have an iOS focus timer app called <app name>.
It has Pomodoro timers, focus sessions, calendar blocking, app limits, and weekly productivity reports.

The brand is not famous. Optimize App Name, Subtitle, Keyword Field, Promotional Text, and the first 3 lines of Description.
Lead with important functional keywords before the brand when that is better for search suggestions.
Show exact character counts and the UTF-8 byte count of the final keyword field.
```

### Google Play Listing

```text
Optimize Google Play metadata for a habit tracker called <app name>.
Features: streaks, reminders, widgets, mood notes, progress charts.
Audience: people building simple wellness and productivity habits.

Draft Title, Short Description, and the first 250 characters of Long Description.
Use keywords naturally because Google Play indexes the long description.
```

### Metadata Validation

```text
Validate this draft before I paste it into App Store Connect:

App Name: PDF Scanner - Scan Docs
Subtitle: Docs, OCR, Sign & Share
Keywords: scanner,pdf,scan,document,docs,ocr,sign,signature,file,files,share,export

Check character limits, duplicate terms, keyword waste, and whether the title/subtitle structure makes sense.
```

### Cross-Localization

```text
Localize this App Store metadata from en-US into de-DE, fr-FR, es-ES, and Japanese, using the store locale codes from the app.
Translate search intent, not just words.

App: <app name>, a sleep app
Core value: sleep sounds, smart alarm, bedtime routines, sleep tracking.
Target audience: adults with stress and inconsistent sleep.

Return metadata per locale with App Name, Subtitle, Keyword Field, and notes on cultural/search differences.
```

### Game Center Localization

```text
Our game has 12 achievements and 3 leaderboards in English only. Localize their names,
descriptions and score suffixes into de-DE, fr-FR and ja for the open Game Center screen.
Keep hidden achievements vague, show me the table with character counts, then stage it.
```

## Keywords and Competitors

### Keyword Research From Scratch

```text
Build a keyword research plan for a new meal planning app.
App value: weekly meal plans, grocery lists, calorie targets, family recipes.
Markets: US and UK.

Start with seed keyword clusters, competitor types to inspect, and a prioritized list of primary, secondary, and long-tail keywords.
```

### CSV-Based Keyword Coverage

```text
Analyze the keyword CSV in this workspace.
Create a coverage plan for App Name, Subtitle, iOS Keyword Field, Google Play Short Description, and Long Description.
Prioritize relevance first, then search demand and difficulty.
```

### Tag Keyword Decisions in ASO.dev

```text
After the research, tag the shortlisted keywords in ASO.dev: Primary, Secondary, Long-tail
and Avoid, with the market in the tag name. Reuse existing tags if they match.
Show the plan first; do not replace tags that are already on those keywords.
```

### Competitor Analysis

```text
Compare my app with the top competitors for "budget tracker", "expense tracker", and "money manager".
Analyze title/subtitle keywords, positioning, visual strategy, ratings/reviews, update frequency, and gaps we can own.
```

## Creative and Growth

### Screenshot Brief

```text
Create an App Store screenshot brief for a language learning app.
Features: daily lessons, speaking practice, vocabulary review, travel phrases, progress streaks.
Audience: busy adults learning Spanish.

Plan the first 8 screenshots, with the first 2-3 focused on conversion.
Include overlay copy, visual direction, localization notes, and App Preview first-3-second hook.
```

### App Icon

```text
Our habit tracker icon blends in with the top Health & Fitness apps. Read the ASO.dev App Icon
Generator, generate three distinct square concepts in our green palette, show them small on light
and dark backgrounds next to the competitors, and put the one I choose into the generator.
```

### In-App Event

```text
Draft an App Store In-App Event for a summer fitness challenge.
App: <app name>, a running and walking tracker.
Goal: re-engage existing users and attract search traffic around summer fitness.

Return event name, short description, long description, media direction, timing, and localization notes.
```

### CPP/PPO Test

```text
Design a Product Page Optimization test for a photo editing app.
Hypothesis: AI background removal converts better than filters for creator traffic.

Specify the control, treatments, eligible locales and traffic split. Explain how you will read the effect and confidence reported by App Store Connect.
```

### Featuring Nomination

```text
Prepare an App Store featuring nomination draft for a meditation app releasing a new guided sleep program.
Highlight what is new, editorial angle, audience, accessibility, localization, and why Apple should feature it.
```

## Reviews and Analytics

### Review Health

```text
Analyze this reviews export and create a review health report.
Group sentiment themes, identify product issues, draft reply templates, and suggest rating-improvement actions.
```

### Reply to Unanswered Reviews

```text
Find unanswered 1-2 star App Store reviews from the US and Germany for the selected app.
Draft replies in the reviewer's language, validate them, and stage them in ASO.dev.
Do not send anything. Flag any review that looks like spam for a possible complaint.
```

### Send and Fix Published Replies

```text
Send the approved replies for reviews 123 and 456. Our published reply on review 789 has the
wrong support email: replace it, then read the review again to confirm the new reply is live.
```

### Launch Readout

```text
Use ASO.dev Measurements data to evaluate the first 14 days after our metadata update.
Use the exported Measurements figures for impressions, product page views, conversion rate, downloads and revenue. Use dated review data for ratings and review themes.
Separate likely metadata effects from ads, seasonality, and launch novelty.
```

## Monetization

### In-App Purchases

```text
Draft App Store metadata for these in-app purchases:
- Small credit pack
- Large credit pack
- Advanced export pack

For each IAP, provide reference name, display name, description, localization notes, review notes guidance, and image direction.
Keep subscriptions out of this plan.
```

### Subscriptions

```text
Create subscription localization drafts for a productivity app.
Plans: Monthly plan, Annual plan, Family plan.
Benefits: unlimited projects, shared workspaces, AI summaries, priority sync.

Return product display names, descriptions, review notes guidance, and positioning risks.
```

### Pricing and Availability

```text
Plan a pricing and territory change for a subscription app.
Current: $9.99 monthly in all countries.
Goal: increase annual plan adoption in US, UK, Canada, Australia, Germany, and France.

Suggest price architecture, rollout plan, ASO risks, communication notes, and what to monitor after launch.
```

## Wizards

### New app from category leaders

```text
Create an iPhone app called Habitly in Health & Fitness. Read the top 100 free apps in the US
and pick the habit trackers. Find the keywords where those apps rose into the top 50 over
30 days, check the popularity of the best 12 and fill English metadata about habit tracking.
Show the credit estimate first and ask me before creating anything.
```

### Check my app

```text
Check my app 1234567890 in the US: metadata in all locales, repeated words across locales,
low-rated reviews without a reply, ranked keywords, keywords that fell this week and the
category rank for 30 days. Start with five quick wins, then ask before filling drafts.
```

## Apple Ads (ASA)

### Move a query from discovery to exact

```text
In our US Manage Bids campaign the discovery and exact groups share one budget.
The broad keyword “scanner” matched “receipt scanner”. On this query we spent $64
for 80 taps and 10 tap-through new downloads. Our target is $8 per new download.
We also matched “radio scanner”, a feature we don't offer. Propose the edits.
```

A useful plan identifies the measured $6.40 cost per tap-through new download and the $1 affordable average CPT at the observed 12.5% rate. Check that the exact destination can serve before excluding “receipt scanner” in discovery. Scope “radio scanner” separately. Keep the campaign's shared targeting usable.

### Explain a brand SOV change

```text
In two comparable US weeks, ASO.dev recorded our brand ad in Ads 1 on 30/100
and 45/180 checks, including no-ad checks. Ads 2 had different sample sizes.
Our organic rank stayed at 1. Did a competitor outbid us? Should we raise our bid?
```

Ads 1 sightings increased while the sampled share fell from 30% to 25%. Look for which advertisers or no-ad observations gained share and request the advertiser's performance and settings to assess a bid change. A single Auction Insights report cannot establish competitor bids.

### See what a competitor advertises on

```text
Which keywords does app <APP_STORE_ID> advertise on in Germany, and which custom
product pages does it show? Compare the message with our listing. Show the credit
estimate first and stay within 400 credits.
```

Expected actions: run `getAppAdKeywords` and `getAppAdCustomProductPages` with `dry_run`, report the estimate, then read them and the keywords of the most used page. The keyword list is ordered by observations and has no shares. Without a Marketing plan the calls return `marketing_required`: say so and ask for an ASO.dev Ads Intelligence export.

### Track our share of the ad places

```text
Track our 10 main US keywords for Apple Ads Share of Voice in project <PROJECT_ID>,
then compare this week with last week.
```

Expected actions: read `getAdsSovKeywordList`, show the additions and the places left, and call `updateAdsSovKeywordList` after approval. New keywords have data from one hour after they are added and no earlier, so a week-on-week comparison is possible only for keywords already tracked for two weeks. For those, call `getAppAdsShareOfVoice` once per week and report both ad places separately.

### Review paid and organic acquisition

```text
Our US search campaign spent $120. Apple Ads reports 12 tap-through new downloads,
8 tap-through redownloads and 4 view-through new downloads. App Store Connect Search
shows 80 first-time downloads. How much did each new user cost, and how many installs
were incremental?
```

State the acquisition definition. Tap-through new downloads cost $10 each, tap-through installs $6, and total attributed installs $5. App Store Search includes search results ads. Estimating incremental downloads requires a control or other credible counterfactual.

### Choose a page for a paid query

```text
Our DE search ad group focuses on “Belege scannen”. We have an approved localized
receipt-capture CPP and a default page about invoicing. Draft an ad variation plan,
including which page should receive the tap and how we would compare results.
```

Identify the ad group, page, locale, device eligibility and fallback. The advertiser activates the custom ad in Apple Ads. Organic CPP search keywords are a separate App Store Connect setting.

## Public API and MCP

### Data MCP

```text
Using ASO.dev Data MCP, show which keywords app 1234567890 lost in the US over 7 days.
Run a dry run first, then report the credits spent and the balance after.
```

### Console MCP

```text
Explain which ASO.dev Console MCP tools only read, which stage drafts in ASO.dev,
and which change App Store Connect or Google Play at once.
Then inspect the selected app and tell me what data is available without making changes.
```

### Developer API

```text
Re-check the ASO.dev Developer API OpenAPI document before answering.
Summarize currently documented endpoints and generate a minimal integration checklist.
Do not infer undocumented endpoints from local MCP tools.
```

### Scheduled Developer API job

```text
Write a weekly cron job that sends falling keywords for my apps to Slack, with dry-run
cost estimation, Retry-After handling and the key read from ASO_DEV_API_KEY.
```

### Apple keyword losses to an editorial draft

```text
For my iPhone app <Apple app ID> in Germany, find the search terms that lost the most
positions over the last seven days. I can spend 30 credits. Before reading paid data,
estimate the cost. Draft a new de-DE keyword field and show what it replaces.
```

Expected actions: confirm the store app and country, estimate the bounded movers query, and use the remaining budget only for relevant follow-ups. Match the Console editor to the app before preparing the diff. Report any gaps and the actual credits charged. Leave the draft in chat for this request.

### Google Play acquisition and a first-screenshot test

```text
Our German Play listing lost traffic. In the supplied export, search user impressions
fell from 4,000 to 3,000 and install clicks fell from 400 to 300 across two equal periods.
Should we replace our first screenshot? We have no experiment running.
```

Expected result: the reported click-through rate is 10% in both periods. Investigate reach and traffic mix. Propose a controlled creative test if justified. Keep store actions as clicks and use the Play export as the source.

### A Google Play custom listing and the main editor

```text
Rewrite the German short description on our named January campaign listing.
The ASO.dev editor shows the right package and language. The only export attached
is from the main listing. Can we fill the campaign copy now?
```

Request the named listing’s current text and audience from Play Console, or provide a candidate with that context marked missing. The main editor cannot identify or fill the named listing.

### New market before release

```text
Choose between Germany and Austria for our first German-language launch. We have no app ID
yet. Our Android app already supports German onboarding, but iOS only supports English.
Compare the stores separately and tell me which evidence would change your recommendation.
```

### A Google Play promotion

```text
Our Android running game has a seven-day team challenge in January. Draft a Google Play
promotional event in German and English. Teams earn a new medal; entry is free. Mark
missing dates, artwork and eligibility checks and leave submission to our Play team.
```

### A tracking-list change

```text
Add “interval timer” to tracking for our US iPhone app. Preserve existing terms.
Show the target project, app, country and proposed change before writing anything.
```

Expected actions: read the tracking list through Data MCP, check the term, and propose an additive update only if needed. On approval, verify the list after the update. The store keyword field is a separate target.

## Regression Checklist

- Skill discovery works in the target agent.
- The selected Console app, locale and editable version or track match the requested target.
- Drafts show character counts for store metadata.
- The agent waits for explicit approval before filling ASO.dev drafts.
- A request for a draft produces a draft. A requested fill stages only the specified fields in the identified editor.
- Data MCP queries respect the requested credit budget and label stored, live or supplied observations. REST integrations use the published OpenAPI contract.
- Console MCP is never asked for keyword ranks or popularity; Data MCP shows a credit estimate before large requests and reports the credits spent.
- Screenshot and video prompts prioritize the first 2-3 screenshots and first 3 video seconds.
- Review replies are grouped by theme before individual drafts.
- Monetization prompts separate IAPs, subscriptions, pricing, and availability.
