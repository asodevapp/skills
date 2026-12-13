---
name: connect-asodev-data
description: "Use when setting up ASO.dev Data MCP (aso-dev-api) in Claude Code, ChatGPT, or Codex, reconnecting OAuth, or troubleshooting missing ASO.dev keyword, ranking, chart, or review tools after plugin installation."
metadata:
  author: ASO.dev LLP
  version: 1.3.1
---

# Connect ASO.dev Data

ASO.dev Data MCP runs at `https://mcp.aso.dev/mcp`. It returns App Store keyword ranks, search results, popularity, charts, app details and release history, and stored reviews from the ASO.dev Developer API and spends API credits from the user's balance. Paid calls need an active Indie, Pro or Marketing plan, trial or team seat; each paid seat includes monthly credits (Indie 10,000, Pro 30,000, Marketing 50,000).

If the ASO.dev balance tool is available, check the connection with getAccountUsage and report the balance from the result. This check is free. If the tool asks for authorization, let the user complete sign-in before retrying. Never ask for a token, API key, or password in chat.

## Claude Code

The plugin registers the server as `plugin:asodev-skills:aso-dev-api`. If its tools are missing or report that authentication is required, ask the user to run `/mcp`, select `plugin:asodev-skills:aso-dev-api`, and choose Authenticate. The browser opens the ASO.dev sign-in; after it completes, retry the balance check.

If the user already connects with a Developer API key instead of signing in, use that server (often named `aso-dev-api`). The key stays in the user's environment or client configuration, never in chat.

## ChatGPT and Codex

If the balance tool is unavailable and the user already has a working ASO.dev custom MCP, ask them to select that connection using @ in the composer and run the balance check there.

If no ASO.dev connection exists, add a custom MCP server with `https://mcp.aso.dev/mcp` and OAuth, sign in, then ask “Show my ASO.dev API credit balance.”

## Without live data

Skills for drafting and analysis can be used without live data where applicable. Console MCP (`aso-dev`) is a separate local connection to the ASO.dev desktop app; see `app-store-connect-mcp`.
