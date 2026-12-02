---
name: current-metadata-fetch
description: "Read the current Apple or Google listing from the selected ASO.dev Console MCP editor, verify app and locale, and produce a field-level baseline for a diff."
metadata:
  version: 1.2.1
---

# Current metadata snapshot

1. Use Console MCP `get_editor_data` for Apple or `get_google_editor_data` for Google. Restrict the read to the requested `locales` and `fields`. For an exact Apple locale and field, pass only those filters. Apple adds the storefront's cross-localizations and the app's primary locale when `country` is supplied. With `asoOnly: true`, it returns title, subtitle and keywords regardless of `fields`.
2. Verify the app ID or package and the scope shown by the result. Distinguish the current version, the open editor draft and the public store page. With Google release notes, require the expected track and release from the Release screen. The Apple editor prefers the editable version and otherwise reads the existing version. If the snapshot lacks an explicit version, confirm it on the editor before assigning one. Google's listing-text read describes the main listing. Obtain custom listing, CPP or experiment copy from the matching page/export.
3. Return source, capture date, platform, app identifier, version or track if applicable, locale, field and verbatim value. Preserve returned locale codes, blanks and missing fields separately. For an Apple keyword-field baseline, retain the exact punctuation and spacing.
4. On `screen_required`, open the indicated ASO.dev screen. If disconnected, use a versioned export, pasted listing or public store page and identify which fields it exposes. Apple's hidden keyword field cannot be recovered from a public page.

This is a read-only workflow. A published-page comparison requires a separate dated observation from the requested storefront.
