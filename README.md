# Owl Mastery for Claude Code

A Claude Code plugin and marketplace that connect Claude Code to the Owl Mastery MCP server. The server gives Claude read access to Owl Mastery's daily gamma levels, option Greeks, implied volatility and market data for US stocks and the indexes SPX, NDX, RUT and VIX, not ETFs. If you allow it, Claude can also change your watchlists, each change only after you confirm it. Thirteen skills teach Claude how to use the server.

**Status.** The server answers at `https://owlmastery.com/mcp` and signs you in with your Owl Mastery account through OAuth. To change or test the plugin itself, see [For maintainers](#for-maintainers).

## Install

In Claude Code, add the marketplace and install the plugin:

```text
/plugin marketplace add owlmastery/owlmastery_claude_plugin
/plugin install owlmastery@owlmastery
```

From Claude Code 2.1.275 on, one line does both: `/plugin install owlmastery --marketplace owlmastery/owlmastery_claude_plugin`. To install from a local checkout, run `/plugin marketplace add .` from the repository root instead.

## Sign in

You need an Owl Mastery account, with Pro when owlmastery.com requires it for AI apps. After you install the plugin, sign in once:

1. Run `/mcp` in Claude Code, select `owlmastery`, and choose **Authenticate**. If you skip this step, ask a question anyway: Claude calls the `authenticate` tool that Claude Code offers for a server that is not signed in, and in most cases the tools then work in the same conversation. If they do not, start a new conversation.
2. Your browser opens the Owl Mastery sign-in page. Sign in, then select **Allow** on the consent page.
3. Claude Code stores the tokens and refreshes them itself. Access tokens last 1 hour and are renewed without asking you. The connection stays until you disconnect it, however long it goes unused, so you sign in once.

You see and disconnect your connections in Owl Mastery under **Profile**, **Connected apps**.

## Use it in GitHub Copilot CLI

The same plugin installs there. The sign-in worked against a test server; the sign-in on owlmastery.com, the cards and the update are not confirmed yet. The connection can read your watchlists, not change them.

```bash
copilot plugin marketplace add owlmastery/owlmastery_claude_plugin
copilot plugin install owlmastery@owlmastery
```

Then run `/mcp auth owlmastery` in an interactive session and sign in on owlmastery.com. To update, run `copilot plugin marketplace update owlmastery`, then `copilot plugin update owlmastery@owlmastery`, and start a new session.

## Update

In a terminal, and then run `/reload-plugins` or start a new session:

```bash
claude plugin marketplace update owlmastery
claude plugin update owlmastery@owlmastery
```

You stay signed in. When a newer version is out, an answer says so. A copy synced from claude.ai should update on claude.ai, under **Customize**, **Plugins**; that is not confirmed yet.

## What works where

Tried means tried on 2026-12-24. Everything else is not confirmed yet.

| Client | Tried | Not confirmed yet | How it works there |
| --- | --- | --- | --- |
| Claude Code | Version 0.14.0: install, the update from 0.13.1, a sign-in against a test server, and the skills against mocked tools. | 0.14.0 against owlmastery.com. | In a terminal no chart is drawn: the answer has the numbers and the link. |
| Claude.ai, Claude Desktop and Cowork | Nothing. | The plugin, the sign-in and the chart cards. | Add the plugin under **Customize**, **Plugins**, then select **Connect** on its **Connectors** tab and sign in. In a Team or Enterprise organization, an owner first adds a custom connector with the URL `https://owlmastery.com/mcp` under **Organization settings**, **Connectors**. A directory listing is pending. |
| GitHub Copilot CLI | Install, every skill but `memory`, `open` and `report`, and a sign-in against a test server. | `memory`, `open` and `report`, the sign-in on owlmastery.com, the cards and the update. | Uses the root `plugin.json` and `mcp.json`. It can read your watchlists, not change them. |
| Claude in Chrome's side panel | Nothing in the real side panel. The skills against a made-up browser, on 2026-12-26. | Everything else: whether the panel loads the skills, the keys, the links and the notes on owlmastery.com. | No card is drawn there: the answer is text, and Claude opens the page in your tab when you ask to see it. |
| ChatGPT and Codex | See the Codex plugin repository. | | |

## What the plugin adds

- **MCP server `owlmastery`**, streamable HTTP at `https://owlmastery.com/mcp`. The server answers 401 until you sign in, and Claude Code then runs the OAuth flow. The plugin holds no credential.
- **Skill `levels`** (`/owlmastery:levels NVDA`). Reads a ticker's call resistance, put support, HVL (high volatility level), gamma wall, net gamma, 1-day range and implied volatility against its close, compares the levels or the implied moves of up to 10 tickers in one table, and shows a ticker's price, gamma, volatility, odds or gamma history as a chart. The odds are of touching a price by a session, or of that session closing above, below or between prices, and the answer says which. Claude also loads it on its own when you ask about those levels.
- **Skill `greeks`** (`/owlmastery:greeks SPX`). For one to three tickers it reads the exposures beyond gamma: delta, vanna, charm, speed, zomma and color, with the change from the prior session and over the last 20 to 250 sessions. Gamma, vanna and charm also come by strike and expiry, on the latest or a past session, with the strikes where each is largest. Asked what changed in gamma since a date, it also gives the old and new call resistance, HVL and put support. For single option contracts it reads the price, implied volatility, open interest and Greeks by expiration and strike, or one Greek across the expirations. It also reads a ticker's open interest by strike, its put/call ratio, max pain by expiration, and a chart of its gamma, vanna or charm exposure. It says each number's unit and what its sign means. A number the database does not hold is reported as missing, never as zero.
- **Skill `market`** (`/owlmastery:market 1w`). Summarizes breadth, indexes, movers, sectors and your watchlists, and screens a watchlist for the names that meet a condition, such as below their HVL or oversold. The market comes as a card: gainers and losers, sectors, a heat map and the closes against the HVL, over a day to five years, for all stocks or your lists. A watchlist has a card of its own, the names nearest a gamma level first.
- **Skill `screen`** (`/owlmastery:screen negative-gamma Energy`). Lists the stocks on one, two or three of the daily screens at once, such as negative gamma, near put support, RSI oversold or the most volatile, in the market or one sector, and counts how many stocks closed above or below their levels. It also lists the highest IV rank, the largest implied moves, the stocks that crossed their HVL or had a level move since the session before, and how the share below the HVL changed over time. With a server that has pages, it can list every match of a daily screen, with the figure of each condition; a volatility ranking stops at 50.
- **Skill `brief`** (`/owlmastery:brief Semis`). One brief of the last session, or of the past week: SPX and NDX against their levels, the market, how much of it closed below its HVL, the leading and lagging sectors, and where your watchlists' tickers closed against their levels. Name one or more lists, or say all of them. With none named it takes your default list or your only list, else it asks which, with each list's name and ticker count. Over 15 tickers it gives a line per list and a table of the names at a level. It also gives you a text to paste into a scheduled task. A scheduled run asks nothing: it takes the list you named, else your default list, Favorites or the first list with tickers, and never another list in place of one you named. With a server that lacks the list card, it briefs up to 50 tickers.
- **Skill `lists`** (`/owlmastery:lists add AMD to Semis`). Says which of your lists and portfolios hold a stock, creates or renames a watchlist, or adds or removes tickers. It previews each change, and saves it only after you confirm. Deleting a list and changing the order of lists are done on owlmastery.com, and the skill links the page. It works when you ticked the box that lets it change your lists as you connected.
- **Skill `open`** (`/owlmastery:open portfolio`). Takes you to a page of owlmastery.com or to one graph on it. In Claude in Chrome's side panel it goes there in your tab, with the site's own keyboard shortcuts or a link. Anywhere else it gives you the link. It also says which keys the site has, where to turn them off, and takes notes off the page.
- **Skill `learn`** (`/owlmastery:learn vanna AAPL`). Explains a term in Owl Mastery's own words, shows it on one real ticker and links its Learn guide. A lesson adds three questions with their answers; a quiz waits for yours. A learning path covers the five basics (gamma exposure, the walls, the HVL, the expected move and IV rank) on one ticker, and ends with a quiz. It also answers the question that the **Explain this** button on a chart card sends to the chat. The definitions ship with the plugin, so an explanation works before you connect.
- **Skill `config`** (`/owlmastery:config`). Shows your settings and changes the one you pick. It runs only when you type it, so it adds nothing to other sessions.
- **Skill `report`** (`/owlmastery:report`). Writes the report you described once ("I always want a report with SPX and NDX against their levels, my Semis list and the biggest movers"), with the latest data, each time you ask for "my report". It keeps the items in the order you gave, and says so when Owl Mastery has no data for one. It can also be a walk-through shown as notes on the page of owlmastery.com, where the browser tool can run a script, or a story written as one HTML file, where the app can run a command. Anywhere else you get the same as text.
- **Skill `memory`** (`/owlmastery:memory`). Keeps short notes about your trading and longer files, such as a checklist, in your Owl Mastery account, where every AI app you connect reads them. It lists them, changes one or forgets them. Claude also opens it when you say "remember that…" about your trading. The answer shows the words that were saved.
- **Skill `support`** (`/owlmastery:support`). Fills in a ticket to Owl Mastery Support from the chat, when you say that a number is wrong, that something fails, that a stock is missing or what you wish for. It shows the ticket and sends it only after you say yes; a change you ask for is shown again first. Support answers on owlmastery.com. With a server that cannot take tickets from the chat yet, it writes the text for you to send there.
- **Skill `start`** (`/owlmastery:start`). A short tour after you install: it checks the sign-in, says what the data is, asks whether you are new to this, invest in stocks or trade options, and shows one example and three questions to try. Asked for the status, it gives the plugin's version, the dates of the prices and of the volatility, that access is on, and what the connection may change.

**Your settings.** Suggested next questions, charts on or off, short or full answers, plain or expert words, how far ahead odds look, and a default list. Change them with `/owlmastery:config`, by asking in the chat ("stop suggesting", "remember that I like short answers"), or under **Answers in AI apps** on your Owl Mastery profile page. They are saved in your account, so every connected app follows them. What you ask in the chat comes first.

**Your memory.** Every AI app you connect can read what you saved: short notes about your trading, and longer files such as what goes in your report. Say "remember that…", "I always want a report with…" or "what does Owl Mastery remember about me?", or type `/owlmastery:memory`, or open **Memory in AI apps** on your Owl Mastery profile page. Files can sit in folders and point to each other, and a chat opens one only when it needs it. Ask "what have I saved about NVDA?" and the app searches all of it at once, also under the company's name. Say something twice and it is saved once; say that it changed and the new words replace the old. If a longer text you saved, such as your morning report, still has the old ticker, the app asks once whether to keep it, switch it or take it out. Say "tidy up my Owl Mastery memory" to merge notes and forget old ones. Passwords, web links and prices of the day are refused. What was replaced or forgotten waits 30 days under **Recently deleted** on that page. This memory is in your account, apart from the memory of Claude, ChatGPT or Codex.

**Permission prompts.** While a skill answers the message that opened it, Claude Code calls every read-only tool without a prompt. A follow-up question can prompt again: [fewer-prompts.md](plugins/owlmastery/skills/start/references/fewer-prompts.md) has the permission rules that stop it for reading, and `start` answers from it. Before a watchlist change is saved, Claude Code asks: do not choose "always allow" for `apply_watchlist_change`. The same goes for `send_support_ticket`, which sends a ticket you said yes to.

## Fix a failed call

| Symptom | Cause | What to do |
| --- | --- | --- |
| `owlmastery` is not listed in `/mcp` | The plugin is not loaded. | Run `/reload-plugins`. |
| 401, or "unauthorized" | The connection was disconnected, or is not signed in. | Run `/mcp`, select `owlmastery` and choose **Authenticate**. |
| 429, or "Too many requests" | The account went over its rate limit. | Wait a second and retry. |
| `PRO_REQUIRED` | Owl Mastery Pro is not active on the account. The connection is fine. | Do not retry or sign in again. https://owlmastery.com/connect#access explains access. The tools work again as soon as Pro is on. |
| "Something went wrong on the server", or "The call took too long" | The server failed or the call timed out. | Retry once. If it fails again, try later. |
| Any other tool error | The input needs a change, such as an unknown ticker. | Do what the message says. |

## For maintainers

### Tools and permissions

The server describes the inputs of its tools itself, so the skills name the tools and leave the schemas out. A plugin's MCP tool is named `mcp__plugin_<plugin>_<server>__<tool>`, so `get_ticker_levels` of the `owlmastery` server in the `owlmastery` plugin is `mcp__plugin_owlmastery_owlmastery__get_ticker_levels`.

- **Reading.** Thirty-one tools only read:
  - Tickers: `search_tickers`, `get_ticker_levels`, `get_gamma_exposure`, `get_gamma_history`, `get_volatility`, `compare_volatility`.
  - Greeks and open interest: `get_greek_exposure`, `get_greek_history`, `get_contract_greeks`, `get_greek_term`, `get_open_interest`.
  - The market, screens and lists: `get_market_overview`, `get_sectors`, `get_market_gamma`, `get_market_gamma_history`, `screen_tickers`, `screen_volatility`, `list_watchlists`.
  - Cards: `show_price_chart`, `show_gamma_chart`, `show_volatility_chart`, `show_probability`, `show_gex_explorer`, `show_greeks`, `show_market`, `show_screen`, `show_comparison`, `show_watchlist`.
  - What the user saved: `get_preferences`, `browse_memory`.
  - A support ticket to look at, which nothing stores or sends: `draft_support_ticket`.

  Each skill's `allowed-tools` line has all of them, so Claude Code calls them without a prompt while it answers the message that opened the skill. `scripts/check-sync.sh` checks that no skill leaves one out.
- **Cards.** The `show_` tools return a short summary with the key numbers and a link to the page on owlmastery.com. Signed out, a ticker's link opens its public page, and lists and explorers ask for a sign-in. Apps that support MCP Apps draw a chart or an explorer from the answer. Two more tools serve cards alone, and the model does not see them: `get_gex_history` the GEX explorer, and `get_market_card` the market card's range and list buttons.
- **Settings, notes and files.** `update_preferences` saves the user's answer settings and `update_memory` their notes and files, when they ask. Only `config` lists the first in `allowed-tools`, and only `memory` and `report` the second, so elsewhere Claude Code asks first.
- **Why `memory` and `report` list `update_memory`.** The user already asked for the save. Claude Code asks before it opens a skill that lists tools, and that list holds for the message that opened it, so both skills are opened again for a later message. No prompt then stands between a page that Claude reads and the user's memory, only the tool's description and the skill, so the answer shows the words that were saved.
- **Watchlists.** `change_watchlist` (a preview) and `apply_watchlist_change` (the save) exist only on a connection the user allowed that for. Claude Code asks before `apply_watchlist_change`, because no skill lists it in `allowed-tools`: keep it so.
- **Support tickets.** `send_support_ticket` sends a ticket that `draft_support_ticket` filled in, and refuses any other text than the draft's. No skill lists it in `allowed-tools`, so Claude Code asks before it too: keep it so.
- **The server goes first.** The skills name the tools, inputs and fields of the live server and hold no rules for an older one. Deploy the server before you publish a plugin that needs something new of it. [docs/server-changes.md](docs/server-changes.md) lists what each version needed.

### Keep the skills in sync

The skills in `plugins/owlmastery/skills/` also ship in the Codex plugin repository. After you edit a skill in either repository, copy its `SKILL.md` body and its `references/` folder to the other one unchanged. The body is the same for every client, so it needs no edits.

- **Allowed differences.** Only the Claude Code copy has the frontmatter lines `allowed-tools`, `argument-hint` and `disable-model-invocation`. Only the Codex copy has an `agents/` folder in a skill; in `config` it does what `disable-model-invocation` does.
- **`references/connect.md`.** The steps to connect each client. Every skill but `config` and `open` has its own copy, and every copy is the same file.
- **`references/side-panel.md`.** What changes in Claude in Chrome's side panel, and the pages, their keys and the ticker page's graphs. `skills/open/references/site-map.md` has every key and the graphs of the GEX explorer, and is generated too, with `more` as the script's argument. Every skill but `config` has its own copy, and every copy is the same file. The part below "Generated from the site" comes from `frontend/scripts/plugin-pages.ts` of the Owl Mastery repository. Never edit that part by hand.
- **`references/page-notes.md`.** How to put notes on a page of the site with one script, and what to answer when that is not possible. Copied like `side-panel.md`. The stops are the ones of the site's `owlNotes.point`: change both together.
- **`skills/report/assets/story.html` and `scripts/story.sh`, `story.ps1`.** The page of a story and the scripts that fill it in. The page allows only its own style and script, by their hashes. `scripts/test-story.sh` tests them, and `check-sync.sh` runs it. A story's command asks for permission in Claude Code: a rule in `allowed-tools` matches the script, but Claude Code asks about any command with JSON in it.
- **`skills/start/references/fewer-prompts.md`.** It is about Claude Code alone, and says so at its top. It is copied like the rest.
- **`skills/learn/references/terms-*.md`.** Generated from the glossary and the Learn guides of owlmastery.com by `frontend/scripts/plugin-terms.ts` of the Owl Mastery repository: `terms-basics.md` has the terms people ask for most, the others all terms by first letter, so an answer reads one small file. Never edit them by hand.
- **`skills/open/SKILL.md`.** Its table of pages and its line of graphs are the ones of `side-panel.md`: copy them from there.

Run `scripts/check-sync.sh` with the path of the Codex repository. It checks that:

- every copy of `connect.md` is the same, and so is every copy of `side-panel.md` and `page-notes.md`, which no skill but `config` lacks;
- the two `skills/` folders differ only as above;
- every file that names the version has the same one;
- only `config` may save settings, and only `memory` and `report` notes and files, without a prompt, and no skill may save a list or send a ticket without one;
- no description is over 1,024 characters, an example in double quotes ends by character 330, because some apps cut there, and the "Not for" sentence follows it and ends by character 400, because others cut at about 410;
- the plugin folder holds no evals.

Pass the path of the Owl Mastery repository as the second argument, and it also checks that the `terms-*.md` files, `site-map.md`, the table of pages in the `open` skill and the generated part of `side-panel.md` match the site. `.github/workflows/check.yml` runs the script, with `claude plugin validate`, on each pull request and each push to `main`.

### Test against localhost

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

### Check the plugin

```bash
claude plugin validate .
claude plugin validate plugins/owlmastery
```

To see the token cost, install the plugin and run `claude plugin details owlmastery`, or run `claude --plugin-dir plugins/owlmastery plugin details owlmastery` from a checkout. The thirteen skills add about 3,500 tokens to every session. A skill's body loads only when it fires: about 6,300 tokens for `levels`, 5,100 for `greeks`, 4,000 for `market`, 3,700 for `report`, 3,600 for `screen`, 3,100 for `brief`, 3,000 for `memory`, 2,900 for `learn`, 2,400 for `lists`, 2,000 for `start`, 1,900 for `support`, 850 for `config` and 660 for `open`. These are the projected figures of Claude Code 2.1.358 on 2026-12-26.

The suite in `evals/` has two kinds of case. Trigger cases check that the right skill fires, and behaviour cases check the answer against mocked tools. Both run a model: run the trigger cases on a small one, and the behaviour cases on the one your users run.

```bash
scripts/run-evals.sh --tag skills --model haiku -j 6
scripts/run-evals.sh --case 'behave-*' --runs 1 -j 4
```

[evals/README.md](evals/README.md) says what the cases cover, which server each one mocks and where the results go.

### What the plugin leaves out

- **No `userConfig` key prompt and no stored credential.** Sign-in is OAuth, so Claude Code holds the tokens and the plugin asks for nothing at install.
- **No commands, agents or hooks.** A skill already runs as `/owlmastery:levels`, so a command adds nothing. The `brief` skill cannot start itself, so it gives you a text for your client's scheduled tasks. The skills read data, or change one list at a time, so no agent needs its own context. Claude Code already reports a failed connection and offers to sign in again.
- **No MCPB bundle (a packaged local server) and no widget code.** The server is remote HTTP, so there is nothing local to bundle. The server serves the chart card itself, to apps that support MCP Apps.

### Layout

```text
.claude-plugin/marketplace.json     the marketplace, named owlmastery
LICENSE                             proprietary, all rights reserved
CHANGELOG.md                        what each version changed
docs/server-changes.md              server changes the skills wait for, and proposed ones
evals/                              trigger and behaviour cases for claude plugin eval, their mocks, and a README.md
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
  skills/*/references/              side-panel.md and page-notes.md in every skill but config, all the same
  skills/levels/                    SKILL.md, references/glossary.md and connect.md
  skills/greeks/                    SKILL.md and references/connect.md
  skills/market/                    SKILL.md and references/connect.md
  skills/screen/                    SKILL.md and references/connect.md
  skills/brief/                     SKILL.md, references/connect.md and schedule.md
  skills/lists/                     SKILL.md and references/connect.md
  skills/open/                      SKILL.md, references/site-map.md (generated)
  skills/learn/                     SKILL.md, references/terms-*.md (generated) and connect.md
  skills/start/                     SKILL.md, references/connect.md and fewer-prompts.md
  skills/config/                    SKILL.md, opened only by /owlmastery:config
  skills/memory/                    SKILL.md and references/connect.md
  skills/report/                    SKILL.md, references/connect.md and story-page.md, assets/story.html, scripts/story.sh and story.ps1
  skills/support/                   SKILL.md and references/connect.md
```

The data is educational information, not investment advice. The plugin is proprietary; see `LICENSE`.
