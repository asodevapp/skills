---
name: app-context
description: "Build or update an app brief for App Store or Google Play ASO using verified product facts, store identifiers, audiences, brand terms and market constraints."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# App Context

Project context is the reusable source of truth for ASO.dev AI tasks.

## Workflow

1. Identify the app by numeric Apple App ID or Google Play package name. Keep one identity per store, even when the brand is shared. A storefront, listing language and app UI language can differ.
2. Use existing project notes or a brief supplied by the user. For an owned listing, ASO.dev Console MCP can ground visible copy via `get_editor_data` (Apple) or `get_google_editor_data` (Play). Label draft text from the returned editor state. For an Apple public listing, Data MCP's `queryAppSummary` supplies stored public metadata if the user needs it. Leave private product facts open for the owner.
3. Per-app MDX context tools are currently debug-only. If the connected Console MCP advertises `get_project_context`, read using the store app ID. An ambiguous result needs the owner to identify the right file. For a missing file, use the returned `suggestedContent` as the starting point and fill it from verified facts.
4. Return the context inline or at the requested file path. When the user requests persistence and `save_project_context` is advertised, merge the changes into the entire existing MDX and pass the app ID, complete `content` and `confirmApply: true`. Preserve the existing `## Brand` section and reconcile its `Canonical:` and `Aliases:` lines with the returned project brand. Saving those lines also updates the brand used by Meta Builder and title checks. An explicit empty `brand` clears it. Change those spellings only for an agreed brand update. Retain information about other markets and versions.

## Context content

Include only durable facts:

- App name, IDs, platforms
- Category and target markets
- Audience and use cases
- Positioning and differentiators
- Brand tone and forbidden claims
- Main keywords and competitors, if known
- Monetization: IAP, subscriptions, offers, pricing posture
- Support/review response policy
- Localization priorities
- Dated release or campaign plans, scoped by store (Apple In-App Events, Play promotional content, creatives)
- Security/access constraints: API key model, Google service account, proxy requirements, financial-data restrictions, team/shared access rules

## ASO analysis baseline in the context

An analysis is repeatable only when the context records what it is measured against. Keep these beside the product facts:

- **Frame.** Primary storefronts per store, the Apple app ID and Play package, and the competitor set with store IDs.
- **Core terms.** The agreed keyword set per storefront, with its source and date. ASO.dev Data MCP `getKeywordLists` shows what the project already tracks. Console MCP `get_keywords_color_data` shows decisions recorded as color tags.
- **Metadata state.** Date and source of the last field snapshot (`get_editor_data` or `get_google_editor_data`) and the version or listing it describes.
- **Metric definitions.** The report and metric the team uses for impressions, conversion and downloads, per store.
- **Change log.** Dated listing, creative, price, event, campaign and featuring changes. Without it a before/after reading cannot be attributed.
- **Open questions.** Evidence the last analysis lacked.

Ranks, ratings and prices go stale. Store them as dated observations with their source, or leave them to a fresh read.

## Output

```md
# Project Context Draft

## Facts
-

## Assumptions
-

## Missing
-

## Analysis baseline
- Storefronts, app IDs and competitor IDs:
- Core terms (source, date):
- Last metadata snapshot (source, date, version):
- Metric definitions:
- Change log:

## MDX
...

## Save readiness
- Destination and whether the context was saved:
```

## Rules

- Separate facts from assumptions.
- Do not invent competitors, metrics, prices, or legal claims.
- Keep context compact and reusable across skills.
- Do not store secrets, API keys, app-specific passwords, private keys, or service account JSON in project context.
