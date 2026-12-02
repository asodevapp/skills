---
name: whats-new-release-notes
description: "Draft or stage localized App Store What's New and Google Play release notes for a specific shipped version or release track."
metadata:
  version: 1.2.1
---

# What's New and release notes

Start from the release's actual change list, affected platforms, rollout scope and locales. Translate engineering changes into changes users will notice. Exclude work behind disabled flags or unavailable in the target country. If release evidence is missing, ask for the change list or return only wording supported by supplied facts.

| Destination | Console MCP workflow |
|---|---|
| Apple update | Use `get_editor_data` on the editable version, request `whatsNew`, and preserve unrelated locales. Allow up to 4,000 characters. Apple makes this field available for updates. ASO.dev excludes it from a first-version fill. |
| Google Play | Open the target Release screen and select the track and release. Read `get_google_editor_data` and check the returned package, track and release before proposing `releaseNotes` (up to 500 Unicode characters per language). A listing editor snapshot alone cannot identify the release. |

Give the selected version or track, locale and paste-ready note. Start with the change users can experience, then add material fixes. Retain feature names and version-specific qualifications. Avoid promotional offers, roadmap promises and conditionless claims that a bug is fixed for everyone.

To stage authorized changes, validate the merged locale data with `validate_ai_companion_data` using `appMetadata` or `googleMetadata`. Both validators require a title. If a notes-only snapshot omits it, read the existing title for the same app and locale into the validation candidate only. If no title is available, report the incomplete validation and check the note's length separately. Send only the changed notes to `bulk_fill` or `bulk_fill_google` with `confirmApply: true` on the verified page. Read back the same version or track. The editor's Save and store review are separate steps. When disconnected, deliver the notes for manual entry. [Apple version fields](https://developer.apple.com/help/app-store-connect/reference/app-information/platform-version-information/) · [Google Play release notes](https://support.google.com/googleplay/android-developer/answer/9859348?hl=en)

Removing What's New already stored in App Store Connect is a separate direct write. Use `clear_whats_new` only for an explicit request to clear the specified version and locales. Inspect cleared, missing and failed locales before reporting the outcome.
