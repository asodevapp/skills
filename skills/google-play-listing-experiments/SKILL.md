---
name: google-play-listing-experiments
description: "Design Google Play custom store listings for specific audiences, plan store listing A/B experiments, and interpret Play Console experiment results."
metadata:
  author: ASO.dev LLP
  version: 1.4.0
---

# Google Play custom listings and experiments

A campaign can need two decisions. A custom store listing delivers a particular message to eligible visitors. An experiment assigns comparable visitors to a control and variants to measure the effect of a change. A conversion difference between a campaign listing and the main listing can reflect their different audiences.

## Target a listing

Identify the package, existing listing, supported languages, audience, entry point and intended action. For an ad, carry the specific promise through to the first screenshot and confirm the feature exists in the Android build. For Play search, inspect the keyword groups and variations actually offered in Play Console. Apple search popularity cannot establish demand on Play.

Specify the targeting rule that Play Console supports for this app (for example a country, search keyword group or campaign URL). Check for overlapping country assignments. Record the default language and supply translations for the languages visitors should see. A missing translation on a custom listing falls back to its default language. Deliver the changed copy and assets per locale, plus the expected listing for a matching visitor and for one outside the target.

## Test a change

1. Record the listing, locale, baseline creative and traffic source. A default graphics experiment tests the icon, feature graphic or screenshots. Visitors viewing a language with any localized graphics are excluded even when testing a different graphic. A localized experiment can also test the short or full description and reaches visitors viewing the selected languages. App titles are outside both experiment types.
2. State a falsifiable hypothesis and change one element where possible. For a new first screenshot, keep its order, remaining screenshots and listing copy fixed unless the sequence itself is the treatment.
3. Use the target metric and settings offered by Play Console. Record its exact metric name, traffic allocation, minimum detectable effect and confidence level. Use Play's duration estimate to judge feasibility with available traffic.
4. For results, transcribe the control, variant, reporting window, estimate, interval and Play's status. Raw totals with unequal traffic splits cannot identify the better variant. If Play asks for more data, retain the control and report what evidence is still needed. A draw can support choosing the cheaper asset but does not establish an uplift.
5. Deliver the specific keep, apply or continue recommendation, the evidence and the affected listing. Applying a winner is a separate publishing decision.

## ASO analysis: pick the test and read it in context

- **Find the loss.** In the Play Console listing report, compare CTR by country, traffic source and listing for the same period. A large audience with a rate below the app's other segments is a candidate, not a proven fault. Check the audience mix first.
- **Find the hypothesis.** Match what search visitors look for (search-term rows where exposed) with what the first screenshot, feature graphic and short description say. Use Console MCP `get_google_editor_data` for the main text, `get_google_media_data` for the assets and `get_google_reviews_data` for the words users use and the expectations the listing missed.
- **Check feasibility.** Use Play's own duration estimate for the eligible traffic. Skip a test that cannot finish in a period free of major campaigns.
- **Keep a log.** Listing, locale, element, hypothesis, dates, result with its interval, decision. Read the log before proposing a test, so a settled question is not repeated.
- **After applying.** Compare the same metric family, country and source for matched periods before and after, and report it as an observation. The experiment gave the causal estimate.

A winning description applied in Play Console changes the main listing. Read `get_google_editor_data` again afterwards, so later metadata drafts start from the published text. ASO.dev Data MCP has no Play data to add to these steps.

## Working with ASO.dev

For the selected app, Console MCP's `get_google_editor_data` supplies the main listing’s text for reference. For a custom listing or experiment, use its actual Play Console listing, settings and result export or screenshot. The published Console tool catalog has no experiment creation, assignment, results or winner-application tool. Reserve `bulk_fill_google` for the main listing. Enter custom listing copy and experiment variants in their own Play Console screens. Data MCP has no Play keyword-rank or experiment-results dataset. If only a brief is available, return a ready-to-enter test plan with missing inputs identified.

[Play Console custom listings](https://support.google.com/googleplay/android-developer/answer/9867158?hl=en) · [Play Console listing experiments](https://support.google.com/googleplay/android-developer/answer/12053285?hl=en) · [ASO.dev Console MCP catalog](https://aso.dev/metadata/mcp-server/)
