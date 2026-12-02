# Official Marketplace Submission

Use this file as the copy/paste source for the official Anthropic marketplace submission forms:

- Claude.ai: https://claude.ai/settings/plugins/submit
- Console: https://platform.claude.com/plugins/submit

The repository is already structured as a Claude Code plugin:

```text
.claude-plugin/plugin.json
.claude-plugin/marketplace.json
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
1.2.1
```

Description:

```text
ASO.dev skills for App Store Optimization, App Store Connect workflows, Google Play ASO, Apple Ads planning and reporting, metadata, localization, reviews, monetization, subscriptions, pricing, In-App Events, featuring nominations, ASO.dev Console MCP, Data MCP, and the Developer API.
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

Author:

```text
ASO.dev
```

Category:

```text
marketing
```

Keywords:

```text
aso, app-store-optimization, app-store-connect, apple-search-ads, google-play, metadata, localization, keywords, reviews, monetization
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
ASO.dev Skills is a Claude Code plugin with Agent Skills for App Store Optimization and app growth workflows. It covers ASO audits, App Store and Google Play metadata, keyword research, competitor analysis, Apple Ads campaign planning, search-term performance and competitor ad intelligence, app analytics, localization, Figma JSON screenshot localization, screenshot briefs, reviews and ratings, App Store In-App Events, featuring nominations, CPP/PPO workflows, in-app purchases, subscriptions, pricing and availability, monetization strategy, seasonal planning, validation, ASO.dev Console MCP, Data MCP, and the Developer API.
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
./validate-skills.sh
claude plugin validate .
```
