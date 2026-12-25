# Owl Mastery for Claude Code

A Claude Code plugin and marketplace that connect Claude Code to the Owl Mastery MCP server. The server gives Claude read access to Owl Mastery's daily gamma levels, option Greeks, implied volatility and market data for US stocks and the indexes SPX, NDX, RUT and VIX, not ETFs. If you allow it, Claude can also change your watchlists, each change only after you confirm it. Eleven skills teach Claude how to use the server.

**Status.** The server answers at `https://owlmastery.com/mcp` and signs you in with your Owl Mastery account through OAuth. To test against a local API, see [Test against localhost](#test-against-localhost).

## Install

In Claude Code, add the marketplace and install the plugin:

```text
/plugin marketplace add owlmastery/owlmastery_claude_plugin
/plugin install owlmastery@owlmastery
```

From Claude Code 2.1.275 on, one line does both: `/plugin install owlmastery --marketplace owlmastery/owlmastery_claude_plugin`. To install from a local checkout, run `/plugin marketplace add .` from the repository root instead.

## Update

In a terminal, and then run `/reload-plugins` or start a new session:

```bash
claude plugin marketplace update owlmastery
claude plugin update owlmastery@owlmastery
```

You stay signed in. When a newer version is out, an answer says so. A copy synced from claude.ai should update on claude.ai, under **Customize**, **Plugins**; that is not confirmed yet.

## Use it in GitHub Copilot CLI

The same plugin installs there. The sign-in worked against a test server; the sign-in on owlmastery.com, the cards and the update are not confirmed yet. The connection can read your watchlists, not change them.

```bash
copilot plugin marketplace add owlmastery/owlmastery_claude_plugin
copilot plugin install owlmastery@owlmastery
```

Then run `/mcp auth owlmastery` in an interactive session and sign in on owlmastery.com. To update, run `copilot plugin marketplace update owlmastery`, then `copilot plugin update owlmastery@owlmastery`, and start a new session.

## Sign in

You need an Owl Mastery account, with Pro when owlmastery.com requires it for AI apps. After you install the plugin, sign in once:

1. Run `/mcp` in Claude Code, select `owlmastery`, and choose **Authenticate**. If you skip this step, ask a question anyway: Claude calls the `authenticate` tool that Claude Code offers for a server that is not signed in, and in most cases the tools then work in the same conversation. If they do not, start a new conversation.
2. Your browser opens the Owl Mastery sign-in page. Sign in, then select **Allow** on the consent page.
3. Claude Code stores the tokens and refreshes them itself. Access tokens last 1 hour and are renewed without asking you. The connection stays until you disconnect it, however long it goes unused, so you sign in once.

You see and disconnect your connections in Owl Mastery under **Profile**, **Connected apps**.

## What the plugin adds

- **MCP server `owlmastery`**, streamable HTTP at `https://owlmastery.com/mcp`. The server answers 401 until you sign in, and Claude Code then runs the OAuth flow. The plugin holds no credential.
- **Skill `levels`** (`/owlmastery:levels NVDA`). Reads a ticker's call resistance, put support, HVL (high volatility level), gamma wall, net gamma, 1-day range and implied volatility against its close, compares the levels or the implied moves of up to 10 tickers in one table, and shows a ticker's price, gamma, volatility, odds or gamma history as a chart. The odds are of touching a price by a session, or of that session closing above, below or between prices, and the answer says which. Claude also loads it on its own when you ask about those levels.
- **Skill `greeks`** (`/owlmastery:greeks SPX`). Reads the exposures beyond gamma for one to three tickers, delta, vanna, charm, speed, zomma and color exposure, with the change from the prior session and over the last 20 to 250 sessions, gamma, vanna and charm also by strike and expiry on the latest or a past session, with the strikes where each is largest, and the price, implied volatility, open interest and Greeks of single option contracts by expiration and strike, or one Greek across the expirations. It also reads a ticker's open interest by strike, its put/call ratio, max pain by expiration, and a chart of its gamma, vanna or charm exposure. It says each number's unit and what its sign means. A number the database does not hold is reported as missing, never as zero.
- **Skill `market`** (`/owlmastery:market 1w`). Summarizes breadth, indexes, movers, sectors and your watchlists, and screens a watchlist for the names that meet a condition, such as below their HVL or oversold. With a server that has them, a recap of a day or a week and a watchlist come as cards, the names nearest a gamma level first.
- **Skill `screen`** (`/owlmastery:screen negative-gamma Energy`). Lists the stocks on one, two or three of the daily screens at once, such as negative gamma, near put support, RSI oversold or the most volatile, in the market or one sector, and counts how many stocks closed above or below their levels. It also lists the highest IV rank, the largest implied moves, the stocks that crossed their HVL or had a level move since the session before, and how the share below the HVL changed over time. With a server that has pages, it can list every match of a daily screen, with the figure of each condition; a volatility ranking stops at 50.
- **Skill `brief`** (`/owlmastery:brief Semis`). One brief of the last session, or of the past week: SPX and NDX against their levels, the market, how much of it closed below its HVL, the leading and lagging sectors, and where your watchlists' tickers closed against their levels. Name one or more lists, or say all of them. With none named it takes your default list or your only list, else it asks which, with each list's name and ticker count. Over 15 tickers it gives a line per list and a table of the names at a level. It also gives you a text to paste into a scheduled task. A scheduled run asks nothing: it takes the list you named, else your default list, Favorites or the first list with tickers, and never another list in place of one you named. With a server that lacks the list card, it briefs up to 50 tickers.
- **Skill `lists`** (`/owlmastery:lists add AMD to Semis`). Creates or renames a watchlist, or adds or removes tickers. It previews each change, and saves it only after you confirm. Deleting a list and changing the order of lists are done on owlmastery.com, and the skill links the page. It works when you ticked the box that lets it change your lists as you connected.
- **Skill `learn`** (`/owlmastery:learn vanna AAPL`). Explains a term in Owl Mastery's own words, shows it on one real ticker and links its Learn guide. A lesson adds three questions with their answers; a quiz waits for yours. A learning path covers the five basics (gamma exposure, the walls, the HVL, the expected move and IV rank) on one ticker, and ends with a quiz. It also answers the question that the **Explain this** button on a chart card sends to the chat. The definitions ship with the plugin, so an explanation works before you connect.
- **Skill `config`** (`/owlmastery:config`). Shows your settings and changes the one you pick. It runs only when you type it, so it adds nothing to other sessions.
- **Skill `report`** (`/owlmastery:report`). Writes the report you described once ("I always want a report with SPX and NDX against their levels, my Semis list and the biggest movers"), with the latest data, each time you ask for "my report". It keeps the items in the order you gave, and says so when Owl Mastery has no data for one.
- **Skill `memory`** (`/owlmastery:memory`). Keeps short notes about your trading and longer files, such as a checklist, in your Owl Mastery account, where every AI app you connect reads them. It lists them, changes one or forgets them. Claude also opens it when you say "remember that…" about your trading. You already asked for the save, so `memory` and `report` list `update_memory` in `allowed-tools`. Claude Code asks before it opens a skill that lists tools, and that list holds for the message that opened it, so both skills are opened again for a later message. No prompt then stands between a page that Claude reads and your memory, only the tool's description and the skill, so the answer shows the words that were saved.
- **Skill `start`** (`/owlmastery:start`). A short tour after you install: it checks the sign-in, says what the data is, asks whether you are new to this, invest in stocks or trade options, and shows one example and three questions to try. Asked for the status, it gives the plugin's version, the date of the data, that access is on, and what the connection may change.

**Your settings.** Suggested next questions, charts on or off, short or full answers, plain or expert words, how far ahead odds look, and a default list. Change them with `/owlmastery:config`, by asking in the chat ("stop suggesting"), or under **Answers in AI apps** on your Owl Mastery profile page. They are saved in your account, so every connected app follows them. What you ask in the chat comes first.

**Your memory.** Every AI app you connect can read what you saved: short notes about your trading, and longer files such as what goes in your report. Say "remember that…", "I always want a report with…" or "what does Owl Mastery remember about me?", or type `/owlmastery:memory`, or open **Memory in AI apps** on your Owl Mastery profile page. Files can sit in folders and point to each other, and a chat opens one only when it needs it. This memory is in your account, apart from the memory of Claude, ChatGPT or Codex.

Two tools change watchlists, `change_watchlist` (a preview) and `apply_watchlist_change` (the save), and exist only on a connection you allowed that for. Claude Code asks before `apply_watchlist_change`, because no skill lists it in `allowed-tools`: keep it so, and do not choose "always allow" for it.

The server has twenty-eight read-only tools for Claude: `get_preferences`, `browse_memory`, `search_tickers`, `get_ticker_levels`, `get_gamma_exposure`, `get_gamma_history`, `get_greek_exposure`, `get_greek_history`, `get_contract_greeks`, `get_greek_term`, `get_volatility`, `compare_volatility`, `get_market_overview`, `get_sectors`, `list_watchlists`, `screen_tickers`, `get_market_gamma`, `show_price_chart`, `show_gamma_chart`, `show_volatility_chart`, `show_probability`, `show_gex_explorer`, `screen_volatility`, `get_market_gamma_history`, `get_open_interest`, `show_greeks`, `show_market` and `show_watchlist`. `update_preferences` saves your answer settings and `update_memory` your notes and files, when you ask. Only `config` lists the first in `allowed-tools`, and only `memory` and `report` the second, so elsewhere Claude Code asks first. The `show_` tools return a short summary with the key numbers and a link to the page on owlmastery.com (signed out, a ticker's link opens its public page, and lists and explorers ask for a sign-in), and apps that support MCP Apps draw a chart or an explorer from it. One more tool, `get_gex_history`, serves the GEX explorer card, and the model does not see it. The server describes their inputs itself, so the skills name the tools and leave the schemas out. A plugin update can arrive before the server's: each skill says what to do when a tool, an input or a field it names is not there yet, and [docs/server-changes.md](docs/server-changes.md) lists them, with the date the server got them. Each skill's `allowed-tools` line lets Claude Code call every read-only tool without a prompt while it answers the message that opened the skill; `scripts/check-sync.sh` checks that no skill leaves one out. A follow-up question can prompt again: [fewer-prompts.md](plugins/owlmastery/skills/start/references/fewer-prompts.md) has the permission rules that stop it for reading, and `start` answers from it. A plugin's MCP tool is named `mcp__plugin_<plugin>_<server>__<tool>`, so `get_ticker_levels` of the `owlmastery` server in the `owlmastery` plugin is `mcp__plugin_owlmastery_owlmastery__get_ticker_levels`.

## Test against localhost

Use the local stack of the Owl Mastery repository. Do not use `make backend` or `make frontend` for this: they follow the `.env` files, which can point at production. From that repository's root:

```bash
make stack
make stack-web
tools/local-stack/stack.sh check --web
```

The check prints the web address, `http://localhost:5173` by default, only when the web app and its API are this checkout's local stack. When it fails, stop. Then, in this order:

1. Turn off the production server, so that no question reaches it: run `/mcp` in Claude Code, select `owlmastery` and choose **Disable**. The skills keep working. Claude Code saves this choice for the project you are in, so test from that project.
2. Add the local server under another name, at the address the check printed:

   ```bash
   claude mcp add --transport http owl-local http://localhost:5173/mcp
   ```

3. Run `/mcp`, select `owl-local` and choose **Authenticate**. The sign-in goes through the local app, so use a local account.

When you are done, remove the local server, stop the stack, and turn `owlmastery` back on in `/mcp`:

```bash
claude mcp remove owl-local
# in the Owl Mastery repository
make stack-down
```

## Check the plugin

```bash
claude plugin validate .
claude plugin validate plugins/owlmastery
```

To see the token cost, install the plugin and run `claude plugin details owlmastery`, or run `claude --plugin-dir plugins/owlmastery plugin details owlmastery` from a checkout. The eleven skills add about 2,600 tokens to every session. A skill's body loads only when it fires: about 5,400 tokens for `levels`, 4,700 for `greeks`, 3,600 for `market`, 3,400 for `screen`, 3,100 for `brief`, 2,500 for `learn`, 1,500 for `start`, 1,400 for `report`, 1,300 for `lists`, 1,200 for `memory` and 630 for `config`. These are the projected figures of Claude Code 2.1.358 for version 0.14.0.

The suite in `evals/` has two kinds of case. It is outside the plugin folder, so the installed plugin does not hold it.

- **Trigger cases** (tag `skills`) check that the right skill fires and that no other Owl Mastery skill does. They need no server, because the cases stop at the skill call.
- **Behaviour cases** (folders `behave-*`) answer from mocked tools in each case's `mocks/` folder and check the answer itself: no numbers when signed out or when a call fails, `search_tickers` for a misspelled ticker, both dates when they differ, no trade advice, the right odds inputs, a complete brief, each Greek with its unit and sign, no Greek the server does not hold, no answer for another contract, date or period than the one asked, IV rank apart from IV percentile, the odds of a touch apart from those of a close, a watchlist screened in one call and by its id, a cut list named as cut, the next page of a sector or a screen, a week's moves with their own dates, a scheduled brief that asks nothing, no trailing week as the week to date, a level that moved over the price told apart from a price that crossed it, no list saved without a yes, no note or file saved that the user did not ask for, no odds after a failed call, and the link of the error when Pro is not active. The cases whose name ends in `-old-server`, `behave-screen-two-truncated`, `behave-greeks-server-not-updated`, `behave-week-stock`, `behave-week-stock-next-page` and `behave-week-index` run against an older server, which refuses a new input or lacks a new tool or field. The `-old-server` cases for what 0.12.0 and later versions added have the whole tool list of the server without it, but for `behave-iv-rank-old-server` and `behave-pro-required-old-server`, which have two tools each. The other cases share `evals/mocks/owlmastery/_tools.json`, the server's own `tools/list`, or have a short list of their own, most of them with tool texts of an older server. They mock only the tools the case needs.

Both run a model. Run the trigger cases on a small model and the behaviour cases on the model your users run. `scripts/run-evals.sh` copies the plugin and the cases to a scratch folder, because `claude plugin eval` reads cases only from below the plugin, and passes its options on:

```bash
scripts/run-evals.sh --tag skills --model haiku -j 6
scripts/run-evals.sh --case 'behave-*' --runs 1 -j 4
```

Results go to `evals/results/`, which git ignores.

## What the plugin leaves out

- **No `userConfig` key prompt and no stored credential.** Sign-in is OAuth, so Claude Code holds the tokens and the plugin asks for nothing at install.
- **No commands, agents or hooks.** A skill already runs as `/owlmastery:levels`, so a command adds nothing. The `brief` skill cannot start itself, so it gives you a text for your client's scheduled tasks. The skills read data, or change one list at a time, so no agent needs its own context. Claude Code already reports a failed connection and offers to sign in again.
- **No MCPB bundle (a packaged local server) and no widget code.** The server is remote HTTP, so there is nothing local to bundle. The server serves the chart card itself, to apps that support MCP Apps.

## What works where

Tried means tried on 2026-12-24. Everything else is not confirmed yet.

| Client | Tried | Not confirmed yet | How it works there |
| --- | --- | --- | --- |
| Claude Code | Version 0.14.0: install, the update from 0.13.1, a sign-in against a test server, and the skills against mocked tools. | 0.14.0 against owlmastery.com. | In a terminal no chart is drawn: the answer has the numbers and the link. |
| Claude.ai, Claude Desktop and Cowork | Nothing. | The plugin, the sign-in and the chart cards. | Add the plugin under **Customize**, **Plugins**, then select **Connect** on its **Connectors** tab and sign in. In a Team or Enterprise organization, an owner first adds a custom connector with the URL `https://owlmastery.com/mcp` under **Organization settings**, **Connectors**. A directory listing is pending. |
| GitHub Copilot CLI | Install, every skill but `memory` and `report`, and a sign-in against a test server. | `memory` and `report`, the sign-in on owlmastery.com, the cards and the update. | Uses the root `plugin.json` and `mcp.json`. It can read your watchlists, not change them. |
| ChatGPT and Codex | See the Codex plugin repository. | | |

## Keep the skills in sync

The skills in `plugins/owlmastery/skills/` also ship in the Codex plugin repository. After you edit a skill in either repository, copy its `SKILL.md` body and its `references/` folder to the other repository unchanged. Each skill folder but `config` has its own copy of `references/connect.md`, the steps to connect each client, and every copy is the same file. The only differences allowed are the frontmatter lines `allowed-tools`, `argument-hint` and `disable-model-invocation`, which only the Claude Code copy has, and an `agents/` folder in a skill, which only the Codex copy has. In `config` it does what `disable-model-invocation` does. The body is the same for every client, so it needs no edits. Run `scripts/check-sync.sh` with the path of the Codex repository. It checks that every copy of `connect.md` is the same, that the two `skills/` folders differ only in those, that every file that names the version has the same one, that only `config` may save settings, and only `memory` and `report` notes and files, without a prompt, that no description is over 1,024 characters and that the plugin folder holds no evals. `.github/workflows/check.yml` runs it, with `claude plugin validate`, on each pull request and each push to `main`.

`skills/learn/references/terms.md` is generated from the glossary and the Learn guides of owlmastery.com. Never edit it by hand. Pass the path of the Owl Mastery repository as the second argument, and the script also checks that the file matches the site.

## Layout

```text
.claude-plugin/marketplace.json     the marketplace, named owlmastery
LICENSE                             proprietary, all rights reserved
CHANGELOG.md                        what each version changed
docs/server-changes.md              server changes the skills wait for, and proposed ones
evals/                              trigger and behaviour cases for claude plugin eval, and their mocks
scripts/check-sync.sh               checks the skills against the Codex repository
scripts/run-evals.sh                runs the cases in evals/ against the plugin
.github/workflows/check.yml         validates the plugin and runs check-sync.sh
plugins/owlmastery/
  .claude-plugin/plugin.json        the plugin manifest
  .mcp.json                         the MCP server URL
  mcp-headers.json                  the version Claude Code sends to the server
  plugin.json, mcp.json             the same manifest and server for GitHub Copilot CLI (Agent Plugins 1.0)
  icon.png                          the plugin icon
  LICENSE                           the same license, shipped with the plugin
  README.md                         the user-facing description
  skills/levels/                    SKILL.md, references/glossary.md and references/connect.md
  skills/greeks/                    SKILL.md, references/glossary.md and references/connect.md
  skills/market/                    SKILL.md and references/connect.md
  skills/screen/                    SKILL.md and references/connect.md
  skills/brief/                     SKILL.md and references/connect.md
  skills/lists/                     SKILL.md and references/connect.md
  skills/learn/                     SKILL.md, references/terms.md (generated) and references/connect.md
  skills/start/                     SKILL.md and references/connect.md
  skills/config/                    SKILL.md, opened only by /owlmastery:config
  skills/memory/                    SKILL.md and references/connect.md
  skills/report/                    SKILL.md and references/connect.md
```

The data is educational information, not investment advice. The plugin is proprietary; see `LICENSE`.
