---
name: screenshot-brief
description: "Use to prepare screenshot copy, screenshot order, creative briefs, and App Store / Google Play visual messaging."
metadata:
  version: 1.2.1
---

# Screenshot Brief

Create screenshot copy, creative direction, ordering, localization notes, and ASO.dev uploader readiness.

## Inputs

- App positioning
- Target country/locale
- Audience
- Top features
- Competitor screenshot patterns
- CPP/PPO/Default page
- Device sizes
- Existing screenshots
- Existing app previews/videos
- Upload target: default page, CPP, PPO, Google Play, or all locales

## Inspect and stage media with ASO.dev Console MCP

For an owned listing, read `get_apple_media_data` or `get_google_media_data` to identify locales, sets, devices, import constraints and pending edits. Match Google's `selectedStoreListingId` or Apple's target version/page to the brief. A Google listing-text read cannot identify this media destination. Use supplied screenshots to inspect crop, copy, order and UI language. A media inventory alone cannot prove an image is readable at store size.

For a storyboard, `get_screenshot_generator_data` reads the open generator. `plan_screenshot_storyboard` proposes scenes through the configured AI provider and `translate_screenshot_storyboard` proposes missing translations. Reference images passed via `referenceAssetPaths` go to the configured vision provider. Use approved PNG/JPEG files or supply a text reference description. Apply a reviewed patch to the same `setId` with stable scene IDs and `confirmApply: true`. If the source changed, read the generator again before applying. For a brief-only request, return the scene table.

For an approved import, use `import_apple_media` or `import_google_media` with `confirmApply: true` in the open media editor. Both tools import a directory. Choose a folder containing only the intended files and localizations. For a single Play feature graphic, `importMode: "featureGraphicOnly"` accepts a 1024 × 500 image and stages replacement in its locale. Keep `saveAfterImport` false for draft staging. Re-read pending changes and flag existing edits that a save would include. Uploading with `save_apple_media` or `save_google_media` needs authorization for that destination and asset set. For Apple CPP/PPO placements, use the specific custom page or treatment ID and locale scope.

## Platform notes

- On the App Store, one to three leading screenshots can appear in search when there is no app preview, depending on their orientation. Prioritize the user's main task in those images. [Apple product page guidance](https://developer.apple.com/app-store/product-page/)
- Google Play requires at least two screenshots across device types to publish a listing. Check the target form factor's requirements and distinguish them from the higher asset requirements for promotion. Align the feature graphic with the short description. [Google Play preview asset guidance](https://support.google.com/googleplay/android-developer/answer/9866151?hl=en)

## Output

```md
# Screenshot Brief

Country:
Locale:
Page type:

## Screenshot sequence
| # | Headline | Subtext | Visual | Purpose |
|---:|---|---|---|---|

## Copy options
### Direct
...
### Benefit-led
...
### Premium
...

## Localization notes
-

## ASO.dev uploader readiness
- Folder/file structure:
- Device detection:
- Screenshot order:
- App preview/video issues:
- Missing locales/devices:

## Validation
- Claims supported:
- Text short enough:
- First 3 screenshots strong:
- Preview video first 3 seconds strong:
- Google Play feature graphic aligned:
- Matches metadata:
- Ready for mass uploader:
```

## Rules

* First screenshot must communicate the main value.
* Show the core promise, proof and key workflow before secondary features. Use page or experiment data for claims about conversion.
* For app preview videos, the first 3 seconds must make the value obvious even on mute.
* Avoid tiny text.
* Use high contrast and large overlay text when screenshots include captions.
* Do not promise unsupported results.
* Keep screenshot/app preview copy aligned with the exact locale and product page.
* For videos, flag audio/format issues before upload when the user mentions App Store Connect rejection.
