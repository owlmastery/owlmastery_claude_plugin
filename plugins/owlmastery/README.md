# Owl Mastery

This plugin connects Claude to the Owl Mastery MCP server: daily gamma levels, option Greeks, implied volatility and market data for US stocks and the indexes SPX, NDX, RUT and VIX, not ETFs. Thirteen skills teach Claude to use it.

## Install and sign in

1. Install it with `/plugin install owlmastery --marketplace owlmastery/owlmastery_claude_plugin` (Claude Code 2.1.275 or later; before that, add the marketplace first).
2. Sign in once with your Owl Mastery account, with Pro when owlmastery.com requires it for AI apps: run `/mcp`, select `owlmastery` and choose **Authenticate**, or just ask a question and follow the sign-in link.
3. To update later, run `claude plugin marketplace update owlmastery`, then `claude plugin update owlmastery@owlmastery`, and then `/reload-plugins` or a new session.

The connection reads data and your watchlists, and saves your answer settings, notes and files when you ask. It can change your lists only if you tick the box for it when you allow it, and it asks you to confirm each change.

## Ask things like

**Levels and volatility**

- "Where is NVDA against its call resistance and put support? Is it in positive gamma?"
- "What does the options market imply for TSLA over the next month?"
- "What are the odds AAPL closes 5% higher three weeks from now?" or "Will it touch that price before then?"
- "Compare the gamma regime of AAPL, MSFT and NVDA."
- "Which has the larger implied move next week, NVDA or AMD?"
- "What is NVDA's IV rank?"

**Greeks and history**

- "What is SPX's vanna exposure, and what would dealers trade if volatility falls?"
- "Which strikes hold the most gamma in SPX?"
- "What are the theta, vega, implied volatility and open interest of NVDA's at-the-money options next month?" or "How does its vega change by expiry?"
- "What changed in SPX's gamma since last Friday?"
- "How often did AAPL's call resistance hold?"

**Market and screens**

- "Which stocks closed below their put wall today?" or "Any oversold names in Energy?"
- "Which stocks are just above their put wall?"
- "How did the market and the sectors do this week?"

**Watchlists, briefs and learning**

- "Which of my watchlist names are below their HVL?" or "Scan my Favorites for anything oversold."
- "Give me my daily brief." or "Write my weekly wrap-up."
- "How can I get my brief every morning?"
- "How is my Semis list sitting against its levels?"
- "Teach me what vanna is, using AAPL." or "Teach me the basics, as a learning path."
- "Open my portfolio." or "Where is the volatility graph?"
- "Save this as my morning walk-through: SPX against its HVL, then call resistance."
- "What can Owl Mastery do?" or "What is the status of Owl Mastery?"

## Skills

| Skill | What it does |
| --- | --- |
| `levels` | One ticker or up to 10: levels, regime, 1-day range, implied volatility, IV rank, the odds of touching a price or of a close above, below or between prices, gamma history, with charts in apps that draw them. |
| `greeks` | One to three tickers: delta, vanna, charm, speed, zomma and color exposure, with their change and over past sessions; gamma, vanna and charm also by strike and expiry; what changed in gamma since a date. For single option contracts, the price, implied volatility, open interest and Greeks, or one Greek by expiry. Also open interest by strike, the put/call ratio, max pain and exposure charts. |
| `market` | Breadth, indexes, movers, sectors and your own watchlists, with their tickers' levels, the nearest to one first, or the ones that meet a condition. |
| `screen` | The stocks on a daily screen, such as negative gamma, near put support, RSI oversold or the most volatile, or on two or three of them at once, and how much of the market is in negative gamma. |
| `brief` | One brief of the last session or the past week: SPX and NDX against their levels, the market, its gamma, the sectors and your watchlists. It takes the list you name, your default or your only list, else it asks which. It also gives you a text for a scheduled task. |
| `lists` | Creates or renames a watchlist, or adds or removes tickers. It previews each change and saves it only after you confirm, on a connection you allowed that for. To delete or reorder a list, it links the page that does. |
| `open` | Opens a page of owlmastery.com or one graph on it: in Claude in Chrome's side panel in your own tab, elsewhere as a link. It also knows the site's keyboard shortcuts. |
| `learn` | Explains a term in Owl Mastery's own words, with a real ticker as the example and a link to its guide, or teaches it with a lesson or a quiz of three questions. A learning path covers the five basics on one ticker, with a quiz. |
| `config` | Shows your answer settings and changes the one you pick. It runs only when you type `/owlmastery:config`. |
| `report` | Writes the report you described once ("I always want a report with SPX and NDX against their levels, my Semis list and the biggest movers"), with the latest data, each time you ask for "my report". Also a walk-through as notes on the page, or a story as one HTML file, where the app can do that. |
| `memory` | Keeps short notes about your trading and longer files, such as a checklist, in your Owl Mastery account, where every AI app you connect reads them. It lists them, changes one or forgets them. |
| `support` | Fills in a ticket to Owl Mastery Support from the chat when a number looks wrong, something fails or a stock is missing, and sends it only after you say yes. |
| `start` | A short tour for a new user: checks the sign-in, says what the data is, and shows one example and three questions to try. Ask for the status to see the plugin's version, the dates of the prices and of the volatility, and what the connection may change. |

**Your settings.** Suggested next questions, charts on or off, short or full answers, plain or expert words, how far ahead odds look, and a default list. Change them with `/owlmastery:config`, by asking in the chat ("stop suggesting", "remember that I like short answers"), or under **Answers in AI apps** on your Owl Mastery profile page. They are saved in your account, so every connected app follows them. What you ask in the chat comes first.

**Your memory.** Every AI app you connect can read what you saved: short notes about your trading, and longer files such as what goes in your report. Say "remember that…", "I always want a report with…" or "what does Owl Mastery remember about me?", or type `/owlmastery:memory`, or open **Memory in AI apps** on your Owl Mastery profile page. Files can sit in folders and point to each other, and a chat opens one only when it needs it. Say something twice and it is saved once; say that it changed and the new words replace the old. If a longer text you saved, such as your morning report, still has the old ticker, the app asks once whether to keep it, switch it or take it out. Say "tidy up my Owl Mastery memory" to merge notes and forget old ones. Passwords, web links and prices of the day are refused. What was replaced or forgotten waits 30 days under **Recently deleted** on that page. This memory is in your account, apart from the memory of Claude, ChatGPT or Codex.

## Good to know

- **Daily snapshots.** The figures are computed after the US close and carry their dates. Answers link to owlmastery.com. The data is educational information, not investment advice.
- **In Claude in Chrome's side panel** no card is drawn: the answer is text, and the page opens in your tab when you ask to see it. "Show me on the chart why NVDA is below its HVL" puts short notes on the page, where the browser tool can run a script. This was not tried in the real side panel yet.
- **In a terminal** no chart is drawn: the answer has the numbers and the link. Signed out, a ticker's link opens its public page, and the links to lists and explorers ask you to sign in.
- **After an update.** The plugin can be out before the server has what it uses. Until then the skills use what the server has, or say what is not there yet.

Support: https://owlmastery.com/connect. Privacy: https://owlmastery.com/privacy. Terms: https://owlmastery.com/terms.
