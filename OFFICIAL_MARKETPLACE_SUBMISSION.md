# Official Marketplace Submission

Use this file as the copy/paste source for the Anthropic plugin directory submission.

Submit from the developer portal at https://claude.ai/directory/manage (a paid claude.ai plan; on Team and Enterprise, an Owner):

1. **Submit new** → **Plugin bundle**.
2. Source: repository `asodevapp/skills`, plugin path empty (the plugin is at the repository root), branch `main`. Select **Validate**.
3. Listing details are read from `.claude-plugin/plugin.json` and `README.md`.
4. Data handling: the plugin's skills store nothing. Its MCP server sends requests to ASO.dev Data MCP (`https://mcp.aso.dev/mcp`) after the user signs in with an ASO.dev account; see https://aso.dev/privacy/.
5. Compliance and **Review and submit**: keep **GitHub push webhook** so new versions on `main` reach the directory.

Raise `version` in `.claude-plugin/plugin.json` and both marketplace files with every release. Never change the plugin `name`.

The repository is already structured as a Claude Code plugin:

```text
.claude-plugin/plugin.json
.claude-plugin/marketplace.json
.mcp.json
skills/<skill-name>/SKILL.md
README.md
LICENSE
```

## Plugin Details

Name:

```text
asodev-skills
```

Version:

```text
1.4.1
```

Description:

```text
ASO.dev skills for App Store and Google Play optimization, including keyword research, Apple Ads campaign planning and performance, competitor research, localized listings, creative experiments, app icons, reviews and replies, promotional content, pricing and subscriptions. Includes guided wizards for a new app from category leaders and a quick app check. Use Console MCP for connected store workflows and Data MCP for App Store research.
```

Repository:

```text
https://github.com/asodevapp/skills
```

Homepage:

```text
https://aso.dev
```

License:

```text
MIT
```

Privacy policy:

```text
https://aso.dev/privacy/
```

Author:

```text
ASO.dev LLP
```

Category:

```text
marketing
```

Keywords:

```text
aso, app-store-optimization, app-store-connect, apple-search-ads, google-play, metadata, localization, keywords, reviews, monetization, mcp
```

Tags:

```text
aso, app-store, google-play, growth, localization, metadata
```

## Marketplace Listing Copy

Plugin description:

```text
ASO.dev Skills is a Claude Code plugin for App Store Optimization and app growth work. It gives product, marketing, and growth teams focused Agent Skills for ASO audits, App Store and Google Play metadata, keyword research, competitor analysis, localization, review analysis, screenshot briefs, In-App Events, featuring nominations, CPP/PPO planning, Play listing experiments and promotional content, subscriptions, IAP, pricing, monetization, seasonal campaigns, Console MCP listing workflows and Data MCP research.
```

Example use cases:

```text
- Audit an app's App Store or Google Play listing and turn the findings into a prioritized ASO action plan.
- Rewrite App Store metadata, Google Play metadata, What's New text, or localized listing copy using ASO.dev context and platform limits.
- Analyze keyword/search query CSVs, competitor gaps, Search Ads Popularity, and ASO.dev keyword data to build a practical keyword strategy.
- Plan an Apple Ads campaign, evaluate search-term costs from the advertiser’s report, and use competitor ad observations to brief a localized custom product page.
- Draft App Store In-App Events, featuring nominations, screenshot briefs, CPP/PPO variants, IAP metadata, subscription copy, pricing plans, and seasonal campaign updates.
- Review app ratings, negative reviews, sentiment themes, feature requests, and reply/complaint drafts before filling ASO.dev workflows through ASO.dev Console MCP.
```

Short description:

```text
ASO.dev skills for app marketers, growth teams, and AI agents working with App Store Optimization workflows.
```

Long description:

```text
ASO.dev Skills is a Claude Code plugin with Agent Skills for App Store Optimization and app growth workflows, plus the ASO.dev Data MCP server (sign in with an ASO.dev account; calls spend Developer API credits). It covers ASO audits, App Store and Google Play metadata, keyword research, competitor analysis, Apple Ads campaign planning, search-term performance and competitor ad intelligence, app analytics, localization, Figma JSON screenshot localization, screenshot briefs, reviews and ratings, App Store In-App Events, featuring nominations, CPP/PPO workflows, in-app purchases, subscriptions, pricing and availability, monetization strategy, seasonal planning, validation, ASO.dev Console MCP, Data MCP, and the Developer API.
```

Install/test command:

```text
claude --plugin-dir .
```

Local marketplace install:

```text
/plugin marketplace add .
/plugin install asodev-skills@asodev-skills
```

GitHub marketplace install after publishing:

```text
/plugin marketplace add asodevapp/skills
/plugin install asodev-skills@asodev-skills
```

## Validation

Run before submission:

```bash
claude plugin validate .
```
