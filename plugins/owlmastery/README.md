# Owl Mastery

Owl Mastery's daily gamma levels, option Greeks, implied volatility and market data for US stocks and indexes, in Claude. The plugin connects Claude to the Owl Mastery MCP server and adds five skills that teach Claude to read the data.

You need an Owl Mastery account. Sign in once: run `/mcp`, select `owlmastery` and choose **Authenticate**, or just ask a question and follow the sign-in link. The connection reads data and your watchlists and cannot change anything.

## Ask things like

- "Where is NVDA against its call resistance and put support? Is it in positive gamma?"
- "What does the options market imply for TSLA over the next month?"
- "What are the odds AAPL closes above 250 three weeks from now?"
- "Compare the gamma regime of AAPL, MSFT and NVDA."
- "What is SPX's vanna exposure, and what would dealers trade if volatility falls?"
- "What are the theta and vega of NVDA's at-the-money options next month?"
- "Which stocks closed below their put wall today?" or "Any oversold names in Energy?"
- "How did the market and the sectors do this week?"
- "Which of my watchlist names are below their HVL?"
- "Give me my daily brief."

## Skills

| Skill | What it does |
| --- | --- |
| `levels` | One ticker or up to 10: levels, regime, 1-day range, implied volatility, the odds of a close above or below a price, gamma history, with charts in apps that draw them. |
| `greeks` | One to three tickers: vanna, charm, delta, speed, zomma and color exposure with their change, by strike, by expiry and over past sessions, and the Greeks of single option contracts. |
| `market` | Breadth, indexes, movers, sectors and your own watchlists, with their tickers' levels. |
| `screen` | The stocks on a daily screen, such as negative gamma, below put support or RSI oversold, and how much of the market is in negative gamma. |
| `brief` | One brief of the last session: the market, its gamma, the sectors and your watchlists. If you have several lists, it asks which ones to cover. |

Every figure comes from one daily snapshot, computed after the US close, and every answer links to the matching page on owlmastery.com. The data is educational information, not investment advice.

Support: https://owlmastery.com/connect. Privacy: https://owlmastery.com/privacy. Terms: https://owlmastery.com/terms.
