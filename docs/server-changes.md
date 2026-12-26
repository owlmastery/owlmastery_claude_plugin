# MCP server changes

These changes are for the Owl Mastery MCP server in `trader-app/backend/internal/app/mcpserver/`. They are listed by status: deployed, by the plugin version they came with, proposed, and not proposed.

A plugin update can reach a user before the server that has a new tool, input or field. A new input on an older server is refused, because the input schemas are closed. So a skill that uses such a feature has a line for it in its `references/older-server.md`: what to do without it. The skill opens that file only when a tool, an input or a field is missing. A skill without the file says it in `SKILL.md`. Add a feature to a skill only together with its line, and only once it is built. Remove the line, and its `-old-server` eval case, when the server that has the feature has been deployed for a while.

## Changes of the site

The `open` skill and every `references/side-panel.md` and `page-notes.md` name these. They are on the site, not on the server, and are live since 2026-12-26, before plugin 0.21.0. On a site without them the links still open the right page.

- **Keyboard shortcuts** such as `g p`. Without them a key does nothing, the address stays as it is, and the skill uses the link.
- **`map=open`** on a page of the app opens the keyboard map with the switch of the shortcuts. Without it the skill says that no map opened, and that **Keyboard map** is in the account menu.
- **`graph=<name>`** on `/ticker` and `/tools/gex` points at one graph. Without it the page opens at its top.
- **`window.owlNotes`** with `point`, `clear` and `state` puts notes on the page. Without it the skills answer in text and say nothing about notes.

## Built and deployed

The skills use all of these. The server has had them since 2026-12-24, or since the later date an entry gives.

**Option Greeks (plugin 0.8.0).** On a server without these tools, the `greeks` skill says that the server does not serve Greeks yet, and answers what the other tools cover.

- `get_greek_exposure`: the seven exposure totals of one ticker with the change from the prior session, and gamma, vanna and charm exposure by strike and expiry. `topStrikes` has the 5 strikes of the whole chain where each of the three is largest.
- `get_greek_history`: the seven totals session by session, over 20, 60 or 120 sessions. With `exposure` it reads one of them alone, over up to 250 sessions, with the call and put sums of gamma, vanna and charm exposure.
- `get_contract_greeks`: the Greeks of single option contracts, for up to 3 expirations.
- `get_greek_term`: one contract Greek at the money and at 25 delta, over up to 40 expirations.

**Changing watchlists (plugin 0.9.0).** `change_watchlist` previews one change and saves nothing, and `apply_watchlist_change` saves it once the user confirmed it. Both exist only on a connection whose user ticked the box that lets it change their lists. On any other, or an older server, the `lists` skill says that the connection only reads.

**Saved preferences (plugin 0.10.0, changed in the chat since 0.12.1).** `get_preferences` answers the default list (`watchlist`, its id and name), `answerLength` (`short` or `full`), `wording` (`plain` or `expert`), `lookAhead`, `charts` and `suggestions`. One the user did not set is null, but `charts` and `suggestions` are on until turned off. `suggestionsPaused` is true while an admin has suggestions off for everyone. It only reads. `update_preferences` saves the user's choices, and `reset` sets them all back. Without it the skills link the profile page. Every skill but `config`, `memory` and `report` has the section "Follow the saved preferences", which also says to go on when `get_preferences` is missing. `memory` calls `update_preferences` for a lasting wish on how to answer, and saves no note of it.

**Explain this (plugin 0.10.0).** The probability and gamma cards have a button that sends a question with the selected point's numbers to the chat. Its first words are "Explain this point from Owl Mastery's", which the `learn` skill's description names: change both together.

**A notice of a newer plugin (plugin 0.11.0).** The plugin sends its name and version in the `X-OwlMastery-Plugin` header. An answer to an older plugin has `pluginUpdate`, a message that tells the user about the newer one and how to update. Every skill that calls a tool ends its answer with that message, once in a conversation.

**A watchlist in one call.** `screen_tickers` takes `watchlist`, a list's id or name, and names the tickers it could not check in `notCovered`. `list_watchlists` takes `watchlist` too, and refuses to answer more than 300 tickers at once: the error names each list with its ticker count. A text that is one list's id and another's name is refused, and `id:4` always means the id 4, so the skills pass an id in that form.

**A sector in pages.** `get_sectors` answers 100 of a sector's stocks, and `nextOffset` when more follow, which a call takes as `offset`. An older server answers them all, so the skills need no line for it.

**Two or three conditions at once.** `screen_tickers` takes up to 2 more screens in `also`, over the whole market.

**Numbers the model worked out before:**

| Value | Field |
| --- | --- |
| Each level's distance from the close, in percent | `gamma.distances` in `get_ticker_levels` |
| The regime | `gamma.regime` in `get_ticker_levels`: `positive`, `negative` or `at`, by the HVL alone |
| Whether the levels are older than the close | `gamma.stale` in `get_ticker_levels`; `quoteDate` and `gammaDate` in the rows of `screen_tickers`; `staleQuotes` and `staleGamma` in `screen_tickers` and `get_market_gamma` |
| IV rank | `rank.ivRank` in `get_volatility`, over at most 92 sessions, which `rank.sessions` counts |
| How often the 68% range held | `rank.insidePct` of `rank.rangeScored` in `get_volatility` |
| The session a range ends on | `until` in `ranges` of `get_volatility` |

**Totals over the whole chain.** `total` in `get_ticker_levels` and `get_gamma_exposure` sums every strike. It is null, not 0, when the session has no strike data. `get_gamma_exposure` also has `spotDate`, and `laterExpirations`, `laterFrom` and `laterTo` for the expirations it does not list.

**Odds in `show_probability`.** `touch` is the chance that the price trades at the target before the session closes. `targetTo` adds `between`, the chance of a close between two prices. `date` names the session in place of `sessions`.

**Several tickers' volatility.** The new tool `compare_volatility` has the implied move over 5 and 21 sessions, the IV rank and the skew volatilities of up to 10 tickers.

**Weeks, changes, volatility screens and open interest (plugin 0.12.0).** Each skill still has its line for the server without them.

- **`get_ticker_levels`:** the `1w`, `2w` and `3y` rows of `performance`, the ticker's `sector`, `gamma.prior` (the prior valued day's close, three levels and regime, `crossed`, and `split`, true when a split or a large payout came between the two days and null when that is not known), and `notes` for the ETFs in `notFound`.
- **`compare_volatility`:** `move1Pct` and `move10Pct`, `watchlist` in place of `symbols`, and `notes`.
- **`get_volatility`:** `rank.above`, `rank.below`, `rank.largestAbove` and `rank.largestBelow`, the past ranges that broke on each side.
- **`screen_tickers`:** the screens `crossed-below-hvl`, `crossed-above-hvl` and `levels-moved`, with `change` in each row, `priorDate` (the session before) and `notCompared` (the tickers without both days). A crossed row has no `change` when a split came between the two days, or when that is not known.
- **`screen_volatility`:** the highest IV rank, the largest implied move over 5 or 21 sessions, or implied above realized volatility, in the market, a sector or a watchlist. `notCompared` counts the tickers without the figure, and with a watchlist `notCovered` names them. The site has no page of this ranking.
- **`get_market_gamma_history`:** the counts above and below the HVL session by session, over 20, 60 or 120 sessions.
- **`get_open_interest`:** a ticker's open interest by strike and expiration, with the put/call ratio and max pain. `totals.missing` counts the contracts its sums and ratio leave out.
- **`show_greeks`:** the chart card of gamma, vanna or charm exposure.

A market-wide volatility screen, the three change screens and the market's gamma history cannot be worked out from older tools: on an older server the skills say that they are not there yet.

**Cards, pages and the second condition (plugin 0.13.0).** Each skill still has its line for the server without them.

- **`show_watchlist`:** one list of up to 100 tickers against its levels, as a card. Each row has the close, `changePct`, `weekPct` with its own `weekFrom`, the three levels and their `distances`, `regime`, the `nearest` level with `nearestPct`, `near` (within 1% of the close), `outside` (`aboveCall` or `belowPut`), `staleGamma` and `split`. `counts` sums them up, and the text has a line per ticker, for a client that gives the model the text alone: the close, the session's change, the week's move, the distance to the nearest level and the side of the HVL. Without `watchlist` it takes Favorites, so the skills pass the saved list by its id. Without the tool, or a figure of it, the skills read `list_watchlists` and then `get_ticker_levels`, 10 tickers per call and 50 at most. The week's move is then the `1w` row of `performance`.
- **`show_market`:** a recap over `1d` or `1w`, as a card: the breadth, each sector's average move, and the counts above and below the HVL, which are always of the latest session. Without it, the skills read `get_sectors` and `get_market_gamma`.
- **`screen_tickers`:** `offset` and `nextOffset`, so that a screen can be read in pages to its end. Without them, the skills ask for 50 rows and say how many of `matched` they show. Each row also has `also`, the `value` and `level` of each other screen of the call. Without it, the first screen's figure is given, or a second call with the screens swapped has the other.
- **`show_probability`:** the link has both prices when the call has `targetTo`, and the page and the card open with them. An older page ignores the second price, so the skills need no line for it.
- **`show_volatility_chart`:** its key answers IV rank, IV percentile and how many past ranges held, so `get_volatility` is only for the rest. The skills use this from plugin 0.14.0 on.

**Notes and files (plugin 0.13.2, live since 2026-12-25).**

- **`update_memory`** saves, changes and forgets short notes about the user's trading, and with `file` a longer Markdown text. `forgetAll` first answers `needsYes` and a question. `get_preferences` answers the notes in `notes`, each with `id`, `text` and `savedOn`, and the top-level names of the files in `files`; both are left out when there are none. Without the tool, the `memory` skill says so and links the profile page.
- **`browse_memory`** lists the files and opens one, with the files its text points to in `links`. Without it, the `report` skill says that reports cannot be saved yet, and asks what to put in this one.

**Smaller answers (plugin 0.14.2, live since 2026-12-25).** Each works without its line in `references/older-server.md`: a server without them only says less.

- **`get_contract_greeks`:** `oiWithoutIV` in a chain is the open interest at strikes without implied volatility and Greeks. It is left out when there is none.
- **`get_volatility`, `compare_volatility`, `show_volatility_chart`:** a 25-delta volatility over 3 times the 30-day one, or under a third of it, is null, and `notes` says so.
- **`search_tickers`:** finds a ticker by a name it had before, such as "google", "FB" or "PSTG".
- **Wrong dates:** the error quotes the date it cannot read, and too many expirations have an error of their own.
- **`screen_volatility`:** the warning about two dates is in `notes` alone. The field `note` is gone.
- **Weak levels:** the note on `thin` gives no figure per 1% move.

## Ships with 0.14.0

Built and tested in the Owl Mastery repository; the server goes live before the plugin is published. The skills of plugin 0.14.0 use these, and each has its line for the server without it, but for `notes`, `nextOnCard`, `staleQuote`, `partialRange` and `shortMovesFrom`, without which there is nothing to pass on, and `change.priorMarks` and `h5` (the implied volatility over the next 5 sessions), which no skill reads by name. Move one to the list above, with the date, once the server that has it is live.

- **`notes`** on `screen_tickers`, `screen_volatility`, `get_volatility`, `get_market_gamma`, `get_gamma_history`, `get_greek_exposure` and every `show_` answer, and more of them on `get_ticker_levels` and `compare_volatility`: sentences the user should know about the numbers. The skills pass on each one that touches a number they give.
- **Marks.** `inverted` is put support at or above call resistance: the levels do not work as walls. `thin` is little gamma behind the levels. They are in `gamma.marks` of `get_ticker_levels`, in the rows of `screen_tickers` and in `key.rows` of `show_watchlist`. The put and call screens leave inverted tickers out and count them in `inverted`, as `screen_volatility`, `get_market_gamma`, `show_market` and `show_watchlist` count theirs.
- **`get_ticker_levels`:** the input `parts` (`levels`, `performance`, `signals`), which the skills pass when one part answers the question, `gamma.prior.moved` (`close`, `hvl` or `both`: what crossed) and `partialRange` on a `performance` row.
- **`screen_tickers`:** `change.moved`, `change.priorMarks` and `staleQuote` in a row, and `moved` in its `also` for a crossing. `moved` is absent when what crossed cannot be said.
- **`screen_volatility`:** `h5` in a row, and `moved` for a crossing in `also`.
- **`compare_volatility`, `get_volatility` and `show_probability`:** `shortMovesFrom`, set when the short moves are estimated from the 21-session volatility. `noVolatility` of `compare_volatility` now also names tickers whose volatility is not usable.
- **`get_market_overview`:** `highSymbols` and `lowSymbols`, up to 50 names each at a 52-week high or low, on `1d`.
- **`get_market_gamma_history`:** `summary` (first, last, highest and lowest share below the HVL) and the input `summaryOnly`.
- **`get_gamma_history`:** `levelsHeld`, how many of the next closes stayed inside each wall. It counts closes and is never a chance.
- **`get_greek_exposure`:** the input `around`, a price to center the strikes on, and `sharesChangedSince`, true when a split or a large payout came after the session and null when that is not known: then neither strikes nor totals compare. Two calls answer what changed since a date.
- **`nextOnCard`** on a `show_` answer: the card offers the next questions, so the skills list none, but in a terminal, which draws no card.
- **The version header of GitHub Copilot,** `copilot/<version>`, with its own update steps in the notice.

## With plugin 0.15.0

The server went live before the plugin, on 2026-12-25.

- **`draft_support_ticket`** fills in a ticket to Owl Mastery Support and answers it as it would be sent, in `preview`, with a `draft` code. It stores and sends nothing.
- **`send_support_ticket`** takes the same `kind`, `subject`, `details` and `symbol` with that code, and refuses any other text. The code holds until the end of the next day (UTC), and the same draft sent twice makes one ticket. Its `url` opens the ticket on owlmastery.com. Without the two tools, the `support` skill writes the text in the chat and names **Support** in the user menu.
- **`search_tickers`:** `note` says what to do when nothing matches.

## With plugin 0.16.0

The server goes live before the plugin.

- **`show_market`** takes every range from `1d` to `5y`, `view` (`movers`, `sectors`, `map`, `gamma` or `brief`), and `watchlist` or `myLists`. Its key also has the indexes and up to ten `gainers` and `losers`, each with its `context`: the side of the HVL, a crossing and what moved, a close beyond a wall, and a 52-week high or low. Without them, the skills read `get_market_overview` beside it.
- **`show_screen`** draws the first 15 rows of a daily screen or a volatility ranking. Without it, `screen_tickers` and `screen_volatility`.
- **`show_comparison`** draws two to six tickers side by side. Without it, `get_ticker_levels` and `compare_volatility`.
- **`get_market_card`** serves the market card's range and list buttons. The model does not see it.

## With plugin 0.17.0

The server goes live before the plugin.

- **`list_watchlists`** takes `symbols` (1 to 100) and answers in `lookup`: `found`, the lists and portfolios that hold each; `addTo`, up to three lists an add suits, best first; `clear`, whether the first is the evident choice; `newList` and `note`. Each list has its `size`, a portfolio its `url`. Without it, the skills read the lists' tickers.
- **`search_tickers`** takes `order` (`market-cap`), `sector` and `symbolsOnly`, and `limit` up to 100. Its rows and those of `get_ticker_levels` have `marketCap` (`usd` and `date`).

## With plugin 0.18.0

The server goes live before the plugin.

- **`memoryVersion`** is in the answers of `get_preferences`, `update_memory`, and `browse_memory` without a path. `update_memory` takes it with `remember` and with a new file. When something was saved that the chat was not shown, nothing is saved, and the error lists what to compare with. After a refusal, the next call without the field passes for 10 minutes, for an app with an older tool list.
- **`update_memory`** takes `remember` and `file` in one call when the note points to that file with `[[path]]`: both are saved, or neither. `check` in the answer says what to look at next. The same words are never saved twice.
- **`browse_memory`** takes `withLinks`: the files that the opened one points to come with their text, up to 5 files and 8,000 characters.
- **`get_preferences`** has `today`, the market's date.
- **Recently deleted:** replaced and forgotten texts stay 30 days on the Profile page. No tool reads or restores them.
- **`list_watchlists`** also reads portfolios that the user hid, marked `hidden`. On an older server they are missing from the answer, and nothing in it says so.

## With plugin 0.19.0

The server goes live before the plugin. No tool, input or field is new, so an older server needs no line: it only checks less.

- **`check` of `update_memory`** names the saved texts that have a ticker of the note that was replaced or forgotten, up to five, or the reports when the note had no ticker. It also speaks up after a rename, a deletion, a `[[path]]` to a text that does not exist, and a change that leaves less than half of a text.
- **`message`** shows what changed in a file, before and after, in place of its first lines.
- **Refusals:** a note, a description or a changed text with a password, a key or a web link, and a note with a price of the day. Each error says why.
- **`path`** takes č, ć, š, ž and đ, and saves them as c, s, z and dj.
- **`forgetAll` with `confirmed`** takes `memoryVersion`. When something was saved since the question, nothing is forgotten and `needsYes` comes again.

## With plugin 0.20.0

The server goes live before the plugin. `memory` has a line for an older server in `references/older-server.md`.

- **`search` of `browse_memory`** takes up to 10 tickers or words and answers `found`: the notes and the files that have any of them, with up to three lines of each file. A symbol also finds the company's stored name, and the name its symbol; any other word finds what starts with it.
- **`update_memory`** asks for a note that names the tickers of the file it points to, and no longer sends the app to other texts when only that note changes with its file.

## With plugin 0.22.2

Built, not deployed yet on 2026-12-26. No skill needs a line for an older server: without these the answers are only less exact.

- **`get_preferences`** says that a note can also pick a page.
- **`url` of `get_gamma_exposure`** opens the Ticker page at its gamma graph, by strike.
- **`browse_memory`** returns `today`, and `search` finds a word with or without č, ć, š, ž and đ (also written dj).
- **`check` of `update_memory`** also finds a saved text that has the company's name in place of the ticker, and asks nothing when the new note only adds to the old one and takes nothing back.
- **Refusals:** a price of the day said in more ways ("NVDA trenutno košta 141,83 dolara"), a "pin code" or "pin kod", and a PIN beside a word such as broker, bank or card. "The SPX pin is 5900" is saved.

## Proposed

Ranked by what they save users.

### 1. A narrower distance on the near-level screens

"Within 1% of call resistance" and "within 1% of put support". The near-level screens answer 2%, so the skill reads the rows' distances instead.

### 2. Odds beyond 21 sessions

The explorer's grid stops at 21 (`probabilitySessions`), so "by the end of the quarter" gets no answer.

### 3. Whether the data is from the latest session

The `levels` and `greeks` skills compare the session with today's date and count weekdays, which a market holiday breaks. The backend knows the past sessions, not whether a new one was due today. `get_ticker_levels` now has `latestSession`, which shows a ticker that is behind the rest. No other tool has it, and it does not say whether that session is today's.

### 4. More Greeks

The Greeks explorer on owlmastery.com draws GEX, VEX and CEX by strike and expiry at once, and the tools leave that grid out. A grid tool has to cut it to fit an answer.

### 5. The card's questions in the answer

With `nextOnCard`, the answer does not have the wording of the questions its card shows. A client that draws no card then has to make up its own. The answer could carry them as text. The description of `get_preferences` makes an exception for an app that draws no cards.

### 6. Whole company names

Some names are cut at 31 characters, and one is out of date. They are data of the symbology table, not of the server's code.

## Not proposed

- **Earnings dates.** The backend has no earnings data, so this needs a new data source first. When there is one, add the next earnings date to `get_volatility` and `get_ticker_levels`. "Implied move into earnings" is a common question.
- **Options flow, intraday data and news.** Owl Mastery's data is one end-of-day snapshot of open interest. The skills say so instead.
- **Alerts.** The connection can change lists, not alerts. A scheduled run of the `brief` skill in the client stands in for them, and the skill gives the text for it.
