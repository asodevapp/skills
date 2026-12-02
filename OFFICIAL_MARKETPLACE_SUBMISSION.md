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
.claude-plugin/icon.png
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
1.1.0
```

Description:

```text
ASO.dev skills and ASO.dev Data MCP for App Store Optimization: keyword ranks, search results, popularity, charts and reviews, App Store Connect workflows, Google Play ASO, metadata, localization, reviews, monetization, subscriptions, pricing, In-App Events, featuring nominations, local AI Companion MCP workflows, and ASO.dev public API workflows.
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
ASO.dev
```

Category:

```text
marketing
```

Keywords:

```text
aso, app-store-optimization, app-store-connect, google-play, metadata, localization, keywords, reviews, monetization
```

Tags:

```text
aso, app-store, google-play, growth, localization, metadata
```

## Marketplace Listing Copy

Short description:

```text
ASO.dev skills for app marketers, growth teams, and AI agents working with App Store Optimization workflows.
```

Long description:

```text
ASO.dev Skills is a Claude Code plugin with 28 Agent Skills and the ASO.dev Data MCP server (sign in with an ASO.dev account; calls spend Developer API credits) for App Store Optimization and app growth workflows. It covers ASO audits, App Store and Google Play metadata, keyword research, competitor analysis, Apple Ads intelligence, app analytics, localization, Figma JSON screenshot localization, screenshot briefs, reviews and ratings, App Store In-App Events, featuring nominations, CPP/PPO workflows, in-app purchases, subscriptions, pricing and availability, monetization strategy, seasonal planning, validation, ASO.dev local AI Companion MCP workflows, and ASO.dev public API workflows.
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
