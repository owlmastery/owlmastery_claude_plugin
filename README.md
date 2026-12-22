# Owl Mastery for Claude Code

A Claude Code plugin and marketplace that connect Claude Code to the Owl Mastery MCP server. The server gives Claude read-only access to Owl Mastery's daily gamma levels, option Greeks, implied volatility and market data. The plugin adds five skills that teach Claude how to read that data.

**Status.** The server answers at `https://owlmastery.com/mcp` and signs you in with your Owl Mastery account through OAuth. To test against a local API, see [Test against localhost](#test-against-localhost).

## Install

In Claude Code, add the marketplace and install the plugin:

```text
/plugin marketplace add owlmastery/owlmastery_claude_plugin
/plugin install owlmastery@owlmastery
```

To install from a local checkout, run `/plugin marketplace add .` from the repository root instead.

## Sign in

You need an Owl Mastery account. After you install the plugin, sign in once:

1. Run `/mcp` in Claude Code, select `owlmastery`, and choose **Authenticate**. If you skip this step, ask a question anyway: Claude calls the `authenticate` tool that Claude Code offers for a server that is not signed in, and in most cases the tools then work in the same conversation. If they do not, start a new conversation.
2. Your browser opens the Owl Mastery sign-in page. Sign in, then select **Allow** on the consent page.
3. Claude Code stores the tokens and refreshes them itself. Access tokens last 1 hour and are renewed without asking you. The connection stays until you disconnect it, however long it goes unused, so you sign in once.

You see and disconnect your connections in Owl Mastery under **Profile**, **Connected apps**.

## What the plugin adds

- **MCP server `owlmastery`**, streamable HTTP at `https://owlmastery.com/mcp`. The server answers 401 until you sign in, and Claude Code then runs the OAuth flow. The plugin holds no credential.
- **Skill `levels`** (`/owlmastery:levels NVDA`). Reads a ticker's call resistance, put support, HVL, gamma wall, net gamma, 1-day range and implied volatility against its close, compares up to 10 tickers in one table, and shows a ticker's price, gamma, volatility, odds of closing above or below a price or gamma history as a chart. The odds are for the close on one session, not for touching the price before then. Claude also loads it on its own when you ask about those levels.
- **Skill `greeks`** (`/owlmastery:greeks SPX`). Reads the exposures beyond gamma for one to three tickers, delta, vanna, charm, speed, zomma and color exposure, with the change from the prior session, by strike and expiry and over the last 20 to 120 sessions, and the Greeks of single option contracts by expiration and strike. It says each number's unit and what its sign means. A number the database does not hold is reported as missing, never as zero.
- **Skill `market`** (`/owlmastery:market 1w`). Summarizes breadth, indexes, movers, sectors and your watchlists.
- **Skill `screen`** (`/owlmastery:screen negative-gamma Energy`). Lists the stocks on one of the daily screens, such as negative gamma, below put support or RSI oversold, in the market or one sector, and counts how many stocks closed above or below their levels.
- **Skill `brief`** (`/owlmastery:brief Semis`). One brief of the last session: the market and the indexes, how much of the market closed below its HVL, the leading and lagging sectors, and where your watchlists' tickers closed against their levels. Name one or more lists, or say all of them. With several lists and none named, it asks which ones you mean, giving each list's name and ticker count. It briefs up to 50 tickers, and summarizes each list when there are more than 15.

The server has eighteen read-only tools for Claude: `search_tickers`, `get_ticker_levels`, `get_gamma_exposure`, `get_gamma_history`, `get_greek_exposure`, `get_greek_history`, `get_contract_greeks`, `get_volatility`, `get_market_overview`, `get_sectors`, `list_watchlists`, `screen_tickers`, `get_market_gamma`, `show_price_chart`, `show_gamma_chart`, `show_volatility_chart`, `show_probability` and `show_gex_explorer`. The five `show_` tools return a short summary with the key numbers and a link to the page on owlmastery.com, and apps that support MCP Apps draw a chart or an explorer from it. A nineteenth tool, `get_gex_history`, serves the GEX explorer card, and the model does not see it. The server describes their inputs itself, so the skills name the tools and leave the schemas out. Each skill's `allowed-tools` line lets Claude Code call the tools the skill uses without a prompt. A plugin's MCP tool is named `mcp__plugin_<plugin>_<server>__<tool>`, so `get_ticker_levels` of the `owlmastery` server in the `owlmastery` plugin is `mcp__plugin_owlmastery_owlmastery__get_ticker_levels`.

## Test against localhost

Start the Owl Mastery API on `http://localhost:8080` and the web app with `make frontend`, which proxies `/mcp` and `/oauth` on `http://localhost:5173`. Add the local server next to the plugin's, under another name:

```bash
claude mcp add --transport http owl-local http://localhost:5173/mcp
```

Run `/mcp`, select `owl-local` and choose **Authenticate**. The sign-in goes through the local app, so use a local account. Remove it when you are done:

```bash
claude mcp remove owl-local
```

## Check the plugin

```bash
claude plugin validate .
claude plugin validate plugins/owlmastery
```

To see the token cost, install the plugin and run `claude plugin details owlmastery`, or run `claude --plugin-dir plugins/owlmastery plugin details owlmastery` from a checkout. The five skills add about 1,800 tokens to every session. A skill's body loads only when it fires: about 3,400 tokens for `levels`, 2,500 for `greeks`, 1,700 for `market`, 2,000 for `screen` and 1,800 for `brief`. These are the command's projected figures.

The suite in `plugins/owlmastery/evals/` has two kinds of case.

- **Trigger cases** (tag `skills`) check that the right skill fires and that no other Owl Mastery skill does. They need no server, because the cases stop at the skill call.
- **Behaviour cases** (folders `behave-*`) answer from mocked tools in `evals/mocks/` and check the answer itself: no numbers when signed out or when a call fails, `search_tickers` for a misspelled ticker, both dates when they differ, no trade advice, the right odds inputs, a complete brief, each Greek with its unit and sign, and no Greek the server does not hold.

Both run a model. Run the trigger cases on a small model and the behaviour cases on the model your users run:

```bash
cd plugins/owlmastery
claude plugin eval . --ablation none --tag skills --model haiku --no-publish -j 6
claude plugin eval . --ablation none --case 'behave-*' --runs 1 --no-publish -j 4
```

Results go to `evals/results/`, which git ignores.

## What the plugin leaves out

- **No `userConfig` key prompt and no stored credential.** Sign-in is OAuth, so Claude Code holds the tokens and the plugin asks for nothing at install.
- **No commands, agents or hooks.** A skill already runs as `/owlmastery:levels`, so a command adds nothing. The `brief` skill cannot run on a schedule by itself. The skills only read data, so no agent needs its own context. Claude Code already reports a failed connection and offers to sign in again.
- **No MCPB bundle and no widget code.** The server is remote HTTP, so there is nothing local to bundle. The server serves the chart card itself, to apps that support MCP Apps.

## What works where

| Client | Works now | Notes |
| --- | --- | --- |
| Claude Code | Yes | OAuth sign-in in the browser. Shows no chart: the `show_` tools answer with the numbers and a link to the ticker's page. |
| Claude.ai, Claude Desktop and Cowork | Expected, not yet confirmed | Draw the chart card from the `show_` tools. Add the plugin under **Customize**, **Plugins**, then select **Connect** on its **Connectors** tab and sign in. In a Team or Enterprise organization, Connect stays greyed out until an owner adds a custom connector with the URL `https://owlmastery.com/mcp` under **Organization settings**, **Connectors**. Needs Owl Mastery to let server-to-server traffic through Cloudflare. A directory listing is pending. |
| ChatGPT and Codex | See the Codex plugin repository | ChatGPT draws the chart card. Codex shows the numbers and the link. |

## Keep the skills in sync

The skills in `plugins/owlmastery/skills/` also ship in the Codex plugin repository. After you edit a skill in either repository, copy its `SKILL.md` body and its `references/` folder to the other repository unchanged. Each skill folder has its own copy of `references/connect.md`, the steps to connect each client, and every copy is the same file. The only difference allowed is in the frontmatter. The Claude Code copy has the `allowed-tools` and `argument-hint` lines, and the Codex copy leaves them out. The skill text has no client-specific wording, so the body needs no edits. Run `scripts/check-sync.sh` with the path of the Codex repository. It checks that every copy of `connect.md` is the same and that the two `skills/` folders differ only in the `allowed-tools` and `argument-hint` lines.

## Layout

```text
.claude-plugin/marketplace.json     the marketplace, named owlmastery
LICENSE                             proprietary, all rights reserved
docs/server-changes.md              changes proposed for the MCP server
scripts/check-sync.sh               checks the skills against the Codex repository
plugins/owlmastery/
  .claude-plugin/plugin.json        the plugin manifest
  .mcp.json                         the MCP server URL
  icon.png                          the plugin icon
  LICENSE                           the same license, shipped with the plugin
  README.md                         the user-facing description
  skills/levels/                    SKILL.md, references/glossary.md and references/connect.md
  skills/greeks/                    SKILL.md, references/glossary.md and references/connect.md
  skills/market/                    SKILL.md and references/connect.md
  skills/screen/                    SKILL.md and references/connect.md
  skills/brief/                     SKILL.md and references/connect.md
  evals/                            trigger and behaviour cases for claude plugin eval, and their mocks
```

The data is educational information, not investment advice. The plugin is proprietary; see `LICENSE`.
