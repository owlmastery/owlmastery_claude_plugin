# Proposed MCP server changes

These changes are for the Owl Mastery MCP server in `trader-app/backend/internal/app/mcpserver/`. They are listed by status: deployed, built but not deployed, proposed, and not proposed.

A plugin update can reach a user before the server that has a new tool, input or field. A new input on an older server is refused, because the input schemas are closed. So the skills that use such a feature have a section, "When the server is older than this skill", with a line for each: what to do without it. Add a feature to a skill only together with its line there, and only once it is built. Remove the line when the server that has the feature has been deployed for a while.

## Built and deployed

The skills use all of these. The server has had every one of them since 2026-12-24.

**Option Greeks (plugin 0.8.0).** On a server without these tools, the `greeks` skill says that the server does not serve Greeks yet, and answers what the other tools cover.

- `get_greek_exposure`: the seven exposure totals of one ticker with the change from the prior session, and gamma, vanna and charm exposure by strike and expiry. `topStrikes` has the 5 strikes of the whole chain where each of the three is largest.
- `get_greek_history`: the seven totals session by session, over 20, 60 or 120 sessions. With `exposure` it reads one of them alone, over up to 250 sessions, with the call and put sums of gamma, vanna and charm exposure.
- `get_contract_greeks`: the Greeks of single option contracts, for up to 3 expirations.
- `get_greek_term`: one contract Greek at the money and at 25 delta, over up to 40 expirations.

**Changing watchlists (plugin 0.9.0).** `change_watchlist` previews one change and saves nothing, and `apply_watchlist_change` saves it once the user confirmed it. Both exist only on a connection whose user ticked the box that lets it change their lists. On any other, or an older server, the `lists` skill says that the connection only reads.

**Saved preferences (plugin 0.10.0).** `get_preferences` answers the default list (`watchlist`, its id and name), `answerLength` (`short` or `full`) and `wording` (`plain` or `expert`) the user saved on their profile page, each null when they chose nothing. It only reads. Every skill but `config` has the section "Follow the saved preferences", which also says to go on without the tool when an older server lacks it.

**Settings in the chat (plugin 0.12.1).** `update_preferences` saves the settings the user asks to change and answers a `message` for them. `get_preferences` also has `lookAhead`, `charts` and `suggestions`. On a server without `update_preferences`, the skills link the profile page.

**Changing the preferences in the chat (plugin 0.12.1).** `get_preferences` also answers `lookAhead`, `charts` and `suggestions`. `update_preferences` saves the user's choices, and `reset` sets them all back. Without it the skills link the profile page. A newer server adds `suggestionsPaused`, true while an admin has suggestions off for everyone.

**Notes about the user (plugin 0.13.2).** `update_memory` saves, changes and forgets short notes about the user's trading, and `get_preferences` answers them in `notes`, each with `id`, `text` and `savedOn`, left out when there are none. `forgetAll` first answers `needsYes` and a question. Without the tool, the `memory` skill links the profile page. `file` saves, changes or deletes a longer Markdown text, `browse_memory` lists and opens them, and `get_preferences` has their top-level names in `files`. Without `browse_memory`, the `report` skill asks what to put in the report.

**Explain this (plugin 0.10.0).** The probability and gamma cards have a button that sends a question with the selected point's numbers to the chat. Its first words are "Explain this point from Owl Mastery's", which the `learn` skill's description names: change both together.

**A notice of a newer plugin (plugin 0.11.0).** The plugin sends its name and version in the `X-OwlMastery-Plugin` header. An answer to an older plugin has `pluginUpdate`, a message that tells the user about the newer one and how to update.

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

- **`get_ticker_levels`:** the `1w`, `2w` and `3y` rows of `performance`, the ticker's `sector`, `gamma.prior` (the prior valued day's close, three levels and regime, `crossed`, and `split`, true when a split came between the two days and null when that is not known), and `notes` for the ETFs in `notFound`.
- **`compare_volatility`:** `move1Pct` and `move10Pct`, `watchlist` in place of `symbols`, and `notes`.
- **`get_volatility`:** `rank.above`, `rank.below`, `rank.largestAbove` and `rank.largestBelow`, the past ranges that broke on each side.
- **`screen_tickers`:** the screens `crossed-below-hvl`, `crossed-above-hvl` and `levels-moved`, with `change` in each row, `priorDate` (the session before) and `notCompared` (the tickers without both days). A crossed row has no `change` when a split came between the two days, or when that is not known.
- **`screen_volatility`:** the highest IV rank, the largest implied move, or implied above realized volatility, in the market, a sector or a watchlist. `notCompared` counts the tickers without the figure, and with a watchlist `notCovered` names them. The site has no page of this ranking.
- **`get_market_gamma_history`:** the counts above and below the HVL session by session, over 20, 60 or 120 sessions.
- **`get_open_interest`:** a ticker's open interest by strike and expiration, with the put/call ratio and max pain. `totals.missing` counts the contracts its sums and ratio leave out.
- **`show_greeks`:** the chart card of gamma, vanna or charm exposure.

A market-wide volatility screen, the three change screens and the market's gamma history cannot be worked out from older tools: on an older server the skills say that they are not there yet.

## Built, not deployed yet

The skills of plugin 0.13.0 use these, and each has its line for the server without it. Move one to the list above, with the date, once the server that has it is deployed.

- **`show_watchlist`:** one list of up to 100 tickers against its levels, as a card. Each row has the close, `changePct`, `weekPct` with its own `weekFrom`, the three levels and their `distances`, `regime`, the `nearest` level with `nearestPct`, `near` (within 1% of the close), `outside` (`aboveCall` or `belowPut`), `staleGamma` and `split`. `counts` sums them up, and the text has a line per ticker, for a client that gives the model the text alone: the close, the session's change, the week's move, the distance to the nearest level and the side of the HVL. Without `watchlist` it takes Favorites, so the skills pass the saved list by its id. Without the tool, or a figure of it, the skills read `list_watchlists` and then `get_ticker_levels`, 10 tickers per call and 50 at most. The week's move is then the `1w` row of `performance`.
- **`show_market`:** a recap over `1d` or `1w`, as a card: the breadth, each sector's average move, and the counts above and below the HVL, which are always of the latest session. Without it, the skills read `get_sectors` and `get_market_gamma`.
- **`screen_tickers`:** `offset` and `nextOffset`, so that a screen can be read in pages to its end. Without them, the skills ask for 50 rows and say how many of `matched` they show. Each row also has `also`, the `value` and `level` of each other screen of the call. Without it, the first screen's figure is given, or a second call with the screens swapped has the other.
- **`show_probability`:** the link has both prices when the call has `targetTo`, and the page and the card open with them. An older page ignores the second price, so the skills need no line for it.

## Proposed

Ranked by what they save users.

### 1. A narrower distance on the near-level screens

"Within 1% of call resistance" and "within 1% of put support". The near-level screens answer 2%, so the skill reads the rows' distances instead.

### 2. Odds beyond 21 sessions

The explorer's grid stops at 21 (`probabilitySessions`), so "by the end of the quarter" gets no answer.

### 3. Whether the data is from the latest session

The `levels` and `greeks` skills compare the session with today's date and count weekdays, which a market holiday breaks. The backend has no trading calendar. `get_ticker_levels` now has `latestSession`, which shows a ticker that is behind the rest. No other tool has it, and it does not say whether that session is today's.

### 4. More Greeks

The Greeks explorer on owlmastery.com draws GEX, VEX and CEX by strike and expiry at once, and the tools leave that grid out. A grid tool has to cut it to fit an answer.

## Not proposed

- **Earnings dates.** The backend has no earnings data, so this needs a new data source first. When there is one, add the next earnings date to `get_volatility` and `get_ticker_levels`. "Implied move into earnings" is a common question.
- **Options flow, intraday data and news.** Owl Mastery's data is one end-of-day snapshot of open interest. The skills say so instead.
- **Alerts.** The connection can change lists, not alerts. A scheduled run of the `brief` skill in the client stands in for them, and the skill gives the text for it.
