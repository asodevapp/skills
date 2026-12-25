# ASO.dev Agent Skills

Published and maintained by [ASO.dev LLP](https://aso.dev) (GitHub organization [asodevapp](https://github.com/asodevapp)). Support: https://aso.dev/contact/ or support@aso.dev.

Agent Skills for App Store Optimization workflows at ASO.dev, compatible with Codex and other tools that consume `SKILL.md` folders.

Each skill has an entry point at the following path.

```text
skills/<skill-name>/SKILL.md
```

Skill names match folder names and use lowercase letters, digits, and hyphens.

The root `marketplace.json` describes the full ASO.dev skill pack for tools that consume plugin/marketplace manifests. `.claude-plugin/marketplace.json` and `.claude-plugin/plugin.json` make the same pack installable as a Claude Code plugin marketplace. Claude Code discovers skill folders automatically from the default `skills/` directory.

## Choose a data source

| What you need | Where to get it |
| --- | --- |
| Inspect the selected app, stage Apple metadata or Google Play main listing edits, or respond to its reviews | **ASO.dev Console MCP** connects to the desktop app at `http://127.0.0.1:42111/mcp` by default. Use the configuration copied from ASO.dev, including its local client secret. Console calls use no Developer API credits. |
| Check App Store search results, keyword movements, popularity, charts, a competitor's release history and changelog, or its stored reviews | **ASO.dev Data MCP** connects at `https://mcp.aso.dev/mcp` using OAuth or a Developer API key. Queries use Developer API credits from an Indie, Pro or Marketing plan; release history and hourly charts need Pro or Marketing, Apple Ads data needs Marketing. Tools take several apps, keywords or countries in one call, and keyword ideas come from App Store autocomplete and Guided Search. The connector also manages tracked keyword lists. |
| Plan Apple Ads campaigns or review spend, search terms and attributed downloads | Use the advertiser's Apple Ads settings or report. ASO.dev Ads Intelligence supplies sampled competitor ads, creatives and Share of Voice. Data MCP can supply organic search context for the same storefront and, on Marketing, ad keywords, advertisers, custom product pages in ads and Share of Voice for tracked keywords. |
| Assess Google Play search traffic, acquisition, custom listings or experiment outcomes | Use the relevant Play Console report, experiment result or supplied export. Record its package, country, language, period and metric. |
| Run an unattended report or analyze a supplied file | Use the Developer API for scheduled queries. For a one-off analysis, use an existing export when it contains the requested evidence. |

For an Apple listing refresh, use Data MCP to identify a change in search visibility. Use Console MCP to read the editable version, propose field-level changes and stage the approved draft. Clients accessing Console MCP must be able to reach the computer running ASO.dev. A cloud connector can use Data MCP independently.

[Console MCP setup and tools](https://aso.dev/metadata/mcp-server/) · [Data MCP setup and credits](https://aso.dev/tools/mcp/) · [Worked examples using both servers](https://aso.dev/tools/mcp-workflows/)

## Install

Install all skills with the [skills](https://skills.sh/asodevapp/skills) CLI:

```bash
npx skills add asodevapp/skills
```

To install a single skill, pass its name:

```bash
npx skills add asodevapp/skills --skill aso-audit
```

These skills use the common `SKILL.md` Agent Skills format. You can also install them by copying the folders from `skills/*` into the target agent's skills directory.

Individual skills can also be copied on their own. Repository-wide references are available for [Console MCP](tools/aso-dev-local-mcp.md), [Data MCP](tools/aso-dev-data-mcp.md), [the Developer API](tools/asodev-public-api.md) and [ASO.dev product workflows](tools/asodev-product-surface-map.md).

### Codex

User/global install:

```bash
mkdir -p ~/.codex/skills
cp -R skills/* ~/.codex/skills/
```

If you set `CODEX_HOME`, copy the folders into its `skills` folder instead. Restart Codex after copying if the session is already running.

### Claude Code

Install from the GitHub marketplace:

```text
claude
> /plugin marketplace add asodevapp/skills
> /plugin install asodev-skills@asodev-skills
```

On Claude Code 2.1.275 or later, one command does both:

```text
/plugin install asodev-skills --marketplace asodevapp/skills
```

The plugin also connects ASO.dev Data MCP (`aso-dev-api`, `https://mcp.aso.dev/mcp`): App Store keyword ranks, search results, popularity, charts, app details and release history, and stored reviews from the ASO.dev Developer API. Run `/mcp`, select `plugin:asodev-skills:aso-dev-api` and choose **Authenticate** to sign in with your ASO.dev account, then ask “Show my ASO.dev API credit balance.” (a free call). Data MCP calls spend API credits; the plugin does not buy credits. Privacy: https://aso.dev/privacy/

For local development, from this repository:

```text
claude
> /plugin marketplace add .
> /plugin install asodev-skills@asodev-skills
```

After installing the plugin, invoke a skill by its qualified name, for example `/asodev-skills:aso-audit`.

To submit the plugin to the Anthropic plugin directory, use the developer portal at https://claude.ai/directory/manage and the prepared fields in [`OFFICIAL_MARKETPLACE_SUBMISSION.md`](OFFICIAL_MARKETPLACE_SUBMISSION.md).

Personal skills, available across projects:

```bash
mkdir -p ~/.claude/skills
cp -R skills/* ~/.claude/skills/
```

Project skills, checked into a repository:

```bash
mkdir -p .claude/skills
cp -R skills/* .claude/skills/
```

After copying individual skills, restart Claude Code and invoke one by name, for example `/aso-audit`.

For Claude.ai, upload skills through the Claude Skills UI instead of copying to a local directory.

### Cursor

Project skills:

```bash
mkdir -p .cursor/skills
cp -R skills/* .cursor/skills/
```

User/global skills, when supported by your Cursor build:

```bash
mkdir -p ~/.cursor/skills
cp -R skills/* ~/.cursor/skills/
```

Reload the Cursor window or restart Cursor. If a global install is not discovered, use the project-level `.cursor/skills/` path.

### Antigravity

Current community convention for global Antigravity skills:

```bash
mkdir -p ~/.gemini/antigravity/skills
cp -R skills/* ~/.gemini/antigravity/skills/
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

Run Claude Code's validator from the repository root:

```bash
claude plugin validate .
```

It checks the plugin and marketplace manifests, `.mcp.json`, and every `skills/<name>/SKILL.md`: the folder holds `SKILL.md`, the YAML frontmatter parses, and `name` and `description` are present. Keep skill names in lowercase letters, digits, and hyphens, matching the folder name, and keep `marketplace.json` identical to `.claude-plugin/marketplace.json`.

## Skills

Each skill carries an `ASO analysis` section: the checks for its surface, the ASO.dev Console MCP and Data MCP tools that supply the evidence, and the metadata change the finding leads to. `aso-audit` joins them into one audit.

### Tools and Integrations

- [app-store-connect-mcp](skills/app-store-connect-mcp/SKILL.md) - ASO.dev Console MCP for Apple and Google Play. Discover available tools, read editor state and distinguish drafts from store writes.
- [asodev-data-mcp](skills/asodev-data-mcp/SKILL.md) - ASO.dev Data MCP for App Store research, credit estimates and tracked keyword lists.
- [connect-asodev-data](skills/connect-asodev-data/SKILL.md) - connect or reconnect ASO.dev Data MCP (`aso-dev-api`) and check the API credit balance.
- [asodev-public-api](skills/asodev-public-api/SKILL.md) - integrate the Developer REST API using the published OpenAPI contract.

### Wizards

- [new-app-from-category](skills/new-app-from-category/SKILL.md) - study category leaders and their growing keywords, create the bundle ID and app record, and fill the first metadata draft
- [aso-audit](skills/aso-audit/SKILL.md) in quick mode - check my app and suggest improvements with both MCP servers

### Core Workflow

- [aso-audit](skills/aso-audit/SKILL.md) - full ASO health check across metadata, keywords, creative, reviews, monetization, competitors, and analytics
- [current-metadata-fetch](skills/current-metadata-fetch/SKILL.md) - read current Apple/Google editor metadata
- [metadata-validation](skills/metadata-validation/SKILL.md) - validate drafts before filling
- [app-context](skills/app-context/SKILL.md) - assemble an app brief from supplied product facts and available project context
- [app-analytics](skills/app-analytics/SKILL.md) - interpret Apple Measurements and Google Play acquisition reports in their native units

### Metadata and Localization

- [android-aso](skills/android-aso/SKILL.md) - audit a Google Play listing and improve its metadata, creative and conversion
- [metadata-editor](skills/metadata-editor/SKILL.md) - rewrite and bulk-fill App Store / Google Play metadata
- [figma-json-localization](skills/figma-json-localization/SKILL.md) - localize Figma/ASO.dev screenshot JSON for the requested Apple or Play locales while preserving template tags
- [keyword-research](skills/keyword-research/SKILL.md) - analyze keyword/search query CSVs and prioritize ASO keywords using ASO.dev keyword, Spy, SAP, and Search Term Rank data
- [keyword-coverage](skills/keyword-coverage/SKILL.md) - plan CSV-derived or researched keyword distribution across fields/locales
- [localization-cross-localization](skills/localization-cross-localization/SKILL.md) - localize metadata and cross-localization strategy
- [whats-new-release-notes](skills/whats-new-release-notes/SKILL.md) - write release notes / What's New
- [seasonal-calendar](skills/seasonal-calendar/SKILL.md) - seasonal ASO, holiday campaigns, keyword swaps, and timing/revert plans

### Growth

- [aso-market-entry](skills/aso-market-entry/SKILL.md) - choose a launch market and turn storefront evidence into a localized listing and measurement plan
- [google-play-listing-experiments](skills/google-play-listing-experiments/SKILL.md) - target custom listings, design Play Console experiments and interpret the reported result
- [google-play-promotional-content](skills/google-play-promotional-content/SKILL.md) - prepare localized Google Play events, offers and major updates

- [competitor-analysis](skills/competitor-analysis/SKILL.md) - analyze competitors, App Info, App Clash, Spy, changelog, reviews, and creative gaps
- [featuring-nomination](skills/featuring-nomination/SKILL.md) - App Store featuring nomination strategy and drafts
- [in-app-events](skills/in-app-events/SKILL.md) - In-App Event strategy, metadata, media direction, and localizations
- [cpp-ppo-pages](skills/cpp-ppo-pages/SKILL.md) - CPP/PPO, A/B test plans, variants, and conversion test interpretation
- [screenshot-brief](skills/screenshot-brief/SKILL.md) - screenshot sequence and creative copy
- [app-icon-generator](skills/app-icon-generator/SKILL.md) - brief and generate an app icon, select it in the ASO.dev App Icon Generator, export icon sets and plan an icon test

### Apple Ads (Apple Search Ads / ASA)

- [apple-ads-campaign-planning](skills/apple-ads-campaign-planning/SKILL.md) - choose a placement and bid strategy, structure ad groups, and move queries from discovery to exact match
- [apple-ads-performance](skills/apple-ads-performance/SKILL.md) - analyze account reports, calculate acquisition costs, and diagnose spend, conversion and attribution changes
- [apple-search-ads-intelligence](skills/apple-search-ads-intelligence/SKILL.md) - research competitor ads, slot-specific Share of Voice and CPPs, then compare with organic visibility

### Reviews

- [reviews-ratings](skills/reviews-ratings/SKILL.md) - review health, CSV review analysis, sentiment, feature requests, replies, complaint drafts, and rating strategy
- [review-replies](skills/review-replies/SKILL.md) - stage, send or edit App Store and Google Play replies and report abusive App Store reviews through Console MCP

### Monetization

- [in-app-purchases](skills/in-app-purchases/SKILL.md) - localize Apple in-app purchases and prepare Google Play one-time product copy using the available catalog
- [in-app-subscriptions](skills/in-app-subscriptions/SKILL.md) - localize subscription listings, stage Apple drafts or apply approved Google Play text updates
- [monetization-strategy](skills/monetization-strategy/SKILL.md) - monetization model, paywall, trial, and revenue strategy
- [pricing-availability](skills/pricing-availability/SKILL.md) - plan territory changes, review ASO.dev CSV templates and stage supported price edits
- [subscription-lifecycle](skills/subscription-lifecycle/SKILL.md) - trial conversion, renewal, churn, billing recovery, and win-back

## Applying changes

For edits, match the store, app, locale and version or release track to the current console state. Show the proposed diff and use the operation for the approved effect. For example, filling a review reply stages text. Submitting the reply sends it to the store. A Data MCP keyword-list update changes ASO.dev tracking and a listing edit requires a separate Console MCP action.

Repository snapshots: the full Console MCP catalog (108 tools with read, draft, store, ASO.dev-only and local-file effects) is in `tools/aso-dev-local-mcp.md`; Data MCP tools are in `tools/aso-dev-data-mcp.md` with prices in `tools/asodev-public-api.md`. Installed servers and the live OpenAPI win over these snapshots.

## License

This repository is licensed under the terms of `LICENSE`.
