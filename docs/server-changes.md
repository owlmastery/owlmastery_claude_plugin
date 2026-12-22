# Proposed MCP server changes

These changes are for the Owl Mastery MCP server in `trader-app/backend/internal/app/mcpserver/`. None of the numbered ones is built yet. The skills must not mention a new input or field until the server that has it is deployed, or every client gets a tool error. The one exception is a new tool in a skill of its own, when the skill also says what to do without it: a missing tool shows in the tool list before any call, so there is no error. The `greeks` skill does this. On a server without its tools it says the server does not serve Greeks yet, and answers what the other tools cover.

The numbered changes are ranked by what they save users. Each one removes a step the skills now ask the model to do by hand, or answers a question that no tool answers today.

## Built

- **Option Greeks (plugin 0.8.0).** Three read-only tools, which the `greeks` skill reads:
  - `get_greek_exposure`: the seven exposure totals of one ticker with the change from the prior session, and gamma, vanna and charm exposure by strike and expiry.
  - `get_greek_history`: the seven totals session by session, over 20, 60 or 120 sessions.
  - `get_contract_greeks`: the Greeks of single option contracts, for up to 3 expirations.

  They reach users with the next deploy of the server. Until then the skill says the server has no Greeks yet.

## 1. Screen a watchlist

**Question it answers:** "Which of my names are below put support?" Today the `market` skill reads the list with `list_watchlists`, then calls `get_ticker_levels` once per 10 tickers and compares each close with its levels itself.

**Change:** add an optional `watchlist` input to `screen_tickers`, taking a list id or name from `list_watchlists`. When it is set, the screen runs over that list's tickers instead of the market or a sector, and `covered` counts the list's tickers with the data the screen reads. The handler needs the caller's subject, which `register` already passes (`watchlists.go` reads it).

**Then in the skills:** the `market` skill's "Check a watchlist against its levels" section becomes one `screen_tickers` call, and `brief` can flag the list's tickers in one call.

## 2. Return the numbers the model now computes

**Where the model computes today:**

| Value | Now computed in | Proposed field |
| --- | --- | --- |
| Each level's distance from the close, in percent | `levels`, `market`, `brief` | `gamma.distances` in `get_ticker_levels`: `callResistance`, `hvl`, `putSupport`, `oneDayMin`, `oneDayMax` in percent |
| The regime | `levels`, `brief` | `gamma.regime`: `positive` (close above the HVL) or `negative` |
| IV rank | `glossary.md`, derived from `rank.low`, `rank.high` and `implied.h21` | `rank.rank` in `get_volatility`, 0 to 100 |
| Whether the data is from the latest session | `levels`, from `asOf` and today's date | `latest` (bool) or `latestSession` (date) on every result |

**Why:** a comparison of 10 tickers asks the model for up to 50 divisions, and the model has no reliable way to know which session is the latest.

## 3. More screens

The screens are eight single conditions (`screens.go`). Traders ask for:

- **Change screens:** "crossed below the HVL today" and "crossed above call resistance today", from the session before.
- **Near-level screens:** "within 1% of call resistance" and "within 1% of put support".
- **A volatility screen:** "high IV rank", from the same rank `get_volatility` returns.
- **Two conditions at once:** such as negative gamma and RSI oversold. A `screens` array that intersects two screens would cover it.

## 4. Wider odds in `show_probability`

- **Beyond 21 sessions.** The explorer's grid stops at 21 (`probabilitySessions`), so "by the end of the quarter" gets no answer.
- **Touch odds.** The tool gives the odds of the close on one session. "Will it hit 500 by Friday" asks for the chance of touching the price before then, which is about twice the close odds under the same log-normal model. Return `touchAbove` and `touchBelow` beside `above` and `below`.
- **A range.** The odds of closing between two prices.

## 5. Batch volatility

`get_volatility` takes one symbol. Comparing the implied move of several tickers takes one call each. Accept up to 10 symbols, as `get_ticker_levels` does.

## 6. More Greeks

The tools leave these out. The Greeks explorer on owlmastery.com draws them:

- **250 sessions in `get_greek_history`.** It stops at 120, because 250 rows with every field go over the size limit of an answer.
- **A Greeks chart card.** A `show_greeks` tool, so apps that support MCP Apps draw the exposures as they draw gamma. It needs a new card in the widget.
- **Grid and surface tools.** GEX, VEX and CEX by strike and expiry at once, and one contract Greek across every listed expiration. `get_contract_greeks` reads 3 expirations per call.
- **Calls and puts in the history of VEX and CEX.** `get_greek_history` returns the net totals alone.

## Not proposed

- **Earnings dates.** The backend has no earnings data, so this needs a new data source first. When there is one, add the next earnings date to `get_volatility` and `get_ticker_levels`. "Implied move into earnings" is a common question.
- **Options flow, intraday data and news.** Owl Mastery's data is one end-of-day snapshot of open interest. The skills say so instead.
- **Alerts.** The connection is read-only. A scheduled run of the `brief` skill in the client stands in for them.
