# ASO.dev Agent Skills

Agent Skills for App Store Optimization workflows at ASO.dev, compatible with Codex and other tools that consume `SKILL.md` folders.

Each skill is a folder with a single `SKILL.md` file:

```text
skills/<skill-name>/SKILL.md
```

Skill names match folder names and use lowercase letters, digits, and hyphens.

The root `marketplace.json` describes the full ASO.dev skill pack for tools that consume plugin/marketplace manifests. `.claude-plugin/marketplace.json` and `.claude-plugin/plugin.json` make the same pack installable as a Claude Code plugin marketplace. Claude Code discovers skill folders automatically from the default `skills/` directory.

## ASO.dev MCP Servers

ASO.dev has two MCP servers. Skills use both and keep them apart:

- **ASO.dev Companion MCP** (live): the local AI Companion server of the desktop app at `http://127.0.0.1:42111/mcp`, header `X-Client-Secret`, client key `aso-dev`. 108 tools for listings, reviews, prices, subscriptions, media, events, releases and new Apple apps. No API credits. It never returns keyword ranks or popularity.
- **ASO.dev Data MCP** (in development): remote server at `https://mcp.aso.dev/mcp`, OAuth sign-in or a Developer API key (`X-API-Key` or `Authorization: Bearer`), client key `aso-dev-data`. 29 tools, one per Developer API operation, named by `operationId`, charged in Developer API credits. Keyword ranks, movers, popularity, search results, charts, category ranks and stored reviews of any App Store app.

Research with Data MCP, apply with Companion MCP. Public guide: https://aso.dev/tools/mcp-workflows/

Technical references for tool surfaces live in `tools/`:

- `tools/aso-dev-local-mcp.md` - Companion MCP server, 108-tool catalog with effects and screen rules, prompts, workflows, HTTP endpoints and safety rules.
- `tools/aso-dev-data-mcp.md` - Data MCP server, tool selection, credit-aware rules and client configuration.
- `tools/asodev-public-api.md` - Developer API base URL, auth, limits, billing, errors and all 29 operations with prices.
- `tools/asodev-product-surface-map.md` - public ASO.dev product surfaces mapped to skills.

## Install

These skills use the common `SKILL.md` Agent Skills format. Install by copying the folders from `skills/*` into the target agent's skills directory.

`tools/` contains repository-level technical references, not Agent Skill folders. If an agent is installed outside this repository and needs detailed MCP endpoint/payload docs or public API OpenAPI notes, keep this repository in the workspace or copy `tools/` into the project root as reference documentation.

### Codex

User/global install:

```bash
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
cp -R skills/* "${CODEX_HOME:-$HOME/.codex}/skills/"
```

Restart Codex after copying if the session is already running.

### Claude Code

Recommended GitHub marketplace install after this repository is published:

```text
claude
> /plugin marketplace add asodevapp/skills
> /plugin install asodev-skills@asodev-skills
```

For local development, from this repository:

```text
claude
> /plugin marketplace add .
> /plugin install asodev-skills@asodev-skills
```

Claude Code uses slash commands inside a `claude` session for marketplace installs; `claude install-skill github.com/...` is not the documented install command.

For official Anthropic marketplace submission, use the Claude.ai or Console submission forms and the prepared fields in [`OFFICIAL_MARKETPLACE_SUBMISSION.md`](OFFICIAL_MARKETPLACE_SUBMISSION.md).

Personal skills, available across projects:

```bash
mkdir -p "$HOME/.claude/skills"
cp -R skills/* "$HOME/.claude/skills/"
```

Project skills, checked into a repository:

```bash
mkdir -p .claude/skills
cp -R skills/* .claude/skills/
```

Restart Claude Code, then ask "What Skills are available?" or invoke a skill with `/skill-name`.

For Claude.ai, upload skills through the Claude Skills UI instead of copying to a local directory.

### Cursor

Project skills:

```bash
mkdir -p .cursor/skills
cp -R skills/* .cursor/skills/
```

User/global skills, when supported by your Cursor build:

```bash
mkdir -p "$HOME/.cursor/skills"
cp -R skills/* "$HOME/.cursor/skills/"
```

Reload the Cursor window or restart Cursor. If a global install is not discovered, use the project-level `.cursor/skills/` path.

### Antigravity

Current community convention for global Antigravity skills:

```bash
mkdir -p "$HOME/.gemini/antigravity/skills"
cp -R skills/* "$HOME/.gemini/antigravity/skills/"
```

Then restart Antigravity or reload the workspace. If your Antigravity build exposes a different skills directory in settings, use that directory instead.

### Verify Install

After installing in any tool, ask the agent:

```text
What ASO.dev skills are available?
```

Then try task-specific prompts such as:

- "Optimize current App Store metadata in the active ASO.dev editor"
- "Draft an In-App Event for the next seasonal campaign"
- "Prepare an App Store featuring nomination"
- "Reply to unanswered low-star reviews"

More scenario prompts are in [`EXAMPLES.md`](EXAMPLES.md).

## Validate

Run:

```bash
./validate-skills.sh
```

For the Claude Code plugin marketplace manifest, you can also run:

```bash
claude plugin validate .
```

The validator checks:

- every skill folder has `SKILL.md`
- YAML frontmatter parses correctly
- `name` and `description` exist
- `name` matches the folder name
- skill names use Codex-friendly lowercase hyphen format
- `marketplace.json` parses and points to a plugin source
- `.claude-plugin/marketplace.json` and `.claude-plugin/plugin.json` parse using Claude Code's default `skills/` discovery
- repository tool references in `tools/` exist and are non-empty

Expected output:

```text
All skills look valid.
```

## Skills

### Tools and Integrations

- `app-store-connect-mcp` - ASO.dev Companion MCP (local AI Companion) workflow; detailed contract is in `tools/aso-dev-local-mcp.md`
- `asodev-data-mcp` - ASO.dev Data MCP: keyword ranks, popularity, charts and reviews with credit-aware planning; see `tools/aso-dev-data-mcp.md`
- `asodev-public-api` - Developer API integrations for scheduled jobs, BI and services; reference in `tools/asodev-public-api.md`

### Wizards

- `new-app-from-category` - study category leaders and their growing keywords, create the bundle ID and app record, and fill the first metadata draft
- `aso-audit` in quick mode - check my app and suggest improvements with both MCP servers

### Core Workflow

- `aso-audit` - full ASO health check across metadata, keywords, creative, reviews, monetization, competitors, and analytics
- `current-metadata-fetch` - read current Apple/Google editor metadata
- `metadata-validation` - validate drafts before filling
- `app-context` - read or write per-app project context
- `app-analytics` - interpret ASO.dev Measurements and App Store metric changes

### Metadata and Localization

- `android-aso` - Google Play Store metadata, creative, ratings, and experiments
- `metadata-editor` - rewrite and bulk-fill App Store / Google Play metadata
- `figma-json-localization` - localize Figma/ASO.dev screenshot JSON to all App Store Connect locales while preserving all system/template tags
- `keyword-research` - analyze keyword/search query CSVs and prioritize ASO keywords using ASO.dev keyword, Spy, SAP, and Search Term Rank data
- `keyword-coverage` - plan CSV-derived or researched keyword distribution across fields/locales
- `localization-cross-localization` - localize metadata and cross-localization strategy
- `whats-new-release-notes` - write release notes / What's New
- `seasonal-calendar` - seasonal ASO, holiday campaigns, keyword swaps, and timing/revert plans

### Growth

- `competitor-analysis` - analyze competitors, App Info, App Clash, Spy, changelog, reviews, and creative gaps
- `apple-search-ads-intelligence` - analyze Apple Ads intelligence, paid keyword demand, competitor ads, and CPP alignment
- `featuring-nomination` - App Store featuring nomination strategy and drafts
- `in-app-events` - In-App Event strategy, metadata, media direction, and localizations
- `cpp-ppo-pages` - CPP/PPO, A/B test plans, variants, and conversion test interpretation
- `screenshot-brief` - screenshot sequence and creative copy

### Reviews

- `reviews-ratings` - review health, CSV review analysis, sentiment, feature requests, replies, complaint drafts, and rating strategy

### Monetization

- `in-app-purchases` - IAP metadata/localization drafts; MCP fill when available
- `in-app-subscriptions` - subscription metadata/localization drafts; MCP fill when available
- `monetization-strategy` - monetization model, paywall, trial, and revenue strategy
- `pricing-availability` - pricing, territory plans, and ASO.dev CSV price templates; MCP fill when available
- `subscription-lifecycle` - trial conversion, renewal, churn, billing recovery, and win-back

## Current MCP Surfaces

The full Companion MCP catalog (108 tools in 8 areas, with read, draft, store, ASO.dev-only and local-file effects) is in `tools/aso-dev-local-mcp.md`. The most used tools:

| Domain | Read | Change |
|---|---|---|
| Apple metadata | `get_editor_data` | `bulk_fill`, `create_editor_locales` (drafts) |
| Google metadata | `get_google_editor_data` | `bulk_fill_google` (draft) |
| Reviews | `get_reviews_data`, `get_google_reviews_data` | `fill_reviews`, `fill_google_reviews` (drafts); `submit_*` (store) |
| Prices and subscriptions | `get_apple_subscription_pricing`, `get_google_pricing_data` | `fill_apple_subscription_prices`, `fill_google_prices` (drafts) |
| In-App Event, nomination | `get_app_event_data`, `get_nomination_data` | `fill_app_event`, `fill_nomination` (drafts) |
| New Apple app | `get_apple_app_setup` | `create_apple_bundle_id`, `create_apple_app` (store) |
| Validation | `validate_ai_companion_data` | none |

Data MCP tools are listed in `tools/aso-dev-data-mcp.md` with prices in `tools/asodev-public-api.md`.

## Public API Surfaces

Detailed OpenAPI source links and separation rules are in `tools/asodev-public-api.md`.

ASO.dev has one public API, the Developer API. The Partners API was retired on 2026-11-20.

- Docs UI: `https://developer.aso.dev/docs/`
- OpenAPI JSON: `https://developer.aso.dev/openapi/developer-v1.json`
- Base URL: `https://developer.aso.dev`, header `X-API-Key`

Re-check the live OpenAPI before implementing API behavior. Companion MCP tool names and payloads are unrelated to the API; Data MCP tools mirror the API operations.

## Operating Rule

Skills follow this pattern:

1. Read current state from Companion MCP when the surface exists, and data from Data MCP when the task needs ranks, popularity or charts.
2. Draft only requested fields.
3. Validate through `validate_ai_companion_data` when supported.
4. Fill ASO.dev drafts only when the user explicitly asks.

## License

This repository is licensed under the terms of `LICENSE`.
