---
name: current-metadata-fetch
description: "Read the current Apple or Google listing from the selected ASO.dev Console MCP editor, verify app and locale, and produce a field-level baseline for a diff, an ASO audit or a before/after rank comparison."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# Current metadata snapshot

1. Use Console MCP `get_editor_data` for Apple or `get_google_editor_data` for Google. Restrict the read to the requested `locales` and `fields`. For an exact Apple locale and field, pass only those filters. Apple adds the storefront's cross-localizations and the app's primary locale when `country` is supplied. With `asoOnly: true`, it returns title, subtitle and keywords regardless of `fields`.
2. Verify the app ID or package and the scope shown by the result. Distinguish the current version, the open editor draft and the public store page. With Google release notes, require the expected track and release from the Release screen. The Apple editor prefers the editable version and otherwise reads the existing version. If the snapshot lacks an explicit version, confirm it on the editor before assigning one. Google's listing-text read describes the main listing. Obtain custom listing, CPP or experiment copy from the matching page/export.
3. Return source, capture date, platform, app identifier, version or track if applicable, locale, field and verbatim value. Preserve returned locale codes, blanks and missing fields separately. For an Apple keyword-field baseline, retain the exact punctuation and spacing.
4. On `screen_required`, open the indicated ASO.dev screen. If disconnected, use a versioned export, pasted listing or public store page and identify which fields it exposes. Apple's hidden keyword field cannot be recovered from a public page.

## ASO analysis baseline

When the snapshot feeds an audit or a before/after comparison, add measures computed from the verbatim values. They describe the copy. They do not show ranking or conversion.

| Measure | How |
|---|---|
| Field use | Characters per field against its limit. For the Apple keyword field, UTF-8 bytes including commas |
| Empty or missing | Locales lacking a subtitle, keyword field, promotional text or Play short description |
| Storefront set | For Apple, read with `country` to list the locales indexed in that storefront, then mark words repeated across that set |
| Untranslated copy | Locales whose text is identical to the primary locale |
| Editor issues | Validation errors returned with the Apple editor data |
| State | Whether the read reflects the editable version, unsaved editor edits or the published version, as far as the result or the editor shows |

For the market side of the same baseline, pair the snapshot with ASO.dev Data MCP for the same Apple app ID and storefront: `getAppKeywordRankingsCurrent` for ranks on the snapshot date and `queryAppSummary` for the public title and subtitle. Console MCP returns no ranks. Keep the snapshot date with the rank rows, so a later comparison after a metadata release uses the same boundary.

This is a read-only workflow. A published-page comparison requires a separate dated observation from the requested storefront.
