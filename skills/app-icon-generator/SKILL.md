---
name: app-icon-generator
description: "Create or refresh an app icon with the ASO.dev App Icon Generator through Console MCP: brief the concept, generate a square logo with the AI client's image tool, select it as the generator source, and export Apple, Android and web icon sets. Also plans icon tests and the store upload path. Use for requests like 'make a new app icon', 'generate icon variants' or 'put this logo into the icon generator'."
metadata:
  author: ASO.dev LLP
  version: 1.4.0
---

# App Icon Generator

The icon is the first creative shown in search results, charts and the product page. This skill turns an icon brief into a source image in the ASO.dev App Icon Generator, which resizes it for every target. Console MCP setup: `app-store-connect-mcp`.

## Tools

| Tool | Use | Effect |
|---|---|---|
| `get_app_icon_generator_data` | Reads enabled `targets` (`apple`, `android`, `web`), `appleDevices` (`iphone`, `ipad`, `macOS`, `watchOS`, `tvOS`, `visionOS`), `hasSourceImages` per target, the editable `aiPromptTemplate` (placeholder `{description}`) and the import contract | read |
| `select_generated_app_icon` | Sets a local image as the source and runs the resize pipeline. Arguments: `generatedLogoPath` (absolute path; PNG, JPEG, WebP), optional `targets`, `confirmApply: true` | ASO.dev only |
| `import_app_icon` | Legacy alias with `filePath`; prefer `select_generated_app_icon` | ASO.dev only |

All three need the App Icon Generator screen open; on `screen_required`, ask the user to open it and retry after they confirm. Built-in workflow: `get_mcp_capabilities({"workflow":"app_icon_generation"})`. Nothing reaches App Store Connect or Google Play from these tools.

## ASO analysis: the icon in its competitive set

Check the current icon before generating a new one.

| Check | Evidence |
|---|---|
| Neighbors: the apps shown around this one in search and in the category | ASO.dev Data MCP `getLatestKeywordSearchResults` for the main terms and `queryAppChartWithMeta` for the category. Icons from the store pages or supplied screenshots |
| Pattern: dominant colors, symbol, letter or character, background and level of detail across those neighbors | Side-by-side comparison at search-result size |
| Distinctiveness: whether the icon can be picked out among them on light and dark backgrounds | Same comparison |
| Fit: the icon's subject and palette match the first screenshot and the promise in the title | Console MCP `get_editor_data` and `get_apple_media_data`, or the Google equivalents |
| History: earlier icon changes and what happened to conversion | ASO.dev Changelog or Data MCP `queryAppChangelog` (icon changes per release, Pro or Marketing), and an analytics export |
| Test result: the icon treatment's conversion and confidence | PPO or Play listing experiment result |

State the finding as the pattern the category shares and the space the icon could own. Write that into the brief as what must change and what must stay. An icon change is a creative change. Read its effect on conversion, and leave keyword ranks to the metadata skills.

## Workflow

1. **Brief.** App name, category, core promise, audience, brand colors, competitors' icons in the same category (from `competitor-analysis` or Data MCP `queryAppChartWithMeta` / `queryAppSummary`), and what must change versus the current icon.
2. **Read the generator.** `get_app_icon_generator_data` for targets, Apple device families and the prompt template.
3. **Prompt.** Fill `{description}` in the template with one clear subject, the brand palette and style. Square, full-bleed artwork; no rounded corners or shadows (the platforms mask the shape); no words or tiny details that disappear at small sizes.
4. **Generate.** Use the AI client's image-generation tool and keep the absolute local path it returns. Generate a few distinct concepts rather than near-duplicates. If the client cannot generate images, ask the user for a file or use the generator's own AI variants in the ASO.dev screen.
5. **Choose.** Show the concepts side by side at small size, and on light and dark backgrounds. Compare against the competitor set: contrast, silhouette, distinctiveness. Let the user pick one.
6. **Select.** After approval, `select_generated_app_icon` with `generatedLogoPath`, `confirmApply: true` and `targets` if the user wants fewer than the enabled targets (when omitted, all enabled targets are used). On `Icon file not found`, check the path.
7. **Export.** The user exports Xcode, Android, Website or all bundles in ASO.dev (the website bundle includes `favicon.ico`). Dark and tinted Apple appearances and masks are set on the generator screen.
8. **Ship and test.**
   - App Store: the icon comes from the app binary, so it ships with a new build and version. An icon test in Product Page Optimization needs the alternate icons included in that binary; plan it with `cpp-ppo-pages`.
   - Google Play: the listing icon (512 × 512 PNG) is a store graphic. Stage it in the Google media editor (`get_google_media_data`, `import_google_media`, then `save_google_media` after approval) or upload it in Play Console. Test it with a store listing experiment through `google-play-listing-experiments`.

## Output

```md
# App icon

App / category:
Brief:
Competitor icon patterns:

| Concept | Prompt summary | Local path | Strengths | Risks |
|---|---|---|---|---|

Chosen concept:
Selected in generator (targets):
Export bundles:
Store path: App Store build / Play listing graphic
Test plan:
```

## Rules

- Do not copy a competitor's icon, character, logo or trademark.
- Do not imply that a new icon will raise conversion; propose a test and the metric to read.
- Select an image in the generator only after the user approved that exact file.
