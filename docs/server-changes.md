# Proposed MCP server changes

These changes are for the Owl Mastery MCP server in `trader-app/backend/internal/app/mcpserver/`. The first part lists what is built, the second what is still a proposal.

A plugin update can reach a user before the server that has a new tool, input or field. A new input on an older server is refused, because the input schemas are closed. So each skill has one section, "When the server is older than this skill", which says what to do without each new thing. Add a new thing to a skill only together with its line there, and name nothing in a skill that is not built. Remove a line once the server that has the new thing has been deployed for a while.

## Built and deployed

The skills use all of these. The server has had every one of them since 2026-12-24.

**Option Greeks (plugin 0.8.0).** On a server without these tools, the `greeks` skill says that the server does not serve Greeks yet, and answers what the other tools cover.

- `get_greek_exposure`: the seven exposure totals of one ticker with the change from the prior session, and gamma, vanna and charm exposure by strike and expiry. `topStrikes` has the 5 strikes of the whole chain where each of the three is largest.
- `get_greek_history`: the seven totals session by session, over 20, 60 or 120 sessions. With `exposure` it reads one of them alone, over up to 250 sessions, with the call and put sums of gamma, vanna and charm exposure.
- `get_contract_greeks`: the Greeks of single option contracts, for up to 3 expirations.
- `get_greek_term`: one contract Greek at the money and at 25 delta, over up to 40 expirations.

**Changing watchlists (plugin 0.9.0).** `change_watchlist` previews one change and saves nothing, and `apply_watchlist_change` saves it once the user confirmed it. Both exist only on a connection whose user ticked the box that lets it change their lists. On any other, or an older server, the `lists` skill says that the connection only reads.

**Saved preferences (plugin 0.10.0).** `get_preferences` answers the default list (`watchlist`, its id and name), `answerLength` (`short` or `full`) and `wording` (`plain` or `expert`) the user saved on their profile page, each null when they chose nothing. It only reads. Every skill has the section "Follow the saved preferences", which also says to go on without the tool when an older server lacks it.

**Explain this (plugin 0.10.0).** The probability and gamma cards have a button that sends a question with the selected point's numbers to the chat. Its first words are "Explain this point from Owl Mastery's", which the `learn` skill's description names: change both together.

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

## Proposed

Ranked by what they save users.

### 1. More screens

The screens are twelve conditions (`screens.go`). Traders also ask for:

- **Change screens:** "crossed below the HVL today" and "crossed above call resistance today", from the session before.
- **A narrower distance:** "within 1% of call resistance" and "within 1% of put support". The near-level screens answer 2%, so the skill reads the rows' distances instead.
- **A volatility screen:** "high IV rank", from the same rank `get_volatility` returns.

A screen is also a page on owlmastery.com, so each of these is a change to the web app first.

### 2. Odds beyond 21 sessions

The explorer's grid stops at 21 (`probabilitySessions`), so "by the end of the quarter" gets no answer.

### 3. Implied moves over 1 and 10 sessions in `compare_volatility`

It has 5 and 21. For "tomorrow" or "two weeks" the `levels` skill still calls `get_volatility` once per ticker and works the move out.

### 4. Whether the data is from the latest session

The `levels` and `greeks` skills compare the session with today's date and count weekdays, which a market holiday breaks. The backend has no trading calendar. `get_ticker_levels` now has `latestSession`, which shows a ticker that is behind the rest. No other tool has it, and it does not say whether that session is today's.

### 5. More Greeks

The Greeks explorer on owlmastery.com draws these, and the tools leave them out:

- **A Greeks chart card.** A `show_greeks` tool, so apps that support MCP Apps draw the exposures as they draw gamma. It needs a new card in the widget.
- **A grid tool.** GEX, VEX and CEX by strike and expiry at once. It has to cut the grid to fit an answer.

## Not proposed

- **Earnings dates.** The backend has no earnings data, so this needs a new data source first. When there is one, add the next earnings date to `get_volatility` and `get_ticker_levels`. "Implied move into earnings" is a common question.
- **Options flow, intraday data and news.** Owl Mastery's data is one end-of-day snapshot of open interest. The skills say so instead.
- **Alerts.** The connection can change lists, not alerts. A scheduled run of the `brief` skill in the client stands in for them.
