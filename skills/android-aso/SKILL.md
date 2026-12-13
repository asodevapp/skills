---
name: android-aso
description: "Audit or improve an Android app's Google Play listing, search relevance, localized copy, feature graphic, screenshots and review-driven conversion using Play evidence and ASO.dev Console MCP."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# Google Play ASO

Identify the package, target country and Play language, listing (main or custom), and the outcome the user wants. A language can serve several markets. A country can have several language audiences.

## Collect evidence for the question

| Question | Source and scope |
|---|---|
| What copy is in our editor? | Console MCP `get_google_editor_data`. Match the returned package and locale. The Google metadata editor reads the main listing. For a named custom listing, get its text and targeting from Play Console. |
| Do the images deliver on the promise? | `get_google_media_data` reports the media screen’s selected listing ID, locales, graphic types and pending changes. Match the returned ID to the requested listing. Inspect the actual feature graphic and screenshot sequence if supplied. |
| What do search visitors expect? | The app's Play Console store performance/acquisition report or a user export. Keep country, language, acquisition source, reporting window, search term if exposed, and the metric family. Current listing reports show user impressions, clicks and CTR. Older reports can show store listing visitors and acquisitions. Record missing or grouped terms. |
| Which problems affect conversion? | `get_google_reviews_data` for recurring issues or vocabulary. Keep rating, language, app version and sample size where available. Reviews are customer input and cannot establish search volume. |
| How do competitors describe this intent? | Compare public Play listings in the same market and language. Record the date and the observed text or screenshot. Keep competitor promises out of the draft unless the user's product also delivers them. |

ASO.dev Data MCP's keyword rankings, movers and popularity tools use iOS App Store data. For a Play-only task, use Play evidence. With limited evidence, label a candidate as a hypothesis and explain which Play report would test it. An iOS popularity score cannot stand in for an Android metric.

## ASO analysis: audit the Play listing

| Area | Check | Evidence |
|---|---|---|
| Text relevance | For each core query, where it appears naturally: title, short description, first paragraph, later text or nowhere. Flag repetition that hurts reading | Console MCP `get_google_editor_data` |
| Locale coverage | Languages of the main acquisition countries are present. Text identical to the default language is untranslated | Editor locales against the Play Console country report |
| Graphics | Per locale: feature graphic, screenshot count per device type, localized or default assets | `get_google_media_data` for the matched listing ID |
| Funnel | CTR by country, traffic source and, where exposed, search term, against the listing those visitors saw | Play Console export |
| Reputation | Rating by country and device type, low-star themes, unanswered reviews | Play Console ratings, `get_google_reviews_data` (recent reviews only) |
| Technical quality | Crash and ANR rates against Google's bad-behavior thresholds, which can reduce a title's visibility | Android vitals in Play Console |
| Listings and tests | Custom listings with their targeting, and the last experiment result | Play Console |

Report each finding by package, listing, locale and field, with its source and date. Data MCP measures nothing on Play. If the same product has an iPhone app, its Data MCP ranked terms can suggest vocabulary to test, labeled as an iOS hypothesis. Turn confirmed findings into a main-listing diff for `bulk_fill_google`, or into a change list for Play Console.

## Turn evidence into listing copy

- **Title, 30 characters.** Use the real brand and a distinguishing descriptor where it helps the reader identify the app. Keep promotional claims, ranking claims and unrelated keywords out of the title.
- **Short description, 80 characters.** Name a concrete user benefit that adds to the title. Check that the graphic and first screenshot demonstrate it.
- **Full description, 4,000 characters.** Start with the problem and outcome. Use natural local vocabulary for supported workflows, then explain important requirements, availability or purchase conditions. Google Play has no hidden keyword field. Keyword density and repetition quotas are poor drafting targets.
- **Creative and localization.** Give each screenshot a purpose and an actual UI state. Check caption fit and UI language on devices in scope. Make the feature graphic and localized text express the same promise. Review price, currency, availability and feature claims against that market's product.
- **Reviews.** Separate listing misunderstandings from product defects. Change copy if it creates the wrong expectation and send product defects to the product team. For in-app review prompts, let users gain experience with the app first and avoid incentives or screening them by sentiment.

## Validate and deliver

For a rewrite, give a locale-by-field before/after diff, character counts, the supporting observation for each material change, and one measurable follow-up. Compare CTR from impressions and the relevant click type, or acquisition conversion from visitors and acquisitions when using legacy data. Keep the same metric family, country, traffic source, listing and window on both sides. Install clicks are a different event from completed acquisitions. With a zero denominator, leave the calculated rate undefined. A before/after comparison can be affected by campaigns or release timing.

Validate the merged candidate using `validate_ai_companion_data` with target `googleMetadata`. For a requested change to the main listing, use `bulk_fill_google` with exact locales, changed fields and `confirmApply: true`. Read the editor again. The user saves the draft and handles any required review in ASO.dev. If MCP is unavailable, deliver paste-ready copy.

For a Play custom listing, deliver copy against the named Play Console listing and its targeting. Enter custom text and experiment variants in Play Console. For a controlled test, supply the hypothesis, control, variant, eligible traffic, target metric shown by the current Play Console experiment and decision rule. The optional `google-play-listing-experiments` skill expands both workflows. Configure targets and launch experiments in Play Console.

[Google Play store listing fields](https://support.google.com/googleplay/android-developer/answer/9859152?hl=en) · [Play Console metrics and dimensions](https://support.google.com/googleplay/android-developer/answer/9859173?hl=en) · [Google Play in-app reviews](https://developer.android.com/guide/playcore/in-app-review)
