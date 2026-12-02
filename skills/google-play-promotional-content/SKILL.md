---
name: google-play-promotional-content
description: "Prepare Google Play promotional content for an in-app event, offer or major update, localize its assets and interpret a Play promotional-content report."
metadata:
  version: 1.2.1
---

# Google Play promotional content

Start with the package, what's new inside the Android app, who can participate, and where and when it will be available. Check the options visible under **Promotional content** in the app's Play Console. Eligibility affects whether a team can submit, request featuring, target an audience or attach a deep link.

- **Time-limited event.** Identify the activity, dates and what the participant does during the event.
- **Offer.** Establish the item, value, eligibility, redemption path and terms before drafting the tagline. Check the value against the actual checkout. Play offers have no pre-start event preview.
- **Major update.** Show the new experience in the released Android build. Check version rollout and country availability against the proposed promotion dates.

Return a Play Console draft with the internal name, content type, audience, countries, start and end with time zone, default language and translations. For each locale give a tagline of up to 80 characters and a description of up to 500 explaining how to participate. For Spotlight, apply its narrower tagline limit for the language. List the countries and device languages the supplied descriptions cover. For example, targeting France with English alone reaches eligible English-language users there and leaves French-language users uncovered. Provide a brief for the primary and square images showing the actual content. Keep text and logos out of the primary image and important details inside the safe area. If a deep link is available, record its destination and whether someone verified it on the target build. Distinguish any request for featuring from a placement confirmed by Google.

ASO.dev Console MCP can read the main Google Play listing with `get_google_editor_data` for terminology. Its Apple `fill_app_event` tool targets App Store In-App Events. For a draft request, deliver the copy and assets for **Save as draft** in Play Console. Submission locks editing, so use the separate **Submit event** action only on a request to submit that event. Data MCP cannot supply Google campaign performance. With a Play report, quote the event, metric, date range and audience as reported. Separate card exposure and store actions from in-app participation or redemption, which require product data.

[Create promotional content](https://support.google.com/googleplay/android-developer/answer/12932541?hl=en) · [Content quality guidelines](https://support.google.com/googleplay/android-developer/answer/12929944?hl=en) · [Measure promotional content](https://support.google.com/googleplay/android-developer/answer/12932124?hl=en)
